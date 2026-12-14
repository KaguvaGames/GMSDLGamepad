// SDL's mapping text: "guid,name,a:b0,leftx:a0,dpup:h0.1,...". Here: changing one line of it.
#include "sgp_core.h"

#include <SDL3/SDL_platform.h>

#include <algorithm>
#include <cctype>

namespace sgp
{

namespace
{

struct Axis
{
    bool is = false;
    char half = 0; // '+', '-' or 0 = all of it
    int index = 0;
    bool inverted = false;
};

Axis axisOf(const std::string& s)
{
    Axis a;
    std::size_t i = 0;
    if (!s.empty() && (s[0] == '+' || s[0] == '-'))
        a.half = s[i++];
    if (i >= s.size() || s[i] != 'a')
        return a;
    const std::size_t first = ++i;
    while (i < s.size() && std::isdigit(static_cast<unsigned char>(s[i])) && i - first < 4)
        a.index = a.index * 10 + (s[i++] - '0');
    if (i == first)
        return a;
    if (i < s.size() && s[i] == '~')
    {
        a.inverted = true;
        ++i;
    }
    a.is = i == s.size();
    return a;
}

bool stickAxis(const std::string& t) { return t == "leftx" || t == "lefty" || t == "rightx" || t == "righty"; }

// Both can't be used for two things at once
bool overlap(const std::string& a, const std::string& b)
{
    if (a == b)
        return true;
    const Axis x = axisOf(a), y = axisOf(b);
    return x.is && y.is && x.index == y.index && (!x.half || !y.half || x.half == y.half);
}

std::vector<std::string> split(const std::string& s)
{
    std::vector<std::string> out;
    for (std::size_t at = 0; at <= s.size();)
    {
        const std::size_t end = std::min(s.find(',', at), s.size());
        out.push_back(s.substr(at, end - at));
        at = end + 1;
    }
    return out;
}

} // namespace

bool validTarget(const std::string& t)
{
    if (!t.empty() && (t[0] == '+' || t[0] == '-'))
        return stickAxis(t.substr(1));
    return SDL_GetGamepadButtonFromString(t.c_str()) != SDL_GAMEPAD_BUTTON_INVALID || SDL_GetGamepadAxisFromString(t.c_str()) != SDL_GAMEPAD_AXIS_INVALID;
}

bool validSource(const std::string& s)
{
    if (axisOf(s).is)
        return true;
    const auto number = [&](std::size_t from, std::size_t to)
    {
        if (from >= to || to - from > 4)
            return false;
        for (std::size_t i = from; i < to; ++i)
            if (!std::isdigit(static_cast<unsigned char>(s[i])))
                return false;
        return true;
    };
    if (s.size() >= 2 && s[0] == 'b')
        return number(1, s.size());
    if (s.size() >= 4 && s[0] == 'h')
    {
        const std::size_t dot = s.find('.');
        return dot != std::string::npos && number(1, dot) && s.size() == dot + 2 && (s[dot + 1] == '1' || s[dot + 1] == '2' || s[dot + 1] == '4' || s[dot + 1] == '8');
    }
    return false;
}

std::string editMapping(const std::string& mapping, const std::string& target, const std::string& source)
{
    const std::vector<std::string> fields = split(mapping);
    const bool side = target[0] == '+' || target[0] == '-';
    const std::string whole = side ? target.substr(1) : target;
    std::string out = fields[0] + "," + (fields.size() > 1 ? fields[1] : "Controller") + ",";
    const auto keep = [&](const std::string& key, const std::string& value)
    {
        if (source.empty() || !overlap(value, source))
            out += key + ":" + value + ",";
    };
    for (std::size_t i = 2; i < fields.size(); ++i)
    {
        const std::size_t colon = fields[i].find(':');
        if (colon == std::string::npos)
            continue;
        const std::string key = fields[i].substr(0, colon), value = fields[i].substr(colon + 1);
        if (!validTarget(key))
        {
            out += fields[i] + ","; // platform, type, crc...
            continue;
        }
        if (key == target || (!side && stickAxis(target) && (key == "+" + target || key == "-" + target)))
            continue;
        if (side && key == whole)
        {
            // A whole axis stays bound on its other side
            const Axis a = axisOf(value);
            if (a.is && !a.half)
            {
                const bool plus = target[0] == '-'; // the side that stays
                keep((plus ? "+" : "-") + whole, (plus != a.inverted ? "+a" : "-a") + std::to_string(a.index));
            }
            continue;
        }
        keep(key, value);
    }
    if (!source.empty())
        out += target + ":" + source + ",";
    return out;
}

// Some mappings name the buttons by what is printed on them ("hint:SDL_GAMECONTROLLER_USE_..._LABELS"), as SDL's own do for GameCube
// and Nintendo controllers. Here a, b, x, y are always places: swap them once, and say so ("hint:!...") or SDL would swap them again.
std::string mappingByPlace(const std::string& mapping)
{
    static const std::string gamecube = "SDL_GAMECONTROLLER_USE_GAMECUBE_LABELS", nintendo = "SDL_GAMECONTROLLER_USE_BUTTON_LABELS";
    std::vector<std::string> fields = split(mapping);
    bool swapBX = false, swapBoth = false, said = false;
    for (std::size_t i = 2; i < fields.size(); ++i)
    {
        std::string& f = fields[i];
        if (f.compare(0, 5, "hint:") != 0)
            continue;
        const bool cube = f.find(gamecube) != std::string::npos, nin = f.find(nintendo) != std::string::npos;
        said = said || cube || nin;
        if (f[5] == '!' || (!cube && !nin))
            continue;
        (cube ? swapBX : swapBoth) = true;
        f.insert(5, "!");
    }
    for (std::size_t i = 2; i < fields.size(); ++i)
    {
        std::string& f = fields[i];
        if (f.size() < 2 || f[1] != ':')
            continue;
        if (swapBX)
            f[0] = f[0] == 'b' ? 'x' : f[0] == 'x' ? 'b' : f[0];
        if (swapBoth)
            f[0] = f[0] == 'a' ? 'b' : f[0] == 'b' ? 'a' : f[0] == 'x' ? 'y' : f[0] == 'y' ? 'x' : f[0];
    }
    // SDL only reads lines for the system it runs on
    fields.erase(std::remove_if(fields.begin() + 2, fields.end(), [](const std::string& f) { return f.empty() || f.compare(0, 9, "platform:") == 0; }), fields.end());
    fields.push_back(std::string("platform:") + SDL_GetPlatform());
    // A GameCube controller's mapping that doesn't say anything would be swapped when it is read again
    const std::string& guid = fields[0];
    if (!said && guid.size() == 32 && guid.compare(8, 4, "7e05") == 0 && (guid.compare(16, 4, "3703") == 0 || guid.compare(16, 4, "7320") == 0))
        fields.push_back("hint:!" + gamecube + ":=1");
    std::string out = fields[0];
    for (std::size_t i = 1; i < fields.size(); ++i)
        out += "," + fields[i];
    return out + ",";
}

std::string readMapping(const std::string& mapping, const std::string& target)
{
    const std::vector<std::string> fields = split(mapping);
    for (std::size_t i = 2; i < fields.size(); ++i)
        if (fields[i].size() > target.size() && fields[i].compare(0, target.size(), target) == 0 && fields[i][target.size()] == ':')
            return fields[i].substr(target.size() + 1);
    return "";
}

} // namespace sgp
