// Gyro and accelerometer of one controller (or one half of a Joy-Con pair): offset, gravity, how it is held, gyro aiming.
// Nothing of SDL here. Units: degrees per second, metres per second squared, seconds. Axes as in spec.gmidl.
#pragma once
#include <cstdint>
#include <deque>

namespace sgp
{

struct Vec3
{
    double x = 0, y = 0, z = 0;
};
struct Quat
{
    double w = 1, x = 0, y = 0, z = 0;
};

struct AimSettings
{
    int space = 0, source = 0; // SdlGamepadAimSpace, SdlGamepadMotion
    double sensitivity = 3, vertical = 1, fastSensitivity = 3, slowSpeed = 5, fastSpeed = 75, tighten = 0, smooth = 0, smoothTime = 0.125;
    bool invertX = false, invertY = false;
};

class Motion
{
public:
    void beginUpdate(); // before the readings of one sdl_gamepad_update
    void accel(const Vec3& a);
    void gyro(const Vec3& raw, double dt, const AimSettings* aim); // dt = seconds since the reading before; aim = null: not used for it
    void resetYaw();
    void setOffset(const Vec3& v);
    void startCalibration(double seconds);
    void stopCalibration() { calSeconds = 0; }
    bool calibrating() const { return calSeconds > 0; }
    // 0 = still measuring, 1 = done (the offset is set), -1 = it moved
    int calibrationState() const;
    double euler(double& pitch, double& yaw, double& roll) const;

    bool autoCalibrate = true;
    bool hasGyro = false, hasAccel = false;
    double rate = 0;             // readings per second as the controller says, 0 = unknown
    std::uint64_t lastTime = 0;  // of the last gyro reading, nanoseconds
    Vec3 rawGyro, gyroNow, accelNow, gravity{0, 1, 0}, turned, offset;
    Quat q;
    int samples = 0;
    bool still = false, calibrated = false;
    double aimX = 0, aimY = 0;   // of this update, degrees
    double calNoise = 0;
    int calCount = 0;

private:
    void watchStill(double dt);
    void level(double strength);
    void addAim(const AimSettings& s, double dt);

    bool hadAccel = false;
    // lying still: the running average of the gyro since the last movement
    Vec3 stillMean, stillAccel;
    double stillTime = 0;
    int stillCount = 0;
    // sdl_gamepad_calibrate
    double calSeconds = 0, calTime = 0;
    Vec3 calSum, calSquares, calMin, calMax, calAccelMin, calAccelMax;
    struct Past
    {
        double yaw, pitch, dt;
    };
    std::deque<Past> past; // smoothing
};

} // namespace sgp
