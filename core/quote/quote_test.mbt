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
