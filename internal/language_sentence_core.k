namespace language_sentence_core;

import std;

inline fn is_cn_period(s: const u8[:], i: i64) -> bool {
    return i + 2 < s.len && s[i] == 227 && s[i + 1] == 128 && s[i + 2] == 130;
}

inline fn is_ascii_end(b: u8) -> bool {
    return b == 46 || b == 33 || b == 63;
}
