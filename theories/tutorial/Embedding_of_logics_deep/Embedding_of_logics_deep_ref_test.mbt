// Kernel-safety and interface-verification test for Tutorial/Embedding_of_logics_deep.

///|
test "Tutorial/Embedding_of_logics_deep verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Embedding_of_logics_deep")
  @Embedding_of_logics_deep.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Embedding_of_logics_deep"),
    @Embedding_of_logics_deep.theory_interface,
  )
}
