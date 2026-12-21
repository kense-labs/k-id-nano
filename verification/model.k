import std;
import id_nano from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let alphabets = ["AB", "ABC", "ABCDE", "0123456789"]; let counts = [256, 255, 255, 250]; var k = 0;
    for j in 4 { for i in 256 {
        var bytes: u8[1] = [i as u8]; var out = str("!");
        let rc = id_nano::sample(alphabets[j], 1, bytes[..], out); let want = i < counts[j]; var ok = out[..] == "!" && rc == 3;
        if want { let index = i - (i / alphabets[j].len) * alphabets[j].len; ok = out.len == 2 && out[1] == alphabets[j][index] && out[0] == 33; }
        law(k, want, rc == 0, ok); k += 1;
    } }
    var sd = str("");
    var fixed: u8[21] = [0; 21];
    for i in 21 { fixed[i] = i as u8; }
    let ok_sd = id_nano::sample_default(fixed[..], sd) == 0;
    law(1024, true, ok_sd, sd.len == 21 && id_nano::is_valid_id(sd, id_nano::url_alphabet, 21) && id_nano::bitmask(64) == 63);
}
