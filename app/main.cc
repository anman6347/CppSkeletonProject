#include <iostream>

#ifdef SANITIZER_TEST_ACTIVE
#include <climits>
#endif

#include <config.h>
#include <foo/foo.h>

#include <nlohmann/json.hpp>

int main() {
  std::cout << project_name << std::endl;

#ifdef COMPILER_WARNING_TEST_ACTIVE
  int i;
#endif

#ifdef SANITIZER_TEST_ACTIVE
  int x[2];
  x[2] = 1337;

  int und = INT_MAX;
  und += 1;
  std::cout << und << std::endl;
#endif

  print_hello_world();
  return 0;
}
