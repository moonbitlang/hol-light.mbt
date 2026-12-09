// Kernel-safety and interface-verification test for Logic/givensem.

///|
test "Logic/givensem verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/givensem")
  @givensem.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/givensem"),
    @givensem.theory_interface,
  )
}
