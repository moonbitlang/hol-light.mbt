// Kernel-safety and interface-verification test for Complex/grobner_examples.

///|
test "Complex/grobner_examples verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Complex/grobner_examples")
  @grobner_examples.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Complex/grobner_examples"),
    @grobner_examples.theory_interface,
  )
}
