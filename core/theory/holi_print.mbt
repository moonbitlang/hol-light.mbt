// ===========================================================================
// Human-readable, context-free theory interface (`.holi`) exporter.
//
// Prints kernel declaration deltas, named theorems / theorem lists, and
// derived HOL Light state stores into an unambiguous, MoonBit-friendly syntax
// that parses back directly in linear time without `preterm` or mutable
// overload tables.
// ===========================================================================

///|
fn is_ident_start(c : Char) -> Bool {
  c is ('a'..<='z') || c is ('A'..<='Z') || c == '_'
}

///|
fn is_ident_cont(c : Char) -> Bool {
  is_ident_start(c) || c is ('0'..<='9') || c == '\''
}

///|
fn is_reserved_keyword(s : String) -> Bool {
  match s {
    "theory"
    | "type"
    | "const"
    | "def"
    | "axiom"
    | "thm"
    | "thm_list"
    | "state"
    | "var" => true
    _ => false
  }
}

///|
fn is_plain_ident(s : String) -> Bool {
  if s.is_empty() || is_reserved_keyword(s) {
    return false
  }
  let cs = s.to_array()
  if !is_ident_start(cs[0]) {
    return false
  }
  for i in 1..<cs.length() {
    if !is_ident_cont(cs[i]) {
      return false
    }
  }
  true
}

///|
fn write_escaped_inner(buf : StringBuilder, s : String, delim : Char) -> Unit {
  for c in s {
    if c == '\\' {
      buf.write_string("\\\\")
    } else if c == delim {
      buf.write_char('\\')
      buf.write_char(delim)
    } else if c == '\n' {
      buf.write_string("\\n")
    } else if c == '\r' {
      buf.write_string("\\r")
    } else if c == '\t' {
      buf.write_string("\\t")
    } else {
      let cp = c.to_int()
      if cp < 0x20 || cp == 0x7F {
        buf.write_string("\\u{")
        buf.write_string(int_to_hex(cp))
        buf.write_char('}')
      } else {
        buf.write_char(c)
      }
    }
  }
}

///|
fn int_to_hex(n : Int32) -> String {
  if n == 0 {
    return "0"
  }
  let digits = "0123456789abcdef".to_array()
  let rev : Array[Char] = []
  let mut x = n
  while x > 0 {
    rev.push(digits[x & 0xF])
    x = x >> 4
  }
  rev.rev_in_place()
  String::from_array(rev)
}

///|
fn write_quoted_string(buf : StringBuilder, s : String) -> Unit {
  buf.write_char('"')
  write_escaped_inner(buf, s, '"')
  buf.write_char('"')
}

///|
fn write_name(buf : StringBuilder, s : String) -> Unit {
  if is_plain_ident(s) {
    buf.write_string(s)
  } else {
    buf.write_char('`')
    write_escaped_inner(buf, s, '`')
    buf.write_char('`')
  }
}

///|
fn is_plain_tyvar_body(s : String) -> Bool {
  if s.is_empty() {
    return false
  }
  for c in s {
    if !(c is ('a'..<='z') ||
      c is ('A'..<='Z') ||
      c is ('0'..<='9') ||
      c == '_' ||
      c == '?') {
      return false
    }
  }
  true
}

///|
fn write_tyvar(buf : StringBuilder, s : String) -> Unit {
  buf.write_char('\'')
  if is_plain_tyvar_body(s) {
    buf.write_string(s)
  } else {
    buf.write_char('`')
    write_escaped_inner(buf, s, '`')
    buf.write_char('`')
  }
}

// ---------------------------------------------------------------------------
// Per-theorem / per-type canonicalization of invented `'?N` and `GEN%PVAR%N`.
// ---------------------------------------------------------------------------

///|
fn is_invented_tyvar(name : String) -> Bool {
  let cs = name.to_array()
  if cs.length() < 2 || cs[0] != '?' {
    return false
  }
  for i in 1..<cs.length() {
    if !(cs[i] is ('0'..<='9')) {
      return false
    }
  }
  true
}

///|
fn is_gen_pvar(name : String) -> Bool {
  guard name.strip_prefix("GEN%PVAR%") is Some(rest) else { return false }
  if rest.is_empty() {
    return false
  }
  for c in rest {
    if !(c is ('0'..<='9')) {
      return false
    }
  }
  true
}

///|
/// Whether `name` is a counter-generated `genvar` name `_<4+ digits>` (e.g. `_114676`).
fn is_bound_genvar(name : String) -> Bool {
  let cs = name.to_array()
  if cs.length() < 5 || cs[0] != '_' {
    return false
  }
  for i in 1..<cs.length() {
    if !(cs[i] is ('0'..<='9')) {
      return false
    }
  }
  true
}

///|
fn collect_invented_tyvars_ty(
  ty : @kernel.HolType,
  ren : Map[String, @kernel.HolType],
  next_id : Ref[Int32],
) -> Unit {
  match ty {
    Tyvar(s) =>
      if is_invented_tyvar(s) && !ren.contains(s) {
        let id = next_id.val
        next_id.val = id + 1
        ren[s] = @kernel.mk_vartype("?" + id.to_string())
      }
    Tyapp(_, args) =>
      for a in args {
        collect_invented_tyvars_ty(a, ren, next_id)
      }
  }
}

///|
fn collect_invented_tyvars_tm(
  tm : @kernel.Term,
  ren : Map[String, @kernel.HolType],
  next_id : Ref[Int32],
) -> Unit {
  let stack : Array[@kernel.Term] = [tm]
  while !stack.is_empty() {
    match stack.pop() {
      None => break
      Some(t) =>
        match t {
          Var(_, ty) | Const(_, ty) =>
            collect_invented_tyvars_ty(ty, ren, next_id)
          Comb(f, x) => {
            stack.push(x)
            stack.push(f)
          }
          Abs(v, b) => {
            stack.push(b)
            stack.push(v)
          }
        }
    }
  }
}

///|
fn canonicalize_type(ty : @kernel.HolType) -> @kernel.HolType {
  let ren : Map[String, @kernel.HolType] = Map([])
  let next_id : Ref[Int32] = Ref::{ val: 1, }
  collect_invented_tyvars_ty(ty, ren, next_id)
  if ren.is_empty() {
    return ty
  }
  let mut theta : @list.List[(@kernel.HolType, @kernel.HolType)] = @list.List([])
  for old_name, new_ty in ren {
    theta = theta.prepend((new_ty, @kernel.mk_vartype(old_name)))
  }
  @kernel.type_subst(theta, ty)
}

///|
fn collect_var_names_tm(tm : @kernel.Term, used : Map[String, Bool]) -> Unit {
  let stack : Array[@kernel.Term] = [tm]
  while !stack.is_empty() {
    match stack.pop() {
      None => break
      Some(t) =>
        match t {
          Var(s, _) => used[s] = true
          Const(_, _) => ()
          Comb(f, x) => {
            stack.push(x)
            stack.push(f)
          }
          Abs(v, b) => {
            stack.push(b)
            stack.push(v)
          }
        }
    }
  }
}

///|
/// Alpha-rename bound `GEN%PVAR%<digits>` and `_<4+ digits>` variables in
/// deterministic first-appearance order (`GEN%PVAR%1`, ..., `_v1`, ...),
/// avoiding capture of any existing variable name in the sequent.
fn canonicalize_pvars_tm(
  tm : @kernel.Term,
  env : Map[String, String],
  used : Map[String, Bool],
  next_pv : Ref[Int32],
  next_gv : Ref[Int32],
) -> @kernel.Term {
  match tm {
    Var(s, ty) =>
      match env.get(s) {
        Some(new_s) => if new_s == s { tm } else { @kernel.mk_var(new_s, ty) }
        None => tm
      }
    Const(_, _) => tm
    Comb(f, x) => {
      let f2 = canonicalize_pvars_tm(f, env, used, next_pv, next_gv)
      let x2 = canonicalize_pvars_tm(x, env, used, next_pv, next_gv)
      if physical_equal(f, f2) && physical_equal(x, x2) {
        tm
      } else {
        @kernel.mk_comb(f2, x2) catch {
          _ => abort("canonicalize_pvars_tm: mk_comb failed")
        }
      }
    }
    Abs(v, b) =>
      match v {
        Var(s, ty) =>
          if is_gen_pvar(s) || is_bound_genvar(s) {
            let new_s = if is_gen_pvar(s) {
              let id = next_pv.val
              next_pv.val = id + 1
              "GEN%PVAR%" + id.to_string()
            } else {
              let mut cand = "_v" + next_gv.val.to_string()
              next_gv.val = next_gv.val + 1
              while used.contains(cand) {
                cand = "_v" + next_gv.val.to_string()
                next_gv.val = next_gv.val + 1
              }
              used[cand] = true
              cand
            }
            let prev = env.get(s)
            env[s] = new_s
            let b2 = canonicalize_pvars_tm(b, env, used, next_pv, next_gv)
            match prev {
              Some(p) => env[s] = p
              None => env.remove(s)
            }
            if new_s == s && physical_equal(b, b2) {
              tm
            } else {
              @kernel.mk_abs(@kernel.mk_var(new_s, ty), b2) catch {
                _ => abort("canonicalize_pvars_tm: mk_abs failed")
              }
            }
          } else {
            let prev = env.get(s)
            if prev is Some(_) {
              env.remove(s)
            }
            let b2 = canonicalize_pvars_tm(b, env, used, next_pv, next_gv)
            match prev {
              Some(p) => env[s] = p
              None => ()
            }
            if physical_equal(b, b2) {
              tm
            } else {
              @kernel.mk_abs(v, b2) catch {
                _ => abort("canonicalize_pvars_tm: mk_abs failed")
              }
            }
          }
        _ => tm
      }
  }
}

///|
/// Return canonicalized `(hyps, concl)` with per-theorem renumbered `'?N`
/// type variables, `GEN%PVAR%N`, and bound genvars (`_v1`, ...).
fn canonicalize_sequent(
  hyps : @list.List[@kernel.Term],
  concl : @kernel.Term,
) -> (Array[@kernel.Term], @kernel.Term) {
  let ren : Map[String, @kernel.HolType] = Map([])
  let used : Map[String, Bool] = Map([])
  let next_ty : Ref[Int32] = Ref::{ val: 1, }
  for h in hyps {
    collect_invented_tyvars_tm(h, ren, next_ty)
    collect_var_names_tm(h, used)
  }
  collect_invented_tyvars_tm(concl, ren, next_ty)
  collect_var_names_tm(concl, used)
  let mut theta : @list.List[(@kernel.HolType, @kernel.HolType)] = @list.List([])
  for old_name, new_ty in ren {
    theta = theta.prepend((new_ty, @kernel.mk_vartype(old_name)))
  }
  let env : Map[String, String] = Map([])
  let next_pv : Ref[Int32] = Ref::{ val: 1, }
  let next_gv : Ref[Int32] = Ref::{ val: 1, }
  let hs : Array[@kernel.Term] = []
  for h in hyps {
    let h1 = if ren.is_empty() { h } else { @kernel.inst(theta, h) }
    hs.push(canonicalize_pvars_tm(h1, env, used, next_pv, next_gv))
  }
  let c1 = if ren.is_empty() { concl } else { @kernel.inst(theta, concl) }
  let c2 = canonicalize_pvars_tm(c1, env, used, next_pv, next_gv)
  (hs, c2)
}

// ---------------------------------------------------------------------------
// Type printing and polymorphic type-variable matching.
// ---------------------------------------------------------------------------

///|
fn write_hol_type(
  buf : StringBuilder,
  ty : @kernel.HolType,
  paren_fun : Bool,
) -> Unit {
  match ty {
    Tyvar(s) => write_tyvar(buf, s)
    Tyapp("fun", More(a, tail=More(b, tail=Empty))) => {
      if paren_fun {
        buf.write_char('(')
      }
      write_hol_type(buf, a, true)
      buf.write_string(" -> ")
      write_hol_type(buf, b, false)
      if paren_fun {
        buf.write_char(')')
      }
    }
    Tyapp(name, Empty) => write_name(buf, name)
    Tyapp(name, args) => {
      write_name(buf, name)
      buf.write_char('(')
      let mut first = true
      for a in args {
        if !first {
          buf.write_string(", ")
        }
        first = false
        write_hol_type(buf, a, false)
      }
      buf.write_char(')')
    }
  }
}

///|
/// Collect distinct type variable names in deterministic left-to-right order.
fn ordered_tyvars(ty : @kernel.HolType) -> Array[String] {
  let out : Array[String] = []
  let seen : Map[String, Bool] = Map([])
  fn go(t : @kernel.HolType) -> Unit {
    match t {
      Tyvar(s) =>
        if !seen.contains(s) {
          seen[s] = true
          out.push(s)
        }
      Tyapp(_, args) =>
        for a in args {
          go(a)
        }
    }
  }

  go(ty)
  out
}

///|
/// Match a generic type `gen_ty` against a concrete instance `inst_ty`,
/// populating `env` with `tyvar -> HolType`.
fn holi_match_type(
  gen_ty : @kernel.HolType,
  inst_ty : @kernel.HolType,
  env : Map[String, @kernel.HolType],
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
                if !holi_match_type(x, y, env) {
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
/// Check whether all type variables of `gen_ty` appear in the first `argc`
/// literal domain types of `gen_ty`.
fn all_tyvars_in_domains(
  gen_ty : @kernel.HolType,
  tvs : Array[String],
  argc : Int32,
) -> Bool {
  if tvs.is_empty() {
    return true
  }
  let covered : Map[String, Bool] = Map([])
  fn mark(t : @kernel.HolType) -> Unit {
    match t {
      Tyvar(s) => covered[s] = true
      Tyapp(_, args) =>
        for a in args {
          mark(a)
        }
    }
  }

  let mut cur = gen_ty
  let mut i = 0
  while i < argc {
    match cur {
      Tyapp("fun", More(dom, tail=More(cod, tail=Empty))) => {
        mark(dom)
        cur = cod
        i = i + 1
      }
      _ => break
    }
  }
  for tv in tvs {
    if !covered.contains(tv) {
      return false
    }
  }
  true
}

// ---------------------------------------------------------------------------
// Arbitrary-precision canonical HOL decimal numeral detection & formatting.
// ---------------------------------------------------------------------------

///|
/// Convert LSB-first binary bits (empty = 0) into a decimal string.
fn bits_to_decimal(bits : Array[Int32]) -> String {
  if bits.is_empty() {
    return "0"
  }
  // Store base-10 digits LSB-first, processing input bits MSB-first.
  let dec : Array[Int32] = [0]
  let mut i = bits.length() - 1
  while i >= 0 {
    let mut carry = bits[i]
    for j in 0..<dec.length() {
      let v = dec[j] * 2 + carry
      dec[j] = v % 10
      carry = v / 10
    }
    while carry > 0 {
      dec.push(carry % 10)
      carry = carry / 10
    }
    i = i - 1
  }
  let out = StringBuilder(capacity=dec.length())
  let mut j = dec.length() - 1
  while j >= 0 {
    out.write_char(('0'.to_int() + dec[j]).unsafe_to_char())
    j = j - 1
  }
  out.to_string()
}

///|
fn has_numeral_consts() -> Bool {
  let num_ty = @kernel.mk_type("num", @list.List([])) catch {
    _ => return false
  }
  let num_fun = @kernel.mk_type("fun", @list.List([num_ty, num_ty])) catch {
    _ => return false
  }
  let ok_numeral = (@kernel.get_const_type("NUMERAL") catch {
      _ => return false
    }) ==
    num_fun
  let ok_bit0 = (@kernel.get_const_type("BIT0") catch { _ => return false }) ==
    num_fun
  let ok_bit1 = (@kernel.get_const_type("BIT1") catch { _ => return false }) ==
    num_fun
  let ok_zero = (@kernel.get_const_type("_0") catch { _ => return false }) ==
    num_ty
  ok_numeral && ok_bit0 && ok_bit1 && ok_zero
}

///|
/// If `tm` is a canonical HOL `NUMERAL (...)` literal, return its decimal text.
fn try_canonical_numeral(tm : @kernel.Term, num_ready : Bool) -> String? {
  if !num_ready {
    return None
  }
  match tm {
    Comb(Const("NUMERAL", _), inner) => {
      let bits : Array[Int32] = []
      let mut cur = inner
      while true {
        match cur {
          Const("_0", _) => break
          Comb(Const("BIT0", _), rest) => {
            bits.push(0)
            cur = rest
          }
          Comb(Const("BIT1", _), rest) => {
            bits.push(1)
            cur = rest
          }
          _ => return None
        }
      }
      // Reject non-canonical leading-zero forms such as `NUMERAL (BIT0 _0)`.
      if !bits.is_empty() && bits[bits.length() - 1] == 0 {
        return None
      }
      Some(bits_to_decimal(bits))
    }
    _ => None
  }
}

// ---------------------------------------------------------------------------
// Term printing.
// ---------------------------------------------------------------------------

///|
priv struct PrintCtx {
  num_ready : Bool
  env : Map[String, @kernel.HolType]
  ty_cache : Map[String, (@kernel.HolType, Array[String])]
}

///|
fn PrintCtx::new(num_ready : Bool) -> PrintCtx {
  { num_ready, env: Map([]), ty_cache: Map([]), }
}

///|
fn PrintCtx::const_info(
  self : PrintCtx,
  name : String,
) -> (@kernel.HolType, Array[String]) {
  match self.ty_cache.get(name) {
    Some(v) => v
    None => {
      let gen_ty = @kernel.get_const_type(name) catch {
        _ => abort("holi print: undeclared constant " + name)
      }
      let tvs = ordered_tyvars(gen_ty)
      let pair = (gen_ty, tvs)
      self.ty_cache[name] = pair
      pair
    }
  }
}

///|
fn PrintCtx::is_shadowed(self : PrintCtx, name : String) -> Bool {
  self.env.contains(name)
}

///|
/// Recognize fixed-precedence binary infix operators.
/// Returns `(surface_op, prec, is_right_assoc, is_non_assoc, lhs, rhs)`.
fn PrintCtx::match_infix(
  self : PrintCtx,
  tm : @kernel.Term,
) -> (String, Int32, Bool, Bool, @kernel.Term, @kernel.Term)? {
  match tm {
    Comb(Comb(Const(cname, _), lhs), rhs) => {
      if self.is_shadowed(cname) {
        return None
      }
      let (gen_ty, tvs) = self.const_info(cname)
      if !all_tyvars_in_domains(gen_ty, tvs, 2) {
        return None
      }
      match cname {
        "=" =>
          if @kernel.type_of(lhs) == @kernel.bool_ty {
            Some(("<=>", 2, true, false, lhs, rhs))
          } else {
            Some(("=", 6, false, true, lhs, rhs))
          }
        "==>" => Some(("==>", 3, true, false, lhs, rhs))
        "\\/" => Some(("∨", 4, true, false, lhs, rhs))
        "/\\" => Some(("∧", 5, true, false, lhs, rhs))
        "<" => Some(("<", 7, false, true, lhs, rhs))
        "<=" => Some(("<=", 7, false, true, lhs, rhs))
        ">" => Some((">", 7, false, true, lhs, rhs))
        ">=" => Some((">=", 7, false, true, lhs, rhs))
        "+" => Some(("+", 8, false, false, lhs, rhs))
        "-" => Some(("-", 8, false, false, lhs, rhs))
        "*" => Some(("*", 9, false, false, lhs, rhs))
        _ => None
      }
    }
    _ => None
  }
}

///|
/// Recognize binder forms (`∀`, `∃`, `∃!`, `λ`).
/// Returns `(binder_sym, var_name, var_ty, body)`.
fn PrintCtx::match_binder(
  self : PrintCtx,
  tm : @kernel.Term,
) -> (String, String, @kernel.HolType, @kernel.Term)? {
  match tm {
    Abs(Var(vname, vty), body) => Some(("λ", vname, vty, body))
    Comb(Const("forall", _), Abs(Var(vname, vty), body)) =>
      if !self.is_shadowed("forall") {
        Some(("∀", vname, vty, body))
      } else {
        None
      }
    Comb(Const("?", _), Abs(Var(vname, vty), body)) =>
      if !self.is_shadowed("?") {
        Some(("∃", vname, vty, body))
      } else {
        None
      }
    Comb(Const("?!", _), Abs(Var(vname, vty), body)) =>
      if !self.is_shadowed("?!") {
        Some(("∃!", vname, vty, body))
      } else {
        None
      }
    _ => None
  }
}

///|
fn PrintCtx::is_pair(self : PrintCtx, tm : @kernel.Term) -> Bool {
  match tm {
    Comb(Comb(Const(",", _), _), _) => !self.is_shadowed(",")
    _ => false
  }
}

///|
fn PrintCtx::write_const_head(
  self : PrintCtx,
  buf : StringBuilder,
  cname : String,
  inst_ty : @kernel.HolType,
  argc : Int32,
) -> Unit {
  if self.is_shadowed(cname) {
    buf.write_char('#')
  }
  write_name(buf, cname)
  let (gen_ty, tvs) = self.const_info(cname)
  if !all_tyvars_in_domains(gen_ty, tvs, argc) {
    let ty_env : Map[String, @kernel.HolType] = Map([])
    ignore(holi_match_type(gen_ty, inst_ty, ty_env))
    buf.write_char('[')
    for i, tv in tvs {
      if i > 0 {
        buf.write_string(", ")
      }
      let t = ty_env.get(tv).unwrap_or(@kernel.mk_vartype(tv))
      write_hol_type(buf, t, false)
    }
    buf.write_char(']')
  }
}

///|
fn PrintCtx::write_term(
  self : PrintCtx,
  buf : StringBuilder,
  tm : @kernel.Term,
  min_prec : Int32,
) -> Unit {
  // 1. Canonical decimal numeral
  match try_canonical_numeral(tm, self.num_ready) {
    Some(dec) => {
      buf.write_string(dec)
      return
    }
    None => ()
  }

  // 2. Pair `(a, b, ...)` (always parenthesized; highest atom precedence)
  if self.is_pair(tm) {
    buf.write_char('(')
    let elems : Array[@kernel.Term] = []
    let mut cur = tm
    while true {
      match cur {
        Comb(Comb(Const(",", _), a), b) if !self.is_shadowed(",") => {
          elems.push(a)
          cur = b
        }
        _ => {
          elems.push(cur)
          break
        }
      }
    }
    for i, el in elems {
      if i > 0 {
        buf.write_string(", ")
      }
      self.write_term(buf, el, 0)
    }
    buf.write_char(')')
    return
  }

  // 3. Binders (precedence 1)
  match self.match_binder(tm) {
    Some((sym, first_v, first_ty, first_body)) => {
      let need_paren = min_prec > 1
      if need_paren {
        buf.write_char('(')
      }
      // Group consecutive identical-kind, identical-type binders iteratively.
      let groups : Array[(String, Array[String], @kernel.HolType)] = []
      let saved : Array[(String, @kernel.HolType?)] = []
      let mut cur_sym = sym
      let mut cur_ty = first_ty
      let mut cur_vars : Array[String] = [first_v]
      saved.push((first_v, self.env.get(first_v)))
      self.env[first_v] = first_ty
      let mut body = first_body
      while true {
        match self.match_binder(body) {
          Some((nsym, nv, nty, nbody)) => {
            if nsym == cur_sym && nty == cur_ty {
              cur_vars.push(nv)
            } else {
              groups.push((cur_sym, cur_vars, cur_ty))
              cur_sym = nsym
              cur_ty = nty
              cur_vars = [nv]
            }
            saved.push((nv, self.env.get(nv)))
            self.env[nv] = nty
            body = nbody
          }
          None => break
        }
      }
      groups.push((cur_sym, cur_vars, cur_ty))
      for gi, grp in groups {
        if gi > 0 {
          buf.write_char(' ')
        }
        buf.write_string(grp.0)
        for vname in grp.1 {
          buf.write_char(' ')
          write_name(buf, vname)
        }
        buf.write_string(" : ")
        write_hol_type(buf, grp.2, false)
        buf.write_char(',')
      }
      buf.write_char(' ')
      self.write_term(buf, body, 0)
      // Restore lexical env in reverse order.
      let mut k = saved.length() - 1
      while k >= 0 {
        let (vname, prev) = saved[k]
        match prev {
          Some(t) => self.env[vname] = t
          None => self.env.remove(vname)
        }
        k = k - 1
      }
      if need_paren {
        buf.write_char(')')
      }
      return
    }
    None => ()
  }

  // 4. Infix binary operators (precedences 2..9)
  match self.match_infix(tm) {
    Some((op, prec, is_right, is_non, lhs, rhs)) => {
      let need_paren = min_prec > prec
      if need_paren {
        buf.write_char('(')
      }
      if is_right {
        // Iteratively unroll right-associative chains (e.g. `∧`, `∨`, `==>`, `<=>`)
        let items : Array[@kernel.Term] = [lhs]
        let mut cur = rhs
        while true {
          match self.match_infix(cur) {
            Some((op2, prec2, true, false, l2, r2)) if op2 == op &&
              prec2 == prec => {
              items.push(l2)
              cur = r2
            }
            _ => {
              items.push(cur)
              break
            }
          }
        }
        for i in 0..<items.length() {
          if i > 0 {
            buf.write_char(' ')
            buf.write_string(op)
            buf.write_char(' ')
          }
          let sub_prec = if i + 1 < items.length() { prec + 1 } else { prec }
          self.write_term(buf, items[i], sub_prec)
        }
      } else if !is_non {
        // Iteratively unroll left-associative chains (e.g. `+`, `-`, `*`)
        let items : Array[@kernel.Term] = []
        let ops : Array[String] = []
        let mut cur = tm
        while true {
          match self.match_infix(cur) {
            Some((op2, prec2, false, false, l2, r2)) if prec2 == prec => {
              ops.push(op2)
              items.push(r2)
              cur = l2
            }
            _ => {
              items.push(cur)
              break
            }
          }
        }
        items.rev_in_place()
        ops.rev_in_place()
        self.write_term(buf, items[0], prec)
        for i in 0..<ops.length() {
          buf.write_char(' ')
          buf.write_string(ops[i])
          buf.write_char(' ')
          self.write_term(buf, items[i + 1], prec + 1)
        }
      } else {
        // Non-associative (`=`, `<`, `<=`, `>`, `>=`)
        self.write_term(buf, lhs, prec + 1)
        buf.write_char(' ')
        buf.write_string(op)
        buf.write_char(' ')
        self.write_term(buf, rhs, prec + 1)
      }
      if need_paren {
        buf.write_char(')')
      }
      return
    }
    None => ()
  }

  // 5. Prefix negation `¬` (precedence 10)
  match tm {
    Comb(Const("~", _), arg) if !self.is_shadowed("~") => {
      let need_paren = min_prec > 10
      if need_paren {
        buf.write_char('(')
      }
      buf.write_char('¬')
      self.write_term(buf, arg, 10)
      if need_paren {
        buf.write_char(')')
      }
      return
    }
    _ => ()
  }

  // 6. Atoms and curried application spines (precedence 11)
  match tm {
    Var(name, ty) =>
      match self.env.get(name) {
        Some(ety) if ety == ty => write_name(buf, name)
        _ => {
          buf.write_string("var(")
          write_name(buf, name)
          buf.write_string(" : ")
          write_hol_type(buf, ty, false)
          buf.write_char(')')
        }
      }
    Const(name, ty) => self.write_const_head(buf, name, ty, 0)
    Comb(_, _) => {
      let need_paren = min_prec > 11
      if need_paren {
        buf.write_char('(')
      }
      let args : Array[@kernel.Term] = []
      let mut head = tm
      while true {
        match head {
          Comb(f, x) => {
            if self.match_binder(head) is Some(_) ||
              self.match_infix(head) is Some(_) ||
              self.is_pair(head) ||
              try_canonical_numeral(head, self.num_ready) is Some(_) {
              break
            }
            match head {
              Comb(Const("~", _), _) if !self.is_shadowed("~") => break
              _ => ()
            }
            args.push(x)
            head = f
          }
          _ => break
        }
      }
      args.rev_in_place()
      match head {
        Const(cname, cty) =>
          self.write_const_head(buf, cname, cty, args.length())
        _ => self.write_term(buf, head, 12)
      }
      for arg in args {
        buf.write_char(' ')
        self.write_term(buf, arg, 12)
      }
      if need_paren {
        buf.write_char(')')
      }
    }
    Abs(_, _) => abort("holi print: unreachable Abs")
  }
}

///|
/// Collect free variables of `tms` in deterministic left-to-right order,
/// returning `(unique_header_vars)` (variables whose name occurs with only one
/// type across all terms in `tms`).
fn collect_header_frees(
  tms : ArrayView[@kernel.Term],
) -> Array[(String, @kernel.HolType)] {
  let order : Array[String] = []
  let types_by_name : Map[String, @kernel.HolType?] = Map([])
  for tm in tms {
    for fv in @kernel.frees(tm) {
      match fv {
        Var(name, ty) =>
          match types_by_name.get(name) {
            None => {
              order.push(name)
              types_by_name[name] = Some(ty)
            }
            Some(Some(prev)) =>
              if prev != ty {
                // Same name with two different types: print inline via `var(...)`.
                types_by_name[name] = None
              }
            Some(None) => ()
          }
        _ => ()
      }
    }
  }
  let out : Array[(String, @kernel.HolType)] = []
  for name in order {
    match types_by_name.get(name) {
      Some(Some(ty)) => out.push((name, ty))
      _ => ()
    }
  }
  out
}

///|
fn write_sequent(
  buf : StringBuilder,
  hyps : Array[@kernel.Term],
  concl : @kernel.Term,
  num_ready : Bool,
) -> Unit {
  let all_tms : Array[@kernel.Term] = Array(capacity=hyps.length() + 1)
  for h in hyps {
    all_tms.push(h)
  }
  all_tms.push(concl)
  let header = collect_header_frees(all_tms)
  let ctx = PrintCtx::new(num_ready)
  if !header.is_empty() {
    buf.write_char('[')
    for i, entry in header {
      if i > 0 {
        buf.write_string(", ")
      }
      write_name(buf, entry.0)
      buf.write_string(" : ")
      write_hol_type(buf, entry.1, false)
      ctx.env[entry.0] = entry.1
    }
    buf.write_string("] ")
  }
  for i, h in hyps {
    if i > 0 {
      buf.write_string(", ")
    }
    ctx.write_term(buf, h, 0)
  }
  if !hyps.is_empty() {
    buf.write_char(' ')
  }
  buf.write_string("|- ")
  ctx.write_term(buf, concl, 0)
}

///|
fn write_open_term(
  buf : StringBuilder,
  tm : @kernel.Term,
  num_ready : Bool,
) -> Unit {
  let header = collect_header_frees([tm])
  let ctx = PrintCtx::new(num_ready)
  if !header.is_empty() {
    buf.write_char('[')
    for i, entry in header {
      if i > 0 {
        buf.write_string(", ")
      }
      write_name(buf, entry.0)
      buf.write_string(" : ")
      write_hol_type(buf, entry.1, false)
      ctx.env[entry.0] = entry.1
    }
    buf.write_string("] ")
  }
  ctx.write_term(buf, tm, 0)
}

///|
fn format_thm_body(th : @kernel.Thm, num_ready : Bool) -> String {
  let (hyps, concl) = canonicalize_sequent(@kernel.hyp(th), @kernel.concl(th))
  let buf = StringBuilder()
  write_sequent(buf, hyps, concl, num_ready)
  let res = buf.to_string()
  if res.has_suffix("\n") {
    res[0:res.length() - 1].to_owned()
  } else {
    res
  }
}

///|
fn write_thm_ref(
  buf : StringBuilder,
  th : @kernel.Thm,
  body_to_name : Map[String, String],
  num_ready : Bool,
) -> Unit {
  let rendered = format_thm_body(th, num_ready)
  match body_to_name.get(rendered) {
    Some(name) => write_name(buf, name)
    None => {
      buf.write_char('(')
      buf.write_string(rendered)
      buf.write_char(')')
    }
  }
}

///|
/// Snapshot of kernel declaration counts taken right before loading a theory.
priv struct KernelMark {
  types_len : Int32
  consts_len : Int32
  defs_len : Int32
  axioms_len : Int32
}

///|
fn mark_kernel() -> KernelMark {
  {
    types_len: @kernel.types().length(),
    consts_len: @kernel.constants().length(),
    defs_len: @kernel.definitions().length(),
    axioms_len: @kernel.axioms().length(),
  }
}

///|
/// Export a human-readable, parseable `.holi` theory interface capturing all
/// kernel declarations, theorems, theorem lists, and derived state added since
/// `kmark` / `smark`.
fn export_interface_text(
  theory_name : String,
  kmark : KernelMark,
  smark : StateMark?,
  thms : Iter[(String, @kernel.Thm)],
  thm_lists : Iter[(String, @list.List[@kernel.Thm])],
) -> String {
  let num_ready = has_numeral_consts()
  let buf = StringBuilder()
  buf.write_string("theory ")
  write_quoted_string(buf, theory_name)
  buf.write_char('\n')

  // 1. Kernel type declarations delta (oldest-first)
  let new_types = list_delta(@kernel.types(), kmark.types_len)
  if !new_types.is_empty() {
    buf.write_char('\n')
    for entry in new_types {
      buf.write_string("type ")
      write_name(buf, entry.0)
      buf.write_char('/')
      buf.write_string(entry.1.to_string())
      buf.write_char('\n')
    }
  }

  // 2. Kernel constant declarations delta (oldest-first)
  let new_consts = list_delta(@kernel.constants(), kmark.consts_len)
  if !new_consts.is_empty() {
    buf.write_char('\n')
    for entry in new_consts {
      buf.write_string("const ")
      write_name(buf, entry.0)
      buf.write_string(" : ")
      write_hol_type(buf, canonicalize_type(entry.1), false)
      buf.write_char('\n')
    }
  }

  // 3. Kernel definitions delta (oldest-first)
  let new_defs = list_delta(@kernel.definitions(), kmark.defs_len)
  if !new_defs.is_empty() {
    buf.write_char('\n')
    for dth in new_defs {
      let (_, c) = canonicalize_sequent(@list.List([]), @kernel.concl(dth))
      buf.write_string("def ")
      write_open_term(buf, c, num_ready)
      buf.write_char('\n')
    }
  }

  // 4. Kernel axioms delta (oldest-first)
  let new_axioms = list_delta(@kernel.axioms(), kmark.axioms_len)
  if !new_axioms.is_empty() {
    buf.write_char('\n')
    for ath in new_axioms {
      let (_, c) = canonicalize_sequent(@list.List([]), @kernel.concl(ath))
      buf.write_string("axiom ")
      write_open_term(buf, c, num_ready)
      buf.write_char('\n')
    }
  }

  // 5. Named theorems (preserving insertion order; index rendered body -> name
  // so `thm_list` and `state` entries can reference them without duplication).
  let body_to_name : Map[String, String] = Map([])
  let mut wrote_thm_sep = false
  for pair in thms {
    if !wrote_thm_sep {
      buf.write_char('\n')
      wrote_thm_sep = true
    }
    let (name, th) = pair
    let rendered = format_thm_body(th, num_ready)
    if !body_to_name.contains(rendered) {
      body_to_name[rendered] = name
    }
    buf.write_string("thm ")
    write_name(buf, name)
    buf.write_string(" = ")
    buf.write_string(rendered)
    buf.write_char('\n')
  }

  // 6. Named theorem lists
  let mut wrote_list_sep = false
  for pair in thm_lists {
    if !wrote_list_sep {
      buf.write_char('\n')
      wrote_list_sep = true
    }
    let (name, lst) = pair
    buf.write_string("thm_list ")
    write_name(buf, name)
    buf.write_string(" = [")
    let mut first = true
    for th in lst {
      if !first {
        buf.write_string(", ")
      }
      first = false
      write_thm_ref(buf, th, body_to_name, num_ready)
    }
    buf.write_string("]\n")
  }

  // 7. Derived HOL Light state entries (oldest-first)
  match smark {
    Some(m) => {
      let state_buf = StringBuilder()
      for th in list_delta(the_definitions.val, m.defs) {
        state_buf.write_string("state pair_def ")
        write_thm_ref(state_buf, th, body_to_name, num_ready)
        state_buf.write_char('\n')
      }
      for pair in list_delta(the_specifications.val, m.specs) {
        let ((names, eth), sth) = pair
        state_buf.write_string("state spec [")
        let mut first = true
        for n in names {
          if !first {
            state_buf.write_string(", ")
          }
          first = false
          write_quoted_string(state_buf, n)
        }
        state_buf.write_string("] ")
        write_thm_ref(state_buf, eth, body_to_name, num_ready)
        state_buf.write_string(" => ")
        write_thm_ref(state_buf, sth, body_to_name, num_ready)
        state_buf.write_char('\n')
      }
      for pair in list_delta(the_type_definitions.val, m.tydefs) {
        let ((tyname, absn, repn), (th1, th2)) = pair
        state_buf.write_string("state tydef (")
        write_quoted_string(state_buf, tyname)
        state_buf.write_string(", ")
        write_quoted_string(state_buf, absn)
        state_buf.write_string(", ")
        write_quoted_string(state_buf, repn)
        state_buf.write_string(") ")
        write_thm_ref(state_buf, th1, body_to_name, num_ready)
        state_buf.write_char(' ')
        write_thm_ref(state_buf, th2, body_to_name, num_ready)
        state_buf.write_char('\n')
      }
      for pair in list_delta(inductive_type_store.val, m.ind_store) {
        let (tyname, (n, ith, rth)) = pair
        state_buf.write_string("state ind_store (")
        write_quoted_string(state_buf, tyname)
        state_buf.write_string(", ")
        state_buf.write_string(n.to_string())
        state_buf.write_string(") ")
        write_thm_ref(state_buf, ith, body_to_name, num_ready)
        state_buf.write_char(' ')
        write_thm_ref(state_buf, rth, body_to_name, num_ready)
        state_buf.write_char('\n')
      }
      for triple in list_delta(the_inductive_definitions.val, m.ind_defs) {
        let (th1, th2, th3) = triple
        state_buf.write_string("state ind_def ")
        write_thm_ref(state_buf, th1, body_to_name, num_ready)
        state_buf.write_char(' ')
        write_thm_ref(state_buf, th2, body_to_name, num_ready)
        state_buf.write_char(' ')
        write_thm_ref(state_buf, th3, body_to_name, num_ready)
        state_buf.write_char('\n')
      }
      for th in list_delta(monotonicity_theorems.val, m.mono_thms) {
        state_buf.write_string("state mono ")
        write_thm_ref(state_buf, th, body_to_name, num_ready)
        state_buf.write_char('\n')
      }
      for pair in list_delta(the_inductive_types.val, m.ind_types) {
        let (spec, (ith, rth)) = pair
        state_buf.write_string("state ind_type ")
        write_quoted_string(state_buf, spec)
        state_buf.write_char(' ')
        write_thm_ref(state_buf, ith, body_to_name, num_ready)
        state_buf.write_char(' ')
        write_thm_ref(state_buf, rth, body_to_name, num_ready)
        state_buf.write_char('\n')
      }
      for pair in list_delta(distinctness_store.val, m.distinct) {
        let (tyname, th) = pair
        state_buf.write_string("state distinct ")
        write_quoted_string(state_buf, tyname)
        state_buf.write_char(' ')
        write_thm_ref(state_buf, th, body_to_name, num_ready)
        state_buf.write_char('\n')
      }
      for pair in list_delta(injectivity_store.val, m.injective) {
        let (tyname, th) = pair
        state_buf.write_string("state injective ")
        write_quoted_string(state_buf, tyname)
        state_buf.write_char(' ')
        write_thm_ref(state_buf, th, body_to_name, num_ready)
        state_buf.write_char('\n')
      }
      let s = state_buf.to_string()
      if !s.is_empty() {
        buf.write_char('\n')
        buf.write_string(s)
      }
    }
    None => ()
  }
  let res = buf.to_string()
  if res.has_suffix("\n") {
    res[0:res.length() - 1].to_owned()
  } else {
    res
  }
}
