// Kernel-safety and interface-verification test for 100/chords.

///|
test "100/chords verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/chords")
  @chords.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/chords"),
    @chords.theory_interface,
  )
}
