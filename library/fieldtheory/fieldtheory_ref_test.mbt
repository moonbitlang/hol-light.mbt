// Kernel-safety and interface-verification test for Library/fieldtheory.

///|
test "Library/fieldtheory verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/fieldtheory")
  @fieldtheory.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/fieldtheory"),
    @fieldtheory.theory_interface,
  )
}
