// Kernel-safety and interface-verification test for Jordan/tactics_ext2.

///|
test "Jordan/tactics_ext2 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Jordan/tactics_ext2")
  @tactics_ext2.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Jordan/tactics_ext2"),
    @tactics_ext2.theory_interface,
  )
}
