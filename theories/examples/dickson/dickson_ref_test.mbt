// Kernel-safety and interface-verification test for Examples/dickson.

///|
test "Examples/dickson verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/dickson")
  @dickson.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/dickson"),
    @dickson.theory_interface,
  )
}
