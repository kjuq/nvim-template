#include <iostream>
#include <ranges>
using namespace std;

auto rep(int end) { return (std::views::iota(0, end)); }
auto seq(int begin, int end) { return (std::views::iota(begin, end + 1)); }

signed main() {}
