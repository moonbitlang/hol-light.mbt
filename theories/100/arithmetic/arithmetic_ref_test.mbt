// Kernel-safety and interface-verification test for 100/arithmetic.

///|
test "100/arithmetic verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/arithmetic")
  @arithmetic.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/arithmetic"),
    @arithmetic.theory_interface,
  )
}
