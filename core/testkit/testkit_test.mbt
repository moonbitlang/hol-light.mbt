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
