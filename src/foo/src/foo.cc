#include <fmt/format.h>
#include <foo/foo.h>
#include <spdlog/spdlog.h>

#include <cstdint>
#include <cxxopts.hpp>
#include <iostream>
#include <nlohmann/json.hpp>

/**
 * @brief Prints out hello world and tests the JSON Lib.
 */
void print_hello_world() {
  std::cout << "JSON Lib Version:" << NLOHMANN_JSON_VERSION_MAJOR << "."
            << NLOHMANN_JSON_VERSION_MINOR << "." << NLOHMANN_JSON_VERSION_PATCH
            << std::endl;

  std::cout << "FMT Lib Version:" << FMT_VERSION << std::endl;

  std::cout << "CXXOPTS Lib Version:" << CXXOPTS__VERSION_MAJOR << "."
            << CXXOPTS__VERSION_MINOR << "." << CXXOPTS__VERSION_PATCH
            << std::endl;

  std::cout << "SPDLOG Lib Version:" << SPDLOG_VER_MAJOR << "."
            << SPDLOG_VER_MINOR << "." << SPDLOG_VER_PATCH << std::endl;

  std::cout << "Hello World!" << std::endl;
  return;
}

/**
 * @brief sample factorial function
 */
std::uint32_t factorial(std::uint32_t number) {
  return number <= 1 ? 1 : factorial(number - 1) * number;
}

/**
 * @brief sample bad factorial function
 */
std::uint32_t bad_factorial(std::uint32_t number) {
  return number <= 1 ? number : bad_factorial(number - 1) * number;
}
