// Kernel-safety and interface-verification test for 100/bernoulli.

///|
test "100/bernoulli verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/bernoulli")
  @bernoulli.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/bernoulli"),
    @bernoulli.theory_interface,
  )
}
