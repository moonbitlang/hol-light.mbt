// Kernel-safety and interface-verification test for Boyer_Moore/rewrite_rules.

///|
test "Boyer_Moore/rewrite_rules verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Boyer_Moore/rewrite_rules")
  @rewrite_rules.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Boyer_Moore/rewrite_rules"),
    @rewrite_rules.theory_interface,
  )
}
