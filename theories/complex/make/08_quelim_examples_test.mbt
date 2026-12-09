// Kernel-safety and interface-verification test for Complex/quelim_examples.

///|
test "Complex/quelim_examples verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Complex/quelim_examples")
  @quelim_examples.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Complex/quelim_examples"),
    @quelim_examples.theory_interface,
  )
}
