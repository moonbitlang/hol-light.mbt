// OCaml Stdlib functions used by translated code, with OCaml's semantics
// (strings as UTF-8 byte sequences, Invalid_argument on bad indices).

///|
/// `frexp x`: `(m, e)` with `x = m * 2^e` and `0.5 <= |m| < 1`; zero,
/// infinities and NaN give `(x, 0)` (C's frexp, as OCaml's).
pub fn float_frexp(x : Double) -> (Double, Int64) {
  if x == 0.0 || x != x || x == 1.0 / 0.0 || x == -1.0 / 0.0 {
    return (x, 0L)
  }
  let bits = x.reinterpret_as_uint64()
  let exp = ((bits >> 52) & 0x7FFUL).to_int()
  if exp == 0 {
    // subnormal: scale into the normal range first
    let (m, e) = float_frexp(x * 18014398509481984.0)
    return (m, e - 54L)
  }
  let mbits = (bits & 0x800FFFFFFFFFFFFFUL) | (1022UL << 52)
  (mbits.reinterpret_as_double(), (exp - 1022).to_int64())
}

///|
/// `ldexp x n`: `x * 2^n`. The scaling is done in exact steps of powers of
/// two, so the result is C's (and OCaml's) whenever it is zero, infinite or
/// in the normal range; a subnormal result may be rounded twice.
pub fn float_ldexp(x : Double, n : Int64) -> Double {
  // 2^k for -1022 <= k <= 1023
  fn pow2(k : Int64) -> Double {
    ((k + 1023L).reinterpret_as_uint64() << 52).reinterpret_as_double()
  }

  for r = x, k = n {
    if k >= -1000L && k <= 1000L {
      break r * pow2(k)
    }
    // Zero and NaN are unchanged by any further scaling.
    if r == 0.0 || r != r {
      break r
    }
    if k < -1000L {
      continue r * pow2(-1000L), k + 1000L
    }
    let next = r * pow2(1000L)
    if next == 1.0 / 0.0 || next == -1.0 / 0.0 {
      break next
    }
    continue next, k - 1000L
  }
}

///|
/// `String.length`: the number of UTF-8 bytes.
pub fn string_length(s : String) -> Int32 {
  @utf8.encode(s).length()
}

///|
/// OCaml strings are bytes, ours Unicode text: byte-level operations are
/// exact on ASCII and refuse (loudly) to split or build other characters.
fn ascii_only(s : String, what : String) -> Unit {
  for c in s {
    if c.to_int() >= 128 {
      abort("\{what}: byte-level operation on a non-ASCII string")
    }
  }
}

///|
/// `String.get s i`: the byte at `i`.
pub fn ocaml_string_get(s : String, i : Int32) -> Char raise {
  ascii_only(s, "String.get")
  if i < 0 || i >= s.length() {
    raise @num.InvalidArgument("index out of bounds")
  }
  s[i].unsafe_to_char()
}

///|
/// `String.sub s start len`
pub fn string_sub(s : String, start : Int32, len : Int32) -> String raise {
  let mut ascii = true
  for c in s {
    if c.to_int() >= 128 {
      ascii = false
      break
    }
  }
  if ascii {
    if start < 0 || len < 0 || start > s.length() - len {
      raise @num.InvalidArgument("String.sub / Bytes.sub")
    }
    return s[start:start + len].to_owned()
  }
  // the bytes of its UTF-8 encoding, which must be whole characters (the
  // proofs of RichterHilbertAxiomGeometry/ are strings with mathematical
  // symbols)
  let b = @utf8.encode(s)
  if start < 0 || len < 0 || start > b.length() - len {
    raise @num.InvalidArgument("String.sub / Bytes.sub")
  }
  @utf8.decode(b[start:start + len]) catch {
    _ => abort("String.sub: a string cut inside a non-ASCII character")
  }
}

///|
/// `String.make n c`
pub fn string_make(n : Int64, c : Char) -> String raise {
  if c.to_int() >= 128 {
    abort("String.make: non-ASCII byte")
  }
  // OCaml's Sys.max_string_length (64-bit): beyond it, Invalid_argument
  if n < 0L || n > 0x1FFFFFFFFFFFFF7L {
    raise @num.InvalidArgument("Bytes.create")
  }
  if n > 2147483647L {
    abort("Out_of_memory: String.make")
  }
  String::make(n.to_int(), c)
}

///|
/// `Array.make n x`
pub fn[A] array_make(n : Int64, x : A) -> FixedArray[A] raise {
  // OCaml's Sys.max_array_length (64-bit): beyond it, Invalid_argument
  if n < 0L || n > 0x3FFFFFFFFFFFFFL {
    raise @num.InvalidArgument("Array.make")
  }
  if n > 2147483647L {
    abort("Out_of_memory: Array.make")
  }
  FixedArray::make(n.to_int(), x)
}

///|
/// `Array.get a i` (`a.(i)`)
pub fn[A] array_get(a : FixedArray[A], i : Int32) -> A raise {
  if i < 0 || i >= a.length() {
    raise @num.InvalidArgument("index out of bounds")
  }
  a[i]
}

///|
/// `Array.set a i x` (`a.(i) <- x`)
pub fn[A] array_set(a : FixedArray[A], i : Int32, x : A) -> Unit raise {
  if i < 0 || i >= a.length() {
    raise @num.InvalidArgument("index out of bounds")
  }
  a[i] = x
}

///|
/// `List.fold_left2`: raises `Invalid_argument` on a length mismatch,
/// after folding the common prefix.
pub fn[A, B, C] list_fold_left2(
  f : (A, B, C) -> A raise?,
  acc : A,
  l1 : @list.List[B],
  l2 : @list.List[C],
) -> A raise {
  for a = l1, b = l2, acc = acc {
    match (a, b) {
      (Empty, Empty) => break acc
      (More(x, tail=xs), More(y, tail=ys)) => continue xs, ys, f(acc, x, y)
      _ => raise @num.InvalidArgument("List.fold_left2")
    }
  }
}

///|
/// `Char.chr`: raises `Invalid_argument` outside 0..255.
pub fn char_chr(n : Int32) -> Char raise {
  if n < 0 || n > 255 {
    raise @num.InvalidArgument("Char.chr")
  }
  n.unsafe_to_char()
}

///|
/// `String.escaped` (on the UTF-8 bytes, as OCaml).
pub fn string_escaped(s : String) -> String {
  let buf = StringBuilder()
  for b in @utf8.encode(s) {
    let c = b.to_int()
    match c {
      0x22 => buf.write_string("\\\"")
      0x5C => buf.write_string("\\\\")
      0x0A => buf.write_string("\\n")
      0x09 => buf.write_string("\\t")
      0x0D => buf.write_string("\\r")
      0x08 => buf.write_string("\\b")
      _ =>
        if c >= 32 && c <= 126 {
          buf.write_char(c.unsafe_to_char())
        } else {
          buf.write_string("\\")
          buf.write_string((c / 100).to_string())
          buf.write_string((c / 10 % 10).to_string())
          buf.write_string((c % 10).to_string())
        }
    }
  }
  buf.to_string()
}

///|
/// `Array.init n f` (applies `f` to 0, 1, ... in order)
pub fn[A] array_init(n : Int64, f : (Int64) -> A raise?) -> FixedArray[A] raise {
  if n < 0L || n > 0x3FFFFFFFFFFFFFL {
    raise @num.InvalidArgument("Array.init")
  }
  if n == 0L {
    return []
  }
  if n > 2147483647L {
    abort("Out_of_memory: Array.init")
  }
  let n = n.to_int()
  let out = FixedArray::make(n, f(0L))
  for i in 1..<n {
    out[i] = f(i.to_int64())
  }
  out
}

///|
/// `Array.fill a ofs len x`
pub fn[A] array_fill(
  a : FixedArray[A],
  ofs : Int32,
  len : Int32,
  x : A,
) -> Unit raise {
  if ofs < 0 || len < 0 || ofs > a.length() - len {
    raise @num.InvalidArgument("Array.fill")
  }
  for i in ofs..<(ofs + len) {
    a[i] = x
  }
}
