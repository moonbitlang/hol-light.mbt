// Translated from upstream Minisat/sat_script.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Minisat/sat_script")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// AND_IMP
fn step_1() -> Unit raise {
  let t1 = @tactics.conv_tac(@class.taut)
  thm_store.set("AND_IMP", @tactics.prove(@term_syntax.parse_term("∀ a : Bool, ∀ b : Bool, ∀ c : Bool, (a && b → c) == (a → b → c)"), t1))
}

///|
/// AND_IMP2
fn step_2() -> Unit raise {
  let t2 = @tactics.conv_tac(@class.taut)
  thm_store.set("AND_IMP2", @tactics.prove(@term_syntax.parse_term("∀ a : Bool, ∀ b : Bool, ∀ c : Bool, (a && b → c) == (a == true → b → c)"), t2))
}

///|
/// AND_IMP3
fn step_3() -> Unit raise {
  let t3 = @tactics.conv_tac(@class.taut)
  thm_store.set("AND_IMP3", @tactics.prove(@term_syntax.parse_term("∀ a : Bool, ∀ b : Bool, ∀ c : Bool, (!a && b → c) == (a == false → b → c)"), t3))
}

///|
/// NOT_NOT
fn step_4() -> Unit raise {
  thm_store.set("NOT_NOT", @bool.gen_all(@lib.hd(@bool.conjuncts_rule(@bool.spec_all(@class.thm("NOT_CLAUSES"))))))
}

///|
/// AND_INV
fn step_5() -> Unit raise {
  let t4 = @tactics.conv_tac(@class.taut)
  thm_store.set("AND_INV", @tactics.prove(@term_syntax.parse_term("∀ a : Bool, (!a && a) == false"), t4))
}

///|
/// AND_INV_IMP
fn step_6() -> Unit raise {
  let t5 = @tactics.conv_tac(@class.taut)
  thm_store.set("AND_INV_IMP", @tactics.prove(@term_syntax.parse_term("∀ a : Bool, a → !a → false"), t5))
}

///|
/// OR_DUAL
fn step_7() -> Unit raise {
  let t6 = @tactics.conv_tac(@class.taut)
  thm_store.set("OR_DUAL", @tactics.prove(@term_syntax.parse_term("(!((a : Bool) || (b : Bool)) → false) == (!a → !b → false)"), t6))
}

///|
/// OR_DUAL2
fn step_8() -> Unit raise {
  let t7 = @tactics.conv_tac(@class.taut)
  thm_store.set("OR_DUAL2", @tactics.prove(@term_syntax.parse_term("(!((a : Bool) || (b : Bool)) → false) == ((a → false) → !b → false)"), t7))
}

///|
/// OR_DUAL3
fn step_9() -> Unit raise {
  let t8 = @tactics.conv_tac(@class.taut)
  thm_store.set("OR_DUAL3", @tactics.prove(@term_syntax.parse_term("(!(!(a : Bool) || (b : Bool)) → false) == (a → !b → false)"), t8))
}

///|
/// AND_INV2
fn step_10() -> Unit raise {
  let t9 = @tactics.conv_tac(@class.taut)
  thm_store.set("AND_INV2", @tactics.prove(@term_syntax.parse_term("(!(a : Bool) → false) → (a → false) → false"), t9))
}

///|
/// NOT_ELIM2
fn step_11() -> Unit raise {
  let t10 = @tactics.conv_tac(@class.taut)
  thm_store.set("NOT_ELIM2", @tactics.prove(@term_syntax.parse_term("(!(a : Bool) → false) == a"), t10))
}

///|
/// IMP_F_EQ_F
fn step_12() -> Unit raise {
  let t11 = @tactics.conv_tac(@class.taut)
  thm_store.set("IMP_F_EQ_F", @tactics.prove(@term_syntax.parse_term("∀ t : Bool, (t → false) == (t == false)"), t11))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
}
