// Translated from upstream Rqe/condense_thms.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Rqe/condense_thms")

///|
/// real_cases
fn step_1() -> Unit raise {
  thm_store.set("real_cases", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x < y || x == y || y < x"), @calc_rat.real_arith_tac))
}

///|
/// `real_cases`
pub fn real_cases() -> @kernel.Thm {
  thm_store.get("real_cases")
}

///|
/// gt_aux
fn step_2() -> Unit raise {
  thm_store.set("gt_aux", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ((x1 : Real) < (x2 : Real) && x2 < (x3 : Real)) && (x1 < x && x < x2 || x == x2 || x2 < x && x < x3) → x1 < x && x < x3"), @calc_rat.real_arith_tac))
}

///|
/// `gt_aux`
pub fn gt_aux() -> @kernel.Thm {
  thm_store.get("gt_aux")
}

///|
/// gen_thm
fn step_3() -> Unit raise {
  let t1 = @list.List([@meson.meson_tac(@list.List([real_cases(), gt_aux(), @class.de_morgan_thm(), @analysis.real_not_lt(), @analysis.real_le_lt()]))])
  thm_store.set("gen_thm", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ P : (Real) -> Bool, ∀ x1 : Real, ∀ x2 : Real, ∀ x3 : Real, x1 < x3 → (∀ x : Real, x1 < x && x < x2 → P(x)) → (∀ x : Real, x == x2 → P(x)) → (∀ x : Real, x2 < x && x < x3 → P(x)) → (∀ x : Real, x1 < x && x < x3 → P(x))"), t1))
}

///|
/// `gen_thm`
pub fn gen_thm() -> @kernel.Thm {
  thm_store.get("gen_thm")
}

///|
/// gen_thm_noleft
fn step_4() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([real_cases(), gt_aux()]))
  thm_store.set("gen_thm_noleft", @tactics.prove(@term_syntax.parse_term("∀ P : (Real) -> Bool, ∀ x2 : Real, ∀ x3 : Real, x2 < x3 → (∀ x : Real, x < x2 → P(x)) → (∀ x : Real, x == x2 → P(x)) → (∀ x : Real, x2 < x && x < x3 → P(x)) → (∀ x : Real, x < x3 → P(x))"), t2))
}

///|
/// `gen_thm_noleft`
pub fn gen_thm_noleft() -> @kernel.Thm {
  thm_store.get("gen_thm_noleft")
}

///|
/// gen_thm_noright
fn step_5() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([real_cases(), gt_aux()]))
  thm_store.set("gen_thm_noright", @tactics.prove(@term_syntax.parse_term("∀ P : (Real) -> Bool, ∀ x1 : Real, ∀ x2 : Real, x1 < x2 → (∀ x : Real, x1 < x && x < x2 → P(x)) → (∀ x : Real, x == x2 → P(x)) → (∀ x : Real, x2 < x → P(x)) → (∀ x : Real, x1 < x → P(x))"), t3))
}

///|
/// `gen_thm_noright`
pub fn gen_thm_noright() -> @kernel.Thm {
  thm_store.get("gen_thm_noright")
}

///|
/// gen_thm_noboth
fn step_6() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([real_cases(), gt_aux()]))
  thm_store.set("gen_thm_noboth", @tactics.prove(@term_syntax.parse_term("∀ P : (Real) -> Bool, ∀ Q : Bool, ∀ x2 : Real, Q → (∀ x : Real, x < x2 → P(x)) → (∀ x : Real, x == x2 → P(x)) → (∀ x : Real, x2 < x → P(x)) → (∀ x : Real, true → P(x))"), t4))
}

///|
/// `gen_thm_noboth`
pub fn gen_thm_noboth() -> @kernel.Thm {
  thm_store.get("gen_thm_noboth")
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
}
