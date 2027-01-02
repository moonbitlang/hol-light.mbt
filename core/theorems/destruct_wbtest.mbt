///|
fn show_tok(tok : PatternToken) -> String {
  match tok {
    Ident(s) => "Ident(" + s + ")"
    Resword(s) => "Resword(" + s + ")"
  }
}

///|
fn assert_tokens(input : String, expected : Array[PatternToken]) -> Unit raise {
  let actual = tokenize_pattern(input)
  if actual != expected {
    assert_eq(actual.map(show_tok), expected.map(show_tok))
  }
}

///|
fn assert_failure_msg(f : () -> Unit raise, expected : String) -> Unit raise {
  let msg = try {
    f()
    "<no error>"
  } catch {
    Failure(m) => m
    e => raise e
  }
  assert_eq(msg, expected)
}

///|
fn run_tac(
  goal_str : String,
  tac : @tactics.Tactic,
) -> Array[(Array[(String, @kernel.Term)], @kernel.Term)] raise {
  let w = @term_syntax.parse_term(goal_str)
  let (_, gls, _) = tac((@list.List([]), w))
  gls
  .map(gl => (gl.0.map(p => (p.0, @kernel.concl(p.1))).to_array(), gl.1))
  .to_array()
}

///|
test "tokenize_pattern handles brackets, separators, symbols, idents, and comments" {
  assert_tokens("", [])
  assert_tokens(" \t\r\n ", [])
  assert_tokens("forall[c]; c", [
    Ident("forall"),
    Resword("["),
    Ident("c"),
    Resword("]"),
    Resword(";"),
    Ident("c"),
  ])
  assert_tokens("((a|b)) {c&d} #2 h -> @x'.x'", [
    Resword("("),
    Resword("("),
    Ident("a"),
    Resword("|"),
    Ident("b"),
    Resword(")"),
    Resword(")"),
    Resword("{"),
    Ident("c"),
    Ident("&"),
    Ident("d"),
    Resword("}"),
    Ident("#"),
    Ident("2"),
    Ident("h"),
    Resword("->"),
    Ident("@"),
    Ident("x'"),
    Resword("."),
    Ident("x'"),
  ])
  // Multi-char runs stay single Ident tokens (not split into Reswords).
  assert_tokens(";; || :: ->+ ->@ ._", [
    Ident(";;"),
    Ident("||"),
    Ident("::"),
    Ident("->+"),
    Ident("->@"),
    Ident("._"),
  ])
  // Underscore-joining rules match HOL lexer.
  assert_tokens("_ __ _a_1 _+ _+_x a_+b _a_+b +_a 0CLAUSE", [
    Ident("_"),
    Ident("__"),
    Ident("_a_1"),
    Ident("_+"),
    Ident("_+_x"),
    Ident("a_"),
    Ident("+"),
    Ident("b"),
    Ident("_a_"),
    Ident("+"),
    Ident("b"),
    Ident("+_a"),
    Ident("0CLAUSE"),
  ])
  // Comments run to end of line; /// and //_x are identifiers, not comments.
  assert_tokens("a // comment with ! and é\nb//end", [Ident("a"), Ident("b")])
  assert_tokens("/// //_not_comment", [Ident("///"), Ident("//_not_comment")])
  // Reserved words become Resword, while identifiers merely containing them stay Ident.
  for
    kw in [
      "let", "in", "and", "if", "then", "else", "match", "with", "function", "when",
    ] {
    assert_tokens(kw, [Resword(kw)])
  }
  assert_tokens("let1 in_x forall", [
    Ident("let1"),
    Ident("in_x"),
    Ident("forall"),
  ])
  // Standalone `!` and unrecognized characters raise Failure.
  assert_failure_msg(
    () => ignore(tokenize_pattern("!x; h")),
    "'!' notation has been removed; use 'forall'",
  )
  assert_failure_msg(() => ignore(tokenize_pattern("h é")), "Unparsed input")
  assert_failure_msg(
    () => ignore(tokenize_pattern("h \"str\"")),
    "Unparsed input",
  )
}

///|
test "destruct_tac handles conjunctions, disjunctions, obtain, parens, labels, and comments" {
  let tm = @term_syntax.parse_term
  // Nested disjunction, conjunction, discard, mp, and comments.
  let dt = (s : String) => @tactics.disch_then(destruct_tac(s))
  let gls = run_tac(
    "((p : Bool) || (q : Bool)) && ((r : Bool) && (s : Bool)) → (t : Bool)",
    dt("(hp | hq) // split left\n (+ _)"),
  )
  assert_eq(gls.length(), 2)
  assert_eq(gls[0].0, [("hp", tm("(p : Bool)"))])
  assert_eq(gls[0].1, tm("(r : Bool) → (t : Bool)"))
  assert_eq(gls[1].0, [("hq", tm("(q : Bool)"))])
  assert_eq(gls[1].1, tm("(r : Bool) → (t : Bool)"))

  // Multi-variable obtain with disjunction in body: `@x y. hx | hy`.
  let gls2 = run_tac(
    "(∃ x : A, ∃ y : A, (P : (A) -> Bool)(x) || (Q : (A) -> Bool)(y)) → (R : Bool)",
    dt("@x' y'. hp | hq"),
  )
  assert_eq(gls2.length(), 2)
  assert_eq(gls2[0].0, [("hp", tm("(P : (A) -> Bool)((x' : A))"))])
  assert_eq(gls2[1].0, [("hq", tm("(Q : (A) -> Bool)((y' : A))"))])

  // Parenthesized obtain in a conjunction, plus numeric and `forall` labels.
  let gls3 = run_tac(
    "(∃ x : A, (P : (A) -> Bool)(x)) && (q : Bool) && (r : Bool) → (s : Bool)",
    dt("(@x. 1) forall _"),
  )
  assert_eq(gls3.length(), 1)
  assert_eq(gls3[0].0, [
    ("forall", tm("(q : Bool)")),
    ("1", tm("(P : (A) -> Bool)((x : A))")),
  ])
}

///|
test "destruct_tac rejects malformed patterns with expected errors" {
  assert_failure_msg(
    () => ignore(destruct_tac("")),
    "Destruct pattern expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("(")),
    "Destruct pattern expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("()")),
    "Destruct pattern expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("(hp")),
    "Destruct pattern expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("@x")),
    "Destruct pattern expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("@x.")),
    "Destruct pattern expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("@1. h")),
    "Destruct pattern expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("in")),
    "Destruct pattern expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("hp )")),
    "Garbage after destruct pattern",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("hp (hq")),
    "Garbage after destruct pattern",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("hp @x.")),
    "Garbage after destruct pattern",
  )
  assert_failure_msg(() => ignore(destruct_tac("hp |")), "Disjunction expected")
  assert_failure_msg(
    () => ignore(destruct_tac("(hp | )")),
    "Disjunction expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("@x. hp |")),
    "Disjunction expected",
  )
  assert_failure_msg(
    () => ignore(destruct_tac("!x")),
    "'!' notation has been removed; use 'forall'",
  )
}

///|
test "fix_tac handles renames, pulling, star, empty, and error cases" {
  let tm = @term_syntax.parse_term
  // Empty pattern is a no-op.
  let gls0 = run_tac("∀ x : A, (P : (A) -> Bool)(x)", fix_tac(""))
  assert_eq(gls0.length(), 1)
  assert_eq(gls0[0].1, tm("∀ x : A, (P : (A) -> Bool)(x)"))

  // `[u]` renames the outermost quantifier; `[a/y]` pulls `y` and renames to `a`; `*` strips the rest.
  let gls1 = run_tac(
    "∀ x : A, ∀ y : A, ∀ z : A, (P : (A, A, A) -> Bool)(x, y, z)",
    fix_tac("[u] [a/z] // comment\n *"),
  )
  assert_eq(gls1.length(), 1)
  assert_eq(gls1[0].1, tm("(P : (A, A, A) -> Bool)((u : A), (y : A), (a : A))"))

  // `forall` is a valid variable name in fix_tac.
  let gls2 = run_tac("∀ x : A, (P : (A) -> Bool)(x)", fix_tac("[forall]"))
  assert_eq(gls2.length(), 1)
  let ty_a = @kernel.mk_vartype("A")
  let p_var = @kernel.mk_var(
    "P",
    @kernel.mk_type(
      "fun",
      @list.List([ty_a, @kernel.mk_type("bool", @list.List([]))]),
    ),
  )
  assert_eq(gls2[0].1, @kernel.mk_comb(p_var, @kernel.mk_var("forall", ty_a)))

  // Invalid patterns.
  for bad in ["x ]", "[a/]", "[a/1]", "[a b]", "[1]", "1", "in", "* x"] {
    assert_failure_msg(() => ignore(fix_tac(bad)), "FIX_TAC: invalid pattern")
  }
}

///|
test "intro_tac handles prefixes, conjunction/disjunction postfixes, nesting, and errors" {
  let tm = @term_syntax.parse_term
  // Combined prefix (`forall` + destruct) and `{ ... & ... }` postfix.
  let gls1 = run_tac(
    "∀ x : A, (P : (A) -> Bool)(x) → (((Q : (A) -> Bool)(x) → (R : (A) -> Bool)(x)) && ((S : (A) -> Bool)(x) || (U : (A) -> Bool)(x)))",
    intro_tac("forall[a]; hp { hq & #2 }"),
  )
  assert_eq(gls1.length(), 2)
  assert_eq(gls1[0].0, [
    ("hq", tm("(Q : (A) -> Bool)((a : A))")),
    ("hp", tm("(P : (A) -> Bool)((a : A))")),
  ])
  assert_eq(gls1[0].1, tm("(R : (A) -> Bool)((a : A))"))
  assert_eq(gls1[1].0, [("hp", tm("(P : (A) -> Bool)((a : A))"))])
  assert_eq(gls1[1].1, tm("(U : (A) -> Bool)((a : A))"))

  // Empty intro, `{}` and `{ & }`, hex disjunction index `#0x2`.
  let gls2 = run_tac("(p : Bool) && (q : Bool)", intro_tac("{ & }"))
  assert_eq(gls2.length(), 2)
  assert_eq(gls2[0].1, tm("(p : Bool)"))
  assert_eq(gls2[1].1, tm("(q : Bool)"))

  let gls3 = run_tac(
    "(p : Bool) || ((q : Bool) || (r : Bool))",
    intro_tac("#0x2 #1"),
  )
  assert_eq(gls3.length(), 1)
  assert_eq(gls3[0].1, tm("(q : Bool)"))

  // Error cases.
  for bad in ["#0", "#foo", "hp }", "{hp", ";"] {
    assert_failure_msg(
      () => ignore(intro_tac(bad)),
      "Garbage after intro pattern",
    )
  }
  for bad in ["hp;", "hp; {a & b}", "forall x; "] {
    assert_failure_msg(
      () => ignore(intro_tac(bad)),
      "Prefix intro pattern expected",
    )
  }
  for bad in ["a | ; b", "{a | }", "#2 a |"] {
    assert_failure_msg(() => ignore(intro_tac(bad)), "Disjunction expected")
  }
  assert_failure_msg(
    () => ignore(intro_tac("!x; hp")),
    "'!' notation has been removed; use 'forall'",
  )
}

///|
test "hyp_tac handles in-place rule, remove `:`, keep `->`, numeric labels, and errors" {
  let tm = @term_syntax.parse_term
  let label = (name : String) => {
    @tactics.disch_then(th => @tactics.label_tac(name, th))
  }
  // Numeric label in-place rule.
  let gls1 = run_tac(
    "(a : Bool) && (b : Bool) → (c : Bool)",
    @tactics.then_tac(label("1"), hyp_tac("1", @bool.conjunct1)),
  )
  assert_eq(gls1.length(), 1)
  assert_eq(gls1[0].0, [("1", tm("(a : Bool)"))])

  // Compact `h->ha|hb` (keep original assumption and split).
  let gls2 = run_tac(
    "(a : Bool) || (b : Bool) → (c : Bool)",
    @tactics.then_tac(label("h"), hyp_tac("h->ha|hb", th => th)),
  )
  assert_eq(gls2.length(), 2)
  assert_eq(gls2[0].0, [
    ("ha", tm("(a : Bool)")),
    ("h", tm("(a : Bool) || (b : Bool)")),
  ])
  assert_eq(gls2[1].0, [
    ("hb", tm("(b : Bool)")),
    ("h", tm("(a : Bool) || (b : Bool)")),
  ])

  // Remove with obtain + comment.
  let gls3 = run_tac(
    "(∃ x : A, (P : (A) -> Bool)(x)) → (R : Bool)",
    @tactics.then_tac(label("h"), hyp_tac("h: // unpack\n @x. hx", th => th)),
  )
  assert_eq(gls3.length(), 1)
  assert_eq(gls3[0].0, [("hx", tm("(P : (A) -> Bool)((x : A))"))])

  // Error cases.
  for bad in ["", ": ha", "-> ha", "h ;", "h:", "h ->", "in", "h ->+ a"] {
    assert_failure_msg(
      () => ignore(hyp_tac(bad, th => th)),
      "HYP_TAC: invalid pattern",
    )
  }
  assert_failure_msg(
    () => ignore(hyp_tac("h: a |", th => th)),
    "Disjunction expected",
  )
}
