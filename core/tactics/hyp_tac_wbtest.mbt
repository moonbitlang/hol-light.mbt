///|
fn assert_invalid_using_pattern(s : String) -> Unit raise {
  let err = try {
    ignore(parse_using_pattern(s))
    ""
  } catch {
    Failure(msg) => msg
    e => raise e
  }
  assert_eq(err, "Invalid using pattern")
}

///|
test "parse_using_pattern accepts empty, whitespace, and valid identifiers" {
  assert_eq(parse_using_pattern(""), [])
  assert_eq(parse_using_pattern(" \t\r\n "), [])
  assert_eq(parse_using_pattern("h1"), ["h1"])
  assert_eq(parse_using_pattern("  trans\tinj\r\nh1' 0CLAUSE _a_1 _ __ "), [
    "trans", "inj", "h1'", "0CLAUSE", "_a_1", "_", "__",
  ])
  assert_eq(parse_using_pattern("' _+ _+_x _!x"), ["'", "_+", "_+_x", "_!", "x"])
}

///|
test "parse_using_pattern handles line comments like HOL lexer" {
  assert_eq(parse_using_pattern("// comment only"), [])
  assert_eq(parse_using_pattern("h1 // trailing comment"), ["h1"])
  assert_eq(parse_using_pattern("h1 // + ! \"unterminated é\nh2"), ["h1", "h2"])
  assert_eq(parse_using_pattern("h1//comment\r\nh2//"), ["h1", "h2"])
  assert_invalid_using_pattern("h1 /// not a comment")
  assert_invalid_using_pattern("h1 //_not_a_comment")
}

///|
test "parse_using_pattern rejects reserved words" {
  for
    kw in [
      "let", "in", "and", "if", "then", "else", "match", "with", "function", "when",
    ] {
    assert_invalid_using_pattern(kw)
    assert_invalid_using_pattern("h1 " + kw)
  }
  // Identifiers merely containing reserved words remain valid.
  assert_eq(parse_using_pattern("let1 in_x and' _if"), [
    "let1", "in_x", "and'", "_if",
  ])
}

///|
test "parse_using_pattern rejects symbolic, punctuation, and invalid inputs" {
  for
    bad in [
      "h1 +", "+ h1", "h1 !", "h1 ;", "h1 ,", "h1 (h2)", "h1 . h2", "h1 \"str\"",
      "h1 \"unterminated", "h1 a_+b", "h1 _a_+b", "h1 é", "h1 `x`",
    ] {
    assert_invalid_using_pattern(bad)
  }
}

///|
test "hyp_tac forwards named hypotheses in pattern order" {
  let bty = @kernel.mk_type("bool", @list.List([]))
  let p = @kernel.mk_var("p", bty)
  let q = @kernel.mk_var("q", bty)
  let goal_tm = @bool.mk_imp(p, @bool.mk_imp(q, @bool.mk_conj(p, q)))
  let seen : Array[Term] = []
  let tactic = then_tac(
    then_tac(
      disch_then(th => label_tac("h1", th)),
      disch_then(th => label_tac("h2", th)),
    ),
    hyp_tac(
      ths => {
        for th in ths {
          seen.push(@kernel.concl(th))
        }
        match ths {
          More(th1, tail=More(th2, tail=Empty)) =>
            accept_tac(@bool.conj(th1, th2))
          _ => fail_tac("unexpected theorem count")
        }
      },
      "h1 // first\nh2",
    )(@list.List([])),
  )
  let th = prove(goal_tm, tactic)
  assert_eq(@kernel.concl(th), goal_tm)
  assert_eq(seen, [p, q])
}
