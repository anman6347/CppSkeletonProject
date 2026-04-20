include(CMakeParseArguments)

function(enable_coverage)
  if(NOT ${ENABLE_COVERAGE})
    message(STATUS "Code coverage is deactivated.")
    return()
  endif()

  if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
    message(STATUS "Enabling coverage compiler and linker flags")
    add_compile_options("-O0" "-g" "--coverage")
    add_link_options("--coverage")
  else()
    message(FATAL_ERROR "Code coverage is supported only with GCC or Clang.")
  endif()
endfunction()

function(add_gcovr_coverage_target)
  if(NOT ${ENABLE_COVERAGE})
    message(STATUS "Coverage target was not added because ENABLE_COVERAGE is OFF.")
    return()
  endif()

  set(options HTML XML)
  set(multi_value_args DEPENDS)
  cmake_parse_arguments(COVERAGE
    ""
    ${one_value_args}
    ${multi_value_args}
    ${ARGN})

  set(COVERAGE_NAME coverage)
  set(COVERAGE_OUTPUT_DIR "${CMAKE_BINARY_DIR}/coverage")
  set(COVERAGE_WORKING_DIRECTORY ${CMAKE_BINARY_DIR})
  set(COVERAGE_ROOT ${CMAKE_SOURCE_DIR})

  set(any_format FALSE)
  foreach(opt IN LISTS options)
    if(COVERAGE_${opt})
      set(any_format TRUE)
      break()
    endif()
  endforeach()

  if(NOT any_format)
    set(COVERAGE_HTML TRUE)
    set(COVERAGE_XML TRUE)
  endif()


  find_program(GCOVR_EXECUTABLE gcovr)
  if(NOT GCOVR_EXECUTABLE)
    message(FATAL_ERROR "gcovr was not found. Please install gcovr first.")
  endif()

  file(MAKE_DIRECTORY "${COVERAGE_OUTPUT_DIR}")

  set(GCOVR_BASE_COMMAND
      ${GCOVR_EXECUTABLE}
      --root
      "${COVERAGE_ROOT}"
      --object-directory
      "${CMAKE_BINARY_DIR}"
      --print-summary)

  list(
    APPEND
    GCOVR_BASE_COMMAND
    "--exclude=${CMAKE_SOURCE_DIR}/build/.*"
    "--exclude=${CMAKE_SOURCE_DIR}/external/.*"
    "--exclude=${CMAKE_SOURCE_DIR}/third-party/.*"
    "--exclude=${CMAKE_SOURCE_DIR}/app/.*"
    "--exclude=${CMAKE_SOURCE_DIR}/tests/.*")

  add_custom_target(${COVERAGE_NAME})
  # add_custom_target(${COVERAGE_NAME}
    # WORKING_DIRECTORY ${COVERAGE_WORKING_DIRECTORY})

  if(COVERAGE_HTML)
    add_custom_command(
      TARGET ${COVERAGE_NAME}
      COMMAND ${GCOVR_BASE_COMMAND}
              --html-details
              --output "${COVERAGE_OUTPUT_DIR}/coverage.html"
      WORKING_DIRECTORY ${COVERAGE_WORKING_DIRECTORY})
  endif()

  if(COVERAGE_XML)
    add_custom_command(
      TARGET ${COVERAGE_NAME}
      COMMAND ${GCOVR_BASE_COMMAND}
              --xml
              --output "${COVERAGE_OUTPUT_DIR}/coverage.xml"
      WORKING_DIRECTORY ${COVERAGE_WORKING_DIRECTORY})
  endif()


  if(COVERAGE_DEPENDS)
    add_dependencies(${COVERAGE_NAME} ${COVERAGE_DEPENDS})
  endif()

  message(STATUS "Added gcovr coverage target: ${COVERAGE_NAME}")
endfunction()
