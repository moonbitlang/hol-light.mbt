// Kernel-safety and interface-verification test for Quaternions/qisom.

///|
test "Quaternions/qisom verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Quaternions/qisom")
  @qisom.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Quaternions/qisom"),
    @qisom.theory_interface,
  )
}
