// Kernel-safety and interface-verification test for Unity/mk_unity_prog.

///|
test "Unity/mk_unity_prog verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Unity/mk_unity_prog")
  @mk_unity_prog.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Unity/mk_unity_prog"),
    @mk_unity_prog.theory_interface,
  )
}
