namespace search_stem_core;

import std;

fn ends_with_ing(w: const u8[:]) -> bool {
    let n = w.len;
    return n >= 3 && w[n - 3] == 105 && w[n - 2] == 110 && w[n - 1] == 103;
}

fn ends_with_ed(w: const u8[:]) -> bool {
    let n = w.len;
    return n >= 2 && w[n - 2] == 101 && w[n - 1] == 100;
}

fn ends_with_es(w: const u8[:]) -> bool {
    let n = w.len;
    return n >= 2 && w[n - 2] == 101 && w[n - 1] == 115;
}
