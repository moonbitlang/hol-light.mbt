// Translated from upstream Unity/mk_gen_induct.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Unity/mk_gen_induct")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// GEN_INDUCT_thm
fn step_1() -> Unit raise {
  let t1 = @tactics.match_accept_tac(@arith.thm("num_WF"))
  thm_store.set("GEN_INDUCT_thm", @aux_definitions.prove_thm("GEN_INDUCT_thm", @term_syntax.parse_term("∀ P : (Num) -> Bool, (∀ m : Num, (∀ n : Num, n < m → P(n)) → P(m)) → (∀ m : Num, P(m))"), t1))
}

///|
fn load_steps() -> Unit raise {
  step_1()
}
