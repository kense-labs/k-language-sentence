import std;
import language_sentence from "..";

fn main() {
    let r = language_sentence::split_sentences("Hello! 你好。World", 16);
    assert(r.ok && r.count == 3 && r.first_end == 6);

    let bad = language_sentence::split_sentences("Hi.", 0);
    assert(!bad.ok && bad.rc == 1);
    assert(language_sentence::sentence_diagnostic(bad.rc) == "max_sentences must be in 1..64");
    print("E2E OK");
}
