namespace search_stem;

import std;
import .internal.search_stem_core;

struct StemResult {
    ok:       bool = false,
    rc:       i64  = 0,
    stem_len: i64  = 0,
    trimmed:  i64  = 0,
}

inline fn stem_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty word cannot be stemmed";
}

inline fn stem_word(word: const u8[:], out: u8[>..]&) -> StemResult {
    let n = word.len;
    if n == 0 {
        return StemResult { ok: false, rc: 1, stem_len: 0, trimmed: 0 };
    }
    var trim: i64 = 0;
    if n >= 6 && search_stem_core::ends_with_ing(word) {
        trim = 3;
    } else if n >= 5 && search_stem_core::ends_with_ed(word) {
        trim = 2;
    } else if n >= 5 && search_stem_core::ends_with_es(word) {
        trim = 2;
    } else if n >= 4 && word[n - 1] == 115 {
        trim = 1;
    }
    let slen = n - trim;
    for i in 0..slen { out.push(word[i]); }
    return StemResult { ok: true, rc: 0, stem_len: slen, trimmed: trim };
}
