///|
test "Library/grouptheory fast_load restores theorems, lists, and tactics" {
  let has_gt = (@theory.lookup_artifact("Library/grouptheory") catch {
      _ => None
    })
    is Some(_)
  let has_prime = (@theory.lookup_artifact("Library/prime") catch { _ => None })
    is Some(_)
  @theory.fast_load.val = true
  load()
  let trusted = @kernel.trusted_theories()
  assert_eq(trusted.any(n => n == "Library/grouptheory"), has_gt)
  assert_eq(trusted.any(n => n == "Library/prime"), has_prime)
  assert_eq(thm_list("GROUP_PROPERTIES").length(), 8)
  assert_true(@kernel.hyp(thm("GROUP_MUL_ASSOC")).is_empty())
  // Prove a fresh theorem using group_tac on top of fast-loaded grouptheory.
  let goal = @term_syntax.parse_term(
    "∀ G : Group[A], ∀ x : A, IN(x, group_carrier(G)) → group_mul(G, x, group_id(G)) == x",
  )
  let th = @tactics.prove(goal, group_tac)
  assert_true(@kernel.hyp(th).is_empty())
  assert_eq(@kernel.concl(th), goal)
}
