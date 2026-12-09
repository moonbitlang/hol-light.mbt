// Kernel-safety and interface-verification test for Jordan/num_ext_nabs.

///|
test "Jordan/num_ext_nabs verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Jordan/num_ext_nabs")
  @num_ext_nabs.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Jordan/num_ext_nabs"),
    @num_ext_nabs.theory_interface,
  )
}
