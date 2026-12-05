// ===========================================================================
// Helpers for Option A pre-proved theory artifacts: opt-in fast-load mode
// and compact base64 encoding for embedded binary artifacts.
// ===========================================================================

///|
/// When `true`, theories that ship a pre-proved binary artifact load their
/// kernel declarations and theorems via `@kernel.import_theory` instead of
/// re-running proof tactics from scratch. Defaults to `false` so differential
/// OCaml reference tests continue to verify every proof from scratch.
pub let fast_load : Ref[Bool] = Ref::{ val: false }

///|
const B64_ALPHABET : String = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

///|
/// Encode binary artifact bytes as compact ASCII base64 (76-char lines).
pub fn encode_base64(data : Bytes) -> String {
  let n = data.length()
  let out = StringBuilder(capacity=(n * 4 + 2) / 3 + n / 57 + 4)
  let mut i = 0
  let mut col = 0
  while i < n {
    let b0 = data[i].to_int()
    let has1 = i + 1 < n
    let has2 = i + 2 < n
    let b1 = if has1 { data[i + 1].to_int() } else { 0 }
    let b2 = if has2 { data[i + 2].to_int() } else { 0 }
    let triple = (b0 << 16) | (b1 << 8) | b2
    out.write_char(B64_ALPHABET[(triple >> 18) & 63].to_int().unsafe_to_char())
    out.write_char(B64_ALPHABET[(triple >> 12) & 63].to_int().unsafe_to_char())
    out.write_char(
      if has1 {
        B64_ALPHABET[(triple >> 6) & 63].to_int().unsafe_to_char()
      } else {
        '='
      },
    )
    out.write_char(
      if has2 {
        B64_ALPHABET[triple & 63].to_int().unsafe_to_char()
      } else {
        '='
      },
    )
    col = col + 4
    i = i + 3
    if col >= 76 && i < n {
      out.write_char('\n')
      col = 0
    }
  }
  out.to_string()
}

///|
fn b64_val(c : Int32) -> Int32 {
  if c >= 'A'.to_int() && c <= 'Z'.to_int() {
    c - 'A'.to_int()
  } else if c >= 'a'.to_int() && c <= 'z'.to_int() {
    c - 'a'.to_int() + 26
  } else if c >= '0'.to_int() && c <= '9'.to_int() {
    c - '0'.to_int() + 52
  } else if c == '+'.to_int() {
    62
  } else if c == '/'.to_int() {
    63
  } else {
    -1
  }
}

///|
/// Decode ASCII base64 (ignoring ASCII whitespace) back into artifact bytes.
pub fn decode_base64(s : String) -> Bytes raise {
  let out : Array[Byte] = Array(capacity=s.length() * 3 / 4)
  let mut acc : Int32 = 0
  let mut bits : Int32 = 0
  for i in 0..<s.length() {
    let c = s[i].to_int()
    if c == ' '.to_int() ||
      c == '\n'.to_int() ||
      c == '\r'.to_int() ||
      c == '\t'.to_int() ||
      c == '='.to_int() {
      continue
    }
    let v = b64_val(c)
    if v < 0 {
      raise Failure("decode_base64: invalid base64 character")
    }
    acc = (acc << 6) | v
    bits = bits + 6
    if bits >= 8 {
      bits = bits - 8
      out.push(((acc >> bits) & 0xFF).to_byte())
    }
  }
  Bytes::from_array(out)
}
