// Translated from upstream 100/pythagoras.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/pythagoras")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// PYTHAGORAS
fn step_1() -> Unit raise {
  let t1 = @tactics.conv_tac(@calc_rat.real_ring)
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), @vectors.thm("orthogonal"), @vectors.thm("DOT_LSUB"), @vectors.thm("DOT_RSUB"), @vectors.thm("DOT_SYM")])), t1)
  thm_store.set("PYTHAGORAS#v1", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], orthogonal(A - B, C - B) → pow(norm(C - A), 2) == pow(norm(B - A), 2) + pow(norm(C - B), 2)"), t2))
}

///|
/// PYTHAGORAS
fn step_2() -> Unit raise {
  let t3 = @tactics.conv_tac(@calc_rat.real_ring)
  let t4 = @tactics.then_tac(@simp.simp_tac(@list.List([@vectors.thm("NORM_POW_2"), @vectors.thm("orthogonal"), @vectors.thm("dot"), @vectors.thm("SUM_2"), @cart.thm("DIMINDEX_2"), @vectors.thm("VECTOR_SUB_COMPONENT"), @calc_num.thm("ARITH")])), t3)
  thm_store.set("PYTHAGORAS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], orthogonal(A - B, C - B) → pow(norm(C - A), 2) == pow(norm(B - A), 2) + pow(norm(C - B), 2)"), t4))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
