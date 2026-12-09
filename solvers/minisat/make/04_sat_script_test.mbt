// Kernel-safety and interface-verification test for Minisat/sat_script.

///|
test "Minisat/sat_script verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Minisat/sat_script")
  @sat_script.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Minisat/sat_script"),
    @sat_script.theory_interface,
  )
}
