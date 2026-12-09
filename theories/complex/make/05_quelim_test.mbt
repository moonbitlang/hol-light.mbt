// Kernel-safety and interface-verification test for Complex/quelim.

///|
test "Complex/quelim verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Complex/quelim")
  @quelim.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Complex/quelim"),
    @quelim.theory_interface,
  )
}
