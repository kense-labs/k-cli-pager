import std;
import cli_pager from "..";

fn main() {
    let p0 = cli_pager::page_text(5, 2, 0);
    assert(p0.ok && p0.total_pages == 3 && p0.start_line == 0 && p0.end_line == 2 && p0.has_more);
    let p2 = cli_pager::page_text(5, 2, 2);
    assert(p2.ok && p2.start_line == 4 && p2.end_line == 5 && !p2.has_more);

    let bad = cli_pager::page_text(5, 2, 3);
    assert(!bad.ok && bad.rc == 2);
    assert(cli_pager::pager_diagnostic(bad.rc) == "page_out_of_range");
    assert(cli_pager::pager_diagnostic(99) == "unknown_error");
    let inv = cli_pager::page_text(5, 0, 0);
    assert(!inv.ok && inv.rc == 1);
    print("E2E OK");
}
