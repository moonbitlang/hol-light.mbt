// Kernel-safety and interface-verification test for Formal_ineqs/lib/ssreflect/ssreflect.

///|
test "Formal_ineqs/lib/ssreflect/ssreflect verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/lib/ssreflect/ssreflect")
  @ssreflect.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/lib/ssreflect/ssreflect"),
    @ssreflect.theory_interface,
  )
}
