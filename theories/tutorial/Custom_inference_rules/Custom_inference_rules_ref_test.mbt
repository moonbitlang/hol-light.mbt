// Load-safety test for Tutorial/Custom_inference_rules.

///|
test "Tutorial/Custom_inference_rules loads safely with no new declarations" {
  @testkit.assert_load_no_decls("Tutorial/Custom_inference_rules", () => @Custom_inference_rules.load())
}
