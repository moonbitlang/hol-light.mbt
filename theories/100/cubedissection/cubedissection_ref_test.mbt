// Kernel-safety and interface-verification test for 100/cubedissection.

///|
test "100/cubedissection verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/cubedissection")
  @cubedissection.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/cubedissection"),
    @cubedissection.theory_interface,
  )
}
