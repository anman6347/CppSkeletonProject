function(target_set_warnings)
  cmake_parse_arguments(TARGET_SET_WARNINGS "" "TARGET;ENABLE;AS_ERRORS" ""
                        ${ARGN})

  if(NOT ${TARGET_SET_WARNINGS_ENABLE})
    message(STATUS "Warnings disabled for: ${TARGET_SET_WARNINGS_TARGET}")
    return()
  endif()
  message(STATUS "Warnings active for: ${TARGET_SET_WARNINGS_TARGET}")
  message(STATUS "Warnings as Errors: ${TARGET_SET_WARNINGS_AS_ERRORS}")
  set(MSVC_WARNINGS /W4 /permissive-)

  set(GCC_WARNINGS -Wall -Wextra -Wpedantic)

  set(CLANG_WARNIGS ${GCC_WARNINGS})

  if(${ENABLED_AS_ERRORS})
    list(APPEND MSVC_WARNINGS ${MSVC_WARNINGS} -Wx)
    list(APPEND GCC_WARNINGS ${GCC_WARNINGS} -Werror)
    list(APPEND CLANG_WARNINGS ${CLANG_WARNIGS} -Werror)
  endif()

  if(CMAKE_CXX_COMPILER_ID MATCHES "MSVC")
    set(WARNINGS ${MSVC_WARNINGS})
  elseif(CMAKE_CXX_COMPILER_ID MATCHES "GNU")
    set(WARNINGS ${GCC_WARNINGS})
  elseif(CMAKE_CXX_COMPILER_ID MATCHES "CLANG")
    set(WARNINGS ${CLANG_WARNIGS})
  endif()

  target_compile_options(${TARGET_SET_WARNINGS_TARGET} PRIVATE ${WARNINGS})
  message(STATUS ${WARNINGS})
endfunction()
