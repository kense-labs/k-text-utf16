namespace text_utf16;
import std;
inline fn utf16_diagnostic(offset: i64) -> const u8[:] { return if offset < 0 { "ok" } else { "invalid UTF-16" }; }
inline fn unit(data: const u8[:], at: i64, big: bool) -> i64 {
    if at < 0 || at + 1 >= data.len { return -1; }
    let a = data[at] as i64; let b = data[at + 1] as i64;
    return if big { (a << 8) | b } else { (b << 8) | a };
}
inline fn decode_utf16(data: const u8[:], big_endian: bool, detect_bom: bool, out: u8[>..]&, offsets: i64[>..]&) -> i64 {
    var pos = 0; var big = big_endian;
    if detect_bom {
        let first = unit(data, 0, true);
        if first == 0xfeff || first == 0xfffe { big = first == 0xfeff; pos = 2; }
    }
    var text = str(""); var map: i64[>..] = [];
    while pos < data.len {
        let start = pos; let u = unit(data, pos, big); if u < 0 { return start; } pos += 2;
        var cp = u;
        if u >= 0xd800 && u <= 0xdbff {
            let low = unit(data, pos, big);
            if low < 0xdc00 || low > 0xdfff { return start; }
            cp = 65536 + ((u - 0xd800) << 10) + low - 0xdc00; pos += 2;
        } else if u >= 0xdc00 && u <= 0xdfff { return start; }
        push_utf8(text, cp); map.push(start);
    }
    out.append(text); offsets.append(map); return -1;
}
