// Kernel-safety and interface-verification test for Unity/mk_state_logic.

///|
test "Unity/mk_state_logic verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Unity/mk_state_logic")
  @mk_state_logic.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Unity/mk_state_logic"),
    @mk_state_logic.theory_interface,
  )
}
