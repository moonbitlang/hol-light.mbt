// Kernel-safety and interface-verification test for Boyer_Moore/environment.

///|
test "Boyer_Moore/environment verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Boyer_Moore/environment")
  @environment.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Boyer_Moore/environment"),
    @environment.theory_interface,
  )
}
