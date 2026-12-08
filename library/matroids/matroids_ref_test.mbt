// Kernel-safety and interface-verification test for Library/matroids.

///|
test "Library/matroids verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/matroids")
  @matroids.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/matroids"),
    @matroids.theory_interface,
  )
}
