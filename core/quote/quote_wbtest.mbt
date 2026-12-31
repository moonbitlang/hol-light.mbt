///|
test "internal joint elaboration isolates ambiguous vars and preserves generalized tuple pattern binders" {
  ignore(@arith.thm("ADD_SYM"))
  let num_ty = @term_syntax.parse_type("Num")
  let ctx2 = [@kernel.mk_var("x", num_ty), @kernel.mk_var("x", @kernel.bool_ty)]
  let pair = elab_terms_in_context(
    ctx2,
    [(q("(x : Num)"), None), (q("(x : Bool)"), None)],
    strict_policy([]),
  )
  assert_eq(pair[0], @kernel.mk_var("x", num_ty))
  assert_eq(pair[1], @kernel.mk_var("x", @kernel.bool_ty))

  let res = elab_terms_in_context(
    [],
    [
      (q("∀ (a, b) : (Num, Num), a == b"), None),
      (q("∀ (a, b) : (Bool, Bool), a == b"), None),
    ],
    strict_policy([]),
  )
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
test "internal elab_type_with_policy enforces allow_type_invention even when allow_type_vars is true" {
  ignore(@arith.thm("ADD_SYM"))
  ignore(@lists.thm("LENGTH_APPEND"))
  let poly_no_invent : Policy = {
    allow_free_vars: false,
    allow_type_vars: true,
    allow_type_invention: false,
    allowed_type_vars: [],
  }
  let ok = elab_type_with_policy(qty("List[A]"), poly_no_invent)
  assert_eq(ok, @term_syntax.parse_type("List[A]"))
  let err = try {
    ignore(elab_type_with_policy(qty("List[_]"), poly_no_invent))
    None
  } catch {
    Failure(msg) => Some(msg)
    e => raise e
  }
  assert_true(err is Some(msg) && msg.contains("invented type variable"))
}
