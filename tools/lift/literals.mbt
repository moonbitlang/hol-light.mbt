// ===========================================================================
// Validated Literal Decoders (P0-1 & P0-2)
// ===========================================================================

///|
fn pow2_bigint(bits : Int32) -> BigInt {
  let mut acc : BigInt = 1N
  for _ in 0..<bits {
    acc = acc * 2N
  }
  acc
}

///|
fn decode_bigint_string(raw : String, loc : String) -> BigInt raise LiftError {
  let chars = raw.to_array()
  let mut start = 0
  let mut neg = false
  if start < chars.length() && chars[start] == '-' {
    neg = true
    start += 1
  } else if start < chars.length() && chars[start] == '+' {
    start += 1
  }
  let mut end = chars.length()
  while end > start &&
        (
          chars[end - 1] == 'U' ||
          chars[end - 1] == 'L' ||
          chars[end - 1] == 'N' ||
          chars[end - 1] == 'u' ||
          chars[end - 1] == 'l'
        ) {
    end -= 1
  }
  let buf = StringBuilder()
  for i in start..<end {
    if chars[i] != '_' {
      buf.write_char(chars[i])
    }
  }
  let cleaned = buf.to_string()
  if cleaned.is_empty() {
    fail_lift(loc, "empty integer literal `\{raw}`")
  }
  let mag : BigInt = if cleaned.has_prefix("0x") || cleaned.has_prefix("0X") {
    let digits = cleaned[2:].to_array()
    if digits.is_empty() {
      fail_lift(loc, "malformed hex literal `\{raw}`")
    }
    let mut acc : BigInt = 0N
    for c in digits {
      let d = if c is ('0'..<='9') {
        c.to_int() - '0'.to_int()
      } else if c is ('a'..<='f') {
        10 + c.to_int() - 'a'.to_int()
      } else if c is ('A'..<='F') {
        10 + c.to_int() - 'A'.to_int()
      } else {
        fail_lift(loc, "invalid hex digit in literal `\{raw}`")
        0
      }
      acc = acc * 16N + BigInt::from_int(d)
    }
    acc
  } else if cleaned.has_prefix("0o") || cleaned.has_prefix("0O") {
    let digits = cleaned[2:].to_array()
    if digits.is_empty() {
      fail_lift(loc, "malformed octal literal `\{raw}`")
    }
    let mut acc : BigInt = 0N
    for c in digits {
      if c is ('0'..<='7') {
        acc = acc * 8N + BigInt::from_int(c.to_int() - '0'.to_int())
      } else {
        fail_lift(loc, "invalid octal digit in literal `\{raw}`")
      }
    }
    acc
  } else if cleaned.has_prefix("0b") || cleaned.has_prefix("0B") {
    let digits = cleaned[2:].to_array()
    if digits.is_empty() {
      fail_lift(loc, "malformed binary literal `\{raw}`")
    }
    let mut acc : BigInt = 0N
    for c in digits {
      if c == '0' {
        acc = acc * 2N
      } else if c == '1' {
        acc = acc * 2N + 1N
      } else {
        fail_lift(loc, "invalid binary digit in literal `\{raw}`")
      }
    }
    acc
  } else {
    let digits = cleaned.to_array()
    let mut acc : BigInt = 0N
    for c in digits {
      if c is ('0'..<='9') {
        acc = acc * 10N + BigInt::from_int(c.to_int() - '0'.to_int())
      } else {
        fail_lift(loc, "invalid decimal digit in literal `\{raw}`")
      }
    }
    acc
  }
  if neg {
    -mag
  } else {
    mag
  }
}

///|
fn decode_word_value(
  val : BigInt,
  bits : Int32,
  signed : Bool,
  raw : String,
  loc : String,
) -> LExpr raise LiftError {
  let mod_n = pow2_bigint(bits)
  if signed {
    let half = pow2_bigint(bits - 1)
    let min_v = -half
    let max_v = half - 1N
    if val < min_v || val > max_v {
      fail_lift(
        loc,
        "signed \{bits}-bit literal `\{raw}` is out of range [\{min_v}, \{max_v}]",
      )
    }
    let norm = if val < 0N { mod_n + val } else { val }
    WordLit(bits, true, norm.to_string())
  } else {
    let max_v = mod_n - 1N
    if val < 0N || val > max_v {
      fail_lift(
        loc,
        "unsigned \{bits}-bit literal `\{raw}` is out of range [0, \{max_v}]",
      )
    }
    WordLit(bits, false, val.to_string())
  }
}

///|
fn decode_byte_literal(raw : String, loc : String) -> LExpr raise LiftError {
  // MoonBit parser stores `b'0'` as `"0"`, `b'\n'` as `"\\n"`, `b'\xFF'` as `"\\xFF"`,
  // or `b'a'` as `"a"` (character content without surrounding `b'...'`), or hex `0xFF`.
  let cs = raw.to_array()
  if cs.is_empty() {
    fail_lift(loc, "empty Byte literal")
  }
  let code : Int32 = if cs.length() == 1 {
    cs[0].to_int()
  } else if cs[0] == '\\' {
    if cs.length() == 2 {
      match cs[1] {
        'n' => 10
        'r' => 13
        't' => 9
        '\\' => 92
        '\'' => 39
        '"' => 34
        '0' => 0
        'b' => 8
        _ => {
          fail_lift(loc, "unsupported Byte escape `\\\{cs[1]}`")
          0
        }
      }
    } else if cs.length() == 4 && cs[1] == 'x' {
      let v = decode_bigint_string("0x" + raw[2:].to_owned(), loc)
      v.to_int()
    } else {
      fail_lift(loc, "unsupported Byte escape literal `\{raw}`")
      0
    }
  } else if raw.has_prefix("0x") || raw.has_prefix("0X") {
    decode_bigint_string(raw, loc).to_int()
  } else {
    fail_lift(loc, "unsupported Byte literal `\{raw}`")
    0
  }
  if code < 0 || code > 255 {
    fail_lift(loc, "Byte literal `\{raw}` out of range [0, 255]")
  }
  WordLit(8, false, code.to_string())
}
