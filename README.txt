SDR Brightness Control
----------------------

CTRL+F5 = Decrease SDR brightness
CTRL+F6 = Increase SDR brightness

Brightness is stored in config.ini and persists across reboots.

SetSDR.exe uses the internal Windows API DwmpSDRToHDRBoost (ordinal 171)
to adjust SDR-to-HDR tone mapping.

SDRBrightness.ahk provides hotkeys and an on-screen display.
