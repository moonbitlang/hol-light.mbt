// Kernel-safety and interface-verification test for Tutorial/Semantics_of_programming_languages_shallow.

///|
test "Tutorial/Semantics_of_programming_languages_shallow verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Semantics_of_programming_languages_shallow")
  @Semantics_of_programming_languages_shallow.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Semantics_of_programming_languages_shallow"),
    @Semantics_of_programming_languages_shallow.theory_interface,
  )
}
