@echo off
setlocal EnableExtensions
cd /d "%~dp0"

set "PROJECT=%~dp0OpenCity.uproject"
set "ENGINE="

for /f "tokens=1,2*" %%A in ('reg query "HKLM\SOFTWARE\EpicGames\Unreal Engine\5.8" /v InstalledDirectory 2^>nul') do (
  if /I "%%A"=="InstalledDirectory" set "ENGINE=%%C"
)
if not defined ENGINE (
  for /f "tokens=1,2*" %%A in ('reg query "HKLM\SOFTWARE\WOW6432Node\EpicGames\Unreal Engine\5.8" /v InstalledDirectory 2^>nul') do (
    if /I "%%A"=="InstalledDirectory" set "ENGINE=%%C"
  )
)
if not defined ENGINE (
  for %%D in (
    "C:\Program Files\Epic Games\UE_5.8"
    "C:\Program Files\Epic Games\UE_5.8.0"
    "C:\Program Files\Epic Games\UE_5.8.1"
    "C:\Program Files\Epic Games\UE_5.8.2"
    "D:\Epic Games\UE_5.8"
  ) do (
    if exist "%%~D\Engine\Build\BatchFiles\Build.bat" set "ENGINE=%%~D"
  )
)

if not defined ENGINE (
  echo.
  echo UE 5.8 설치 경로를 찾지 못했습니다.
  echo 엔진 폴더를 입력하세요. 예: C:\Program Files\Epic Games\UE_5.8
  set /p ENGINE=경로: 
)

if not exist "%ENGINE%\Engine\Build\BatchFiles\Build.bat" (
  echo.
  echo 이 경로에 언리얼 빌드 도구가 없습니다:
  echo %ENGINE%
  pause
  exit /b 1
)

echo.
echo 엔진: %ENGINE%
echo OpenCity 모듈을 컴파일합니다. 첫 빌드는 몇 분 걸립니다.
echo 이 창을 닫지 마세요.
echo.

call "%ENGINE%\Engine\Build\BatchFiles\Build.bat" OpenCityEditor Win64 Development "-Project=%PROJECT%" -WaitMutex
if errorlevel 1 (
  echo.
  echo 빌드가 실패했습니다. 위에서 error 라고 나온 줄을 보내 주세요.
  echo 컴파일러가 없다는 내용이면 Visual Studio 2022 또는 2026에서
  echo "C++를 사용한 게임 개발" 워크로드를 설치한 뒤 이 파일을 다시 실행하세요.
  pause
  exit /b 1
)

echo.
echo 빌드 성공. 에디터를 엽니다.
echo 화면의 GPU 온도, FPS 표시 프로그램은 꺼 두세요.
start "" "%ENGINE%\Engine\Binaries\Win64\UnrealEditor.exe" "%PROJECT%" -clearPSODriverCache -NoLiveCoding -ExecCmds="r.RayTracing 0 | r.Lumen.HardwareRayTracing 0 | r.Shadow.Virtual.Enable 0"
exit /b 0
