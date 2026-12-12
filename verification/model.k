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
}
