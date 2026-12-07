// Translated from upstream Rqe/matinsert_thms.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Rqe/matinsert_thms")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// matinsert_lem0
fn step_1() -> Unit raise {
  let t1 = @list.List([@meson.meson_tac(@list.List([]))])
  thm_store.set("matinsert_lem0", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ S : (_) -> Bool, (∀ x : _, (P : (_) -> Bool)(x)) → (∀ x : _, S(x) → P(x))"), t1))
}

///|
fn load_steps() -> Unit raise {
  step_1()
}
