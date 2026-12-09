// Kernel-safety and interface-verification test for Logic/unif.

///|
test "Logic/unif verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/unif")
  @unif.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/unif"),
    @unif.theory_interface,
  )
}
