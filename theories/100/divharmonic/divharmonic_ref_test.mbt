// Kernel-safety and interface-verification test for 100/divharmonic.

///|
test "100/divharmonic verifies checked-in interface" {
  @testkit.force_prove("100/divharmonic")
  @divharmonic.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/divharmonic"),
    @divharmonic.theory_interface,
  )
}
