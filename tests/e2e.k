import std;
import id_nano from "..";
fn main() {
    var out = str(""); assert(id_nano::sample("abc", 3, "\xff\x00\xfe\x01", out) == 0 && out[..] == "acb");
    assert(id_nano::nano_diagnostic(id_nano::sample("abc", 3, "\xff\x00\x01", out)) == "insufficient entropy" && out[..] == "acb");
    assert(id_nano::random_id("aba", 5, out) == 1 && id_nano::random_id("éa", 3, out) == 1 && id_nano::random_id("AB", 0, out) == 2 && out[..] == "acb");
    var s = str(""); assert(id_nano::random_id(id_nano::url_alphabet, 21, s) == 0 && s.len == 21);
    for c in s { assert(contains(id_nano::url_alphabet, c)); }
    var b = str(""); assert(id_nano::sample("abc", 3, "\xff\x00\xfe\x01", b) == 0 && b[..] == out[..]);
    assert(id_nano::sample("aba", 3, "\x00\x01\x02", out) == 1);
    print("E2E OK");
}
