// ===========================================================================
// Self-contained lexer and single-pass bidirectional parser for `.holi`
// theory interfaces.
//
// Runs entirely outside `kernel/`: constructs every `HolType` and `Term`
// through `@kernel.mk_*` (which enforce well-typedness) and commits
// declarations/theorems atomically through `@kernel.with_trusted_import`.
// ===========================================================================

///|
#derive(Eq)
priv enum TokKind {
  Ident(String)
  Backtick(String)
  Str(String)
  Num(String)
  TyVar(String)
  LParen
  RParen
  LBracket
  RBracket
  Comma
  Colon
  Slash
  Hash
  Turnstile // |-
  Arrow // ->
  FatArrow // =>
  Forall // ∀
  Exists // ∃
  ExistsUnique // ∃!
  Lambda // λ
  Iff // <=>
  Imp // ==>
  Or // ∨
  And // ∧
  Eq // =
  Lt // <
  Le // <=
  Gt // >
  Ge // >=
  Plus // +
  Minus // -
  Star // *
  Not // ¬
  Eof
}

///|
priv struct Tok {
  kind : TokKind
  line : Int32
  col : Int32
}

///|
fn parse_hex_escape(
  cs : Array[Char],
  pos : Ref[Int32],
  line : Int32,
  col : Int32,
) -> Char raise {
  if pos.val >= cs.length() || cs[pos.val] != '{' {
    raise Failure("holi lex (\{line}:\{col}): expected '{' after \\u")
  }
  pos.val = pos.val + 1
  let mut code = 0
  let mut digits = 0
  while pos.val < cs.length() && cs[pos.val] != '}' {
    let c = cs[pos.val]
    let d = if c is ('0'..<='9') {
      c.to_int() - '0'.to_int()
    } else if c is ('a'..<='f') {
      c.to_int() - 'a'.to_int() + 10
    } else if c is ('A'..<='F') {
      c.to_int() - 'A'.to_int() + 10
    } else {
      raise Failure("holi lex (\{line}:\{col}): invalid hex digit")
    }
    code = (code << 4) | d
    digits = digits + 1
    pos.val = pos.val + 1
  }
  if digits == 0 || pos.val >= cs.length() || cs[pos.val] != '}' {
    raise Failure("holi lex (\{line}:\{col}): unterminated \\u{...}")
  }
  pos.val = pos.val + 1
  code.unsafe_to_char()
}

///|
fn read_delimited(
  cs : Array[Char],
  pos : Ref[Int32],
  delim : Char,
  line : Ref[Int32],
  col : Ref[Int32],
) -> String raise {
  let start_line = line.val
  let start_col = col.val
  pos.val = pos.val + 1
  col.val = col.val + 1
  let buf = StringBuilder()
  while pos.val < cs.length() {
    let c = cs[pos.val]
    if c == delim {
      pos.val = pos.val + 1
      col.val = col.val + 1
      return buf.to_string()
    }
    if c == '\\' {
      pos.val = pos.val + 1
      col.val = col.val + 1
      if pos.val >= cs.length() {
        raise Failure(
          "holi lex (\{start_line}:\{start_col}): unterminated escape",
        )
      }
      let esc = cs[pos.val]
      pos.val = pos.val + 1
      col.val = col.val + 1
      match esc {
        '\\' => buf.write_char('\\')
        '"' => buf.write_char('"')
        '`' => buf.write_char('`')
        'n' => buf.write_char('\n')
        'r' => buf.write_char('\r')
        't' => buf.write_char('\t')
        'u' => {
          let ch = parse_hex_escape(cs, pos, line.val, col.val)
          buf.write_char(ch)
        }
        _ =>
          raise Failure(
            "holi lex (\{line.val}:\{col.val}): unknown escape \\" +
            esc.to_string(),
          )
      }
    } else {
      buf.write_char(c)
      pos.val = pos.val + 1
      if c == '\n' {
        line.val = line.val + 1
        col.val = 1
      } else {
        col.val = col.val + 1
      }
    }
  }
  raise Failure(
    "holi lex (\{start_line}:\{start_col}): unterminated delimited literal",
  )
}

///|
fn tokenize_holi(src : String) -> Array[Tok] raise {
  let cs = src.to_array()
  let n = cs.length()
  let pos : Ref[Int32] = Ref::{ val: 0, }
  let line : Ref[Int32] = Ref::{ val: 1, }
  let col : Ref[Int32] = Ref::{ val: 1, }
  let out : Array[Tok] = []
  while pos.val < n {
    let c = cs[pos.val]
    // Whitespace
    if c == ' ' || c == '\t' || c == '\r' {
      pos.val = pos.val + 1
      col.val = col.val + 1
      continue
    }
    if c == '\n' {
      pos.val = pos.val + 1
      line.val = line.val + 1
      col.val = 1
      continue
    }
    // Line comments `// ...`
    if c == '/' && pos.val + 1 < n && cs[pos.val + 1] == '/' {
      while pos.val < n && cs[pos.val] != '\n' {
        pos.val = pos.val + 1
      }
      continue
    }
    let tl = line.val
    let tc = col.val
    // Quoted string
    if c == '"' {
      let s = read_delimited(cs, pos, '"', line, col)
      out.push({ kind: Str(s), line: tl, col: tc, })
      continue
    }
    // Backtick-quoted name
    if c == '`' {
      let s = read_delimited(cs, pos, '`', line, col)
      out.push({ kind: Backtick(s), line: tl, col: tc, })
      continue
    }
    // Type variable `'A`, `'?1`, `'`...``
    if c == '\'' {
      pos.val = pos.val + 1
      col.val = col.val + 1
      if pos.val < n && cs[pos.val] == '`' {
        let s = read_delimited(cs, pos, '`', line, col)
        out.push({ kind: TyVar(s), line: tl, col: tc, })
      } else {
        let start = pos.val
        while pos.val < n &&
              (
                cs[pos.val] is ('a'..<='z') ||
                cs[pos.val] is ('A'..<='Z') ||
                cs[pos.val] is ('0'..<='9') ||
                cs[pos.val] == '_' ||
                cs[pos.val] == '?'
              ) {
          pos.val = pos.val + 1
          col.val = col.val + 1
        }
        if pos.val == start {
          raise Failure("holi lex (\{tl}:\{tc}): empty type variable")
        }
        let s = String::from_array(cs[start:pos.val])
        out.push({ kind: TyVar(s), line: tl, col: tc, })
      }
      continue
    }
    // Decimal numeral
    if c is ('0'..<='9') {
      let start = pos.val
      while pos.val < n && cs[pos.val] is ('0'..<='9') {
        pos.val = pos.val + 1
        col.val = col.val + 1
      }
      let s = String::from_array(cs[start:pos.val])
      out.push({ kind: Num(s), line: tl, col: tc, })
      continue
    }
    // Identifier
    if is_ident_start(c) {
      let start = pos.val
      pos.val = pos.val + 1
      col.val = col.val + 1
      while pos.val < n && is_ident_cont(cs[pos.val]) {
        pos.val = pos.val + 1
        col.val = col.val + 1
      }
      let s = String::from_array(cs[start:pos.val])
      out.push({ kind: Ident(s), line: tl, col: tc, })
      continue
    }
    // Multi-char & single-char operators / punctuation
    match c {
      '(' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: LParen, line: tl, col: tc, })
      }
      ')' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: RParen, line: tl, col: tc, })
      }
      '[' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: LBracket, line: tl, col: tc, })
      }
      ']' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: RBracket, line: tl, col: tc, })
      }
      ',' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Comma, line: tl, col: tc, })
      }
      ':' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Colon, line: tl, col: tc, })
      }
      '/' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Slash, line: tl, col: tc, })
      }
      '#' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Hash, line: tl, col: tc, })
      }
      '+' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Plus, line: tl, col: tc, })
      }
      '*' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Star, line: tl, col: tc, })
      }
      '∀' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Forall, line: tl, col: tc, })
      }
      '∃' =>
        if pos.val + 1 < n && cs[pos.val + 1] == '!' {
          pos.val += 2
          col.val += 2
          out.push({ kind: ExistsUnique, line: tl, col: tc, })
        } else {
          pos.val += 1
          col.val += 1
          out.push({ kind: Exists, line: tl, col: tc, })
        }
      'λ' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Lambda, line: tl, col: tc, })
      }
      '∨' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Or, line: tl, col: tc, })
      }
      '∧' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: And, line: tl, col: tc, })
      }
      '¬' => {
        pos.val += 1
        col.val += 1
        out.push({ kind: Not, line: tl, col: tc, })
      }
      '|' =>
        if pos.val + 1 < n && cs[pos.val + 1] == '-' {
          pos.val += 2
          col.val += 2
          out.push({ kind: Turnstile, line: tl, col: tc, })
        } else {
          raise Failure("holi lex (\{tl}:\{tc}): unexpected '|'")
        }
      '-' =>
        if pos.val + 1 < n && cs[pos.val + 1] == '>' {
          pos.val += 2
          col.val += 2
          out.push({ kind: Arrow, line: tl, col: tc, })
        } else {
          pos.val += 1
          col.val += 1
          out.push({ kind: Minus, line: tl, col: tc, })
        }
      '=' =>
        if pos.val + 2 < n && cs[pos.val + 1] == '=' && cs[pos.val + 2] == '>' {
          pos.val += 3
          col.val += 3
          out.push({ kind: Imp, line: tl, col: tc, })
        } else if pos.val + 1 < n && cs[pos.val + 1] == '>' {
          pos.val += 2
          col.val += 2
          out.push({ kind: FatArrow, line: tl, col: tc, })
        } else {
          pos.val += 1
          col.val += 1
          out.push({ kind: Eq, line: tl, col: tc, })
        }
      '<' =>
        if pos.val + 2 < n && cs[pos.val + 1] == '=' && cs[pos.val + 2] == '>' {
          pos.val += 3
          col.val += 3
          out.push({ kind: Iff, line: tl, col: tc, })
        } else if pos.val + 1 < n && cs[pos.val + 1] == '=' {
          pos.val += 2
          col.val += 2
          out.push({ kind: Le, line: tl, col: tc, })
        } else {
          pos.val += 1
          col.val += 1
          out.push({ kind: Lt, line: tl, col: tc, })
        }
      '>' =>
        if pos.val + 1 < n && cs[pos.val + 1] == '=' {
          pos.val += 2
          col.val += 2
          out.push({ kind: Ge, line: tl, col: tc, })
        } else {
          pos.val += 1
          col.val += 1
          out.push({ kind: Gt, line: tl, col: tc, })
        }
      _ =>
        raise Failure(
          "holi lex (\{tl}:\{tc}): unexpected character '" + c.to_string() + "'",
        )
    }
  }
  out.push({ kind: Eof, line: line.val, col: col.val, })
  out
}

// ---------------------------------------------------------------------------
// Arbitrary-precision decimal string -> HOL `NUMERAL (...)` term.
// ---------------------------------------------------------------------------

///|
fn decimal_to_bits(s : String) -> Array[Int32] {
  // Strip leading zeros
  let cs = s.to_array()
  let mut start = 0
  while start < cs.length() && cs[start] == '0' {
    start = start + 1
  }
  if start == cs.length() {
    return []
  }
  let digits : Array[Int32] = Array(capacity=cs.length() - start)
  for i in start..<cs.length() {
    digits.push(cs[i].to_int() - '0'.to_int())
  }
  let bits : Array[Int32] = []
  let mut head = 0
  while head < digits.length() {
    let mut rem = 0
    for i in head..<digits.length() {
      let cur = rem * 10 + digits[i]
      digits[i] = cur / 2
      rem = cur % 2
    }
    bits.push(rem)
    while head < digits.length() && digits[head] == 0 {
      head = head + 1
    }
  }
  bits
}

///|
fn build_numeral_term(s : String) -> @kernel.Term raise {
  let c_numeral = @kernel.mk_const("NUMERAL", @list.List([]))
  let c_bit0 = @kernel.mk_const("BIT0", @list.List([]))
  let c_bit1 = @kernel.mk_const("BIT1", @list.List([]))
  let mut acc = @kernel.mk_const("_0", @list.List([]))
  let bits = decimal_to_bits(s)
  let mut i = bits.length() - 1
  while i >= 0 {
    acc = @kernel.mk_comb(if bits[i] == 1 { c_bit1 } else { c_bit0 }, acc)
    i = i - 1
  }
  @kernel.mk_comb(c_numeral, acc)
}

// ---------------------------------------------------------------------------
// Bidirectional parser state & helpers.
// ---------------------------------------------------------------------------

///|
priv struct Parser {
  toks : Array[Tok]
  mut pos : Int32
  env : Map[String, @kernel.HolType]
  ty_cache : Map[String, (@kernel.HolType, Array[String])]
}

///|
fn Parser::new(toks : Array[Tok]) -> Parser {
  { toks, pos: 0, env: Map([]), ty_cache: Map([]), }
}

///|
fn Parser::peek(self : Parser) -> Tok {
  self.toks[self.pos]
}

///|
fn Parser::advance(self : Parser) -> Tok {
  let t = self.toks[self.pos]
  if self.pos + 1 < self.toks.length() {
    self.pos = self.pos + 1
  }
  t
}

///|
fn[A] Parser::err(self : Parser, msg : String) -> A raise {
  let t = self.peek()
  raise Failure("holi parse (\{t.line}:\{t.col}): " + msg)
}

///|
fn Parser::expect(
  self : Parser,
  expected : TokKind,
  desc : String,
) -> Unit raise {
  if self.peek().kind == expected {
    ignore(self.advance())
  } else {
    self.err("expected " + desc)
  }
}

///|
fn Parser::expect_keyword(self : Parser, kw : String) -> Unit raise {
  match self.peek().kind {
    Ident(s) if s == kw => ignore(self.advance())
    _ => self.err("expected keyword '" + kw + "'")
  }
}

///|
fn Parser::parse_name(self : Parser) -> String raise {
  match self.peek().kind {
    Ident(s) => {
      ignore(self.advance())
      s
    }
    Backtick(s) => {
      ignore(self.advance())
      s
    }
    _ => self.err("expected name")
  }
}

///|
fn Parser::parse_string(self : Parser) -> String raise {
  match self.peek().kind {
    Str(s) => {
      ignore(self.advance())
      s
    }
    _ => self.err("expected string literal")
  }
}

///|
fn Parser::parse_int64(self : Parser) -> Int64 raise {
  let neg = if self.peek().kind == Minus {
    ignore(self.advance())
    true
  } else {
    false
  }
  match self.peek().kind {
    Num(s) => {
      ignore(self.advance())
      let v = parse_int64_str(s)
      if neg {
        -v
      } else {
        v
      }
    }
    _ => self.err("expected integer")
  }
}

///|
fn Parser::const_info(
  self : Parser,
  name : String,
) -> (@kernel.HolType, Array[String]) raise {
  match self.ty_cache.get(name) {
    Some(v) => v
    None => {
      let gen_ty = @kernel.get_const_type(name) catch {
        _ => self.err("undeclared constant '" + name + "'")
      }
      let tvs = ordered_tyvars(gen_ty)
      let pair = (gen_ty, tvs)
      self.ty_cache[name] = pair
      pair
    }
  }
}

// ---------------------------------------------------------------------------
// Type parsing (`A -> B -> C`, `tyop(A, B)`, `'A`, `(T)`).
// ---------------------------------------------------------------------------

///|
fn Parser::parse_type(self : Parser) -> @kernel.HolType raise {
  let parts : Array[@kernel.HolType] = [self.parse_type_atom()]
  while self.peek().kind == Arrow {
    ignore(self.advance())
    parts.push(self.parse_type_atom())
  }
  let mut acc = parts[parts.length() - 1]
  let mut i = parts.length() - 2
  while i >= 0 {
    acc = @kernel.mk_type("fun", @list.List([parts[i], acc]))
    i = i - 1
  }
  acc
}

///|
fn Parser::parse_type_atom(self : Parser) -> @kernel.HolType raise {
  match self.peek().kind {
    TyVar(s) => {
      ignore(self.advance())
      @kernel.mk_vartype(s)
    }
    LParen => {
      ignore(self.advance())
      let ty = self.parse_type()
      self.expect(RParen, "')'")
      ty
    }
    Ident(s) | Backtick(s) => {
      ignore(self.advance())
      if self.peek().kind == LParen {
        ignore(self.advance())
        let args : Array[@kernel.HolType] = []
        if self.peek().kind != RParen {
          args.push(self.parse_type())
          while self.peek().kind == Comma {
            ignore(self.advance())
            args.push(self.parse_type())
          }
        }
        self.expect(RParen, "')'")
        @kernel.mk_type(s, @list.List(args))
      } else {
        @kernel.mk_type(s, @list.List([]))
      }
    }
    _ => self.err("expected type")
  }
}

// ---------------------------------------------------------------------------
// Term parsing (iterative operator stack + bidirectional constant spine).
// ---------------------------------------------------------------------------

///|
fn infix_info(kind : TokKind) -> (String, Int32, Bool)? {
  // Returns `(kernel_const_name, prec, is_right_assoc)`
  match kind {
    Iff => Some(("=", 2, true))
    Imp => Some(("==>", 3, true))
    Or => Some(("\\/", 4, true))
    And => Some(("/\\", 5, true))
    Eq => Some(("=", 6, false))
    Lt => Some(("<", 7, false))
    Le => Some(("<=", 7, false))
    Gt => Some((">", 7, false))
    Ge => Some((">=", 7, false))
    Plus => Some(("+", 8, false))
    Minus => Some(("-", 8, false))
    Star => Some(("*", 9, false))
    _ => None
  }
}

///|
fn Parser::apply_const_to_args(
  self : Parser,
  cname : String,
  args : Array[@kernel.Term],
) -> @kernel.Term raise {
  let (gen_ty, tvs) = self.const_info(cname)
  let c = if tvs.is_empty() {
    @kernel.mk_const(cname, @list.List([]))
  } else {
    let ty_env : Map[String, @kernel.HolType] = Map([])
    let mut cur = gen_ty
    let mut i = 0
    while i < args.length() {
      match cur {
        Tyapp("fun", More(dom, tail=More(cod, tail=Empty))) => {
          if !holi_match_type(dom, @kernel.type_of(args[i]), ty_env) {
            self.err(
              "type mismatch applying constant '" +
              cname +
              "' to argument " +
              i.to_string(),
            )
          }
          cur = cod
          i = i + 1
        }
        _ => break
      }
    }
    let mut theta : @list.List[(@kernel.HolType, @kernel.HolType)] = @list.List([],
    )
    for tv in tvs {
      match ty_env.get(tv) {
        Some(t) => theta = theta.prepend((t, @kernel.mk_vartype(tv)))
        None =>
          self.err(
            "cannot infer type argument '" +
            tv +
            "' for constant '" +
            cname +
            "'",
          )
      }
    }
    @kernel.mk_const(cname, theta)
  }
  let mut acc = c
  for arg in args {
    acc = @kernel.mk_comb(acc, arg)
  }
  acc
}

///|
fn Parser::mk_explicit_const(
  self : Parser,
  cname : String,
  type_args : Array[@kernel.HolType],
) -> @kernel.Term raise {
  let (_, tvs) = self.const_info(cname)
  if type_args.length() != tvs.length() {
    self.err(
      "constant '" +
      cname +
      "' expects " +
      tvs.length().to_string() +
      " type argument(s), got " +
      type_args.length().to_string(),
    )
  }
  let mut theta : @list.List[(@kernel.HolType, @kernel.HolType)] = @list.List([])
  for i, tv in tvs {
    theta = theta.prepend((type_args[i], @kernel.mk_vartype(tv)))
  }
  @kernel.mk_const(cname, theta)
}

///|
fn Parser::parse_type_arg_list(self : Parser) -> Array[@kernel.HolType] raise {
  self.expect(LBracket, "'['")
  let args : Array[@kernel.HolType] = []
  if self.peek().kind != RBracket {
    args.push(self.parse_type())
    while self.peek().kind == Comma {
      ignore(self.advance())
      args.push(self.parse_type())
    }
  }
  self.expect(RBracket, "']'")
  args
}

///|
fn Parser::can_start_atom(self : Parser) -> Bool {
  match self.peek().kind {
    Num(_) | LParen | Hash | Backtick(_) => true
    Ident(s) => s == "var" || !is_reserved_keyword(s)
    _ => false
  }
}

///|
fn Parser::parse_atom(self : Parser) -> @kernel.Term raise {
  match self.peek().kind {
    Num(s) => {
      ignore(self.advance())
      build_numeral_term(s)
    }
    LParen => {
      ignore(self.advance())
      let elems : Array[@kernel.Term] = [self.parse_term()]
      while self.peek().kind == Comma {
        ignore(self.advance())
        elems.push(self.parse_term())
      }
      self.expect(RParen, "')'")
      if elems.length() == 1 {
        elems[0]
      } else {
        let mut acc = elems[elems.length() - 1]
        let mut i = elems.length() - 2
        while i >= 0 {
          acc = self.apply_const_to_args(",", [elems[i], acc])
          i = i - 1
        }
        acc
      }
    }
    Ident("var") => {
      ignore(self.advance())
      self.expect(LParen, "'(' after 'var'")
      let vname = self.parse_name()
      self.expect(Colon, "':' in var(...)")
      let vty = self.parse_type()
      self.expect(RParen, "')' after var(...)")
      @kernel.mk_var(vname, vty)
    }
    Hash => {
      ignore(self.advance())
      let cname = self.parse_name()
      if self.peek().kind == LBracket {
        let targs = self.parse_type_arg_list()
        self.mk_explicit_const(cname, targs)
      } else {
        self.apply_const_to_args(cname, [])
      }
    }
    Ident(s) | Backtick(s) => {
      ignore(self.advance())
      if self.peek().kind == LBracket {
        let targs = self.parse_type_arg_list()
        self.mk_explicit_const(s, targs)
      } else {
        match self.env.get(s) {
          Some(ty) => @kernel.mk_var(s, ty)
          None => self.apply_const_to_args(s, [])
        }
      }
    }
    _ => self.err("expected term atom")
  }
}

///|
/// Parse an application spine `head arg1 arg2 ...`, handling bidirectional
/// polymorphic constant instantiation on `head`.
fn Parser::parse_app(self : Parser) -> @kernel.Term raise {
  // Check for an uninstantiated constant head (either `#c` or `c` not in `env`)
  // without explicit `[...]` type arguments, so its arguments can infer its
  // type variables.
  let saved_pos = self.pos
  let head_const : String? = match self.peek().kind {
    Hash => {
      ignore(self.advance())
      let cname = self.parse_name()
      if self.peek().kind == LBracket {
        self.pos = saved_pos
        None
      } else {
        Some(cname)
      }
    }
    Ident(s) if s != "var" && !is_reserved_keyword(s) =>
      if !self.env.contains(s) {
        ignore(self.advance())
        if self.peek().kind == LBracket {
          self.pos = saved_pos
          None
        } else {
          Some(s)
        }
      } else {
        None
      }
    Backtick(s) =>
      if !self.env.contains(s) {
        ignore(self.advance())
        if self.peek().kind == LBracket {
          self.pos = saved_pos
          None
        } else {
          Some(s)
        }
      } else {
        None
      }
    _ => None
  }
  match head_const {
    Some(cname) => {
      let args : Array[@kernel.Term] = []
      while self.can_start_atom() {
        args.push(self.parse_atom())
      }
      self.apply_const_to_args(cname, args)
    }
    None => {
      let mut acc = self.parse_atom()
      while self.can_start_atom() {
        let arg = self.parse_atom()
        acc = @kernel.mk_comb(acc, arg)
      }
      acc
    }
  }
}

///|
/// Parse a prefix term (binders, unary `¬`, or application spine).
fn Parser::parse_prefix(self : Parser) -> @kernel.Term raise {
  // Handle binder chains iteratively: `∀ x y : T, ∃ z : U, body`
  match self.peek().kind {
    Forall | Exists | ExistsUnique | Lambda => {
      let binders : Array[(TokKind, String, @kernel.HolType)] = []
      let saved : Array[(String, @kernel.HolType?)] = []
      while true {
        let bkind = self.peek().kind
        match bkind {
          Forall | Exists | ExistsUnique | Lambda => {
            ignore(self.advance())
            let names : Array[String] = [self.parse_name()]
            while self.peek().kind != Colon {
              names.push(self.parse_name())
            }
            self.expect(Colon, "':' in binder")
            let ty = self.parse_type()
            self.expect(Comma, "',' after binder type")
            for vname in names {
              binders.push((bkind, vname, ty))
              saved.push((vname, self.env.get(vname)))
              self.env[vname] = ty
            }
          }
          _ => break
        }
      }
      let mut body = self.parse_term()
      // Restore lexical env in reverse order
      let mut k = saved.length() - 1
      while k >= 0 {
        let (vname, prev) = saved[k]
        match prev {
          Some(t) => self.env[vname] = t
          None => self.env.remove(vname)
        }
        k = k - 1
      }
      // Build Abs / quantifier applications from innermost out
      let mut i = binders.length() - 1
      while i >= 0 {
        let (bkind, vname, ty) = binders[i]
        let abs = @kernel.mk_abs(@kernel.mk_var(vname, ty), body)
        body = match bkind {
          Lambda => abs
          Forall => self.apply_const_to_args("forall", [abs])
          Exists => self.apply_const_to_args("?", [abs])
          ExistsUnique => self.apply_const_to_args("?!", [abs])
          _ => abs
        }
        i = i - 1
      }
      return body
    }
    _ => ()
  }

  // Handle unary `¬` chains iteratively
  let mut negs = 0
  while self.peek().kind == Not {
    ignore(self.advance())
    negs = negs + 1
  }
  let mut tm = if negs > 0 {
    match self.peek().kind {
      Forall | Exists | ExistsUnique | Lambda => self.parse_prefix()
      _ => self.parse_app()
    }
  } else {
    self.parse_app()
  }
  for _ in 0..<negs {
    tm = self.apply_const_to_args("~", [tm])
  }
  tm
}

///|
/// Iterative shunting-yard term parser (O(1) recursion depth for long infix
/// chains like `a ∧ b ∧ c ∧ ...` or `a + b + c + ...`).
fn Parser::parse_term(self : Parser) -> @kernel.Term raise {
  let vals : Array[@kernel.Term] = [self.parse_prefix()]
  let ops : Array[(String, Int32, Bool)] = []
  while true {
    match infix_info(self.peek().kind) {
      None => break
      Some((cname, prec, is_right)) => {
        ignore(self.advance())
        while !ops.is_empty() {
          let (top_c, top_p, _) = ops[ops.length() - 1]
          let should_pop = if is_right { top_p > prec } else { top_p >= prec }
          if !should_pop {
            break
          }
          ignore(ops.pop())
          let rhs = vals.pop().unwrap()
          let lhs = vals.pop().unwrap()
          vals.push(self.apply_const_to_args(top_c, [lhs, rhs]))
        }
        ops.push((cname, prec, is_right))
        vals.push(self.parse_prefix())
      }
    }
  }
  while !ops.is_empty() {
    let (top_c, _, _) = ops.pop().unwrap()
    let rhs = vals.pop().unwrap()
    let lhs = vals.pop().unwrap()
    vals.push(self.apply_const_to_args(top_c, [lhs, rhs]))
  }
  vals[0]
}

// ---------------------------------------------------------------------------
// Sequent, theorem-reference, and top-level `.holi` file parsing.
// ---------------------------------------------------------------------------

///|
fn Parser::parse_optional_free_header(
  self : Parser,
) -> Array[(String, @kernel.HolType?)] raise {
  let saved : Array[(String, @kernel.HolType?)] = []
  if self.peek().kind == LBracket {
    ignore(self.advance())
    if self.peek().kind != RBracket {
      while true {
        let vname = self.parse_name()
        self.expect(Colon, "':' in free-variable header")
        let vty = self.parse_type()
        saved.push((vname, self.env.get(vname)))
        self.env[vname] = vty
        if self.peek().kind == Comma {
          ignore(self.advance())
        } else {
          break
        }
      }
    }
    self.expect(RBracket, "']'")
  }
  saved
}

///|
fn Parser::restore_env(
  self : Parser,
  saved : Array[(String, @kernel.HolType?)],
) -> Unit {
  let mut i = saved.length() - 1
  while i >= 0 {
    let (vname, prev) = saved[i]
    match prev {
      Some(t) => self.env[vname] = t
      None => self.env.remove(vname)
    }
    i = i - 1
  }
}

///|
fn Parser::parse_open_term(self : Parser) -> @kernel.Term raise {
  let saved = self.parse_optional_free_header()
  defer self.restore_env(saved)
  self.parse_term()
}

///|
fn Parser::parse_sequent(
  self : Parser,
  imp : @kernel.TrustedImporter,
) -> @kernel.Thm raise {
  let saved = self.parse_optional_free_header()
  defer self.restore_env(saved)
  let hyps : Array[@kernel.Term] = []
  if self.peek().kind != Turnstile {
    hyps.push(self.parse_term())
    while self.peek().kind == Comma {
      ignore(self.advance())
      hyps.push(self.parse_term())
    }
  }
  self.expect(Turnstile, "'|-'")
  let concl = self.parse_term()
  imp.mk_thm(hyps, concl)
}

///|
fn Parser::parse_thm_ref(
  self : Parser,
  imp : @kernel.TrustedImporter,
  thms : Map[String, @kernel.Thm],
) -> @kernel.Thm raise {
  if self.peek().kind == LParen {
    ignore(self.advance())
    let th = self.parse_sequent(imp)
    self.expect(RParen, "')'")
    th
  } else {
    let name = self.parse_name()
    match thms.get(name) {
      Some(th) => th
      None => self.err("unknown theorem reference '" + name + "'")
    }
  }
}

///|
/// Parsed derived-state entries ready to be applied after kernel import.
priv struct ParsedState {
  pair_defs : Array[@kernel.Thm]
  specs : Array[((@list.List[String], @kernel.Thm), @kernel.Thm)]
  tydefs : Array[((String, String, String), (@kernel.Thm, @kernel.Thm))]
  ind_stores : Array[(String, (Int64, @kernel.Thm, @kernel.Thm))]
  ind_defs : Array[(@kernel.Thm, @kernel.Thm, @kernel.Thm)]
  monos : Array[@kernel.Thm]
  ind_types : Array[(String, (@kernel.Thm, @kernel.Thm))]
  distincts : Array[(String, @kernel.Thm)]
  injectives : Array[(String, @kernel.Thm)]
}

///|
fn ParsedState::new() -> ParsedState {
  {
    pair_defs: [],
    specs: [],
    tydefs: [],
    ind_stores: [],
    ind_defs: [],
    monos: [],
    ind_types: [],
    distincts: [],
    injectives: [],
  }
}

///|
fn ParsedState::apply(self : ParsedState) -> Unit raise {
  for th in self.pair_defs {
    the_definitions.val = the_definitions.val.prepend(th)
  }
  for entry in self.specs {
    the_specifications.val = the_specifications.val.prepend(entry)
  }
  for entry in self.tydefs {
    the_type_definitions.val = the_type_definitions.val.prepend(entry)
  }
  for entry in self.ind_stores {
    inductive_type_store.val = inductive_type_store.val.prepend(entry)
  }
  for entry in self.ind_defs {
    the_inductive_definitions.val = the_inductive_definitions.val.prepend(entry)
  }
  for th in self.monos {
    monotonicity_theorems.val = monotonicity_theorems.val.prepend(th)
  }
  for entry in self.ind_types {
    the_inductive_types.val = the_inductive_types.val.prepend(entry)
  }
  for entry in self.distincts {
    distinctness_store.val = distinctness_store.val.prepend(entry)
    match on_rectype_thm.val {
      Some(f) => f(entry.1)
      None => ()
    }
  }
  for entry in self.injectives {
    injectivity_store.val = injectivity_store.val.prepend(entry)
    match on_rectype_thm.val {
      Some(f) => f(entry.1)
      None => ()
    }
  }
}

///|
/// Check whether two `HolType`s are structural variants under a bijective
/// renaming of type variables (`fwd : tv1 -> tv2`, `rev : tv2 -> tv1`).
fn match_ty_variant(
  t1 : @kernel.HolType,
  t2 : @kernel.HolType,
  fwd : Map[String, String],
  rev : Map[String, String],
) -> Bool {
  if @kernel.is_vartype(t1) && @kernel.is_vartype(t2) {
    let a = @kernel.dest_vartype(t1) catch { _ => return false }
    let b = @kernel.dest_vartype(t2) catch { _ => return false }
    match (fwd.get(a), rev.get(b)) {
      (Some(b2), Some(a2)) => b2 == b && a2 == a
      (None, None) => {
        fwd[a] = b
        rev[b] = a
        true
      }
      _ => false
    }
  } else if @kernel.is_type(t1) && @kernel.is_type(t2) {
    let (n1, args1) = @kernel.dest_type(t1) catch { _ => return false }
    let (n2, args2) = @kernel.dest_type(t2) catch { _ => return false }
    if n1 != n2 {
      return false
    }
    let a1 = args1.to_array()
    let a2 = args2.to_array()
    if a1.length() != a2.length() {
      return false
    }
    for i = 0; i < a1.length(); i = i + 1 {
      if !match_ty_variant(a1[i], a2[i], fwd, rev) {
        return false
      }
    }
    true
  } else {
    false
  }
}

///|
fn types_are_variants(t1 : @kernel.HolType, t2 : @kernel.HolType) -> Bool {
  let fwd : Map[String, String] = Map([])
  let rev : Map[String, String] = Map([])
  match_ty_variant(t1, t2, fwd, rev)
}

///|
fn bound_index(
  env : Array[(String, @kernel.HolType)],
  name : String,
  ty : @kernel.HolType,
) -> Int {
  for i = env.length() - 1; i >= 0; i = i - 1 {
    if env[i].0 == name && env[i].1 == ty {
      return env.length() - 1 - i
    }
  }
  -1
}

///|
fn match_tm_variant(
  tm1 : @kernel.Term,
  tm2 : @kernel.Term,
  fwd : Map[String, String],
  rev : Map[String, String],
  env1 : Array[(String, @kernel.HolType)],
  env2 : Array[(String, @kernel.HolType)],
) -> Bool {
  if @kernel.is_var(tm1) && @kernel.is_var(tm2) {
    let (n1, ty1) = @kernel.dest_var(tm1) catch { _ => return false }
    let (n2, ty2) = @kernel.dest_var(tm2) catch { _ => return false }
    if !match_ty_variant(ty1, ty2, fwd, rev) {
      return false
    }
    let idx1 = bound_index(env1, n1, ty1)
    let idx2 = bound_index(env2, n2, ty2)
    if idx1 >= 0 || idx2 >= 0 {
      idx1 == idx2
    } else {
      n1 == n2
    }
  } else if @kernel.is_const(tm1) && @kernel.is_const(tm2) {
    let (n1, ty1) = @kernel.dest_const(tm1) catch { _ => return false }
    let (n2, ty2) = @kernel.dest_const(tm2) catch { _ => return false }
    n1 == n2 && match_ty_variant(ty1, ty2, fwd, rev)
  } else if @kernel.is_comb(tm1) && @kernel.is_comb(tm2) {
    let (f1, a1) = @kernel.dest_comb(tm1) catch { _ => return false }
    let (f2, a2) = @kernel.dest_comb(tm2) catch { _ => return false }
    match_tm_variant(f1, f2, fwd, rev, env1, env2) &&
    match_tm_variant(a1, a2, fwd, rev, env1, env2)
  } else if @kernel.is_abs(tm1) && @kernel.is_abs(tm2) {
    let (v1, b1) = @kernel.dest_abs(tm1) catch { _ => return false }
    let (v2, b2) = @kernel.dest_abs(tm2) catch { _ => return false }
    let (n1, ty1) = @kernel.dest_var(v1) catch { _ => return false }
    let (n2, ty2) = @kernel.dest_var(v2) catch { _ => return false }
    if !match_ty_variant(ty1, ty2, fwd, rev) {
      return false
    }
    env1.push((n1, ty1))
    env2.push((n2, ty2))
    let ok = match_tm_variant(b1, b2, fwd, rev, env1, env2)
    ignore(env1.pop())
    ignore(env2.pop())
    ok
  } else {
    false
  }
}

///|
fn terms_are_variants(tm1 : @kernel.Term, tm2 : @kernel.Term) -> Bool {
  let fwd : Map[String, String] = Map([])
  let rev : Map[String, String] = Map([])
  match_tm_variant(tm1, tm2, fwd, rev, [], [])
}

///|
/// Parse and atomically import a `.holi` theory interface string, populating
/// `store` (named theorems + theorem lists) and restoring derived HOL Light
/// state stores.
pub fn import_interface_text(
  expected_theory : String,
  src : String,
  store : Store,
) -> Unit raise {
  let toks = tokenize_holi(src)
  let p = Parser::new(toks)
  p.expect_keyword("theory")
  let theory_name = p.parse_string()
  if theory_name != expected_theory {
    raise Failure(
      "import_interface_text: expected theory '" +
      expected_theory +
      "', got '" +
      theory_name +
      "'",
    )
  }
  let (thms, thm_lists, state) = @kernel.with_trusted_import(theory_name, imp => {
    let thms : Map[String, @kernel.Thm] = Map([])
    let thm_order : Array[(String, @kernel.Thm)] = []
    let thm_lists : Array[(String, @list.List[@kernel.Thm])] = []
    let state = ParsedState::new()
    let reused_consts : Map[String, Bool] = Map([])
    while p.peek().kind != Eof {
      match p.peek().kind {
        Ident("type") => {
          ignore(p.advance())
          let tname = p.parse_name()
          p.expect(Slash, "'/' in type declaration")
          let arity = p.parse_int64()
          match (try Some(@kernel.get_type_arity(tname)) catch { _ => None }) {
            Some(existing) =>
              if existing != arity {
                p.err(
                  "conflicting redeclaration of type '" +
                  tname +
                  "': expected arity " +
                  existing.to_string() +
                  ", got " +
                  arity.to_string(),
                )
              }
            None => @kernel.new_type(tname, arity)
          }
        }
        Ident("const") => {
          ignore(p.advance())
          let cname = p.parse_name()
          p.expect(Colon, "':' in const declaration")
          let cty = p.parse_type()
          match (try Some(@kernel.get_const_type(cname)) catch { _ => None }) {
            Some(existing_ty) =>
              if types_are_variants(existing_ty, cty) {
                reused_consts[cname] = true
              } else {
                p.err(
                  "conflicting redeclaration of constant '" + cname + "'",
                )
              }
            None => @kernel.new_constant(cname, cty)
          }
        }
        Ident("def") => {
          ignore(p.advance())
          let concl = p.parse_open_term()
          let lhs_name : String? = try {
            let (lhs, _) = @kernel.dest_eq(concl)
            let (cn, _) = @kernel.dest_const(lhs)
            Some(cn)
          } catch {
            _ => None
          }
          match lhs_name {
            Some(cn) if reused_consts.contains(cn) => {
              let mut matched = false
              for d in @kernel.definitions() {
                if terms_are_variants(@kernel.concl(d), concl) {
                  matched = true
                  break
                }
              }
              if !matched {
                p.err(
                  "conflicting redefinition of already-declared constant '" +
                  cn +
                  "'",
                )
              }
            }
            _ => imp.add_definition(concl)
          }
        }
        Ident("axiom") => {
          ignore(p.advance())
          let concl = p.parse_open_term()
          imp.add_axiom(concl)
        }
        Ident("thm") => {
          ignore(p.advance())
          let name = p.parse_name()
          p.expect(Eq, "'=' in thm declaration")
          let th = p.parse_sequent(imp)
          thms[name] = th
          thm_order.push((name, th))
        }
        Ident("thm_list") => {
          ignore(p.advance())
          let name = p.parse_name()
          p.expect(Eq, "'=' in thm_list declaration")
          p.expect(LBracket, "'[' in thm_list")
          let items : Array[@kernel.Thm] = []
          if p.peek().kind != RBracket {
            items.push(p.parse_thm_ref(imp, thms))
            while p.peek().kind == Comma {
              ignore(p.advance())
              items.push(p.parse_thm_ref(imp, thms))
            }
          }
          p.expect(RBracket, "']' in thm_list")
          thm_lists.push((name, @list.List(items)))
        }
        Ident("state") => {
          ignore(p.advance())
          match p.peek().kind {
            Ident("pair_def") => {
              ignore(p.advance())
              state.pair_defs.push(p.parse_thm_ref(imp, thms))
            }
            Ident("spec") => {
              ignore(p.advance())
              p.expect(LBracket, "'[' in state spec")
              let names : Array[String] = []
              if p.peek().kind != RBracket {
                names.push(p.parse_string())
                while p.peek().kind == Comma {
                  ignore(p.advance())
                  names.push(p.parse_string())
                }
              }
              p.expect(RBracket, "']' in state spec")
              let eth = p.parse_thm_ref(imp, thms)
              p.expect(FatArrow, "'=>' in state spec")
              let sth = p.parse_thm_ref(imp, thms)
              state.specs.push(((@list.List(names), eth), sth))
            }
            Ident("tydef") => {
              ignore(p.advance())
              p.expect(LParen, "'(' in state tydef")
              let tyname = p.parse_string()
              p.expect(Comma, "',' in state tydef")
              let absn = p.parse_string()
              p.expect(Comma, "',' in state tydef")
              let repn = p.parse_string()
              p.expect(RParen, "')' in state tydef")
              let th1 = p.parse_thm_ref(imp, thms)
              let th2 = p.parse_thm_ref(imp, thms)
              state.tydefs.push(((tyname, absn, repn), (th1, th2)))
            }
            Ident("ind_store") => {
              ignore(p.advance())
              p.expect(LParen, "'(' in state ind_store")
              let tyname = p.parse_string()
              p.expect(Comma, "',' in state ind_store")
              let n = p.parse_int64()
              p.expect(RParen, "')' in state ind_store")
              let ith = p.parse_thm_ref(imp, thms)
              let rth = p.parse_thm_ref(imp, thms)
              state.ind_stores.push((tyname, (n, ith, rth)))
            }
            Ident("ind_def") => {
              ignore(p.advance())
              let th1 = p.parse_thm_ref(imp, thms)
              let th2 = p.parse_thm_ref(imp, thms)
              let th3 = p.parse_thm_ref(imp, thms)
              state.ind_defs.push((th1, th2, th3))
            }
            Ident("mono") => {
              ignore(p.advance())
              state.monos.push(p.parse_thm_ref(imp, thms))
            }
            Ident("ind_type") => {
              ignore(p.advance())
              let spec = p.parse_string()
              let ith = p.parse_thm_ref(imp, thms)
              let rth = p.parse_thm_ref(imp, thms)
              state.ind_types.push((spec, (ith, rth)))
            }
            Ident("distinct") => {
              ignore(p.advance())
              let tyname = p.parse_string()
              let th = p.parse_thm_ref(imp, thms)
              state.distincts.push((tyname, th))
            }
            Ident("injective") => {
              ignore(p.advance())
              let tyname = p.parse_string()
              let th = p.parse_thm_ref(imp, thms)
              state.injectives.push((tyname, th))
            }
            _ => p.err("unknown state kind")
          }
        }
        _ => p.err("expected top-level declaration")
      }
    }
    (thm_order, thm_lists, state)
  })
  for entry in thms {
    store.set(entry.0, entry.1)
  }
  for entry in thm_lists {
    store.set_list(entry.0, entry.1)
  }
  state.apply()
}
