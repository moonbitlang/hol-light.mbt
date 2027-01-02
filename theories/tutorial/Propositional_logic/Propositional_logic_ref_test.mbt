// Load-safety test for Tutorial/Propositional_logic.

///|
test "Tutorial/Propositional_logic loads safely with no new declarations" {
  @testkit.assert_load_no_decls("Tutorial/Propositional_logic", () => @Propositional_logic.load())
}
