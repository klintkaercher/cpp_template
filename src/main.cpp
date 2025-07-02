#include "lib.h"
#include <print>

using namespace MyProject;

auto main() -> i32 {
    std::println("hello world {}", add(42, 10));
    return 0;
}
