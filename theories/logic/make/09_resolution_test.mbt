// Kernel-safety and interface-verification test for Logic/resolution.

///|
test "Logic/resolution verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/resolution")
  @resolution.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/resolution"),
    @resolution.theory_interface,
  )
}
