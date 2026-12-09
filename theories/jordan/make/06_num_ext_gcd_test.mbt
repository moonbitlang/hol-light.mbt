// Kernel-safety and interface-verification test for Jordan/num_ext_gcd.

///|
test "Jordan/num_ext_gcd verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Jordan/num_ext_gcd")
  @num_ext_gcd.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Jordan/num_ext_gcd"),
    @num_ext_gcd.theory_interface,
  )
}
