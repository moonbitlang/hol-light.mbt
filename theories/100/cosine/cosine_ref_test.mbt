// Kernel-safety and interface-verification test for 100/cosine.

///|
test "100/cosine verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/cosine")
  @cosine.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/cosine"),
    @cosine.theory_interface,
  )
}
