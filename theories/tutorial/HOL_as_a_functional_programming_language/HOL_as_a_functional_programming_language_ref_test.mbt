// Kernel-safety and interface-verification test for Tutorial/HOL_as_a_functional_programming_language.

///|
test "Tutorial/HOL_as_a_functional_programming_language verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/HOL_as_a_functional_programming_language")
  @HOL_as_a_functional_programming_language.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/HOL_as_a_functional_programming_language"),
    @HOL_as_a_functional_programming_language.theory_interface,
  )
}
