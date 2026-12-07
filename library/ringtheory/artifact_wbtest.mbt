///|
test "Library/ringtheory fast_load restores theorems and ring_rule" {
  let has_rt = (@theory.lookup_artifact("Library/ringtheory") catch {
      _ => None
    })
    is Some(_)
  @theory.fast_load.val = true
  load()
  let trusted = @kernel.trusted_theories()
  assert_eq(trusted.any(n => n == "Library/ringtheory"), has_rt)
  assert_true(@kernel.hyp(thm("RING_ADD_ASSOC")).is_empty())
  // Prove a fresh ring identity using ring_rule on top of fast-loaded ringtheory.
  let goal = @term_syntax.parse_term(
    "∀ r : Ring[A], ∀ x : A, ∀ y : A, IN(x, ring_carrier(r)) && IN(y, ring_carrier(r)) → ring_add(r, x, y) == ring_add(r, y, x)",
  )
  let th = ring_rule(goal)
  assert_true(@kernel.hyp(th).is_empty())
  assert_eq(@kernel.concl(th), goal)
}
