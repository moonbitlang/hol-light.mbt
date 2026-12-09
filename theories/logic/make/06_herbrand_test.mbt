// Kernel-safety and interface-verification test for Logic/herbrand.

///|
test "Logic/herbrand verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/herbrand")
  @herbrand.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/herbrand"),
    @herbrand.theory_interface,
  )
}
