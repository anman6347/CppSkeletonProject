# Testing the Project

This project uses [Catch2](https://github.com/catchorg/Catch2) **v3.12.0** for unit testing.

## Test-related CMake options

The following options are especially relevant for testing:

- `ENABLE_TESTING`: enable unit tests
- `ENABLE_COVERAGE`: enable code coverage support

## Test Steps

### 1. Configure the project with testing enabled

Open a terminal in the root directory of the project and configure the build with testing enabled:

```bash
cmake -S . -B build \
  -DENABLE_TESTING=ON
```

If you also want code coverage, enable it at the same time:

```bash
cmake -S . -B build \
  -DENABLE_TESTING=ON \
  -DENABLE_COVERAGE=ON
```

### 2. Build the configured project

```bash
cmake --build build
```

### 3. Run the tests

```bash
ctest --test-dir build --output-on-failure
```

## Alternative: Use CMake Presets

If you prefer not to pass options manually, this repository also provides presets for common configurations.

For a debug test build:

```bash
cmake --preset debug
cmake --build --preset debug
ctest --preset debug
```

For a release test build:

```bash
cmake --preset release
cmake --build --preset release
ctest --preset release
```

The configured build files will be generated under the preset-specific build directory.

With the current preset configuration, the output directories are `build/debug` and `build/release`.

## Code Coverage

When both `ENABLE_TESTING=ON` and `ENABLE_COVERAGE=ON` are set, the project enables coverage support and adds a `coverage` target.

After building and running the tests, generate the coverage report with:

```bash
cmake --build build --target coverage
```

When using presets, generate it with:

```bash
cmake --build --preset debug --target coverage
```

Coverage output is generated under `${CMAKE_BINARY_DIR}/coverage`. In practice, this means:

- regular build directory: `build/coverage/coverage.html` and `build/coverage/coverage.xml`
- debug preset: `build/debug/coverage/coverage.html` and `build/debug/coverage/coverage.xml`
- release preset: `build/release/coverage/coverage.html` and `build/release/coverage/coverage.xml`

The HTML report is written to `coverage.html`, and the XML report is written to `coverage.xml`.
