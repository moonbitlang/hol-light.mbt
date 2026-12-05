///|
#borrow(path)
extern "C" fn hol_theory_read_file(path : Bytes) -> Bytes = "hol_theory_read_file"

///|
fn cstr_bytes(s : String) -> Bytes {
  let out : Array[Byte] = Array(capacity=s.length() + 1)
  for c in s {
    let cp = c.to_int()
    if cp < 0x80 {
      out.push(cp.to_byte())
    } else if cp < 0x800 {
      out.push((0xC0 | (cp >> 6)).to_byte())
      out.push((0x80 | (cp & 0x3F)).to_byte())
    } else if cp < 0x10000 {
      out.push((0xE0 | (cp >> 12)).to_byte())
      out.push((0x80 | ((cp >> 6) & 0x3F)).to_byte())
      out.push((0x80 | (cp & 0x3F)).to_byte())
    } else {
      out.push((0xF0 | (cp >> 18)).to_byte())
      out.push((0x80 | ((cp >> 12) & 0x3F)).to_byte())
      out.push((0x80 | ((cp >> 6) & 0x3F)).to_byte())
      out.push((0x80 | (cp & 0x3F)).to_byte())
    }
  }
  out.push(b'\x00')
  Bytes::from_array(out)
}

///|
fn read_disk_artifact(path : String) -> Bytes? {
  let bytes = hol_theory_read_file(cstr_bytes(path))
  if bytes.length() == 0 {
    None
  } else {
    Some(bytes)
  }
}
