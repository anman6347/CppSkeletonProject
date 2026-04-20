# C++ Skeleton

This repository provides a minimal and extensible C++ project skeleton.  
It is designed for quick setup of modern C++ projects using CMake.

## 🌱 Requirements

- C++23 or later\
The default C++ standard is currently set to **C++23**, but you can change it freely in the CMake scripts to match your project's requirements.
- [CMake](https://cmake.org/) ≥ 3.30
- A C++ compiler (e.g. GCC, Clang)


## 🚀 Build Instructions

Please refer to the [Build Guide](docs/build.md) for detailed build instructions.

## ✅ Testing

For testing and code coverage, please refer to the [Test Guide](docs/test.md).

## 📚 Documentation

This project uses **Doxygen** to generate API documentation from the source code.

Generated documentation is written to the build directory under `docs/`, for example `build/docs` when using a regular CMake build directory, or `build/<preset-name>/docs` when using CMake presets.

## 🔧 Customization

- Place your source files in the `src/` directory
- Add tests to the `tests/` directory and register them with CMake

## 🛠 Code Quality Tools

This repository comes with **clang-format** and **clang-tidy** integrated:

- **clang-format**: automatically formats your C++ code to follow a consistent style.
- **clang-tidy**: performs static analysis to catch common errors and enforce coding guidelines.

> [!NOTE]
> If you choose a newer C++ standard for the project, an older version of **clang-tidy** may fail to parse the code correctly and can report errors unrelated to your actual source code.

To make use of these tools conveniently in **Visual Studio Code**, install the following VSCode extensions:

- [Clang-Format](https://marketplace.visualstudio.com/items?itemName=xaver.clang-format)
- [Clang-Tidy](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools)

## ➕ Dependencies

This template is set up to work smoothly with a few commonly used C++ libraries that are already declared in the project configuration:

- [nlohmann_json](https://github.com/nlohmann/json) 3.12.0 for JSON handling
- [fmt](https://github.com/fmtlib/fmt) 12.1.0 for modern string formatting
- [spdlog](https://github.com/gabime/spdlog) 1.17.0 for structured and convenient logging
- [cxxopts](https://github.com/jarro2783/cxxopts) 3.3.1 for simple command-line option parsing

These dependencies can serve as a practical starting point for application development, and you can adjust them to suit your project needs.

For testing, this project uses [Catch2](https://github.com/catchorg/Catch2) **v3.12.0** when `ENABLE_TESTING` is enabled in CMake.

## 📄 License

This project is licensed under the MIT License. See the [LICENSE](./LICENSE) file for details.

## 📝 Notes

- This template is intentionally minimal.
- You are encouraged to extend it with testing frameworks, CI/CD pipelines, code formatters, etc.

---

Made with ❤️ for C++ developers.

