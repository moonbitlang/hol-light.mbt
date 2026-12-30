///|
fn ensure_theories() -> Unit {
  ignore(@arith.thm("ADD_SYM"))
  ignore(@lists.thm("LENGTH_APPEND"))
  ignore(@simp.rewrite_tac)
}

///|
test "q and qty capture source, version, and callsite location" {
  let tq = @quote.q("∀ n : Num, n + 0 == n")
  assert_eq(tq.source(), "∀ n : Num, n + 0 == n")
  assert_eq(tq.version(), @quote.SyntaxVersion::V1)
  assert_true(tq.loc().to_string().contains("quote_test.mbt"))
  let tyq = @quote.qty("List[Num]")
  assert_eq(tyq.source(), "List[Num]")
  assert_eq(tyq.version(), @quote.SyntaxVersion::V1)
  assert_true(tyq.loc().to_string().contains("quote_test.mbt"))
}

///|
test "elab_term closed and polymorphic policies" {
  ensure_theories()
  let closed = @quote.elab_term(@quote.q("∀ n : Num, n + 0 == n"))
  assert_true(
    @basics.aconv(closed, @term_syntax.parse_term("∀ n : Num, n + 0 == n")),
  )
  // Unexpected free variable (e.g. typo in constant name) is rejected under closed policy
  let bad_fv = try {
    ignore(@quote.elab_term(@quote.q("∀ n : Num, unknown_fn(n) == n")))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(bad_fv is Some(msg) && msg.contains("unexpected free variable"))
  // Unexpected type variable (e.g. typo `Nmu` for `Num`) is rejected under closed policy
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
    policy=@quote.Policy::polymorphic(["A"]),
  )
  assert_true(
    @basics.aconv(
      poly,
      @term_syntax.parse_term("∀ xs : List[A], APPEND(NIL, xs) == xs"),
    ),
  )
  // Invented type variable (`NIL` with no expected type) is rejected under closed policy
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
test "elab_type rejects unexpected type variables unless allowed" {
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
  assert_true(bad is Some(msg) && msg.contains("unexpected type variable"))
  let ok_poly = @quote.elab_type(
    @quote.qty("List[A]"),
    policy=@quote.Policy::polymorphic(["A"]),
  )
  assert_eq(ok_poly, @term_syntax.parse_type("List[A]"))
}

///|
test "ambiguous context variable rejects bare reference and accepts explicit annotation" {
  ensure_theories()
  let num_ty = @term_syntax.parse_type("Num")
  let bool_ty = @kernel.bool_ty
  let ctx = [@kernel.mk_var("x", num_ty), @kernel.mk_var("x", bool_ty)]
  // Bare `x` is ambiguous when both `x : Num` and `x : Bool` are in scope
  let bad = try {
    ignore(@quote.elab_term_in_context(ctx, @quote.q("x")))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(bad is Some(msg) && msg.contains("ambiguous"))
  // Explicit annotation disambiguates cleanly
  let ok = @quote.elab_term_in_context(ctx, @quote.q("(x : Num) + 1"))
  assert_true(@basics.aconv(ok, @term_syntax.parse_term("(x : Num) + 1")))
  // Expected type also disambiguates cleanly
  let ok_expected = @quote.elab_term_in_context(
    ctx,
    @quote.q("x"),
    expected_ty=bool_ty,
  )
  assert_eq(ok_expected, @kernel.mk_var("x", bool_ty))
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
  // Polymorphic theorem: LENGTH_APPEND : ∀ l : List[A], ∀ m : List[A], LENGTH(APPEND(l, m)) == LENGTH(l) + LENGTH(m)
  // Instantiating with `[q("NIL"), q("xs")]` where `xs : List[Num]` infers `NIL : List[Num]` jointly!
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

  // Monomorphic theorem: ADD_SYM : ∀ m : Num, ∀ n : Num, m + n == n + m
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
    msg.contains("leading universal quantifier"),
  )
}

///|
test "ambiguous variable named like constant T never silently resolves to global constant" {
  ensure_theories()
  let num_ty = @term_syntax.parse_type("Num")
  let ctx = [@kernel.mk_var("T", @kernel.bool_ty), @kernel.mk_var("T", num_ty)]
  // `(T : Bool)` must elaborate to the variable `T : Bool`, NOT constant `T`!
  let v = @quote.elab_term_in_context(ctx, @quote.q("(T : Bool)"))
  assert_eq(v, @kernel.mk_var("T", @kernel.bool_ty))
  // Literal `true` still elaborates to global constant `T`
  let c = @quote.elab_term_in_context(ctx, @quote.q("true"))
  assert_eq(c, @kernel.mk_const("T", @list.List([])))
  // Independent items in `elab_terms_in_context` can use distinct types for ambiguous `x`
  let ctx2 = [@kernel.mk_var("x", num_ty), @kernel.mk_var("x", @kernel.bool_ty)]
  let pair = @quote.elab_terms_in_context(ctx2, [
    (@quote.q("(x : Num)"), None),
    (@quote.q("(x : Bool)"), None),
  ])
  assert_eq(pair[0], @kernel.mk_var("x", num_ty))
  assert_eq(pair[1], @kernel.mk_var("x", @kernel.bool_ty))
}

///|
test "V1 fixed resolution stays pinned even when fixed_resolution ref is toggled" {
  ensure_theories()
  let saved = @term_syntax.fixed_resolution.val
  @term_syntax.fixed_resolution.val = false
  defer {
    @term_syntax.fixed_resolution.val = saved
  }
  let t = @quote.elab_term(@quote.q("∀ n : Num, n + 0 == n"))
  assert_true(
    @basics.aconv(t, @term_syntax.parse_term("∀ n : Num, n + 0 == n")),
  )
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
  // Reject stray free variable on RHS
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
  // Reject misspelled LHS head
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
  // Reject outer quantified variable not bound on LHS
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
  // Reject universally quantifying the definition head itself!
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

///|
test "joint elaboration preserves generalized tuple pattern binders" {
  ensure_theories()
  let res = @quote.elab_terms_in_context([], [
    (@quote.q("∀ (a, b) : (Num, Num), a == b"), None),
    (@quote.q("∀ (a, b) : (Bool, Bool), a == b"), None),
  ])
  assert_true(
    @basics.aconv(
      res[0],
      @term_syntax.parse_term("∀ (a, b) : (Num, Num), a == b"),
    ),
  )
  assert_true(
    @basics.aconv(
      res[1],
      @term_syntax.parse_term("∀ (a, b) : (Bool, Bool), a == b"),
    ),
  )
}

///|
test "elab_type enforces allow_type_invention even when allow_type_vars is true" {
  ensure_theories()
  let poly_no_invent : @quote.Policy = {
    allow_free_vars: false,
    allow_type_vars: true,
    allow_type_invention: false,
    allowed_type_vars: [],
  }
  // Explicit type variable A is allowed
  let ok = @quote.elab_type(@quote.qty("List[A]"), policy=poly_no_invent)
  assert_eq(ok, @term_syntax.parse_type("List[A]"))
  // Wildcard `_` inventing `?n` MUST be rejected
  let err = try {
    ignore(@quote.elab_type(@quote.qty("List[_]"), policy=poly_no_invent))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(err is Some(msg) && msg.contains("invented type variable"))
}
