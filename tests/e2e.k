import std;
import search_stem from "..";

fn main() {
    var s1: u8[>..] = [];
    let r1 = search_stem::stem_word("playing", s1);
    assert(r1.ok && r1.trimmed == 3 && s1[..] == "play");

    var s2: u8[>..] = [];
    let r2 = search_stem::stem_word("sing", s2);
    assert(r2.ok && r2.trimmed == 0 && s2[..] == "sing");

    var s3: u8[>..] = [];
    let bad = search_stem::stem_word("", s3);
    assert(!bad.ok && bad.rc == 1);
    assert(search_stem::stem_diagnostic(bad.rc) == "empty word cannot be stemmed");
    // edge coverage
    var s_ed: u8[>..] = [];
    let r_ed = search_stem::stem_word("played", s_ed);
    assert(r_ed.ok && r_ed.trimmed == 2 && s_ed[..] == "play");
    var s_es: u8[>..] = [];
    let r_es = search_stem::stem_word("boxes", s_es);
    assert(r_es.ok && r_es.trimmed == 2 && s_es[..] == "box");
    print("E2E OK");
}
