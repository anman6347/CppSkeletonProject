#include <foo/foo.h>

#include <catch2/catch_test_macros.hpp>
#include <cstdint>

TEST_CASE("Factorials are computed", "[factorial]")
{
  REQUIRE(factorial(0) == 1);
  REQUIRE(factorial(1) == 1);
  REQUIRE(factorial(2) == 2);
  REQUIRE(factorial(3) == 6);
  REQUIRE(factorial(10) == 3'628'800);
}

TEST_CASE("Bad factorials are computed", "[bad_factorial]")
{
  REQUIRE(bad_factorial(0) == 1);
  REQUIRE(bad_factorial(1) == 1);
  REQUIRE(bad_factorial(2) == 2);
  REQUIRE(bad_factorial(3) == 6);
  REQUIRE(bad_factorial(10) == 3'628'800);
}
