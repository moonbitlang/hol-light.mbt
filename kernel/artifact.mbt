// ===========================================================================
// Pre-proved theory artifacts (Option A): compact DAG-shared binary export
// and audited trusted import for pre-verified theories.
//
// Importing a theory artifact validates every type arity, constant instance,
// term well-typedness, and boolean theorem invariant, and records the theory
// name in `trusted_theories()` (analogous to `axioms()`).
// ===========================================================================

///|
let the_trusted_theories : Ref[@list.List[String]] = Ref::{
  val: @list.List([]),
}

///|
/// Names of theories loaded via `import_theory`, most recent first.
/// Empty for a full from-scratch kernel proof.
pub fn trusted_theories() -> @list.List[String] {
  the_trusted_theories.val
}

///|
/// Snapshot of the kernel declaration tables taken right before loading a
/// theory, so `export_theory` can capture the exact delta that theory added.
pub struct TheoryMark {
  priv types_len : Int32
  priv consts_len : Int32
  priv defs_len : Int32
  priv axioms_len : Int32
}

///|
/// Record the current kernel declaration counts before loading a theory.
pub fn mark_theory() -> TheoryMark {
  {
    types_len: the_type_constants.val.length(),
    consts_len: the_term_constants.val.length(),
    defs_len: the_definitions.val.length(),
    axioms_len: the_axioms.val.length(),
  }
}

///|
fn[A] take_delta(l : @list.List[A], prev_len : Int32) -> Array[A] {
  let count = l.length() - prev_len
  if count <= 0 {
    return []
  }
  let rev = Array(capacity=count)
  let mut cur = l
  let mut i = 0
  while i < count {
    match cur {
      More(x, tail=xs) => {
        rev.push(x)
        cur = xs
        i = i + 1
      }
      Empty => break
    }
  }
  rev.rev_in_place()
  rev
}

///|
/// Check whether `inst_ty` is a valid type-variable instantiation of `gen_ty`.
fn match_type_instance(
  gen_ty : HolType,
  inst_ty : HolType,
  env : Map[String, HolType],
) -> Bool {
  match gen_ty {
    Tyvar(v) =>
      match env.get(v) {
        Some(prev) => prev == inst_ty
        None => {
          env[v] = inst_ty
          true
        }
      }
    Tyapp(s1, args1) =>
      match inst_ty {
        Tyapp(s2, args2) => {
          if s1 != s2 {
            return false
          }
          let mut a = args1
          let mut b = args2
          while true {
            match (a, b) {
              (Empty, Empty) => return true
              (More(x, tail=xs), More(y, tail=ys)) => {
                if !match_type_instance(x, y, env) {
                  return false
                }
                a = xs
                b = ys
              }
              _ => return false
            }
          }
          true
        }
        Tyvar(_) => false
      }
  }
}

///|
fn is_type_instance(gen_ty : HolType, inst_ty : HolType) -> Bool {
  match_type_instance(gen_ty, inst_ty, Map([]))
}

// ---------------------------------------------------------------------------
// Binary encoder (unsigned LEB128 varints + interned string / type / term DAG).
// ---------------------------------------------------------------------------

///|
fn push_varint(buf : Array[Byte], v : Int32) -> Unit {
  let mut x = v.reinterpret_as_uint()
  while x >= 0x80U {
    buf.push(((x & 0x7FU) | 0x80U).to_byte())
    x = x >> 7
  }
  buf.push(x.to_byte())
}

///|
fn push_varint64(buf : Array[Byte], v : Int64) -> Unit {
  let mut x = v.reinterpret_as_uint64()
  while x >= 0x80UL {
    buf.push(((x & 0x7FUL) | 0x80UL).to_byte())
    x = x >> 7
  }
  buf.push(x.to_byte())
}

///|
priv struct Encoder {
  str_map : Map[String, Int32]
  strings : Array[String]
  ty_map : Map[HolType, Int32]
  tys : Array[HolType]
  ty_encoded : Array[Byte]
  tm_map : Map[Term, Int32]
  tm_encoded : Array[Byte]
  mut tm_count : Int32
}

///|
fn Encoder::new() -> Encoder {
  {
    str_map: Map([]),
    strings: [],
    ty_map: Map([]),
    tys: [],
    ty_encoded: [],
    tm_map: Map([]),
    tm_encoded: [],
    tm_count: 0,
  }
}

///|
fn Encoder::intern_str(self : Encoder, s : String) -> Int32 {
  match self.str_map.get(s) {
    Some(id) => id
    None => {
      let id = self.strings.length()
      self.strings.push(s)
      self.str_map[s] = id
      id
    }
  }
}

///|
fn Encoder::intern_ty(self : Encoder, ty : HolType) -> Int32 {
  match self.ty_map.get(ty) {
    Some(id) => id
    None => {
      match ty {
        Tyvar(s) => {
          let sid = self.intern_str(s)
          self.ty_encoded.push(b'\x00')
          push_varint(self.ty_encoded, sid)
        }
        Tyapp(s, args) => {
          let sid = self.intern_str(s)
          let arg_ids = []
          for a in args {
            arg_ids.push(self.intern_ty(a))
          }
          self.ty_encoded.push(b'\x01')
          push_varint(self.ty_encoded, sid)
          push_varint(self.ty_encoded, arg_ids.length())
          for aid in arg_ids {
            push_varint(self.ty_encoded, aid)
          }
        }
      }
      let id = self.tys.length()
      self.tys.push(ty)
      self.ty_map[ty] = id
      id
    }
  }
}

///|
fn Encoder::intern_tm(self : Encoder, tm : Term) -> Int32 {
  match self.tm_map.get(tm) {
    Some(id) => id
    None => {
      match tm {
        Var(s, ty) => {
          let sid = self.intern_str(s)
          let tid = self.intern_ty(ty)
          self.tm_encoded.push(b'\x00')
          push_varint(self.tm_encoded, sid)
          push_varint(self.tm_encoded, tid)
        }
        Const(s, ty) => {
          let sid = self.intern_str(s)
          let tid = self.intern_ty(ty)
          self.tm_encoded.push(b'\x01')
          push_varint(self.tm_encoded, sid)
          push_varint(self.tm_encoded, tid)
        }
        Comb(f, x) => {
          let fid = self.intern_tm(f)
          let xid = self.intern_tm(x)
          self.tm_encoded.push(b'\x02')
          push_varint(self.tm_encoded, fid)
          push_varint(self.tm_encoded, xid)
        }
        Abs(v, b) => {
          let vid = self.intern_tm(v)
          let bid = self.intern_tm(b)
          self.tm_encoded.push(b'\x03')
          push_varint(self.tm_encoded, vid)
          push_varint(self.tm_encoded, bid)
        }
      }
      let id = self.tm_count
      self.tm_count = id + 1
      self.tm_map[tm] = id
      id
    }
  }
}

///|
/// Export a compact binary artifact capturing all kernel declarations added
/// since `mark` plus the supplied named theorems.
pub fn export_theory(
  name : String,
  mark : TheoryMark,
  theorems : ArrayView[(String, Thm)],
) -> Bytes {
  let enc = Encoder::new()
  let name_id = enc.intern_str(name)

  let new_types = take_delta(the_type_constants.val, mark.types_len)
  let new_type_ids : Array[(Int32, Int64)] = Array(capacity=new_types.length())
  for entry in new_types {
    new_type_ids.push((enc.intern_str(entry.0), entry.1))
  }

  let new_consts = take_delta(the_term_constants.val, mark.consts_len)
  let new_const_ids : Array[(Int32, Int32)] = Array(
    capacity=new_consts.length(),
  )
  for entry in new_consts {
    new_const_ids.push((enc.intern_str(entry.0), enc.intern_ty(entry.1)))
  }

  let new_defs = take_delta(the_definitions.val, mark.defs_len)
  let new_def_ids : Array[Int32] = Array(capacity=new_defs.length())
  for dth in new_defs {
    new_def_ids.push(enc.intern_tm(dth.concl))
  }

  let new_axioms = take_delta(the_axioms.val, mark.axioms_len)
  let new_axiom_ids : Array[Int32] = Array(capacity=new_axioms.length())
  for ath in new_axioms {
    new_axiom_ids.push(enc.intern_tm(ath.concl))
  }

  let thm_entries : Array[(Int32, Array[Int32], Int32)] = Array(
    capacity=theorems.length(),
  )
  for pair in theorems {
    let sid = enc.intern_str(pair.0)
    let hyp_ids = []
    for h in pair.1.hyps {
      hyp_ids.push(enc.intern_tm(h))
    }
    let cid = enc.intern_tm(pair.1.concl)
    thm_entries.push((sid, hyp_ids, cid))
  }

  // Assemble wire format:
  //   "HLTH" | version(1) | name_id
  //   strings | new_types | HolType table | new_consts | Term table
  //   new_defs | new_axioms | named theorems
  let out : Array[Byte] = [b'H', b'L', b'T', b'H', b'\x01']
  push_varint(out, name_id)

  push_varint(out, enc.strings.length())
  for s in enc.strings {
    let sb = @utf8.encode(s)
    push_varint(out, sb.length())
    for i in 0..<sb.length() {
      out.push(sb[i])
    }
  }

  push_varint(out, new_type_ids.length())
  for entry in new_type_ids {
    push_varint(out, entry.0)
    push_varint64(out, entry.1)
  }

  push_varint(out, enc.tys.length())
  for b in enc.ty_encoded {
    out.push(b)
  }

  push_varint(out, new_const_ids.length())
  for entry in new_const_ids {
    push_varint(out, entry.0)
    push_varint(out, entry.1)
  }

  push_varint(out, enc.tm_count)
  for b in enc.tm_encoded {
    out.push(b)
  }

  push_varint(out, new_def_ids.length())
  for cid in new_def_ids {
    push_varint(out, cid)
  }

  push_varint(out, new_axiom_ids.length())
  for cid in new_axiom_ids {
    push_varint(out, cid)
  }

  push_varint(out, thm_entries.length())
  for entry in thm_entries {
    push_varint(out, entry.0)
    push_varint(out, entry.1.length())
    for hid in entry.1 {
      push_varint(out, hid)
    }
    push_varint(out, entry.2)
  }

  Bytes::from_array(out)
}

// ---------------------------------------------------------------------------
// Binary decoder and audited trusted importer.
// ---------------------------------------------------------------------------

///|
priv struct Decoder {
  data : Bytes
  mut pos : Int32
}

///|
fn Decoder::read_byte(self : Decoder) -> Byte raise {
  if self.pos >= self.data.length() {
    failwith("import_theory: unexpected EOF")
  }
  let b = self.data[self.pos]
  self.pos = self.pos + 1
  b
}

///|
fn Decoder::read_varint(self : Decoder) -> Int32 raise {
  let mut result : UInt = 0U
  let mut shift : Int32 = 0
  while true {
    if shift >= 35 {
      failwith("import_theory: varint overflow")
    }
    let b = self.read_byte().to_uint()
    result = result | ((b & 0x7FU) << shift)
    if (b & 0x80U) == 0U {
      return result.reinterpret_as_int()
    }
    shift = shift + 7
  }
  0
}

///|
fn Decoder::read_varint64(self : Decoder) -> Int64 raise {
  let mut result : UInt64 = 0UL
  let mut shift : Int32 = 0
  while true {
    if shift >= 70 {
      failwith("import_theory: varint64 overflow")
    }
    let b = self.read_byte().to_uint64()
    result = result | ((b & 0x7FUL) << shift)
    if (b & 0x80UL) == 0UL {
      return result.reinterpret_as_int64()
    }
    shift = shift + 7
  }
  0L
}

///|
fn[A] get_checked(arr : Array[A], idx : Int32, what : String) -> A raise {
  if idx < 0 || idx >= arr.length() {
    failwith("import_theory: invalid " + what + " index")
  }
  arr[idx]
}

///|
/// Import a pre-proved theory artifact exported by `export_theory`.
///
/// Replays the theory's type, constant, definition, and axiom declarations,
/// validates every imported type arity, constant type instance, term
/// well-typedness, and boolean theorem invariant, records the theory name in
/// `trusted_theories()`, and returns its named theorems.
///
/// Atomic on error: if validation fails, kernel state is restored unchanged.
pub fn import_theory(data : Bytes) -> Map[String, Thm] raise {
  let saved_types = the_type_constants.val
  let saved_consts = the_term_constants.val
  let saved_defs = the_definitions.val
  let saved_axioms = the_axioms.val
  let saved_trusted = the_trusted_theories.val
  errdefer {
    the_type_constants.val = saved_types
    the_term_constants.val = saved_consts
    the_definitions.val = saved_defs
    the_axioms.val = saved_axioms
    the_trusted_theories.val = saved_trusted
  }
  let dec : Decoder = { data, pos: 0 }
    if dec.read_byte() != b'H' ||
      dec.read_byte() != b'L' ||
      dec.read_byte() != b'T' ||
      dec.read_byte() != b'H' {
      failwith("import_theory: bad magic header")
    }
    let version = dec.read_byte()
    if version != b'\x01' {
      failwith("import_theory: unsupported artifact version")
    }
    let name_id = dec.read_varint()

    // 1. String pool
    let str_count = dec.read_varint()
    if str_count < 0 {
      failwith("import_theory: negative string count")
    }
    let strings : Array[String] = Array(capacity=str_count)
    for _ in 0..<str_count {
      let slen = dec.read_varint()
      if slen < 0 || dec.pos + slen > data.length() {
        failwith("import_theory: invalid string length")
      }
      let s = @utf8.decode(data[dec.pos:dec.pos + slen]) catch {
        _ => failwith("import_theory: invalid UTF-8 string")
      }
      dec.pos = dec.pos + slen
      strings.push(s)
    }
    let theory_name = get_checked(strings, name_id, "theory name")

    // 2. New type constants
    let type_decl_count = dec.read_varint()
    if type_decl_count < 0 {
      failwith("import_theory: negative type count")
    }
    for _ in 0..<type_decl_count {
      let tname = get_checked(strings, dec.read_varint(), "type name")
      let arity = dec.read_varint64()
      new_type(tname, arity)
    }

    // 3. HolType table (validated through mk_vartype / mk_type)
    let ty_count = dec.read_varint()
    if ty_count < 0 {
      failwith("import_theory: negative HolType count")
    }
    let tys : Array[HolType] = Array(capacity=ty_count)
    for _ in 0..<ty_count {
      let tag = dec.read_byte()
      if tag == b'\x00' {
        let s = get_checked(strings, dec.read_varint(), "tyvar name")
        tys.push(mk_vartype(s))
      } else if tag == b'\x01' {
        let s = get_checked(strings, dec.read_varint(), "tyop name")
        let argc = dec.read_varint()
        if argc < 0 {
          failwith("import_theory: negative type arg count")
        }
        let arg_arr : Array[HolType] = Array(capacity=argc)
        for _ in 0..<argc {
          arg_arr.push(get_checked(tys, dec.read_varint(), "HolType"))
        }
        let mut args = @list.List([])
        for i = argc - 1; i >= 0; i = i - 1 {
          args = args.prepend(arg_arr[i])
        }
        tys.push(mk_type(s, args))
      } else {
        failwith("import_theory: invalid HolType tag")
      }
    }

    // 4. New term constants
    let const_decl_count = dec.read_varint()
    if const_decl_count < 0 {
      failwith("import_theory: negative constant count")
    }
    for _ in 0..<const_decl_count {
      let cname = get_checked(strings, dec.read_varint(), "constant name")
      let cty = get_checked(tys, dec.read_varint(), "constant type")
      new_constant(cname, cty)
    }

    // 5. Term table (validated for well-typedness and constant declarations)
    let tm_count = dec.read_varint()
    if tm_count < 0 {
      failwith("import_theory: negative Term count")
    }
    let tms : Array[Term] = Array(capacity=tm_count)
    for _ in 0..<tm_count {
      let tag = dec.read_byte()
      if tag == b'\x00' {
        let s = get_checked(strings, dec.read_varint(), "var name")
        let ty = get_checked(tys, dec.read_varint(), "var type")
        tms.push(mk_var(s, ty))
      } else if tag == b'\x01' {
        let s = get_checked(strings, dec.read_varint(), "const name")
        let ty = get_checked(tys, dec.read_varint(), "const type")
        let gen_ty = get_const_type(s) catch {
          _ => failwith("import_theory: undeclared constant " + s)
        }
        if !is_type_instance(gen_ty, ty) {
          failwith("import_theory: invalid type instance for constant " + s)
        }
        tms.push(Const(s, ty))
      } else if tag == b'\x02' {
        let f = get_checked(tms, dec.read_varint(), "comb rator")
        let x = get_checked(tms, dec.read_varint(), "comb rand")
        tms.push(mk_comb(f, x))
      } else if tag == b'\x03' {
        let v = get_checked(tms, dec.read_varint(), "abs bvar")
        let b = get_checked(tms, dec.read_varint(), "abs body")
        tms.push(mk_abs(v, b))
      } else {
        failwith("import_theory: invalid Term tag")
      }
    }

    // 6. New definitions
    let def_count = dec.read_varint()
    if def_count < 0 {
      failwith("import_theory: negative definition count")
    }
    for _ in 0..<def_count {
      let c = get_checked(tms, dec.read_varint(), "definition concl")
      if type_of(c) != bool_ty {
        failwith("import_theory: definition conclusion is not boolean")
      }
      the_definitions.val = the_definitions.val.prepend({
        hyps: @list.List([]),
        concl: c,
      })
    }

    // 7. New axioms
    let axiom_count = dec.read_varint()
    if axiom_count < 0 {
      failwith("import_theory: negative axiom count")
    }
    for _ in 0..<axiom_count {
      let c = get_checked(tms, dec.read_varint(), "axiom concl")
      if type_of(c) != bool_ty {
        failwith("import_theory: axiom conclusion is not boolean")
      }
      the_axioms.val = the_axioms.val.prepend({
        hyps: @list.List([]),
        concl: c,
      })
    }

    // 8. Named theorems
    let thm_count = dec.read_varint()
    if thm_count < 0 {
      failwith("import_theory: negative theorem count")
    }
    let result : Map[String, Thm] = Map([], capacity=thm_count)
    for _ in 0..<thm_count {
      let thm_name = get_checked(strings, dec.read_varint(), "theorem name")
      let hcount = dec.read_varint()
      if hcount < 0 {
        failwith("import_theory: negative hyp count")
      }
      let mut hyps = @list.List([])
      for _ in 0..<hcount {
        let h = get_checked(tms, dec.read_varint(), "theorem hyp")
        if type_of(h) != bool_ty {
          failwith("import_theory: theorem hypothesis is not boolean")
        }
        hyps = term_union(@list.singleton(h), hyps)
      }
      let c = get_checked(tms, dec.read_varint(), "theorem concl")
      if type_of(c) != bool_ty {
        failwith("import_theory: theorem conclusion is not boolean")
      }
      result[thm_name] = { hyps, concl: c }
    }

    if dec.pos != data.length() {
      failwith("import_theory: trailing bytes in artifact")
    }
    the_trusted_theories.val = the_trusted_theories.val.prepend(theory_name)
    result
}
