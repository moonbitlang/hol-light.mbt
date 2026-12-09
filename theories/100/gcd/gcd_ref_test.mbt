// Kernel-safety and interface-verification test for 100/gcd.

///|
test "100/gcd verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/gcd")
  @gcd.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/gcd"),
    @gcd.theory_interface,
  )
}
