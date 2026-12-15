cmake_minimum_required(VERSION 3.14)
project(URBANTIS VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 14)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(MSVC)
  add_compile_options(/W4 /O2)
else()
  add_compile_options(-Wall -Wextra -O3)
endif()

set(URBANTIS_CORE_SOURCES
  core/src/CityGraph.cpp
  core/src/TrafficEngine.cpp
  core/src/ServiceAssignment.cpp
  core/src/EmergencyManager.cpp
  core/src/ThreatDetector.cpp
  core/src/ImpactAnalyzer.cpp
  core/src/ResponseOptimizer.cpp
  core/src/SimulationEngine.cpp
  core/src/Dashboard.cpp
)

add_library(urbantis_core STATIC ${URBANTIS_CORE_SOURCES})
target_include_directories(urbantis_core PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/core/include)

add_executable(urbantis core/src/main.cpp)
target_link_libraries(urbantis PRIVATE urbantis_core)

enable_testing()
add_executable(test_suite core/tests/benchmark.cpp)
target_link_libraries(test_suite PRIVATE urbantis_core)
add_test(NAME UrbantisAlgorithmSuite COMMAND test_suite)
