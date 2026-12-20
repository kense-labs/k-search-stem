import std;
import search_stem from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    for i in 0..10 {
        var w: const u8[:] = "";
        var exp = true;
        var wt: i64 = 0;
        if i == 0 { w = ""; exp = false; }
        else if i == 1 { w = "playing"; wt = 3; }
        else if i == 2 { w = "thing"; wt = 0; }
        else if i == 3 { w = "walked"; wt = 2; }
        else if i == 4 { w = "beds"; wt = 1; }
        else if i == 5 { w = "boxes"; wt = 2; }
        else if i == 6 { w = "cats"; wt = 1; }
        else if i == 7 { w = "is"; wt = 0; }
        else if i == 8 { w = "bed"; wt = 0; }
        else { w = "coding"; wt = 3; }
        var out: u8[>..] = [];
        let r = search_stem::stem_word(w, out);
        let post = if exp { r.rc == 0 && r.trimmed == wt && r.stem_len == (w.len - wt) && out.len == r.stem_len } else { r.rc > 0 && out.len == 0 };
        law(i, exp, r.ok, post);
    }
}
