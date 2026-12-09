// Kernel-safety and interface-verification test for Examples/lagrange_lemma.

///|
test "Examples/lagrange_lemma verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/lagrange_lemma")
  @lagrange_lemma.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/lagrange_lemma"),
    @lagrange_lemma.theory_interface,
  )
}
