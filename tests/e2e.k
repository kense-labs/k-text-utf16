import std;
import text_utf16 from "..";
fn main() {
    var text = str(""); var origins: i64[>..] = [];
    let le = "\xff\xfeK\0\x2d\x4e\x01\x03\x3d\xd8\x42\xde";
    let be = "\xfe\xff\0K\x4e\x2d\x03\x01\xd8\x3d\xde\x42";
    assert(text_utf16::decode_utf16(le, true, true, text, origins) == -1 && text[..] == "K中́🙂");
    let expected = [2, 4, 6, 8]; for i in 4 { assert(origins[i] == expected[i]); }
    var copy = str(""); var ids: i64[>..] = []; assert(text_utf16::decode_utf16(be, false, true, copy, ids) == -1 && copy[..] == text[..]);
    assert(text_utf16::decode_utf16(be[0..11], false, true, copy, ids) == 8 && ids.len == 4);
    assert(text_utf16::decode_utf16("K\0\0\xdc", false, false, text, origins) == 2 && text[..] == copy[..]);
    assert(text_utf16::utf16_diagnostic(text_utf16::decode_utf16("\0\xd8A\0", false, false, text, origins)) == "invalid UTF-16");
    assert(text_utf16::decode_utf16("", true, false, copy, ids) == -1 && ids.len == 4);
    print("E2E OK");
}
