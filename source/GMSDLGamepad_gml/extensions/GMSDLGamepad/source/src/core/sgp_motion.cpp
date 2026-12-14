#include "sgp_motion.h"

#include <algorithm>
#include <cmath>

namespace sgp
{

namespace
{

constexpr double kPi = 3.14159265358979323846;
constexpr double kRad = kPi / 180, kDeg = 180 / kPi;
constexpr double kG = 9.80665;

Vec3 operator+(const Vec3& a, const Vec3& b) { return {a.x + b.x, a.y + b.y, a.z + b.z}; }
Vec3 operator-(const Vec3& a, const Vec3& b) { return {a.x - b.x, a.y - b.y, a.z - b.z}; }
Vec3 operator*(const Vec3& a, double s) { return {a.x * s, a.y * s, a.z * s}; }
double dot(const Vec3& a, const Vec3& b) { return a.x * b.x + a.y * b.y + a.z * b.z; }
Vec3 cross(const Vec3& a, const Vec3& b) { return {a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z, a.x * b.y - a.y * b.x}; }
double length(const Vec3& a) { return std::sqrt(dot(a, a)); }
Vec3 unit(const Vec3& a, const Vec3& otherwise)
{
    const double l = length(a);
    return l > 1e-9 ? a * (1 / l) : otherwise;
}
Quat mul(const Quat& a, const Quat& b)
{
    return {a.w * b.w - a.x * b.x - a.y * b.y - a.z * b.z, a.w * b.x + a.x * b.w + a.y * b.z - a.z * b.y,
        a.w * b.y - a.x * b.z + a.y * b.w + a.z * b.x, a.w * b.z + a.x * b.y - a.y * b.x + a.z * b.w};
}
Quat normal(Quat q)
{
    const double l = std::sqrt(q.w * q.w + q.x * q.x + q.y * q.y + q.z * q.z);
    return l > 1e-9 ? Quat{q.w / l, q.x / l, q.y / l, q.z / l} : Quat{};
}
Quat turn(const Vec3& axis, double radians) // axis of length 1
{
    const double s = std::sin(radians / 2);
    return {std::cos(radians / 2), axis.x * s, axis.y * s, axis.z * s};
}
Vec3 rotate(const Quat& q, const Vec3& v)
{
    const Vec3 u{q.x, q.y, q.z};
    const Vec3 t = cross(u, v) * 2;
    return v + t * q.w + cross(u, t);
}
double highest(const Vec3& a) { return std::max({std::fabs(a.x), std::fabs(a.y), std::fabs(a.z)}); }
Vec3 least(const Vec3& a, const Vec3& b) { return {std::min(a.x, b.x), std::min(a.y, b.y), std::min(a.z, b.z)}; }
Vec3 most(const Vec3& a, const Vec3& b) { return {std::max(a.x, b.x), std::max(a.y, b.y), std::max(a.z, b.z)}; }

constexpr double kStillGyro = 1.5;    // degrees per second around its average: lying on a table, not in a hand
constexpr double kStillAccel = 0.35;  // m/s²
constexpr double kMostOffset = 10;    // no gyro is wrong by more: a slower steady turn isn't lying still
constexpr double kStillSeconds = 1;

} // namespace

void Motion::beginUpdate()
{
    samples = 0;
    turned = {};
    aimX = aimY = 0;
}

void Motion::accel(const Vec3& a)
{
    accelNow = a;
    if (!hadAccel)
    {
        hadAccel = true;
        gravity = unit(a, {0, 1, 0});
        level(1);
    }
}

void Motion::setOffset(const Vec3& v)
{
    offset = v;
    calibrated = true;
}

// Turns q so that its idea of "up" becomes gravity's, around a level axis: yaw stays as it is
void Motion::level(double strength)
{
    const Vec3 up = rotate(q, gravity);
    const Vec3 axis = cross(up, {0, 1, 0});
    const double s = length(axis), angle = std::atan2(s, up.y);
    if (s > 1e-9)
        q = normal(mul(turn(axis * (1 / s), angle * strength), q));
    else if (up.y < 0)
        q = normal(mul(Quat{0, 0, 0, 1}, q));
}

void Motion::gyro(const Vec3& raw, double dt, const AimSettings* aim)
{
    rawGyro = raw;
    ++samples;
    dt = std::clamp(dt, 0.0, 0.1);
    watchStill(dt);
    if (calSeconds > 0 && calibrationState() == 0)
    {
        if (calCount == 0)
        {
            calMin = calMax = raw;
            calAccelMin = calAccelMax = accelNow;
        }
        calMin = least(calMin, raw);
        calMax = most(calMax, raw);
        calAccelMin = least(calAccelMin, accelNow);
        calAccelMax = most(calAccelMax, accelNow);
        calSum = calSum + raw;
        calSquares = calSquares + Vec3{raw.x * raw.x, raw.y * raw.y, raw.z * raw.z};
        ++calCount;
        calTime += dt;
        if (calibrationState() == 1)
        {
            const double n = calCount;
            const Vec3 mean = calSum * (1 / n);
            const auto spread = [&](double squares, double m) { return std::max(0.0, squares / n - m * m); };
            calNoise = std::sqrt(spread(calSquares.x, mean.x) + spread(calSquares.y, mean.y) + spread(calSquares.z, mean.z));
            setOffset(mean);
        }
    }

    gyroNow = raw - offset;
    turned = turned + gyroNow * dt;

    const double speed = length(gyroNow);
    if (speed > 1e-9 && dt > 0)
    {
        const Vec3 axis = gyroNow * (1 / speed);
        const double angle = speed * kRad * dt;
        q = normal(mul(q, turn(axis, angle)));
        gravity = unit(rotate(turn(axis, -angle), gravity), gravity);
    }
    if (hadAccel)
    {
        // The accelerometer says where up is only while nobody shakes the controller
        const double force = length(accelNow), off = std::fabs(force - kG);
        if (force > 1 && off < 3)
        {
            const double pull = std::min(1.0, dt * 2 * (1 - off / 3) * (speed < 30 ? 1 : 0.3));
            gravity = unit(gravity + (unit(accelNow, gravity) - gravity) * pull, gravity);
        }
        level(1);
    }
    if (aim)
        addAim(*aim, dt);
}

void Motion::watchStill(double dt)
{
    const bool same = stillCount > 0 && highest(rawGyro - stillMean) < kStillGyro && highest(rawGyro) < kMostOffset &&
        (!hadAccel || highest(accelNow - stillAccel) < kStillAccel);
    if (!same)
    {
        still = false;
        stillTime = 0;
        stillCount = 1;
        stillMean = rawGyro;
        stillAccel = accelNow;
        return;
    }
    ++stillCount;
    const double part = 1.0 / std::min(stillCount, 1000);
    stillMean = stillMean + (rawGyro - stillMean) * part;
    stillAccel = stillAccel + (accelNow - stillAccel) * part;
    stillTime += dt;
    if (stillTime < kStillSeconds || stillCount < 20 || !hadAccel)
        return;
    still = true;
    if (autoCalibrate && calSeconds <= 0)
        setOffset(stillMean);
}

void Motion::startCalibration(double seconds)
{
    calSeconds = seconds;
    calTime = 0;
    calCount = 0;
    calSum = calSquares = {};
    calNoise = 0;
}

int Motion::calibrationState() const
{
    if (calSeconds <= 0 || calCount == 0)
        return 0;
    if (highest(calMax - calMin) > 4 * kStillGyro || highest(calAccelMax - calAccelMin) > 4 * kStillAccel)
        return -1;
    return calTime >= calSeconds && calCount >= 10 ? 1 : 0;
}

void Motion::resetYaw()
{
    double p, y, r;
    euler(p, y, r);
    q = normal(mul(turn({0, 1, 0}, -y * kRad), q));
}

double Motion::euler(double& pitch, double& yaw, double& roll) const
{
    const Vec3 front = rotate(q, {0, 0, -1}), right = rotate(q, {1, 0, 0}), up = rotate(q, {0, 1, 0});
    pitch = std::asin(std::clamp(front.y, -1.0, 1.0)) * kDeg;
    // pointing straight up or down, only the sum of yaw and roll exists: give it to yaw
    if (std::fabs(front.y) > 0.9999)
    {
        yaw = std::atan2(-right.z, right.x) * kDeg;
        roll = 0;
    }
    else
    {
        yaw = std::atan2(-front.x, -front.z) * kDeg;
        roll = std::atan2(right.y, up.y) * kDeg;
    }
    return pitch;
}

void Motion::addAim(const AimSettings& s, double dt)
{
    const Vec3& w = gyroNow;
    const Vec3& g = gravity;
    double yaw = 0, pitch = w.x; // + = left, + = up
    switch (s.space)
    {
    case 1: yaw = w.y; break;
    case 2: yaw = w.z; break;
    case 3:
    {
        yaw = dot(w, g);
        const Vec3 side = Vec3{1, 0, 0} - g * g.x; // the level line closest to the controller's own left-right line
        const double l = length(side);
        pitch = l > 0.05 ? dot(w, side) / l : 0;
        break;
    }
    default:
    {
        // Player space: the part around the real upright says which way, the whole turn says how much
        const double world = w.y * g.y + w.z * g.z;
        yaw = std::copysign(std::min(std::fabs(world) * 1.41, std::hypot(w.y, w.z)), world);
        break;
    }
    }

    if (s.smooth > 0 && s.smoothTime > 0)
    {
        // Fast movement goes through as it is, slow movement is averaged, between the two a mix
        const double direct = std::clamp((std::hypot(yaw, pitch) - s.smooth / 2) / (s.smooth / 2), 0.0, 1.0);
        past.push_back({yaw * (1 - direct), pitch * (1 - direct), dt});
        double time = 0, y = 0, p = 0;
        for (const Past& x : past)
        {
            time += x.dt;
            y += x.yaw * x.dt;
            p += x.pitch * x.dt;
        }
        while (past.size() > 1 && time - past.front().dt > s.smoothTime)
        {
            time -= past.front().dt;
            y -= past.front().yaw * past.front().dt;
            p -= past.front().pitch * past.front().dt;
            past.pop_front();
        }
        const double over = std::max(time, s.smoothTime);
        yaw = yaw * direct + y / over;
        pitch = pitch * direct + p / over;
    }
    else
        past.clear();

    const double speed = std::hypot(yaw, pitch);
    if (s.tighten > 0 && speed < s.tighten)
    {
        yaw *= speed / s.tighten;
        pitch *= speed / s.tighten;
    }
    const double t = s.fastSpeed > s.slowSpeed ? std::clamp((speed - s.slowSpeed) / (s.fastSpeed - s.slowSpeed), 0.0, 1.0) : speed >= s.fastSpeed ? 1 : 0;
    const double sens = s.sensitivity + (s.fastSensitivity - s.sensitivity) * t;
    aimX += -yaw * dt * sens * (s.invertX ? -1 : 1);
    aimY += -pitch * dt * sens * s.vertical * (s.invertY ? -1 : 1);
}

} // namespace sgp
