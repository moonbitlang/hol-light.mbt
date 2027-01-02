// Translated from upstream 100/combinations.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/combinations")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// NUMBER_OF_COMBINATIONS
fn step_1() -> Unit raise {
  let t1 = @tactics.match_accept_tac(@binomial.thm("HAS_SIZE_RESTRICTED_POWERSET"))
  thm_store.set("NUMBER_OF_COMBINATIONS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ s : (A) -> Bool, HAS_SIZE(s, n) → HAS_SIZE({(t : (A) -> Bool) | SUBSET(t, s) && HAS_SIZE(t, m)}, binom((n, m)))"), t1))
}

///|
/// NUMBER_OF_COMBINATIONS_EXPLICIT
fn step_2() -> Unit raise {
  let t11 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LE")), @class.thm("COND_SWAP"), @binomial.thm("BINOM"), @arith.thm("MULT_AC")]))
  let t8 = @drule.match_mp(thm_store.get("NUMBER_OF_COMBINATIONS"))
  let t5 = @term_syntax.parse_term("(m : Num)")
  let t10 = @tactics.disch_then(fn(x9 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x7 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)(((x6 : @kernel.Thm) => @bool.spec(t5, x6))(x7))
    })(t8(x9))
  })
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t10), t11)
  thm_store.set("NUMBER_OF_COMBINATIONS_EXPLICIT", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ m : Num, ∀ s : (A) -> Bool, HAS_SIZE(s, n) → HAS_SIZE({(t : (A) -> Bool) | SUBSET(t, s) && HAS_SIZE(t, m)}, if n < m { 0 } else { DIV(FACT(n), FACT(m) * FACT(n - m)) })"), t12))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
