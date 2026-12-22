///|
test "seqapply shares assumptions across goals without substitutions" {
  let truth = @bool.thm("TRUTH")
  let assumptions = @list.singleton(("h", truth))
  let goal = (assumptions, @kernel.concl(truth))
  let (_, goals, _) = seqapply(
    @list.List([all_tac, all_tac]),
    @list.List([goal, goal]),
  )
  assert_eq(goals.length(), 2)
  for g in goals {
    assert_true(physical_equal(g.0, assumptions))
  }
}
