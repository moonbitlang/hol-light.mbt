///|
fn expect_rejected(spec : TypeSpec, expected : String) -> Unit raise {
  let registry = the_inductive_types().val
  let types = @kernel.types().length()
  let constants = @kernel.constants().length()
  try define_type_spec(spec) catch {
    Failure(msg) => assert_eq(msg, expected)
    e => raise e
  } noraise {
    _ => fail("accepted invalid datatype definition")
  }
  assert_eq(the_inductive_types().val, registry)
  assert_eq(@kernel.types().length(), types)
  assert_eq(@kernel.constants().length(), constants)
}

///|
test "checked recursive spec registers once and supplies induction and constructor rules" {
  let name = "spec_tree"
  let tree = @kernel.mk_vartype(name)
  let leaf = ("SpecLeaf", @list.List([@kernel.bool_ty]))
  let node = ("SpecNode", @list.List([tree, tree]))
  let spec = @list.List([(tree, @list.List([leaf, node]))])
  let registry = the_inductive_types()
  let before = registry.val.length()
  let store = @theory.store("Test/define_type_spec")
  store.mark_proof_start()
  let result = define_type_spec(spec)
  let (ith, rth) = result
  store.set("TREE_INDUCT", ith)
  store.set("TREE_RECURSION", rth)
  let quoted_key = Json(spec_key(spec)).stringify()
  assert_true(
    store
    .export_interface()
    .contains("state ind_type \{quoted_key} TREE_INDUCT TREE_RECURSION"),
  )
  assert_eq(@kernel.get_type_arity(name), 0L)
  assert_eq(registry.val.length(), before + 1)
  assert_eq(registry.val.lookup(spec_key(spec)), Some(result))
  assert_eq(define_type_spec(spec), result)
  assert_eq(
    define_type(
      "enum Spec_tree { SpecLeaf(Bool); SpecNode(Spec_tree, Spec_tree) }",
    ),
    result,
  )
  assert_eq(registry.val.length(), before + 1)
  let (_, ind, rec_thm) = @lib.assoc(name, @class.inductive_type_store().val)
  assert_eq((ind, rec_thm), result)
  assert_eq(cases(name), prove_cases_thm(ith))
  assert_eq(distinctness(name), prove_constructors_distinct(rth))
  assert_eq(injectivity(name), prove_constructors_injective(rth))

  // Neither constructor order nor the distinction between a type variable
  // and a type constructor may be lost when identifying a benign repeat.
  let changed = ("SpecLeaf", @list.List([@kernel.mk_vartype("bool")]))
  for ctors in [@list.List([node, leaf]), @list.List([changed, node])] {
    expect_rejected(
      @list.List([(tree, ctors)]),
      "define_type: type :spec_tree already defined",
    )
  }
  @testkit.check_axioms()
}

///|
test "textual definitions keep source keys and interoperate with structured groups" {
  let source = "enum Spec_even { SpecZero; SpecES(Spec_odd) } enum Spec_odd { SpecOS(Spec_even) }"
  let spec = @term_syntax.parse_type_definition(source)
  let registry = the_inductive_types()
  let before = registry.val.length()
  let result = define_type(source)
  assert_eq(registry.val.lookup(source), Some(result))
  assert_eq(define_type(source), result)
  assert_eq(define_type_spec(spec), result)
  assert_eq(registry.val.length(), before + 1)
  for name in ["spec_even", "spec_odd"] {
    let (_, ith, rth) = @lib.assoc(name, @class.inductive_type_store().val)
    assert_eq((ith, rth), result)
  }
  assert_eq(
    define_type("list = NIL | CONS A list"),
    (thm("list_INDUCT"), thm("list_RECURSION")),
  )
  @testkit.check_axioms()
}

///|
test "checked specs reject invalid heads and conflicts before defining any group member" {
  let a = @kernel.mk_vartype("spec_fresh_a")
  let b = @kernel.mk_vartype("spec_fresh_b")
  let ctor_a = @list.List([("SpecFreshA", @list.List([]))])
  let ctor_b = @list.List([("SpecFreshB", @list.List([]))])
  expect_rejected(
    @list.List([(a, ctor_a), (@kernel.bool_ty, ctor_b)]),
    "dest_vartype: type constructor not a variable",
  )
  expect_rejected(
    @list.List([(a, ctor_a), (a, ctor_b)]),
    "define_type: multiple definitions of a type",
  )
  expect_rejected(
    @list.List([(a, ctor_a), (b, ctor_a)]),
    "define_type: multiple instances of a constructor",
  )
  expect_rejected(
    @list.List([(a, ctor_a), (@kernel.mk_vartype("bool"), ctor_b)]),
    "define_type: type :bool already defined",
  )
  expect_rejected(
    @list.List([(a, ctor_a), (b, @list.List([("T", @list.List([]))]))]),
    "define_type: constant T already defined",
  )
  let empty_error = "define_type: expected at least one type and a constructor for each type"
  expect_rejected(@list.List([]), empty_error)
  expect_rejected(@list.List([(a, ctor_a), (b, @list.List([]))]), empty_error)
  @testkit.check_axioms()
}
