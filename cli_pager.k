namespace cli_pager;

import std;
import .internal.cli_pager_core;

struct PageView {
    ok:          bool = false,
    rc:          i64  = 0,
    total_pages: i64  = 0,
    start_line:  i64  = 0,
    end_line:    i64  = 0,
    has_more:    bool = false,
}

inline fn pager_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_pager_dimension"; }
    if rc == 2 { return "page_out_of_range"; }
    return "unknown_error";
}

inline fn page_text(total_lines: i64, page_height: i64, page_idx: i64) -> PageView {
    if total_lines < 0 || page_height <= 0 || page_idx < 0 {
        return PageView { ok: false, rc: 1, .. };
    }
    let pages = cli_pager_core::ceil_div(total_lines, page_height);
    if page_idx >= pages {
        return PageView { ok: false, rc: 2, total_pages: pages, .. };
    }
    let start = page_idx * page_height;
    let raw_end = start + page_height;
    let end = if raw_end < total_lines { raw_end } else { total_lines };
    return PageView {
        ok:          true,
        rc:          0,
        total_pages: pages,
        start_line:  start,
        end_line:    end,
        has_more:    page_idx + 1 < pages,
    };
}
