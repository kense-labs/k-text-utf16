import std;
import text_utf16 from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let units = ["\0A", "\x4e\x2d", "\xd8\0", "\xdb\xff", "\xdc\0", "\xdf\xff"];
    let plain = ["A", "中"]; let pairs = ["𐀀", "𐏿", "\xf4\x8f\xb0\x80", "\xf4\x8f\xbf\xbf"];
    var k = 0;
    for i in 6 { for j in 6 { for len in 5 {
        let data = str(units[i], units[j]); var map: i64[>..] = []; var out = str("!");
        let rc = text_utf16::decode_utf16(data[0..len], true, false, out, map);
        let pair = (i == 2 || i == 3) && j >= 4;
        let valid = len == 0 || (len == 2 && i < 2) || (len == 4 && ((i < 2 && j < 2) || pair));
        var expected = str("!"); var count = 0;
        if valid && len > 0 {
            if pair { expected.append(pairs[2 * (i - 2) + j - 4]); count = 1; }
            else { expected.append(plain[i]); count = 1; if len == 4 { expected.append(plain[j]); count = 2; } }
        }
        let offset = if valid { -1 } else { if len >= 3 && i < 2 { 2 } else { 0 } };
        law(k, valid, rc == -1, rc == offset && out[..] == expected[..] && map.len == count && (count == 0 || map[0] == 0) && (count < 2 || map[1] == 2)); k += 1;
    } } }
}
