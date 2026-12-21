namespace cli_pager_core;

import std;

inline fn ceil_div(a: i64, b: i64) -> i64 {
    if a == 0 { return 1; }
    return (a + b - 1) / b;
}
