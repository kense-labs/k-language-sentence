namespace language_sentence;

import std;
import .internal.language_sentence_core;

struct SentenceSpans {
    ok:        bool = false,
    rc:        i64  = 0,
    count:     i64  = 0,
    first_end: i64  = 0,
}

inline fn sentence_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "max_sentences must be in 1..64";
}

inline fn split_sentences(text: const u8[:], max_sentences: i64) -> SentenceSpans {
    if max_sentences < 1 || max_sentences > 64 {
        return SentenceSpans { ok: false, rc: 1, .. };
    }
    var cnt:       i64 = 0;
    var first_end: i64 = 0;
    var has_content = false;
    var i: i64 = 0;
    while i < text.len && cnt < max_sentences {
        if language_sentence_core::is_cn_period(text, i) {
            i += 3;
            cnt += 1;
            if cnt == 1 { first_end = i; }
            has_content = false;
        } else if language_sentence_core::is_ascii_end(text[i]) {
            i += 1;
            cnt += 1;
            if cnt == 1 { first_end = i; }
            has_content = false;
        } else {
            if text[i] != 32 && text[i] != 10 { has_content = true; }
            i += 1;
        }
    }
    if has_content && cnt < max_sentences {
        cnt += 1;
        if cnt == 1 { first_end = text.len; }
    }
    return SentenceSpans { ok: true, rc: 0, count: cnt, first_end: first_end };
}
