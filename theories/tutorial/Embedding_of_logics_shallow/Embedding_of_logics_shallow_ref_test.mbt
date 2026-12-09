// Kernel-safety and interface-verification test for Tutorial/Embedding_of_logics_shallow.

///|
test "Tutorial/Embedding_of_logics_shallow verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Embedding_of_logics_shallow")
  @Embedding_of_logics_shallow.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Embedding_of_logics_shallow"),
    @Embedding_of_logics_shallow.theory_interface,
  )
}
