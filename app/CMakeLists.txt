set(EXE_SOURCES "main.cc")

add_executable(${EXECUTABLE_NAME} ${EXE_SOURCES})
target_link_libraries(${EXECUTABLE_NAME} PUBLIC "LibFoo" "LibBar")
target_include_directories(${EXECUTABLE_NAME} PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}" "${CMAKE_SOURCE_DIR}/src" "${CMAKE_BINARY_DIR}/configured_files/include")

target_compile_options(${EXECUTABLE_NAME} PRIVATE $<$<CONFIG:Debug>:-O0 -g>
                                                  $<$<CONFIG:Release>:-O3>)

if(${ENABLE_WARNINGS})
  target_set_warnings(TARGET ${EXECUTABLE_NAME} ENABLE ${ENABLE_WARNINGS}
                      AS_ERRORS ${ENABLE_WARNINGS_AS_ERROR})

  # test compiler warnings
  target_compile_definitions(${EXECUTABLE_NAME}
                             PUBLIC COMPILER_WARNING_TEST_ACTIVE)
endif()

if(${ENABLE_SANITIZE_ADDR} OR ${ENABLE_SANITIZE_UNDEF})
  # test sanitizers
  target_compile_definitions(${EXECUTABLE_NAME} PUBLIC SANITIZER_TEST_ACTIVE)
endif()

if(${ENABLE_LTO})
  target_enable_lto(TARGET ${EXECUTABLE_NAME} ENABLE ${ENABLE_LTO})
endif()
