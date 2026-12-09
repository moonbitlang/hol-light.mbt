// Kernel-safety and interface-verification test for Examples/prog.

///|
test "Examples/prog verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/prog")
  @prog.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/prog"),
    @prog.theory_interface,
  )
  check_program_terms()
}
