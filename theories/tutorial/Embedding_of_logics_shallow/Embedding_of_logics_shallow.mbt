// Translated from upstream Tutorial/Embedding_of_logics_shallow.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Tutorial/Embedding_of_logics_shallow")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Tutorial/Embedding_of_logics_shallow.ml:1
fn step_1() -> Unit {
  @printer.parse_as_prefix("Not")
}

///|
/// Tutorial/Embedding_of_logics_shallow.ml:2
fn step_2() -> Unit {
  @printer.parse_as_infix("&&", (16L, "right"))
}

///|
/// Tutorial/Embedding_of_logics_shallow.ml:3
fn step_3() -> Unit {
  @printer.parse_as_infix("||", (15L, "right"))
}

///|
/// Tutorial/Embedding_of_logics_shallow.ml:4
fn step_4() -> Unit {
  @printer.parse_as_infix("-->", (14L, "right"))
}

///|
/// Tutorial/Embedding_of_logics_shallow.ml:5
fn step_5() -> Unit {
  @printer.parse_as_infix("<->", (13L, "right"))
}

///|
/// false_def
fn step_6() -> Unit raise {
  thm_store.set("false_def", @define.define_(@term_syntax.parse_term("(False : (Num) -> Bool) == ((t : Num) => false)")))
}

///|
/// true_def
fn step_7() -> Unit raise {
  thm_store.set("true_def", @define.define_(@term_syntax.parse_term("(True : (Num) -> Bool) == ((t : Num) => true)")))
}

///|
/// not_def
fn step_8() -> Unit raise {
  thm_store.set("not_def", @define.define_(@term_syntax.parse_term("(Not : ((Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool)) == ((t : Num) => !p(t))")))
}

///|
/// and_def
fn step_9() -> Unit raise {
  thm_store.set("and_def", @define.define_(@term_syntax.parse_term("(op_amp_amp : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) && q(t))")))
}

///|
/// or_def
fn step_10() -> Unit raise {
  thm_store.set("or_def", @define.define_(@term_syntax.parse_term("(op_bar_bar : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) || q(t))")))
}

///|
/// imp_def
fn step_11() -> Unit raise {
  thm_store.set("imp_def", @define.define_(@term_syntax.parse_term("(op_minus_minus_gt : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) → q(t))")))
}

///|
/// iff_def
fn step_12() -> Unit raise {
  thm_store.set("iff_def", @define.define_(@term_syntax.parse_term("(op_lt_minus_gt : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) == q(t))")))
}

///|
/// forever
fn step_13() -> Unit raise {
  thm_store.set("forever", @define.define_(@term_syntax.parse_term("(forever : ((Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool)) == ((t : Num) => ∀ t' : Num, t <= t' → p(t'))")))
}

///|
/// sometime
fn step_14() -> Unit raise {
  thm_store.set("sometime", @define.define_(@term_syntax.parse_term("(sometime : ((Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool)) == ((t : Num) => ∃ t' : Num, t <= t' && p(t'))")))
}

///|
/// next
fn step_15() -> Unit raise {
  thm_store.set("next", @define.define_(@term_syntax.parse_term("(next : ((Num) -> _, Num) -> _)((p : (Num) -> _)) == ((t : Num) => p(t + 1))")))
}

///|
/// Tutorial/Embedding_of_logics_shallow.ml:20
fn step_16() -> Unit {
  @printer.parse_as_infix("until", (17L, "right"))
}

///|
/// until
fn step_17() -> Unit raise {
  thm_store.set("until", @define.define_(@term_syntax.parse_term("(until : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => ∃ t' : Num, t <= t' && (∀ t'' : Num, t <= t'' && t'' < t' → p(t'')) && q(t'))")))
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
  step_13()
  step_14()
  step_15()
  step_16()
  step_17()
}
