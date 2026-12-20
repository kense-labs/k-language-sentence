import std;
import language_sentence from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mxs = [0, 1, 8, 64, 65];
    for mi in 0..5 {
        let mx = mxs[mi];
        for ti in 0..3 {
            let txt = if ti == 0 { "" } else if ti == 1 { "A. B!" } else { "甲。乙。" };
            let res = language_sentence::split_sentences(txt, mx);
            let expected = mx >= 1 && mx <= 64;
            let exp_cnt: i64 = if ti == 0 { 0 } else if mx == 1 { 1 } else { 2 };
            let post = if expected {
                res.rc == 0 && res.count == exp_cnt
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
