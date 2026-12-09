// Kernel-safety and interface-verification test for 100/wilson.

///|
test "100/wilson verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/wilson")
  @wilson.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/wilson"),
    @wilson.theory_interface,
  )
}
