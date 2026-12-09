// Kernel-safety and interface-verification test for Minisat/sat_tools.

///|
test "Minisat/sat_tools verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Minisat/sat_tools")
  @sat_tools.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Minisat/sat_tools"),
    @sat_tools.theory_interface,
  )
}
