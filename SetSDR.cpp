#include <Windows.h>
#include <iostream>
#include <thread>

typedef HRESULT(__stdcall* DwmpSDRToHDRBoostPtr)(HMONITOR, double);

double Clamp(double v, double min, double max)
{
    return (v < min) ? min : (v > max) ? max : v;
}

int main(int argc, char* argv[])
{
    if (argc < 3) return -1;

    double start = atof(argv[1]);
    double target = atof(argv[2]);

    start = Clamp(start, 1.0, 6.0);
    target = Clamp(target, 1.0, 6.0);

    HMODULE hmodule = LoadLibraryW(L"dwmapi.dll");
    if (!hmodule) return -2;

    DwmpSDRToHDRBoostPtr SetBoost =
        (DwmpSDRToHDRBoostPtr)GetProcAddress(hmodule, MAKEINTRESOURCEA(171));

    if (!SetBoost) return -3;

    HMONITOR mon = MonitorFromWindow(NULL, MONITOR_DEFAULTTOPRIMARY);

    const int steps = 20;
    double step = (target - start) / steps;

    for (int i = 0; i <= steps; i++)
    {
        double v = start + (step * i);
        SetBoost(mon, v);
        std::this_thread::sleep_for(std::chrono::milliseconds(10));
    }

    return 0;
}
