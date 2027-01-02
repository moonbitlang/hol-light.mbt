///|
fn ensure_theories() -> Unit {
  ignore(@arith.thm("ADD_SYM"))
  ignore(@lists.thm("LENGTH_APPEND"))
  ignore(@simp.rewrite_tac)
}

///|
test "elab_term closed and explicit polymorphic type_vars" {
  ensure_theories()
  let closed = @quote.elab_term(@quote.q("∀ n : Num, n + 0 == n"))
  assert_true(
    @basics.aconv(closed, @term_syntax.parse_term("∀ n : Num, n + 0 == n")),
  )
  // Unexpected free variable (e.g. typo in constant name) is rejected with callsite location
  let bad_fv = try {
    ignore(@quote.elab_term(@quote.q("∀ n : Num, unknown_fn(n) == n")))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(
    bad_fv is Some(msg) &&
    msg.contains("quote_test.mbt") &&
    msg.contains("unexpected free variable"),
  )
  // Unexpected type variable (e.g. typo `Nmu` for `Num`) is rejected
  let bad_tv = try {
    ignore(@quote.elab_term(@quote.q("∀ x : Nmu, x == x")))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(bad_tv is Some(msg) && msg.contains("unexpected type variable"))
  // Explicitly declared polymorphic type variables succeed
  let poly = @quote.elab_term(
    @quote.q("∀ xs : List[A], APPEND(NIL, xs) == xs"),
    type_vars=["A"],
  )
  assert_true(
    @basics.aconv(
      poly,
      @term_syntax.parse_term("∀ xs : List[A], APPEND(NIL, xs) == xs"),
    ),
  )
  // Invented type variable (`NIL` with no expected type) is rejected
  let bad_inv = try {
    ignore(@quote.elab_term(@quote.q("NIL == NIL")))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(bad_inv is Some(msg) && msg.contains("cannot infer type"))
}

///|
test "elab_type rejects unexpected and invented type variables unless explicitly listed" {
  ensure_theories()
  let ty = @quote.elab_type(@quote.qty("List[Num]"))
  assert_eq(ty, @term_syntax.parse_type("List[Num]"))
  let bad = try {
    ignore(@quote.elab_type(@quote.qty("List[Nmu]")))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(
    bad is Some(msg) &&
    msg.contains("quote_test.mbt") &&
    msg.contains("unexpected type variable"),
  )
  let ok_poly = @quote.elab_type(@quote.qty("List[A]"), type_vars=["A"])
  assert_eq(ok_poly, @term_syntax.parse_type("List[A]"))
  let bad_wild = try {
    ignore(@quote.elab_type(@quote.qty("List[_]"), type_vars=["A"]))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(bad_wild is Some(msg) && msg.contains("invented type variable"))
}

///|
test "ambiguous context variable rejects bare reference and accepts explicit annotation" {
  ensure_theories()
  let num_ty = @term_syntax.parse_type("Num")
  let bool_ty = @kernel.bool_ty
  let ctx = [@kernel.mk_var("x", num_ty), @kernel.mk_var("x", bool_ty)]
  // Bare `x` is ambiguous when both `x : Num` and `x : Bool` are in scope
  let bad = try {
    ignore(@quote.elab_term(@quote.q("x"), ctx~))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(bad is Some(msg) && msg.contains("ambiguous"))
  // Explicit annotation disambiguates cleanly
  let ok = @quote.elab_term(@quote.q("(x : Num) + 1"), ctx~)
  assert_true(@basics.aconv(ok, @term_syntax.parse_term("(x : Num) + 1")))
  // Expected type also disambiguates cleanly
  let ok_expected = @quote.elab_term(@quote.q("x"), ctx~, expected_ty=bool_ty)
  assert_eq(ok_expected, @kernel.mk_var("x", bool_ty))
}

///|
test "elab_term_in_goal binds goal variables and ambient type variables" {
  ensure_theories()
  let list_a = @term_syntax.parse_type("List[A]")
  let xs = @kernel.mk_var("xs", list_a)
  let g : @tactics.Goal = (@list.List([]), @basics.mk_eq(xs, xs))
  let t = @quote.elab_term_in_goal(g, @quote.q("APPEND(NIL, xs) == xs"))
  assert_true(
    @basics.aconv(
      t,
      @term_syntax.parse_term("APPEND(NIL, (xs : List[A])) == xs"),
    ),
  )
}

///|
test "exists_l_tac and have_tac elaborate in goal context without redundant types" {
  ensure_theories()
  let goal = @quote.elab_term(
    @quote.q(
      "∀ out : List[Num], ∃ ys : List[Num], ∃ zs : List[Num], APPEND(ys, zs) == out && LENGTH(ys) == 0",
    ),
  )
  let th = @tactics.prove(
    goal,
    @tactics.every(
      @list.List([
        @tactics.gen_tac,
        @quote.exists_l_tac([@quote.q("NIL"), @quote.q("out")]),
        @quote.have_tac(
          @quote.q("LENGTH((NIL : List[Num])) == 0"),
          @simp.rewrite_tac(@list.List([@lists.thm("LENGTH")])),
        ),
        @simp.asm_rewrite_tac(@list.List([@lists.thm("APPEND")])),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(th), goal))
  assert_true(@kernel.hyp(th).is_empty())
}

///|
test "mp_at instantiates monomorphic and polymorphic theorems jointly in goal context" {
  ensure_theories()
  let goal = @quote.elab_term(
    @quote.q(
      "∀ xs : List[Num], LENGTH(APPEND(NIL, xs)) == LENGTH((NIL : List[Num])) + LENGTH(xs)",
    ),
  )
  let th = @tactics.prove(
    goal,
    @tactics.every(
      @list.List([
        @tactics.gen_tac,
        @quote.mp_at(@lists.thm("LENGTH_APPEND"), [
          @quote.q("NIL"),
          @quote.q("xs"),
        ]),
        @tactics.disch_then(t => @tactics.accept_tac(t)),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(th), goal))
  assert_true(@kernel.hyp(th).is_empty())

  let goal2 = @quote.elab_term(
    @quote.q("∀ a : Num, ∀ b : Num, a + b == b + a"),
  )
  let th2 = @tactics.prove(
    goal2,
    @tactics.every(
      @list.List([
        @tactics.repeat_tac(@tactics.gen_tac),
        @quote.mp_at(@arith.thm("ADD_SYM"), [@quote.q("a"), @quote.q("b")]),
        @tactics.disch_then(t => @tactics.accept_tac(t)),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(th2), goal2))
  assert_true(@kernel.hyp(th2).is_empty())
  @testkit.check_axioms()
}

///|
test "inst_thm distinguishes a bad argument from an unresolved shared type" {
  ensure_theories()
  try
    @quote.inst_thm(@arith.thm("ADD_SYM"), [@quote.q("17"), @quote.q("true")])
  catch {
    Failure(msg) => {
      assert_true(msg.contains("quote_test.mbt"))
      assert_true(msg.contains("item #2: typechecking error"))
      assert_true(msg.has_suffix("(in `true`)"))
      assert_false(msg.contains("`17`"))
    }
    e => raise e
  } noraise {
    _ => fail("expected a Num argument")
  }
  try
    @quote.inst_thm(@lists.thm("LENGTH_APPEND"), [
      @quote.q("NIL"),
      @quote.q("APPEND(NIL, NIL)"),
    ])
  catch {
    Failure(msg) => {
      assert_true(msg.contains("across 2 quotes"))
      assert_true(msg.contains("cannot infer type"))
      assert_true(msg.contains("item #1 at ") && msg.contains("`NIL`"))
      assert_true(
        msg.contains("item #2 at ") && msg.contains("`APPEND(NIL, NIL)`"),
      )
      assert_false(msg.contains("quote_spine"))
    }
    e => raise e
  } noraise {
    _ => fail("expected an unsolved list element type")
  }
}

///|
test "inst_thm rejects excess arguments with clear location diagnostic" {
  ensure_theories()
  let err = try {
    ignore(
      @quote.inst_thm(@arith.thm("ADD_SYM"), [
        @quote.q("0"),
        @quote.q("1"),
        @quote.q("2"),
      ]),
    )
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(
    err is Some(msg) &&
    msg.contains("quote_test.mbt") &&
    msg.contains("item #3: ") &&
    msg.has_suffix("(in `2`)") &&
    msg.contains("leading universal quantifier"),
  )
}

///|
test "ambiguous variable named like constant T never silently resolves to global constant" {
  ensure_theories()
  let num_ty = @term_syntax.parse_type("Num")
  let ctx = [@kernel.mk_var("T", @kernel.bool_ty), @kernel.mk_var("T", num_ty)]
  // `(T : Bool)` must elaborate to the variable `T : Bool`, NOT constant `T`!
  let v = @quote.elab_term(@quote.q("(T : Bool)"), ctx~)
  assert_eq(v, @kernel.mk_var("T", @kernel.bool_ty))
  // Literal `true` still elaborates to global constant `T`
  let c = @quote.elab_term(@quote.q("true"), ctx~)
  assert_eq(c, @kernel.mk_const("T", @list.List([])))
}

///|
test "V1 fixed resolution stays pinned when live interface has an alias" {
  ensure_theories()
  let expected = @term_syntax.parse_term("∀ n : Num, n + 0 == n")
  let num_binop = @term_syntax.parse_type("(Num, Num) -> Num")
  @preterm.with_interface_restored(() => {
    @printer.the_interface.val = @printer.the_interface.val.prepend(
      ("+", ("*", num_binop)),
    )
    let t = @quote.elab_term(@quote.q("∀ n : Num, n + 0 == n"))
    assert_true(@basics.aconv(t, expected))
  })
}

///|
test "spec_tac rejects capturing an unrelated free variable in goal conclusion" {
  ensure_theories()
  let num_ty = @term_syntax.parse_type("Num")
  let x = @kernel.mk_var("x", num_ty)
  let y = @kernel.mk_var("y", num_ty)
  let g : @tactics.Goal = (@list.List([]), @basics.mk_eq(x, y))
  let err = try {
    ignore(@quote.spec_tac(@quote.q("x"), @quote.q("y"))(g))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(err is Some(msg) && msg.contains("already occurs free"))
}

///|
test "elab_def_eq accepts fresh head and rejects stray RHS variables, misspelled heads, and unused quantifiers" {
  ensure_theories()
  let ok = @quote.elab_def_eq(
    "my_double",
    @quote.q("my_double((n : Num)) == n + n"),
  )
  assert_true(@basics.is_eq(ok))
  let bad_rhs = try {
    ignore(
      @quote.elab_def_eq("my_double", @quote.q("my_double((n : Num)) == n + m")),
    )
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(bad_rhs is Some(msg) && msg.contains("unexpected free variable"))
  let bad_head = try {
    ignore(
      @quote.elab_def_eq("my_double", @quote.q("my_dobule((n : Num)) == n + n")),
    )
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(bad_head is Some(msg) && msg.contains("expected LHS head"))
  let bad_q = try {
    ignore(
      @quote.elab_def_eq(
        "my_double",
        @quote.q("∀ n : Num, ∀ z : Num, my_double(n) == n + z"),
      ),
    )
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(bad_q is Some(msg) && msg.contains("does not appear in LHS"))
  let bad_qhead = try {
    ignore(
      @quote.elab_def_eq("fresh_n", @quote.q("∀ fresh_n : Num, fresh_n == 0")),
    )
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(
    bad_qhead is Some(msg) && msg.contains("must not be universally quantified"),
  )
}
