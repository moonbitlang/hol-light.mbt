// Kernel-safety and interface-verification test for IEEE/ieee.

///|
test "IEEE/ieee verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("IEEE/ieee")
  @ieee.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("IEEE/ieee"),
    @ieee.theory_interface,
  )
}
