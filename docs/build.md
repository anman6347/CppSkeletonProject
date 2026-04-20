# Building the Project

This project is built with CMake. You can configure it directly with CMake options, and if you prefer a simpler workflow, ready-to-use CMake presets are also provided.

## Prerequisites

The following tools are required to build the project:

- CMake (version 3.30 or higher is recommended)
- A C++ compiler (e.g., GCC, Clang, MSVC)
- A build system like Make or Ninja

## Build-related CMake options

The top-level `CMakeLists.txt` defines the following build-related options:

- `COMPILE_EXECUTABLE`: build the sample application in `app/`
- `ENABLE_TESTING`: enable unit tests
- `ENABLE_COVERAGE`: enable code coverage support
- `ENABLE_LTO`: enable link-time optimization
- `ENABLE_SANITIZE_ADDR`: enable AddressSanitizer
- `ENABLE_SANITIZE_UNDEF`: enable UndefinedBehaviorSanitizer
- `ENABLE_WARNINGS`: enable compiler warnings
- `ENABLE_WARNINGS_AS_ERROR`: treat warnings as errors
- `ENABLE_CLANG_TIDY`: enable `clang-tidy`
- `ENABLE_CLANG_FORMAT`: enable `clang-format`
- `ENABLE_CMAKE_FORMAT`: enable `cmake-format`
- `USE_CPM`: resolve dependencies with CPM
- `USE_CONAN`: resolve dependencies with Conan
- `USE_VCPKG`: resolve dependencies with vcpkg

## Build Steps

### 1. Configure the project directly with CMake options

Open a terminal in the root directory of the project and configure the build with the options you need:

```bash
cmake -S . -B build \
  -DCOMPILE_EXECUTABLE=ON \
  -DENABLE_TESTING=ON \
  -DENABLE_COVERAGE=ON
```

You can replace or add options depending on your desired build configuration.

### 2. Build the configured project

After configuration, build it with:

```bash
cmake --build build
```

## Alternative: Use CMake Presets

If you prefer not to pass options manually, this repository also provides presets for common configurations.

For a debug build:

```bash
cmake --preset debug
cmake --build --preset debug
```

For a release build:

```bash
cmake --preset release
cmake --build --preset release
```

The configured build files will be generated under the preset-specific build directory.

With the current preset configuration, the output directories are `build/debug` and `build/release`.

## Extra: Sample Application

If `COMPILE_EXECUTABLE=ON` is enabled, the sample application in `app/` is also built.

The executable target name is `Executable`, and after building you can run it directly from the build directory:

- regular build: `./build/app/Executable`
- debug preset: `./build/debug/app/Executable`
- release preset: `./build/release/app/Executable`
