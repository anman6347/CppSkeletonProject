function(target_enable_lto)
  cmake_parse_arguments(LTO "" "TARGET;ENABLE" "" ${ARGN})

  if(NOT ${LTO_ENABLE})
    return()
  endif()

  include(CheckIPOSupported)
  check_ipo_supported(RESULT result OUTPUT output)

  if(result)
    message(STATUS "IPO/LTO is supported.")
    set_property(TARGET ${LTO_TARGET} PROPERTY INTERPROCEDURAL_OPTIMIZATION
                                               ${LTO_ENABLE})
  else()
    message(WARNING "IPO/LTO is not supported.")
  endif()

endfunction()
