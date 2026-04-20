include(Catch)

set(UNIT_TEST_FOO "UnitTestFoo")
add_executable(${UNIT_TEST_FOO} "test_foo.cc")
target_include_directories(${UNIT_TEST_FOO} PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(${UNIT_TEST_FOO} PRIVATE "LibFoo"
                                          Catch2::Catch2WithMain)

set(UNIT_TEST_BAR "UnitTestBar")
add_executable(${UNIT_TEST_BAR} "test_bar.cc")
target_include_directories(${UNIT_TEST_FOO} PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(${UNIT_TEST_BAR} PRIVATE "LibBar"
                                          Catch2::Catch2WithMain)


catch_discover_tests(${UNIT_TEST_FOO} TEST_PREFIX "${UNIT_TEST_FOO}::")
catch_discover_tests(${UNIT_TEST_BAR} TEST_PREFIX "${UNIT_TEST_BAR}::")
