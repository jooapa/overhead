@echo off
REM change to script directory
pushd "%~dp0"

REM if build folder doesn't exist, run the configure preset (creates build/)
if not exist "build\" (
  echo [r.bat] build/ not found — configuring with preset 'ninja'...
  cmake --preset ninja 
  if errorlevel 1 (
    echo [r.bat] cmake --preset ninja failed.
    popd
    exit /b 1
  )
)

REM build using the preset (or the existing build directory)
echo [r.bat] building with preset 'ninja'...
cmake --build --preset ninja  
if errorlevel 1 (
  echo [r.bat] build failed.
  popd
  exit /b 1
)

echo [r.bat] build succeeded.

build\overhead.exe
if errorlevel 1 (
  echo [r.bat] running overhead.exe failed.
  popd
  exit /b 1
)