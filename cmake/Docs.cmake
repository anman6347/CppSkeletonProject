find_package(Doxygen)

if(DOXYGEN_FOUND)
  set(DOXYGEN_PROJECT_NAME ${CMAKE_PROJECT_NAME})
  set(DOXYGEN_PROJECT_NUMBER ${PROJECT_VERSION})
  set(DOXYGEN_PROJECT_BRIEF "C++ Project Template")
  set(DOXYGEN_INPUT_DIR "${CMAKE_CURRENT_SOURCE_DIR}/src"
                        "${CMAKE_CURRENT_SOURCE_DIR}/app")
  set(DOXYGEN_RECURSIVE YES)
  set(DOXYGEN_FILE_PATTERNS "*.cc" "*.cpp" "*.h" "*.hpp")
  set(DOXYGEN_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/docs")
  # set(DOXYGEN_USE_MDFILE_AS_MAINPAGE "${CMAKE_CURRENT_SOURCE_DIR}/README.md")
  set(DOXYGEN_GENERATE_HTML YES)
  set(DOXYGEN_GENERATE_LATEX NO)
  set(DOXYGEN_EXTRACT_ALL YES)

  doxygen_add_docs(docs ${DOXYGEN_INPUT_DIR} ALL)

  # install( DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/doxygen/html/" DESTINATION
  # docs/html COMPONENT docs )
else()
  message(WARNING "Doxygen not found. Documentation will not be generated.")
endif()
