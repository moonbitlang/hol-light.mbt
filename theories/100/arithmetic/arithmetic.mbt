// Translated from upstream 100/arithmetic.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/arithmetic")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// ARITHMETIC_PROGRESSION_LEMMA
fn step_1() -> Unit raise {
  let t1 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@iterate.thm("NSUM_CLAUSES_NUMSEG")]))), @int.arith_tac)
  thm_store.set("ARITHMETIC_PROGRESSION_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ n : Num, nsum(op_dot_dot(0, n), (i : Num) => (a : Num) + (d : Num) * i) == DIV((n + 1) * (2 * a + n * d), 2)"), t1))
}

///|
/// ARITHMETIC_PROGRESSION
fn step_2() -> Unit raise {
  let t2 = @tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([thm_store.get("ARITHMETIC_PROGRESSION_LEMMA"), @arith.thm("SUC_SUB1")]))), @int.arith_tac)
  thm_store.set("ARITHMETIC_PROGRESSION", @tactics.prove(@term_syntax.parse_term("∀ n : Num, 1 <= n → nsum(op_dot_dot(0, n - 1), (i : Num) => (a : Num) + (d : Num) * i) == DIV(n * (2 * a + (n - 1) * d), 2)"), t2))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
