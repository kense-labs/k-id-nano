import std;
import id_nano from "..";
fn main() {
    var out = str(""); assert(id_nano::sample("abc", 3, "\xff\x00\xfe\x01", out) == 0 && out[..] == "acb");
    assert(id_nano::nano_diagnostic(id_nano::sample("abc", 3, "\xff\x00\x01", out)) == "insufficient entropy" && out[..] == "acb");
    assert(id_nano::random_id("aba", 5, out) == 1 && id_nano::random_id("éa", 3, out) == 1 && id_nano::random_id("AB", 0, out) == 2 && out[..] == "acb");
    var s = str(""); assert(id_nano::random_id(id_nano::url_alphabet, 21, s) == 0 && s.len == 21);
    assert(id_nano::is_valid_id(s, id_nano::url_alphabet, 21));
    assert(!id_nano::is_valid_id("bad!", id_nano::url_alphabet, 4));
    assert(id_nano::bitmask(64) == 63 && id_nano::bitmask(10) == 15 && id_nano::bitmask(1) == 0);
    for c in s { assert(contains(id_nano::url_alphabet, c)); }
    var d = str(""); assert(id_nano::default_id(d) == 0 && d.len == 21 && id_nano::is_valid_id(d, id_nano::url_alphabet, 21));
    var sd = str("");
    var fixed: u8[21] = [0; 21];
    assert(id_nano::sample_default(fixed[..], sd) == 0 && sd[..] == "AAAAAAAAAAAAAAAAAAAAA");
    assert(id_nano::sample_default(fixed[..20], sd) == 3);
    var b = str(""); assert(id_nano::sample("abc", 3, "\xff\x00\xfe\x01", b) == 0 && b[..] == out[..]);
    assert(id_nano::sample("aba", 3, "\x00\x01\x02", out) == 1);
    print("E2E OK");
}
