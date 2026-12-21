namespace id_nano;
import std;
import os;
let url_alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-";
inline fn nano_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "invalid alphabet"; } if rc == 2 { return "invalid length"; } return "insufficient entropy"; }
inline fn validate(alphabet: const u8[:], size: i64) -> i64 {
    if size < 1 || size > 65536 { return 2; }
    if alphabet.len < 2 || alphabet.len > 94 { return 1; }
    var seen: bool[128] = [false; 128]; for c in alphabet { if c < 33 || c > 126 || seen[(c as i64) & 127] { return 1; } seen[(c as i64) & 127] = true; } return 0;
}
// Consume only complete groups of equally likely byte residues.
inline fn sample(alphabet: const u8[:], size: i64, bytes: const u8[:], out: u8[>..]&) -> i64 {
    let rc = validate(alphabet, size); if rc != 0 { return rc; }
    let ceiling = 256 - 256 % alphabet.len; var tmp = str("");
    for byte in bytes { if byte >= ceiling { continue; }
        tmp.push(alphabet[byte % alphabet.len]); if tmp.len == size { out.append(tmp); return 0; } }
    return 3;
}
inline fn random_id(alphabet: const u8[:], size: i64, out: u8[>..]&) -> i64 {
    let rc = validate(alphabet, size); if rc != 0 { return rc; }
    var bytes = str(""); bytes.resize(4 * size + 128, 0);
    if !random_bytes(bytes) { return 3; }
    return sample(alphabet, size, bytes, out);
}
