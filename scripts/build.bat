
@echo off
setlocal
pushd "%~dp0\.."

echo ===================================================
echo             URBANTIS BUILD SCRIPT (C++14)
echo ===================================================

if not exist bin mkdir bin

echo Compiling URBANTIS Simulator (bin\urbantis.exe)...
g++ -std=c++14 -O3 -Wall -Wextra -Icore/include ^
    core/src/CityGraph.cpp ^
    core/src/TrafficEngine.cpp ^
    core/src/ServiceAssignment.cpp ^
    core/src/EmergencyManager.cpp ^
    core/src/ThreatDetector.cpp ^
    core/src/ImpactAnalyzer.cpp ^
    core/src/ResponseOptimizer.cpp ^
    core/src/SimulationEngine.cpp ^
    core/src/Dashboard.cpp ^
    core/src/main.cpp ^
    -o bin/urbantis.exe
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to compile urbantis.exe!
    popd
    exit /b %ERRORLEVEL%
)

echo Compiling Test Suite (bin\test_suite.exe)...
g++ -std=c++14 -O3 -Wall -Wextra -Icore/include ^
    core/src/CityGraph.cpp ^
    core/src/TrafficEngine.cpp ^
    core/src/ServiceAssignment.cpp ^
    core/src/EmergencyManager.cpp ^
    core/src/ThreatDetector.cpp ^
    core/src/ImpactAnalyzer.cpp ^
    core/src/ResponseOptimizer.cpp ^
    core/tests/benchmark.cpp ^
    -o bin/test_suite.exe
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to compile test_suite.exe!
    popd
    exit /b %ERRORLEVEL%
)

echo [SUCCESS] Build completed successfully!
echo Executables generated:
echo   - bin\urbantis.exe
echo   - bin\test_suite.exe
popd
