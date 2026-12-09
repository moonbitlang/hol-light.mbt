// Kernel-safety and interface-verification test for 100/descartes.

///|
test "100/descartes verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/descartes")
  @descartes.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/descartes"),
    @descartes.theory_interface,
  )
}
