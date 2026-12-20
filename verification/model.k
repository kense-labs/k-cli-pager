import std;
import cli_pager from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lines_arr: i64[4] = [0, 2, 5, 6];
    for li in 0..4 {
        for ph in 0..3 {
            for pg in 0..4 {
                let tl = lines_arr[li];
                let pages = if ph > 0 { if tl == 0 { 1 } else { (tl + ph - 1) / ph } } else { 0 };
                let exp = ph > 0 && pg < pages;
                let r = cli_pager::page_text(tl, ph, pg);
                let post = if exp {
                    r.rc == 0 && r.total_pages == pages && r.start_line == pg * ph && r.end_line <= tl && r.end_line >= r.start_line && r.has_more == (pg + 1 < pages)
                } else {
                    r.rc > 0 && r.end_line == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
