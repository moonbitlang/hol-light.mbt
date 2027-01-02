// Hand port of theorems.ml's DESTRUCT_TAC, FIX_TAC, INTRO_TAC and HYP_TAC
// block (self-contained tokenizer and recursive-descent parser for
// destruct/intro/fix/hyp patterns).

///|
using @kernel {type Term, type Thm}

///|
using @list {type List}

///|
using @tactics {
  type Tactic,
  type ThmTactic,
  type ThmTactical,
  type Goal,
  type Goalstate,
}

///|
let swap_forall_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "SWAP_FORALL_CONV",
)

///|
let and_forall_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "AND_FORALL_CONV",
)

///|
let right_imp_forall_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new(
  "RIGHT_IMP_FORALL_CONV",
)

///|
/// The block's load-time work, in upstream order (`let ... and ...`).
fn destruct_setup() -> Unit raise {
  swap_forall_conv_c.set(@simp.rewr_conv(thm_store.get("SWAP_FORALL_THM")))
  and_forall_conv_c.set(
    @simp.gen_rewrite_conv(
      c => c,
      @list.singleton(thm_store.get("AND_FORALL_THM")),
    ),
  )
  right_imp_forall_conv_c.set(
    @simp.gen_rewrite_conv(
      c => c,
      @list.singleton(thm_store.get("RIGHT_IMP_FORALL_THM")),
    ),
  )
}

///|
/// `PURE_GEN_TAC`: like GEN_TAC, but fails instead of priming a variable
/// that occurs free in the context.
fn pure_gen_tac(g : Goal) -> Goalstate raise {
  let (asl, w) = g
  let r = try {
    let x = @basics.dest_forall(w).0
    let avoids = @lib.itlist(
      (p : (String, Thm), acc) => @lib.union(@basics.thm_frees(p.1), acc),
      asl,
      @kernel.frees(w),
    )
    if avoids.contains(x) {
      raise Failure("")
    }
    @tactics.x_gen_tac(x)(g)
  } catch {
    Failure(_) => raise Failure("PURE_GEN_TAC")
    e => raise e
  }
  r
}

///|
/// `NAME_GEN_TAC s`: X_GEN_TAC with a variable of the right type named `s`.
fn name_gen_tac(s : String) -> Tactic {
  gl => {
    let ty = @kernel.dest_var(@basics.dest_forall(gl.1).0).1
    @tactics.x_gen_tac(@kernel.mk_var(s, ty))(gl)
  }
}

///|
/// `OBTAIN_THEN v`
fn obtain_then(v : String) -> ThmTactical {
  ttac => {
    th => {
      let ty = @kernel.dest_var(@basics.dest_exists(@kernel.concl(th)).0).1
      @tactics.x_choose_then(@kernel.mk_var(v, ty))(ttac)(th)
    }
  }
}

///|
/// `CONJ_LIST_TAC`
fn conj_list_tac(tacs : List[Tactic]) -> Tactic raise {
  @lib.end_itlist(
    (t1, t2) => @tactics.thenl(@tactics.conj_tac, @list.List([t1, t2])),
    tacs,
  )
}

///|
/// `NUM_DISJ_TAC n`
fn num_disj_tac(n : Int32) -> Tactic raise {
  if n <= 0 {
    raise Failure("NUM_DISJ_TAC")
  }
  // `REPLICATE_TAC (n-1) DISJ2_TAC THEN REPEAT DISJ1_TAC`
  let r = @tactics.repeat_tac(@tactics.disj1_tac)
  @tactics.then_tac(@tactics.replicate_tac(n - 1, @tactics.disj2_tac), r)
}

///|
/// `NAME_PULL_FORALL_CONV s`: pull the quantifier of variable `s` out.
fn name_pull_forall_conv(s : String) -> @equal.Conv {
  fn pull_forall(tm : Term) -> Thm raise {
    if @basics.is_forall(tm) {
      if @printer.name_of(@basics.dest_forall(tm).0) == s {
        @kernel.refl(tm)
      } else {
        @equal.thenc(@equal.binder_conv(pull_forall), swap_forall_conv_c.get())(
          tm,
        )
      }
    } else if @basics.is_imp(tm) {
      @equal.thenc(@equal.rand_conv(pull_forall), right_imp_forall_conv_c.get())(
        tm,
      )
    } else if @basics.is_conj(tm) {
      @equal.thenc(@equal.binop_conv(pull_forall), and_forall_conv_c.get())(tm)
    } else {
      raise Failure("")
    }
  }

  pull_forall
}

// ---------------------------------------------------------------------------
// Local tokenizer and recursive-descent parser for destruct/intro/fix/hyp
// patterns.
// ---------------------------------------------------------------------------

///|
#derive(Eq)
priv enum PatternToken {
  Ident(String)
  Resword(String)
}

///|
/// Reserved words matching the HOL lexer (`//` is handled separately as a
/// line comment).
fn is_pattern_reserved_word(n : String) -> Bool {
  n
  is ("("
  | ")"
  | "["
  | "]"
  | "{"
  | "}"
  | ":"
  | ";"
  | "."
  | "|"
  | "let"
  | "in"
  | "and"
  | "if"
  | "then"
  | "else"
  | "match"
  | "with"
  | "function"
  | "->"
  | "when")
}

///|
fn is_ascii_char(s : String, i : Int32, c : Char) -> Bool {
  i < s.length() && s.code_unit_at(i).to_int() == c.to_int()
}

///|
fn is_ascii_class(s : String, i : Int32, pred : (String) -> Bool) -> Bool {
  if i >= s.length() {
    return false
  }
  let cu = s.code_unit_at(i).to_int()
  cu < 128 && pred(cu.unsafe_to_char().to_string())
}

///|
fn scan_run(s : String, i : Int32, pred : (String) -> Bool) -> Int32 {
  for j = i; is_ascii_class(s, j, pred); {
    continue j + 1
  } nobreak {
    j
  }
}

///|
fn scan_underscores(s : String, i : Int32) -> Int32 {
  for j = i; is_ascii_char(s, j, '_'); {
    continue j + 1
  } nobreak {
    j
  }
}

///|
fn scan_simple_ident(s : String, i : Int32) -> Int32 {
  let j = scan_run(s, i, @printer.isalnum)
  if j > i {
    j
  } else {
    scan_run(s, i, @printer.issymb)
  }
}

///|
fn scan_undertail(s : String, i : Int32) -> Int32 {
  let j = scan_underscores(s, i)
  if j == i {
    i
  } else {
    scan_simple_ident(s, j)
  }
}

///|
fn scan_ident(s : String, i : Int32) -> Int32 {
  let first = scan_undertail(s, i)
  let first = if first > i { first } else { scan_simple_ident(s, i) }
  if first == i {
    return i
  }
  for j = first {
    let k = scan_undertail(s, j)
    if k > j {
      continue k
    } else {
      break j
    }
  }
}

///|
fn tokenize_pattern(s : String) -> Array[PatternToken] raise {
  let n = s.length()
  let toks : Array[PatternToken] = []
  for i = 0 {
    let j = scan_run(s, i, @printer.isspace)
    if j == n {
      break toks
    }
    let k = if is_ascii_class(s, j, @printer.isbra) {
      j + 1
    } else {
      let sep_end = scan_run(s, j, @printer.issep)
      if sep_end > j {
        sep_end
      } else {
        scan_ident(s, j)
      }
    }
    if k == j {
      raise Failure("Unparsed input")
    }
    let raw = s[j:k].to_owned()
    if raw == "//" {
      let end = for m in k..<n {
        if is_ascii_char(s, m, '\n') {
          break m
        }
      } nobreak {
        n
      }
      continue end
    }
    if raw == "!" {
      raise Failure("'!' notation has been removed; use 'forall'")
    }
    let tok = if is_pattern_reserved_word(raw) {
      Resword(raw)
    } else {
      Ident(raw)
    }
    toks.push(tok)
    continue k
  }
}

///|
priv struct PatternParser {
  tokens : Array[PatternToken]
  mut pos : Int32
}

///|
fn PatternParser::new(tokens : Array[PatternToken]) -> PatternParser {
  { tokens, pos: 0, }
}

///|
fn PatternParser::is_eof(self : PatternParser) -> Bool {
  self.pos >= self.tokens.length()
}

///|
fn PatternParser::peek(self : PatternParser) -> PatternToken? {
  if self.pos < self.tokens.length() {
    Some(self.tokens[self.pos])
  } else {
    None
  }
}

///|
fn PatternParser::eat(self : PatternParser, expected : PatternToken) -> Bool {
  if self.peek() == Some(expected) {
    self.pos += 1
    true
  } else {
    false
  }
}

///|
fn PatternParser::parse_ident_if(
  self : PatternParser,
  pred : (String) -> Bool,
) -> String? {
  match self.peek() {
    Some(Ident(s)) if pred(s) => {
      self.pos += 1
      Some(s)
    }
    _ => None
  }
}

///|
fn PatternParser::parse_label(self : PatternParser) -> String? {
  self.parse_ident_if(@printer.isalnum)
}

///|
fn PatternParser::parse_var(self : PatternParser) -> String? {
  self.parse_ident_if(@printer.isalpha)
}

// ---------------------------------------------------------------------------
// FIX_TAC patterns.
// ---------------------------------------------------------------------------

///|
fn fix_var(v : String) -> Tactic {
  @tactics.then_tac(@tactics.conv_tac(name_pull_forall_conv(v)), g => {
    pure_gen_tac(g)
  })
}

///|
fn fix_rename(u : String, old_name : String?) -> Tactic {
  match old_name {
    Some(v) =>
      @tactics.then_tac(
        @tactics.conv_tac(name_pull_forall_conv(v)),
        name_gen_tac(u),
      )
    None => name_gen_tac(u)
  }
}

///|
/// `[` var (`/` var)? `]`
fn PatternParser::parse_fix_rename(self : PatternParser) -> Tactic? {
  let saved = self.pos
  if !self.eat(Resword("[")) {
    return None
  }
  guard self.parse_var() is Some(u) else {
    self.pos = saved
    return None
  }
  let mut old_name : String? = None
  let slash_saved = self.pos
  if self.eat(Ident("/")) {
    match self.parse_var() {
      Some(v) => old_name = Some(v)
      None => self.pos = slash_saved
    }
  }
  if !self.eat(Resword("]")) {
    self.pos = saved
    return None
  }
  Some(fix_rename(u, old_name))
}

///|
fn PatternParser::parse_fix(self : PatternParser) -> Tactic {
  let tacs : Array[Tactic] = []
  while true {
    if self.parse_fix_rename() is Some(tac) {
      tacs.push(tac)
    } else if self.parse_var() is Some(v) {
      tacs.push(fix_var(v))
    } else {
      break
    }
  }
  let tac = @tactics.every(@list.List(tacs))
  if self.eat(Ident("*")) {
    @tactics.then_tac(tac, @tactics.repeat_tac(@tactics.gen_tac))
  } else {
    tac
  }
}

// ---------------------------------------------------------------------------
// DESTRUCT_TAC patterns.
// ---------------------------------------------------------------------------

///|
/// `OBTAINL_THEN = EVERY_TCL o map OBTAIN_THEN`
fn obtainl_then(vs : List[String]) -> ThmTactical {
  @tactics.every_tcl(vs.map(obtain_then))
}

///|
fn PatternParser::parse_destruct(self : PatternParser) -> ThmTactic? raise {
  self.parse_disj()
}

///|
fn PatternParser::parse_disj(self : PatternParser) -> ThmTactic? raise {
  guard self.parse_conj() is Some(first) else { return None }
  let ttacs = [first]
  while self.eat(Resword("|")) {
    match self.parse_conj() {
      Some(ttac) => ttacs.push(ttac)
      None => raise Failure("Disjunction expected")
    }
  }
  Some(@lib.end_itlist(@tactics.disj_cases_then2, @list.List(ttacs)))
}

///|
fn PatternParser::parse_conj(self : PatternParser) -> ThmTactic? raise {
  guard self.parse_atom() is Some(first) else { return None }
  let ttacs = [first]
  while self.parse_atom() is Some(ttac) {
    ttacs.push(ttac)
  }
  Some(@lib.end_itlist(@tactics.conjuncts_then2, @list.List(ttacs)))
}

///|
fn PatternParser::parse_obtain(self : PatternParser) -> ThmTactic? raise {
  let saved = self.pos
  if !self.eat(Ident("@")) {
    return None
  }
  guard self.parse_var() is Some(first_var) else {
    self.pos = saved
    return None
  }
  let vars = [first_var]
  while self.parse_var() is Some(v) {
    vars.push(v)
  }
  if !self.eat(Resword(".")) {
    self.pos = saved
    return None
  }
  guard self.parse_destruct() is Some(body) else {
    self.pos = saved
    return None
  }
  Some(obtainl_then(@list.List(vars))(body))
}

///|
fn PatternParser::parse_atom(self : PatternParser) -> ThmTactic? raise {
  if self.parse_obtain() is Some(ttac) {
    return Some(ttac)
  }
  match self.peek() {
    Some(Ident("_")) => {
      self.pos += 1
      return Some(_ => @tactics.all_tac)
    }
    Some(Ident("+")) => {
      self.pos += 1
      return Some(th => @tactics.mp_tac(th))
    }
    Some(Ident(s)) if @printer.isalnum(s) => {
      self.pos += 1
      return Some(th => @tactics.label_tac(s, th))
    }
    _ => ()
  }
  let saved = self.pos
  if !self.eat(Resword("(")) {
    return None
  }
  guard self.parse_destruct() is Some(inner) else {
    self.pos = saved
    return None
  }
  if !self.eat(Resword(")")) {
    self.pos = saved
    return None
  }
  Some(inner)
}

// ---------------------------------------------------------------------------
// INTRO_TAC patterns.
// ---------------------------------------------------------------------------

///|
fn PatternParser::parse_number(self : PatternParser) -> Int32? raise {
  match self.peek() {
    Some(Ident(s)) => {
      let n = @lib.check(n => 1 <= n, @lib.int_of_string(s)) catch {
        Failure(_) => return None
        e => raise e
      }
      self.pos += 1
      Some(n)
    }
    _ => None
  }
}

///|
fn PatternParser::parse_prefix_item(self : PatternParser) -> Tactic? raise {
  if self.eat(Ident("forall")) {
    return Some(self.parse_fix())
  }
  match self.parse_destruct() {
    Some(ttac) => Some(@tactics.disch_then(ttac))
    None => None
  }
}

///|
fn PatternParser::parse_prefix(self : PatternParser) -> Array[Tactic] raise {
  guard self.parse_prefix_item() is Some(first) else { return [] }
  let tacs = [first]
  while self.eat(Resword(";")) {
    match self.parse_prefix_item() {
      Some(tac) => tacs.push(tac)
      None => raise Failure("Prefix intro pattern expected")
    }
  }
  tacs
}

///|
fn PatternParser::parse_intro(self : PatternParser) -> Tactic raise {
  let tacs = self.parse_prefix()
  if self.parse_postfix() is Some(post) {
    tacs.push(post)
  }
  @tactics.every(@list.List(tacs))
}

///|
fn PatternParser::parse_postfix(self : PatternParser) -> Tactic? raise {
  match self.parse_conj_postfix() {
    Some(tac) => Some(tac)
    None => self.parse_disj_postfix()
  }
}

///|
fn PatternParser::parse_conj_postfix(self : PatternParser) -> Tactic? raise {
  let saved = self.pos
  if !self.eat(Resword("{")) {
    return None
  }
  let branches = [self.parse_intro()]
  while self.eat(Ident("&")) {
    branches.push(self.parse_intro())
  }
  if !self.eat(Resword("}")) {
    self.pos = saved
    return None
  }
  Some(conj_list_tac(@list.List(branches)))
}

///|
fn PatternParser::parse_disj_postfix(self : PatternParser) -> Tactic? raise {
  let saved = self.pos
  if !self.eat(Ident("#")) {
    return None
  }
  guard self.parse_number() is Some(n) else {
    self.pos = saved
    return None
  }
  let disj_tac = num_disj_tac(n)
  let rest_tac = self.parse_intro()
  Some(@tactics.then_tac(disj_tac, rest_tac))
}

// ---------------------------------------------------------------------------
// HYP_TAC patterns.
// ---------------------------------------------------------------------------

///|
fn PatternParser::parse_hyp(
  self : PatternParser,
  rule : (Thm) -> Thm raise,
) -> Tactic? raise {
  guard self.parse_label() is Some(lbl) else { return None }
  let saved = self.pos
  let action : ((String, ThmTactic) -> Tactic)? = match self.peek() {
    Some(Resword(":")) => {
      self.pos += 1
      Some((s, ttac) => @tactics.remove_then(s, ttac))
    }
    Some(Resword("->")) => {
      self.pos += 1
      Some((s, ttac) => @tactics.use_then(s, ttac))
    }
    _ => None
  }
  match action {
    Some(act) =>
      match self.parse_destruct() {
        Some(tac) => Some(act(lbl, th => tac(rule(th))))
        None => {
          self.pos = saved
          Some(
            @tactics.remove_then(lbl, th => @tactics.label_tac(lbl, rule(th))),
          )
        }
      }
    None =>
      Some(@tactics.remove_then(lbl, th => @tactics.label_tac(lbl, rule(th))))
  }
}

// ---------------------------------------------------------------------------
// The tactics.
// ---------------------------------------------------------------------------

///|
/// `DESTRUCT_TAC s`: destruct a theorem by a pattern such as
/// `@x. a b | c` (obtain, conjunction, disjunction, labels).
pub fn destruct_tac(s : String) -> ThmTactic raise {
  let parser = PatternParser::new(tokenize_pattern(s))
  guard parser.parse_destruct() is Some(tac) else {
    raise Failure("Destruct pattern expected")
  }
  if parser.is_eof() {
    tac
  } else {
    raise Failure("Garbage after destruct pattern")
  }
}

///|
/// `INTRO_TAC s`: introduce universals and antecedents by a pattern.
pub fn intro_tac(s : String) -> Tactic raise {
  let parser = PatternParser::new(tokenize_pattern(s))
  let tac = parser.parse_intro()
  if parser.is_eof() {
    tac
  } else {
    raise Failure("Garbage after intro pattern")
  }
}

///|
/// `FIX_TAC s`: introduce universals by name (`[a/b]` renames, `*` all).
pub fn fix_tac(s : String) -> Tactic raise {
  let parser = PatternParser::new(tokenize_pattern(s))
  let tac = parser.parse_fix()
  if parser.is_eof() {
    tac
  } else {
    raise Failure("FIX_TAC: invalid pattern")
  }
}

///|
/// `HYP_TAC s rule`: apply `rule` to labelled assumptions by a pattern.
pub fn hyp_tac(s : String, rule : (Thm) -> Thm raise) -> Tactic raise {
  let parser = PatternParser::new(tokenize_pattern(s))
  match parser.parse_hyp(rule) {
    Some(tac) if parser.is_eof() => tac
    _ => raise Failure("HYP_TAC: invalid pattern")
  }
}
