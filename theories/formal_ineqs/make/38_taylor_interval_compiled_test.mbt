// Kernel-safety and interface-verification test for Formal_ineqs/taylor/theory/taylor_interval-compiled.

///|
test "Formal_ineqs/taylor/theory/taylor_interval-compiled verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/taylor/theory/taylor_interval-compiled")
  @taylor_interval_compiled.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/taylor/theory/taylor_interval-compiled"),
    @taylor_interval_compiled.theory_interface,
  )
}
