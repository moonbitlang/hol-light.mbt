// Kernel-safety and interface-verification test for Examples/zolotarev.

///|
test "Examples/zolotarev verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/zolotarev")
  @zolotarev.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/zolotarev"),
    @zolotarev.theory_interface,
  )
}
