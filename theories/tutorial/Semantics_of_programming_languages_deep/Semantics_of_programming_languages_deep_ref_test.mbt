// Kernel-safety and interface-verification test for Tutorial/Semantics_of_programming_languages_deep.

///|
test "Tutorial/Semantics_of_programming_languages_deep verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Semantics_of_programming_languages_deep")
  @Semantics_of_programming_languages_deep.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Semantics_of_programming_languages_deep"),
    @Semantics_of_programming_languages_deep.theory_interface,
  )
}
