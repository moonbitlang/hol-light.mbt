// Kernel-safety and interface-verification test for Jordan/misc_defs_and_lemmas.

///|
test "Jordan/misc_defs_and_lemmas verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Jordan/misc_defs_and_lemmas")
  @misc_defs_and_lemmas.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Jordan/misc_defs_and_lemmas"),
    @misc_defs_and_lemmas.theory_interface,
  )
}
