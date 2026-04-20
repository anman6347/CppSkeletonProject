set(LIBRARY_NAME "LibBar")

add_library("${LIBRARY_NAME}" STATIC)
target_link_libraries(
  ${LIBRARY_NAME} PUBLIC nlohmann_json::nlohmann_json fmt::fmt spdlog::spdlog
                         cxxopts::cxxopts)

target_include_directories(
  ${LIBRARY_NAME} PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/include")

target_compile_options(${LIBRARY_NAME} PRIVATE $<$<CONFIG:Debug>:-O0 -g>
                                               $<$<CONFIG:Release>:-O3>)

if(${ENABLE_WARNINGS})
  target_set_warnings(TARGET ${LIBRARY_NAME} ENABLE ${ENABLE_WARNINGS}
                      AS_ERRORS ${ENABLE_WARNINGS_AS_ERROR})
endif()

if(${ENABLE_LTO})
  target_enable_lto(TARGET ${LIBRARY_NAME} ENABLE ${ENABLE_LTO})
endif()

if(${ENABLE_CLANG_TIDY})
  add_clang_tidy_to_target(${LIBRARY_NAME})
endif()

add_subdirectory(src)
