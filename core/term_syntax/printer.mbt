// Print terms and types in the term syntax, so that parsing the result
// gives the term back. Constants are printed under their own names (or as
// the operator the grammar reads as that name), binders always carry their
// type, and a free variable carries its type where it first appears.

///|
/// A term or type that has no spelling in the syntax (a name that is not a
/// MoonBit identifier, a type variable the elaborator invented, ...).
#derive(Debug)
pub(all) suberror Unprintable {
  Unprintable(String)
}

///|
// precedence levels, loosest first, as in the grammar
const EXPR = 0

///|
const IMPL = 1

///|
const OR = 2

///|
const AND = 3

///|
const CMP = 4

///|
const ADD = 5

///|
const MUL = 6

///|
const PREFIX = 7

///|
const SIMPLE = 8

///|
fn is_ident_char(c : Char) -> Bool {
  c is ('a'..<='z' | 'A'..<='Z' | '0'..<='9' | '_')
}

///|
/// Whether `name` between backticks lexes as a verbatim name (`'a`, `num`).
fn lexes_verbatim(name : String) -> Bool {
  let cs = name.to_array()
  let i = if cs is ['\'', ..] { 1 } else { 0 }
  guard i < cs.length() && cs[i] is ('a'..<='z' | 'A'..<='Z') else {
    return false
  }
  for c in cs[i + 1:]; primes = false {
    if c == '\'' {
      continue true
    }
    if primes || !is_ident_char(c) {
      return false
    }
  }
  true
}

///|
/// Whether `name` lexes as one identifier (with optional trailing primes)
/// that is not a keyword.
fn is_ident(name : String) -> Bool {
  let cs = name.to_array()
  let n = for n = cs.length(); n > 0 && cs[n - 1] == '\''; {
    continue n - 1
  } nobreak {
    n
  }
  if n == 0 || name == "_" || is_keyword(name) {
    return false
  }
  let c0 = cs[0]
  let start_ok = c0 is ('a'..<='z' | 'A'..<='Z') || (c0 == '_' && n > 1)
  start_ok && cs[1:n].iter().all(is_ident_char)
}

///|
fn is_type_constant(name : String) -> Bool {
  (@kernel.get_type_arity(name) catch { _ => -1L }) >= 0L
}

///|
fn capitalised(name : String) -> String {
  let cs = name.to_array()
  cs[0].to_string().to_upper() + String::from_array(cs[1:])
}

///|
fn lowered(name : String) -> String {
  let cs = name.to_array()
  cs[0].to_string().to_lower() + String::from_array(cs[1:])
}

///|
/// What the type name `s` reads as (the parser's rule, internal/grammar):
/// Some(type constant), or None for a type variable.
fn reads_as_type(s : String) -> String? {
  if s == "Unit" && !is_type_constant("unit") {
    Some("1")
  } else if @grammar.defines_type(s) {
    // a type being defined, which names neither a constant nor a variable
    Some("")
  } else if @grammar.type_abbreviation(s) is Some(_) {
    // an abbreviation, which names neither a constant nor a variable
    Some("")
  } else if is_type_constant(lowered(s)) {
    Some(lowered(s))
  } else if is_type_constant(s) {
    Some(s)
  } else {
    None
  }
}

///|
fn type_name(name : String) -> String raise Unprintable {
  let candidates = if name == "1" {
    ["Unit"]
  } else {
    [capitalised(name), name]
  }
  for s in candidates {
    if is_ident(s) &&
      s.to_array()[0] is ('A'..<='Z') &&
      reads_as_type(s) == Some(name) {
      return s
    }
  }
  // the name verbatim between backticks, as `List` for a type HOL calls List
  // beside list
  if is_ident(name) &&
    name.to_array()[0] is ('A'..<='Z' | 'a'..<='z') &&
    !@grammar.defines_type("`" + name + "`") {
    return "`" + name + "`"
  }
  raise Unprintable("type constant " + name)
}

///|
fn flatten(ty : @kernel.HolType, op : String) -> Array[@kernel.HolType] {
  let out = []
  for t = ty; t is Tyapp(o, More(a, tail=More(b, tail=Empty))) && o == op; {
    out.push(a)
    continue b
  } nobreak {
    out.push(t)
    out
  }
}

///|
/// The size of a finite type built from 1 by tybit0 and tybit1, which the
/// syntax writes as a numeral (`Cart[Real, 3]`).
fn finite_size(ty : @kernel.HolType) -> BigInt? {
  match ty {
    Tyapp("1", Empty) => Some(1)
    Tyapp("tybit0", More(t, tail=Empty)) => finite_size(t).map(n => 2 * n)
    Tyapp("tybit1", More(t, tail=Empty)) => finite_size(t).map(n => 2 * n + 1)
    _ => None
  }
}

///|
fn print_type_at(
  ty : @kernel.HolType,
  simple : Bool,
) -> String raise Unprintable {
  match ty {
    // a type variable the elaborator invented is written as a hole, which
    // elaboration fills with a fresh one
    Tyvar(name) if name.has_prefix("?") => "_"
    Tyvar(name) =>
      if name.to_array() is [c, ..] &&
        c is ('A'..<='Z') &&
        is_ident(name) &&
        reads_as_type(name) is None {
        name
      } else if lexes_verbatim(name) &&
        (@kernel.get_type_arity(name) catch { _ => -1L }) < 0L &&
        !@grammar.defines_type("`" + name + "`") {
        // between backticks, a name no type constant has reads as the
        // type variable: `num` before num is defined, `'a`
        "`" + name + "`"
      } else {
        raise Unprintable("type variable " + name)
      }
    Tyapp("fun", More(_, tail=More(_, tail=Empty))) => {
      let parts = flatten(ty, "fun")
      let res = parts.pop().unwrap()
      let args = parts.map(a => print_type_at(a, false)).join(", ")
      let s = "(" + args + ") -> " + print_type_at(res, false)
      if simple {
        "(" + s + ")"
      } else {
        s
      }
    }
    Tyapp("tybit0" | "tybit1", More(_, tail=Empty)) if finite_size(ty)
      is Some(n) => n.to_string()
    Tyapp("prod", More(_, tail=More(_, tail=Empty))) =>
      "(" +
      flatten(ty, "prod").map(a => print_type_at(a, false)).join(", ") +
      ")"
    Tyapp(name, Empty) => type_name(name)
    Tyapp(name, args) =>
      type_name(name) +
      "[" +
      args.map(a => print_type_at(a, false)).to_array().join(", ") +
      "]"
  }
}

///|
/// `ty` inside a term, where a hole stands for an invented type variable.
fn print_type_in_term(ty : @kernel.HolType) -> String raise Unprintable {
  print_type_at(ty, false)
}

///|
/// `ty` in the term syntax.
pub fn print_type(ty : @kernel.HolType) -> String raise Unprintable {
  // holes stand for invented type variables only inside a term, whose
  // elaboration recovers them; a type alone has nothing to recover them from
  for v in @kernel.tyvars(ty) {
    if v is Tyvar(name) && name.has_prefix("?") {
      raise Unprintable("invented type variable " + name)
    }
  }
  print_type_at(ty, false)
}

///|
priv struct Printer {
  // free variables printed with their type so far
  typed_free : Array[@kernel.Term]
  // type variables some variable's type fixes; a constant whose type has
  // another one is printed with its type
  fixed : @list.List[@kernel.HolType]
  // annotate every constant whose type has a type variable
  all_constants : Bool
  // write a constant under its overloaded name (+ for real_add, divides
  // for num_divides) where the interface has one
  overloads : Bool
  // names of every variable of the term, which a renamed binder avoids
  names : Array[String]
  // write a comprehension whose binder is not a GEN%PVAR name as GSPEC(...):
  // set notation reads with a GEN%PVAR binder, renaming it
  exact : Bool
  // bindings of a set comprehension's implicit binders ({e | p}), each the
  // variable and the depth of its binding in the scope: printed with their
  // type where they first occur
  untyped : Array[(@kernel.Term, Int32)]
}

///|
fn wrap(s : String, level : Int32, ctx : Int32) -> String {
  if level < ctx {
    "(" + s + ")"
  } else {
    s
  }
}

///|
// operators of the grammar: HOL name -> (MoonBit operator, level, right-assoc)
fn binary_op(name : String) -> (String, Int32, Bool)? {
  match name {
    "==>" => Some(("→", IMPL, true))
    "\\/" => Some(("||", OR, true))
    "/\\" => Some(("&&", AND, true))
    "=" => Some(("==", CMP, false))
    "<" | "<=" | ">" | ">=" => Some((name, CMP, false))
    "+" | "-" => Some((name, ADD, false))
    "*" | "/" => Some((name, MUL, false))
    _ => None
  }
}

///|
fn is_constant_name(name : String) -> Bool {
  names_constant(name)
}

///|
/// Whether `name` is a symbolic name the syntax writes between backticks:
/// HOL symbol characters only (no letters, digits, `_`, primes or
/// backticks), as the lexer's RAWIDENT accepts.
fn is_raw_name(name : String) -> Bool {
  name != "" && name.iter().all(c => "-!@#$%^&*+|<=>/?~.:".contains_char(c))
}

///|
/// Whether `name` is spelt like an identifier but is one of MoonBit's
/// keywords (move), which is written between backticks.
fn is_keyword_name(name : String) -> Bool {
  is_keyword(name) &&
  name.iter().all(c => c is ('a'..<='z' | 'A'..<='Z' | '0'..<='9' | '_'))
}

///|
/// A variable's printed name as the syntax spells it: an identifier as it
/// is, a symbolic name or a keyword between backticks.
fn spell_name(name : String) -> String raise Unprintable {
  if is_ident(name) {
    name
  } else if is_raw_name(name) || is_keyword_name(name) {
    "`" + name + "`"
  } else {
    raise Unprintable("name " + name)
  }
}

///|
fn Printer::name(_self : Printer, name : String) -> String raise Unprintable {
  spell_name(name)
}

///|
/// A constant's name, spelt as an identifier if it is not one.
fn constant_name(name : String) -> String raise Unprintable {
  if is_ident(name) && @grammar.unescape(name) == name {
    name
  } else if is_keyword_name(name) {
    "`" + name + "`"
  } else {
    match @grammar.escape(name) {
      Some(s) => s
      None => raise Unprintable("name " + name)
    }
  }
}

///|
/// The name a constant is written under: its overloaded name, when
/// overloads are on and the interface maps one the syntax can write (an
/// operator, ~, --, or an identifier) to this constant at an instance of its
/// type; its own name otherwise.
fn Printer::spelling(self : Printer, c : @kernel.Term) -> String {
  guard c is Const(name, ty) else { return "" }
  if !self.overloads {
    return name
  }
  for e in @printer.the_interface.val {
    let (iname, (cname, gty)) = e
    if cname == name &&
      iname != name &&
      (binary_op(iname) is Some(_) || iname is ("~" | "--") || is_ident(iname)) &&
      (try (@basics.type_match(gty, ty, @list.List([])) is _) catch {
        _ => false
      } noraise {
        _ => true
      }) {
      return iname
    }
  }
  name
}

///|
/// Whether a constant in `t` is the constant named `name` or is written as
/// `name`.
fn Printer::writes_constant_as(
  self : Printer,
  t : @kernel.Term,
  name : String,
) -> Bool {
  match t {
    Const(n, _) => n == name || self.spelling(t) == name
    Var(_, _) => false
    Comb(f, x) =>
      self.writes_constant_as(f, name) || self.writes_constant_as(x, name)
    Abs(_, b) => self.writes_constant_as(b, name)
  }
}

///|
fn Printer::constant(
  self : Printer,
  c : @kernel.Term,
) -> String raise Unprintable {
  guard c is Const(_, _) else { raise Unprintable("not a constant") }
  let spelling = self.spelling(c)
  // a name the interface overloads reads as whichever constant the
  // priority in force picks (+ as real_add after prioritize_real)
  let overloaded = @printer.the_interface.val.iter().any(e => e.0 == spelling)
  self.annotated(constant_name(spelling), c, overloaded~)
}

///|
/// `s` for the constant `c`, with `c`'s type where the reading may not pin
/// it down: a type variable no variable fixes, or (annotating every
/// constant) any instance of a polymorphic constant, or a constant written
/// under an overloaded name.
fn Printer::annotated(
  self : Printer,
  s : String,
  c : @kernel.Term,
  overloaded~ : Bool = false,
) -> String raise Unprintable {
  guard c is Const(name, ty) else { raise Unprintable("not a constant") }
  let tvs = @kernel.tyvars(ty)
  let polymorphic = (@kernel.get_const_type(name) catch { _ => ty })
    |> @kernel.tyvars
    |> l => { !l.is_empty() }
  if tvs.iter().any(v => !self.fixed.contains(v)) ||
    (self.all_constants && !tvs.is_empty()) {
    "(" + s + " : " + print_type_in_term(ty) + ")"
  } else if self.all_constants && (polymorphic || overloaded) {
    // a concrete instance: annotated where its type can be written
    ("(" + s + " : " + print_type_in_term(ty) + ")") catch {
      _ => s
    }
  } else {
    s
  }
}

///|
fn Printer::variable(
  self : Printer,
  v : @kernel.Term,
  bound : Bound,
) -> String raise Unprintable {
  guard v is Var(name, ty) else { raise Unprintable("not a variable") }
  match bound.iter().find_first(b => b.0 == v) {
    Some((_, printed)) => {
      // the binding the occurrence refers to: the innermost of v
      let mut i = 0
      for b in bound {
        if b.0 == v {
          break
        }
        i += 1
      }
      match self.untyped.search((v, bound.length() - i)) {
        Some(i) => {
          self.untyped.remove(i) |> ignore
          return "(" +
            spell_name(printed) +
            " : " +
            print_type_in_term(ty) +
            ")"
        }
        None => return spell_name(printed)
      }
    }
    None => ()
  }
  // a symbolic name (the --> a definition is about to make a constant) is
  // spelt as a constant's is
  let s = if is_ident(name) {
    name
  } else if is_keyword_name(name) {
    "`" + name + "`"
  } else {
    match @grammar.escape(name) {
      Some(e) => e
      None => raise Unprintable("name " + name)
    }
  }
  // a bound variable of the same name would capture it
  if bound.iter().any(b => b.1 == name) {
    raise Unprintable("free variable " + name + " captured by a binder")
  }
  if is_constant_name(name) {
    raise Unprintable("free variable " + name + " named like a constant")
  }
  if self.typed_free.contains(v) {
    s
  } else {
    self.typed_free.push(v)
    "(" + s + " : " + print_type_in_term(ty) + ")"
  }
}

///|
type Bound = @list.List[(@kernel.Term, String)]

///|
/// The name `v` is printed under where it is bound over `body`: its own,
/// unless that would capture another variable occurring in `body`, printed
/// under the same name, which a fresh name with primes avoids. Shadowing a
/// binder whose variable `body` does not mention captures nothing.
fn Printer::bind(
  self : Printer,
  v : @kernel.Term,
  body : @kernel.Term,
  bound : Bound,
  truth~ : Bool = true,
) -> (String, Bound) raise Unprintable {
  guard v is Var(name, ty) else {
    raise Unprintable("binder is not a variable")
  }
  // the names the other variables free in body are printed under
  let clash = @kernel.frees(body)
    .iter()
    .any(u => {
      u != v &&
      (match bound.iter().find_first(b => b.0 == u) {
        Some((_, printed)) => printed
        None => if u is Var(n, _) { n } else { "" }
      }) ==
      name
    })
  // a binder named like a constant or an interface name binds a variable
  // that shadows it (term_syntax's binder_alias): T and F always, since the
  // syntax writes truth and falsity as true and false; any other
  // identifier when no constant in `body` is written so, since in the
  // binder's scope the name means the binder (a symbolic name that names a
  // constant cannot be written between backticks). A pattern's constant
  // names are constants, as in HOL, so a pattern variable named so is
  // renamed (`truth=false`)
  let truth = truth &&
    (
      name == "T" ||
      name == "F" ||
      (
        is_ident(name) &&
        is_constant_name(name) &&
        !self.writes_constant_as(body, name)
      )
    )
  // a binder with a symbolic name no identifier spells is written between
  // backticks (bound occurrences too); a free one has its op_ spelling
  let keyword = is_keyword_name(name)
  let writable = is_ident(name) || is_raw_name(name) || keyword
  let plain = writable && (truth || !is_constant_name(name))
  let printed = if plain {
    name
  } else if is_ident(name) || keyword {
    name + "'"
  } else {
    "v"
  }
  let printed = if clash || !plain {
    // A symbolic name takes no primes, so start with a fresh identifier.
    let base = if is_ident(printed) || is_keyword_name(printed) {
      printed
    } else {
      "v"
    }
    for name = base; self.names.contains(name) || is_constant_name(name); {
      continue name + "'"
    } nobreak {
      self.names.push(name)
      name
    }
  } else {
    printed
  }
  let s = self.name(printed) + " : " + print_type_in_term(ty)
  (s, bound.prepend((v, printed)))
}

///|
fn Printer::term(
  self : Printer,
  t : @kernel.Term,
  ctx : Int32,
  bound : Bound,
) -> String raise Unprintable {
  match t {
    Var(_, _) => self.variable(t, bound)
    Const("T", _) => "true"
    Const("F", _) => "false"
    Const("EMPTY", _) => self.annotated("{}", t)
    // an operator or binder that is not applied as the syntax spells it is
    // named like any symbolic constant (op_plus, op_tilde, ...)
    Const(_, _) => self.constant(t)
    Abs(v, body) => {
      let (b, inner) = self.bind(v, body, bound)
      wrap("(" + b + ") => " + self.term(body, EXPR, inner), EXPR, ctx)
    }
    Comb(_, _) => self.comb(t, ctx, bound)
  }
}

///|
fn Printer::comb(
  self : Printer,
  t : @kernel.Term,
  ctx : Int32,
  bound : Bound,
) -> String raise Unprintable {
  // only a numeral in canonical form is written in decimal
  if (try @basics.dest_numeral(t) catch {
      _ => None
    } noraise {
      n => Some(n)
    })
    is Some(n) &&
    canonical_numeral(t) {
    return @num.string_of_num(n)
  }
  let (head, args) = @basics.strip_comb(t)
  let args = args.to_array()
  let spelled = self.spelling(head)
  match (head, args) {
    (Const(q, _), [Abs(v, body)]) if q is ("forall" | "?") => {
      let sym = if q == "forall" { "∀" } else { "∃" }
      let (b, inner) = self.bind(v, body, bound)
      // the body is another quantifier or an infix expression
      let body_s = match body {
        Comb(Const(q2, _), Abs(_, _)) if q2 is ("forall" | "?") =>
          self.term(body, EXPR, inner)
        _ => self.term(body, IMPL, inner)
      }
      wrap(sym + " " + b + ", " + body_s, EXPR, ctx)
    }
    // a quantifier over a pattern, forall (a,b). e
    (Const(q, _), [Comb(Const("GABS", _), gabs)]) if q is ("forall" | "?") &&
      dest_pattern_abs(gabs) is Some((pat, vs, rhs)) => {
      let sym = if q == "forall" { "∀" } else { "∃" }
      let inner = self.bind_pattern(vs, rhs, bound, [pat, rhs])
      let p = self.term(pat, SIMPLE, inner)
      let ty = print_type_in_term(@kernel.type_of(pat))
      wrap(
        sym + " " + p + " : " + ty + ", " + self.term(rhs, IMPL, inner),
        EXPR,
        ctx,
      )
    }
    // a lambda over a pattern (\(a,b). e), a match or a function by
    // cases, applied to any further arguments
    _ if self.pattern_form(head, args, bound) is Some((s, used)) =>
      if used == args.length() {
        s
      } else {
        let rest = args[used:].to_owned().map(a => self.term(a, EXPR, bound))
        wrap(s + "(" + rest.join(", ") + ")", SIMPLE, ctx)
      }
    (Const(_, _), [x]) if spelled is ("~" | "--") => {
      let op = if spelled == "~" { "!" } else { "-" }
      wrap(op + self.term(x, PREFIX, bound), PREFIX, ctx)
    }
    (Const("COND", _), [c, a, b]) => {
      let s = "if " +
        self.term(c, IMPL, bound) +
        " { " +
        self.term(a, EXPR, bound) +
        " } else { " +
        self.term(b, EXPR, bound) +
        " }"
      wrap(s, EXPR, ctx)
    }
    (Const(",", _), [_, _]) => {
      let elems = []
      for r = t; r is Comb(Comb(Const(",", _), a), b); {
        elems.push(self.term(a, EXPR, bound))
        continue b
      } nobreak {
        elems.push(self.term(r, EXPR, bound))
      }
      "(" + elems.join(", ") + ")"
    }
    (Const("INSERT", _), [_, _]) if set_elements(t) is Some(items) =>
      "{" + items.map(x => self.term(x, EXPR, bound)).join(", ") + "}"
    // with no binders to list, only the implicit form can write it; a
    // comprehension applied to arguments ({x | P x} y) is written so too
    (Const("GSPEC", _), [Abs(g, body), ..]) if !(self.exact &&
      !(g is Var(n, _) && pvar_number(n) is Some(_))) &&
      comprehension(g, body) is Some((scoped, p, e)) &&
      (!scoped.is_empty() || implicit_binders(e, p, bound).is_empty()) => {
      let s = self.comprehension(scoped, p, e, bound)
      if args.length() == 1 {
        s
      } else {
        let rest = args[1:].to_owned().map(a => self.term(a, EXPR, bound))
        wrap(s + "(" + rest.join(", ") + ")", SIMPLE, ctx)
      }
    }
    (Const("CONS", _), [_, _]) if (try @basics.dest_list(t) catch {
        _ => None
      } noraise {
        l => Some(l)
      })
      is Some(items) =>
      "[" +
      items.to_array().map(x => self.term(x, EXPR, bound)).join(", ") +
      "]"
    (Const(_, _), [a, b]) if binary_op(spelled) is Some((op, level, right)) => {
      // comparisons associate to the left in MoonBit, but a chain such as
      // a == b == c (for (a = b) <=> c) misreads easily: parenthesize them
      let (lctx, rctx) = if level == CMP {
        (level + 1, level + 1)
      } else if right {
        (level + 1, level)
      } else {
        (level, level + 1)
      }
      let s = self.term(a, lctx, bound) +
        " " +
        op +
        " " +
        self.term(b, rctx, bound)
      wrap(s, level, ctx)
    }
    _ => {
      let h = self.term(head, SIMPLE, bound)
      let s = h +
        "(" +
        args.map(a => self.term(a, EXPR, bound)).join(", ") +
        ")"
      wrap(s, SIMPLE, ctx)
    }
  }
}

///|
/// The pattern, the variables it binds and the body of a lambda over a
/// pattern, GABS applied to `gabs`: GABS (\f. ∀ vs. GEQ (f pat) body), as
/// elaboration builds it.
fn dest_pattern_abs(
  gabs : @kernel.Term,
) -> (@kernel.Term, Array[@kernel.Term], @kernel.Term)? {
  guard gabs is Abs(f, b) else { return None }
  let vs = []
  let b = for b = b; b is Comb(Const("forall", _), Abs(v, inner)); {
    vs.push(v)
    continue inner
  } nobreak {
    b
  }
  guard b is Comb(Comb(Const("GEQ", _), Comb(g, pat)), body) && g == f else {
    return None
  }
  if @kernel.vfree_in(f, pat) || @kernel.vfree_in(f, body) {
    return None
  }
  Some((pat, vs, body))
}

///|
/// A pattern-match clause, as HOL's parser builds it (pmk_pattern):
/// \x y. ∃ vs. _UNGUARDED_PATTERN (GEQ pat x) (GEQ body y), or with
/// _GUARDED_PATTERN and a guard: its pattern, variables, guard and body.
fn clause(
  c : @kernel.Term,
) -> (@kernel.Term, Array[@kernel.Term], @kernel.Term?, @kernel.Term)? {
  guard c is Abs(x, Abs(y, b)) else { return None }
  let vs = []
  let b = for b = b; b is Comb(Const("?", _), Abs(v, inner)); {
    vs.push(v)
    continue inner
  } nobreak {
    b
  }
  match b {
    Comb(
      Comb(Const("_UNGUARDED_PATTERN", _), Comb(Comb(Const("GEQ", _), pat), x1)),
      Comb(Comb(Const("GEQ", _), body), y1),
    ) if x1 == x && y1 == y => Some((pat, vs, None, body))
    Comb(
      Comb(
        Comb(Const("_GUARDED_PATTERN", _), Comb(Comb(Const("GEQ", _), pat), x1)),
        g,
      ),
      Comb(Comb(Const("GEQ", _), body), y1),
    ) if x1 == x && y1 == y => Some((pat, vs, Some(g), body))
    _ => None
  }
}

///|
/// The clauses of a _SEQPATTERN chain, nested to the right.
fn clauses(
  t : @kernel.Term,
) -> Array[(@kernel.Term, Array[@kernel.Term], @kernel.Term?, @kernel.Term)]? {
  let arms = []
  let t = for t = t; t is Comb(Comb(Const("_SEQPATTERN", _), a), rest); {
    guard clause(a) is Some(arm) else { return None }
    arms.push(arm)
    continue rest
  } nobreak {
    t
  }
  guard clause(t) is Some(arm) else { return None }
  arms.push(arm)
  Some(arms)
}

///|
/// `head` applied to the first of `args` it takes, written as a lambda over
/// a pattern (`fn { (a, b) => e }`), a match (`match e { p => a; ... }`) or
/// a function by cases (`fn { p => a; q => b }`), and how many it takes.
fn Printer::pattern_form(
  self : Printer,
  head : @kernel.Term,
  args : Array[@kernel.Term],
  bound : Bound,
) -> (String, Int32)? raise Unprintable {
  match (head, args) {
    (Const("GABS", _), [a, ..]) =>
      match dest_pattern_abs(a) {
        Some((pat, vs, rhs)) =>
          Some(("fn { " + self.arm(pat, vs, None, rhs, bound) + " }", 1))
        None => None
      }
    (Const("_MATCH", _), [e, cs, ..]) =>
      match clauses(cs) {
        Some(arms) =>
          Some(
            (
              "match " +
              self.term(e, IMPL, bound) +
              " { " +
              self.arms(arms, bound) +
              " }",
              2,
            ),
          )
        None => None
      }
    // with one arm and no guard, fn { ... } is the lambda over the pattern
    (Const("_FUNCTION", _), [cs, ..]) =>
      match clauses(cs) {
        Some(arms) if !(arms is [(_, _, None, _)]) =>
          Some(("fn { " + self.arms(arms, bound) + " }", 1))
        _ => None
      }
    _ => None
  }
}

///|
/// Whether a variable named `name` occurs in `t`, free or bound.
fn names_variable(t : @kernel.Term, name : String) -> Bool {
  match t {
    Var(n, _) => n == name
    Const(_, _) => false
    Comb(f, x) => names_variable(f, name) || names_variable(x, name)
    Abs(v, b) => names_variable(v, name) || names_variable(b, name)
  }
}

///|
/// `bound` with its first `n` bindings' symbolic names spelt op_, as a
/// pattern or an implicit set binder reads them (the backticks are for the
/// binders that have no other spelling, which read an op_ name literally),
/// unless that name is taken: printed for another binding in scope, or the
/// name of any variable in `scope`, free or bound (it would be captured,
/// read as the other variable, or force a binder there to be renamed);
/// then the backticks stay.
fn op_spelled(bound : Bound, n : Int32, scope : Array[@kernel.Term]) -> Bound {
  let bs = bound.to_array()
  let n = if n < bs.length() { n } else { bs.length() }
  for i in 0..<n {
    let (v, printed) = bs[i]
    if !is_ident(printed) && is_raw_name(printed) {
      match @grammar.escape(printed) {
        Some(e) => {
          let taken = bs.iter().any(b => b.1 == e) ||
            scope.iter().any(t => names_variable(t, e))
          if !taken {
            bs[i] = (v, e)
          }
        }
        None => ()
      }
    }
  }
  @list.List(bs)
}

///|
/// `bound` with a pattern's variables `vs` bound over `body` (all that the
/// pattern scopes over, its guard included, is `scope`). Annotating every
/// constant, the variables are written with their type where they first
/// occur in the pattern.
fn Printer::bind_pattern(
  self : Printer,
  vs : Array[@kernel.Term],
  body : @kernel.Term,
  bound : Bound,
  scope : Array[@kernel.Term],
) -> Bound raise Unprintable {
  let mut inner = bound
  for v in vs {
    inner = self.bind(v, body, inner, truth=false).1
  }
  inner = op_spelled(inner, vs.length(), scope)
  if self.all_constants {
    self.untyped.append(vs.mapi((i, v) => (v, bound.length() + i + 1)))
  }
  inner
}

///|
/// An arm `pat => body` (`pat if guard => body`), its pattern binding `vs`.
fn Printer::arm(
  self : Printer,
  pat : @kernel.Term,
  vs : Array[@kernel.Term],
  guard_ : @kernel.Term?,
  body : @kernel.Term,
  bound : Bound,
) -> String raise Unprintable {
  let scope = match guard_ {
    Some(g) => [pat, g, body]
    None => [pat, body]
  }
  let inner = self.bind_pattern(vs, body, bound, scope)
  let p = self.term(pat, IMPL, inner)
  // a variable the pattern binds occurs in it, so these marks are used
  for i in 0..<vs.length() {
    match self.untyped.search((vs[i], bound.length() + i + 1)) {
      Some(j) => self.untyped.remove(j) |> ignore
      None => ()
    }
  }
  let g = match guard_ {
    Some(g) => " if " + self.term(g, IMPL, inner)
    None => ""
  }
  p + g + " => " + self.term(body, EXPR, inner)
}

///|
/// Arms separated by `; `.
fn Printer::arms(
  self : Printer,
  arms : Array[(@kernel.Term, Array[@kernel.Term], @kernel.Term?, @kernel.Term)],
  bound : Bound,
) -> String raise Unprintable {
  arms.map(a => self.arm(a.0, a.1, a.2, a.3, bound)).join("; ")
}

///|
/// Whether the numeral `t` (one `dest_numeral` reads) is in the form
/// `mk_numeral` builds: NUMERAL _0, or bits with no leading zero (the bit
/// applied to _0 is BIT1). Written here so that the term syntax depends on
/// nothing loaded after the parser (nums), which every package with
/// quotations may use.
fn canonical_numeral(t : @kernel.Term) -> Bool {
  guard t is Comb(Const("NUMERAL", _), bits) else { return false }
  for b = bits, leading_zero = false {
    match b {
      Comb(Const("BIT0", _), rest) => continue rest, true
      Comb(Const("BIT1", _), rest) => continue rest, false
      Const("_0", _) => break !leading_zero
      _ => break false
    }
  }
}

///|
/// The elements of `{a, b, ...}`: INSERT a (INSERT b ... EMPTY).
fn set_elements(t : @kernel.Term) -> Array[@kernel.Term]? {
  let items = []
  for r = t; r is Comb(Comb(Const("INSERT", _), a), rest); {
    items.push(a)
    continue rest
  } nobreak {
    if r is Const("EMPTY", _) {
      Some(items)
    } else {
      None
    }
  }
}

///|
/// A set comprehension GSPEC (\g. ?xs. SETSPEC g p e): (each x with the
/// body it scopes, p, e).
fn comprehension(
  g : @kernel.Term,
  body : @kernel.Term,
) -> (Array[(@kernel.Term, @kernel.Term)], @kernel.Term, @kernel.Term)? {
  let xs = []
  let b = for b = body; b is Comb(Const("?", _), Abs(x, inner)); {
    xs.push((x, inner))
    continue inner
  } nobreak {
    b
  }
  guard b is Comb(Comb(Comb(Const("SETSPEC", _), g2), p), e) && g2 == g else {
    return None
  }
  if xs.iter().any(x => x.0 == g) ||
    @kernel.frees(p).contains(g) ||
    @kernel.frees(e).contains(g) {
    return None
  }
  Some((xs, p, e))
}

///|
/// The variables HOL's `{e | p}` binds: those free in both, or all those of
/// `e` when it has at most one or `p` has none (@preterm.pmk_setabs; a
/// variable named like a constant or a numeral reads as that).
fn implicit_binders(
  e : @kernel.Term,
  p : @kernel.Term,
  bound : Bound,
) -> Array[@kernel.Term] {
  // a variable reads as a constant or numeral by the name it is printed
  // under (a binder in scope may be renamed)
  fn printed(v : @kernel.Term) -> String {
    match bound.iter().find_first(b => b.0 == v) {
      Some((_, n)) => n
      None => if v is Var(n, _) { n } else { "" }
    }
  }
  fn vars(t : @kernel.Term) -> Array[@kernel.Term] {
    @kernel.frees(t)
    .to_array()
    .filter(v => {
      let n = printed(v)
      !is_constant_name(n) && !n.to_array().iter().all(c => c is ('0'..<='9'))
    })
  }
  let fvs = vars(e)
  let bvs = vars(p)
  if fvs.length() <= 1 || bvs.is_empty() {
    fvs
  } else {
    fvs.filter(v => bvs.contains(v))
  }
}

///|
/// n for a GEN%PVAR name `GEN%PVAR%n`.
fn pvar_number(name : String) -> Int32? {
  guard name.strip_prefix("GEN%PVAR%") is Some(digits) &&
    !digits.is_empty() &&
    digits.iter().all(c => c is ('0'..<='9')) else {
    return None
  }
  let mut number = 0
  for c in digits {
    number = number * 10 + (c.to_int() - '0'.to_int())
  }
  Some(number)
}

///|
/// `{e | p}` when HOL's rule binds exactly `xs` (in order), else
/// `{e | x : A, y : B | p}`.
fn Printer::comprehension(
  self : Printer,
  scoped : Array[(@kernel.Term, @kernel.Term)],
  p : @kernel.Term,
  e : @kernel.Term,
  bound : Bound,
) -> String raise Unprintable {
  let xs = scoped.map(x => x.0)
  let mut inner = bound
  let binders = []
  let mut renamed = false
  for x in scoped {
    let (b, next) = self.bind(x.0, x.1, inner)
    if next.head() is Some((_, printed)) && x.0 is Var(n, _) && printed != n {
      renamed = true
    }
    binders.push(b)
    inner = next
  }
  if !renamed && implicit_binders(e, p, inner) == xs {
    // each binder is written with its type where it first occurs in e,
    // as {e | p} reads it (a symbolic one spelt op_)
    let inner = op_spelled(inner, xs.length(), [e, p])
    let marks = xs.mapi((i, x) => (x, bound.length() + i + 1))
    let typed_before = self.typed_free.length()
    self.untyped.append(marks)
    let e_s = self.term(e, EXPR, inner)
    let p_s = self.term(p, EXPR, inner)
    let unused = marks.filter(m => self.untyped.contains(m))
    for m in marks {
      match self.untyped.search(m) {
        Some(i) => self.untyped.remove(i) |> ignore
        None => ()
      }
    }
    // a binder that only an inner binding of the same variable shows would
    // read back with no type: write the binders out instead
    if !unused.is_empty() {
      // the free variables that attempt wrote with their type are written
      // with it again
      while self.typed_free.length() > typed_before {
        self.typed_free.pop() |> ignore
      }
      return "{" +
        self.term(e, EXPR, inner) +
        " | " +
        binders.join(", ") +
        " | " +
        self.term(p, EXPR, inner) +
        "}"
    }
    "{" + e_s + " | " + p_s + "}"
  } else {
    "{" +
    self.term(e, EXPR, inner) +
    " | " +
    binders.join(", ") +
    " | " +
    self.term(p, EXPR, inner) +
    "}"
  }
}

///|
/// `t` in the term syntax: `parse_term(print_term(t))` is `t` again, up to
/// the names of bound variables and invented type variables (`same_term`).
pub fn print_term(t : @kernel.Term) -> String raise Unprintable {
  print_term_with(t)
}

///|
/// `t` in the term syntax as read in the context `env` (variables with
/// their types, as `parse_term_in_context` takes): its free variables the
/// context gives the same type are written without one. With `exact`, the
/// reading has the same bound variable names, not just the same term up to
/// renaming them.
pub fn print_term_in_context(
  env : @list.List[(String, @preterm.Pretype)],
  t : @kernel.Term,
  exact~ : Bool = false,
) -> String raise Unprintable {
  let s = print_term_with(t, exact~, context=env)
  // the printed reading is t up to bound variable names: exactly t, but
  // for the names of invented type variables
  if exact {
    let read = @preterm.with_pgen_counter_restored(() => {
      parse_term_in_context(env, s)
    }) catch {
      _ => raise Unprintable("term that does not read back")
    }
    if canonical_invented(read) != canonical_invented(t) {
      raise Unprintable("term whose bound variables would be renamed")
    }
  }
  s
}

///|
fn print_term_with(
  t : @kernel.Term,
  exact~ : Bool = false,
  context~ : @list.List[(String, @preterm.Pretype)] = @list.List([]),
) -> String raise Unprintable {
  // the free variables the context types, read as bound around the term
  let outer : Bound = @kernel.frees(t)
    .filter(v => {
      guard v is Var(name, ty) else { return false }
      match context.iter().find_first(p => p.0 == name) {
        Some((_, pty)) =>
          try @preterm.type_of_pretype(pty) == ty catch {
            _ => false
          }
        None => false
      }
    })
    .map(v => (v, if v is Var(name, _) { name } else { "" }))
  let vars = @basics.variables(t).to_array()
  let fixed = vars
    .map(v => @kernel.tyvars(@kernel.type_of(v)))
    .fold(init=@list.List([]), (acc, l) => acc.concat(l))
  // names chosen through the view the term syntax reads them with; the
  // readings are checked outside it (reads_as), under both resolutions
  fn print(overloads : Bool, all_constants : Bool) -> String raise Unprintable {
    let names = vars.map(v => if v is Var(n, _) { n } else { "" })
    with_fixed_interface(() => {
      {
        typed_free: [],
        fixed,
        all_constants,
        overloads,
        names,
        exact,
        untyped: [],
      }.term(t, EXPR, outer)
    }) catch {
      Unprintable(_) as e => raise e
      e => raise Unprintable("term: " + e.to_string())
    }
  }
  // The most readable spelling that reads back as `t`: overloaded names
  // where they resolve to the same constants, and types only where the
  // variables' types do not pin a constant's type down (they do only where
  // they are connected to it, so the reading is checked).
  let mut first_error : Unprintable? = None
  let mut printed = false
  for overloads in [true, false] {
    for all_constants in [false, true] {
      let s = print(overloads, all_constants) catch {
        e => {
          if first_error is None {
            first_error = Some(e)
          }
          continue
        }
      }
      printed = true
      if reads_as(s, t, context) {
        return s
      }
    }
  }
  match first_error {
    Some(e) if !printed => raise e
    _ => raise Unprintable("term whose types the syntax cannot pin down")
  }
}

///|
/// n for an invented type variable `?n`.
fn invented_number(name : String) -> Int64 {
  let mut n = 0L
  for c in name[1:] {
    guard c is ('0'..<='9') else { return -1L }
    n = n * 10L + (c.to_int() - '0'.to_int()).to_int64()
  }
  n
}

///|
/// `t` with its invented type variables (`?n`) renamed in the order
/// `type_vars_in_term` lists them (those numbered `from` or more): holes in
/// the text read back as fresh ones.
fn canonical_invented(t : @kernel.Term, from~ : Int64 = 0L) -> @kernel.Term {
  let theta = []
  for ty in @kernel.type_vars_in_term(t) {
    if ty is Tyvar(name) &&
      name.has_prefix("?") &&
      invented_number(name) >= from {
      // not of the form ?k, which a type variable kept as it is may have
      theta.push((@kernel.mk_vartype("?\u{0}\{theta.length()}"), ty))
    }
  }
  @kernel.inst(@list.List(theta), t)
}

///|
/// Whether `a` and `b` are the same term up to the names of bound variables
/// and of invented type variables (the round trip of `print_term`).
pub fn same_term(a : @kernel.Term, b : @kernel.Term) -> Bool {
  @basics.aconv(canonical_invented(a), canonical_invented(b))
}

///|
/// `s` read now, without advancing the GEN%PVAR counter, and how many
/// GEN%PVAR names it took.
fn reread(s : String) -> (@kernel.Term, Int32) raise {
  @preterm.with_pgen_counter_restored(() => {
    let start = @preterm.pgen_count()
    let t = elaborate(s)
    (t, @preterm.pgen_count() - start)
  })
}

///|
fn reads_as(
  s : String,
  t : @kernel.Term,
  context : @list.List[(String, @preterm.Pretype)],
) -> Bool {
  fn read() -> @kernel.Term raise {
    if context.is_empty() {
      reread(s).0
    } else {
      @preterm.with_pgen_counter_restored(() => {
        parse_term_in_context(context, s)
      })
    }
  }
  // under the live interface and the fixed view alike (resolution.mbt)
  try
    same_term(with_resolution(false, read), t) &&
    same_term(with_resolution(true, read), t)
  catch {
    _ => false
  }
}
