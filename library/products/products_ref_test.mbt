// Kernel-safety and interface-verification test for Library/products.

///|
test "Library/products verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/products")
  @products.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/products"),
    @products.theory_interface,
  )
}
