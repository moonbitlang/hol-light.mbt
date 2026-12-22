// Kernel-safety and interface-verification test for Examples/solovay.

///|
test "Examples/solovay verifies checked-in interface" {
  @testkit.force_prove("Examples/solovay")
  @solovay.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/solovay"),
    @solovay.theory_interface,
  )
}
