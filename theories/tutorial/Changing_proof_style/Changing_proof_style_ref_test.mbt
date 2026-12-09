// Kernel-safety and interface-verification test for Tutorial/Changing_proof_style.

///|
test "Tutorial/Changing_proof_style verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Changing_proof_style")
  @Changing_proof_style.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Changing_proof_style"),
    @Changing_proof_style.theory_interface,
  )
}
