///|
fn joint_error(items : Array[(Quote, @preterm.Pretype?)]) -> String raise {
  try elab_terms_in_context([], items, strict_policy([])) catch {
    Failure(msg) => msg
    e => raise e
  } noraise {
    _ => fail("expected joint elaboration to fail")
  }
}

///|
test "joint elaboration locates invalid syntax, ill-typed terms and invented types at their own callsites" {
  ignore(@arith.thm("ADD_SYM"))
  ignore(@lists.thm("LENGTH_APPEND"))
  let first = q("17")
  let second = q("true")
  let bad_syntax = q("1 +")
  let bad_term = q("true == 0")
  let unsolved = q("NIL")
  let stray = q("(unknown_name : Num)")
  for
    pair in [
      (bad_syntax, "term syntax"),
      (bad_term, "typechecking error"),
      (unsolved, "cannot infer type"),
      (stray, "unexpected free variable"),
    ] {
    let (bad, detail) = pair
    let msg = joint_error([(first, None), (second, None), (bad, None)])
    assert_true(
      msg.has_prefix("quote elaboration error at \{bad.loc}: item #3: "),
    )
    assert_true(msg.contains(detail))
    assert_true(msg.has_suffix("(in `\{bad.source}`)"))
    assert_false(msg.contains("\{first.loc}"))
    assert_false(msg.contains("quote_spine"))
  }
  let num = @preterm.pretype_of_type(@term_syntax.parse_type("Num"))
  let msg = joint_error([(first, None), (second, Some(num))])
  assert_true(
    msg.has_prefix("quote elaboration error at \{second.loc}: item #2: "),
  )
  assert_true(msg.has_suffix("(in `true`)"))
  let single = joint_error([(second, Some(num))])
  assert_eq(single, msg.replace(old="item #2: ", new=""))
}

///|
test "joint elaboration lists every callsite for incompatible shared types" {
  ignore(@lists.thm("LENGTH_APPEND"))
  let shared = @preterm.new_type_var()
  let quotes = [q("NIL"), q("[0]"), q("[true]")]
  let msg = joint_error(quotes.map(quote => (quote, Some(shared))))
  assert_true(
    msg.has_prefix(
      "quote elaboration error across 3 quotes: typechecking error",
    ),
  )
  for i, quote in quotes {
    assert_true(
      msg.contains("item #\{i + 1} at \{quote.loc}: `\{quote.source}`"),
    )
  }
  assert_false(msg.contains("quote_spine"))
  assert_false(msg.contains("cannot infer type"))
}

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
