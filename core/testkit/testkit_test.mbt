///|
test "assert_load_no_decls accepts zero delta and ignores deps declarations" {
  @testkit.assert_load_no_decls("test/zero_delta", () => (), deps=() => {
    @kernel.new_type("testkit_dep_ty", 0L)
    @kernel.new_constant("testkit_dep_const", @kernel.bool_ty)
  })
}

///|
test "assert_load_no_decls rejects unexpected new type, constant, or definition" {
  try
    @testkit.assert_load_no_decls("test/new_type", () => {
      @kernel.new_type("testkit_extra_ty", 1L)
    })
  catch {
    Failure(message) => assert_true(message.contains("testkit_extra_ty/1"))
    e => raise e
  } noraise {
    _ => fail("unexpected new type was accepted")
  }
  try
    @testkit.assert_load_no_decls("test/new_const", () => {
      @kernel.new_constant("testkit_extra_const", @kernel.bool_ty)
    })
  catch {
    Failure(message) => assert_true(message.contains("testkit_extra_const"))
    e => raise e
  } noraise {
    _ => fail("unexpected new constant was accepted")
  }
  try
    @testkit.assert_load_no_decls("test/new_def", () => {
      @kernel.with_trusted_import("test/new_def", imp => {
        imp.add_definition(@kernel.mk_var("testkit_extra_def", @kernel.bool_ty))
      })
    })
  catch {
    Failure(message) =>
      assert_eq(
        message, "assert_load_no_decls(test/new_def): expected 0 definitions, got 1",
      )
    e => raise e
  } noraise {
    _ => fail("unexpected new definition was accepted")
  }
}

///|
test "check_axioms rejects an axiom that is not upstream's" {
  // nothing asserted yet
  @testkit.check_axioms()
  let p = @kernel.mk_var("p", @kernel.bool_ty)
  let _ = @kernel.new_axiom(p)
  try @testkit.check_axioms() catch {
    Failure(message) =>
      assert_eq(message, "check_axioms: unexpected axiom |- p:bool")
    e => raise e
  } noraise {
    _ => fail("an unknown axiom was accepted")
  }
}

///|
test "normalize_counters renumbers invented type and pattern variables by first appearance" {
  let log = "x:?57 y:?12 GEN%PVAR%42 z:?12 w:?99 GEN%PVAR%7 GEN%PVAR%42"
  inspect(
    @testkit.normalize_counters(log),
    content="x:?1 y:?2 GEN%PVAR%1 z:?2 w:?3 GEN%PVAR%2 GEN%PVAR%1",
  )
}
