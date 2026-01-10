@echo off
for /f "usebackq tokens=*" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -property installationPath`) do set VSINSTALLPATH=%%i
call "%VSINSTALLPATH%\VC\Auxiliary\Build\vcvars32.bat"

cl -c /GS- /GF /O2 vorbisFile.cpp
link /dll /nodefaultlib /entry:_DllMainCRTStartup@12 vorbisFile.obj Kernel32.lib User32.lib LIBCMT.LIB libvcruntime.lib libucrt.lib libcpmt.lib