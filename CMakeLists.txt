cmake_minimum_required(VERSION 3.30)

set(PROJECT_VERSION 1.0.0)
project(
  PackagePj
  VERSION ${PROJECT_VERSION}
  LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(EXECUTABLE_NAME Executable)

option(USE_CPM "Whether to use CPM" OFF)
option(USE_CONAN "Whether to use CONAN" OFF)
option(USE_VCPKG "Whether to use VCPKG" ON)

option(ENABLE_CLANG_TIDY "Enable clang-tidy" ON)
option(ENABLE_CLANG_FORMAT "Enable clang-format" ON)
option(ENABLE_CMAKE_FORMAT "Enable cmake-format" ON)

option(ENABLE_WARNINGS "Enable warnings" ON)
option(ENABLE_WARNINGS_AS_ERROR "Enable warnings as errors" OFF)

option(ENABLE_LTO "Enable Link Time Optimization" OFF)

option(COMPILE_EXECUTABLE "Whether to compile the executable" ON)

option(ENABLE_TESTING "Enable a Unit Testing Buuild" OFF)
option(ENABLE_COVERAGE "Enable a Code Coverage build" OFF)

option(ENABLE_SANITIZE_ADDR "Enable Address Sanitizer" OFF)
option(ENABLE_SANITIZE_UNDEF "Enable Undefined Sanitizer" OFF)


# CMAKE MODULES
set(CMAKE_MODULE_PATH "${PROJECT_SOURCE_DIR}/cmake/")
include(AddGitSubmodule)
include(Docs)
include(ConfigSafeGuards)
include(Tools)

add_cmake_format_target()
add_clang_format_target()

if(ENABLE_WARNINGS)
  include(Warnings)
endif()

if(ENABLE_LTO)
  include(LTO)
endif()

if(ENABLE_SANITIZE_ADDR OR ENABLE_SANITIZE_UNDEF)
  include(Sanitizers)
  add_sanitizer_flags()
endif()

if(ENABLE_COVERAGE)
  include(CodeCoverage)
  enable_coverage()
endif()

if(USE_CPM)
  message(STATUS "Using CPM")
  include(CPM)
  cpmaddpackage("gh:nlohmann/json#v3.12.0")
  cpmaddpackage("gh:fmtlib/fmt#12.1.0")
  cpmaddpackage("gh:gabime/spdlog#v1.17.0")
  cpmaddpackage("gh:jarro2783/cxxopts#v3.3.1")
elseif(USE_CONAN OR USE_VCPKG)
  if(USE_CONAN)
    message(STATUS "Using Conan")
    include(${CMAKE_BINARY_DIR}/conan_toolchain.cmake)
  elseif(USE_VCPKG)
    message(STATUS "Using VCPKG")
    include(${CMAKE_SOURCE_DIR}/external/vcpkg/scripts/buildsystems/vcpkg.cmake)
  endif()

  find_package(nlohmann_json REQUIRED)
  find_package(fmt REQUIRED)
  find_package(spdlog REQUIRED)
  find_package(cxxopts REQUIRED)
else()
  message(STATUS "Using FetchContent")
  include(FetchContent)
  FetchContent_Declare(
    nlohmann_json
    GIT_REPOSITORY https://github.com/nlohmann/json.git
    GIT_TAG v3.12.0
    GIT_SHALLOW TRUE)
  FetchContent_MakeAvailable(nlohmann_json)

  FetchContent_Declare(
    FMT
    GIT_REPOSITORY https://github.com/fmtlib/fmt.git
    GIT_TAG 12.1.0
    GIT_SHALLOW TRUE)
  FetchContent_MakeAvailable(FMT)

  FetchContent_Declare(
    spdlog
    GIT_REPOSITORY https://github.com/gabime/spdlog.git
    GIT_TAG v1.17.0
    GIT_SHALLOW TRUE)
  FetchContent_MakeAvailable(spdlog)

  FetchContent_Declare(
    cxxopts
    GIT_REPOSITORY https://github.com/jarro2783/cxxopts.git
    GIT_TAG v3.3.1
    GIT_SHALLOW TRUE)
  FetchContent_MakeAvailable(cxxopts)
endif()

if(ENABLE_TESTING)
  include(FetchContent)
  FetchContent_Declare(
    Catch2
    GIT_REPOSITORY https://github.com/catchorg/Catch2.git
    GIT_TAG v3.12.0
    GIT_SHALLOW TRUE)
  FetchContent_MakeAvailable(Catch2)
  list(APPEND CMAKE_MODULE_PATH ${catch2_SOURCE_DIR}/extras)
endif()

add_subdirectory(configured)
add_subdirectory(src)
if(COMPILE_EXECUTABLE)
  add_subdirectory(app)
endif()

if(ENABLE_TESTING)
  #include(CTest)
  enable_testing()
  add_subdirectory(tests)
endif()

if(${ENABLE_COVERAGE} AND ${ENABLE_TESTING})
  add_gcovr_coverage_target(HTML XML DEPENDS UnitTestFoo UnitTestBar)
endif()
