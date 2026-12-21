namespace id_nano;
import std;
import os;

let url_alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-";
let hex_alphabet = "0123456789abcdef";

inline fn nano_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid alphabet"; }
    if rc == 2 { return "invalid length"; }
    return "insufficient entropy";
}

inline fn validate(alphabet: const u8[:], size: i64) -> i64 {
    if size < 1 || size > 65536 { return 2; }
    if alphabet.len < 2 || alphabet.len > 94 { return 1; }
    var lo: u64 = 0;
    var hi: u64 = 0;
    for c in alphabet {
        if c < 33 || c > 126 { return 1; }
        let idx = (c - 33) as u64;
        if idx < 64 {
            let bit: u64 = 1 << idx;
            if (lo & bit) != 0 { return 1; }
            lo = lo | bit;
        } else {
            let bit: u64 = 1 << (idx - 64);
            if (hi & bit) != 0 { return 1; }
            hi = hi | bit;
        }
    }
    return 0;
}

inline fn bitmask(alphabet_len: i64) -> i64 {
    if alphabet_len <= 1 { return 0; }
    var m: i64 = 1;
    while m < alphabet_len - 1 { m = (m << 1) | 1; }
    return m;
}

inline fn is_valid_id(id: const u8[:], alphabet: const u8[:], size: i64) -> bool {
    if id.len != size || validate(alphabet, size) != 0 { return false; }
    var allowed: bool[128] = [false; 128];
    for c in alphabet { allowed[(c as i64) & 127] = true; }
    for c in id {
        if c >= 128 || !allowed[(c as i64) & 127] { return false; }
    }
    return true;
}

// Consume only complete groups of equally likely byte residues.
inline fn sample(alphabet: const u8[:], size: i64, bytes: const u8[:], out: u8[>..]&) -> i64 {
    let rc = validate(alphabet, size);
    if rc != 0 { return rc; }
    let alen = alphabet.len;
    let ceiling = 256 - (256 % alen);
    if size <= 64 {
        var buf: u8[64] = [0; 64];
        var n = 0;
        for byte in bytes {
            let bv = byte as i64;
            if bv >= ceiling { continue; }
            buf[n] = alphabet[bv % alen];
            n += 1;
            if n == size {
                out.append(buf[..size]);
                return 0;
            }
        }
        return 3;
    }
    var tmp = str("");
    for byte in bytes {
        let bv = byte as i64;
        if bv >= ceiling { continue; }
        tmp.push(alphabet[bv % alen]);
        if tmp.len == size {
            out.append(tmp);
            return 0;
        }
    }
    return 3;
}

inline fn sample_default(bytes: const u8[:], out: u8[>..]&) -> i64 {
    if bytes.len < 21 { return 3; }
    var buf: u8[21] = [0; 21];
    for i in 21 {
        buf[i] = url_alphabet[(bytes[i] as i64) & 63];
    }
    out.append(buf[..]);
    return 0;
}

inline fn random_id(alphabet: const u8[:], size: i64, out: u8[>..]&) -> i64 {
    let rc = validate(alphabet, size);
    if rc != 0 { return rc; }
    var bytes = str("");
    bytes.resize(4 * size + 128, 0);
    if !random_bytes(bytes) { return 3; }
    return sample(alphabet, size, bytes, out);
}

inline fn default_id(out: u8[>..]&) -> i64 {
    var bytes: u8[21] = [0; 21];
    if !random_bytes(bytes[..]) { return 3; }
    return sample_default(bytes[..], out);
}
