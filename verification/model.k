import std;
import verify_cbmc from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var text = str(""); for j in i % 4 { format(text, "[h.", j, "] cover: path: FAILURE\n"); }
        text.append(if (i & 16) == 0 { "[h.rule] ok: SUCCESS\n" } else { "[h.rule] ok: FAILURE\n" }); text.append("VERIFICATION FAILED\n");
        let n = i / 4 % 4; let ok = verify_cbmc::verdict(if i < 32 { 10 } else { 124 }, text, n);
        law(i, i < 16 && n > 0 && i % 4 == n, ok, !verify_cbmc::verdict(124, text, n)); }
}
