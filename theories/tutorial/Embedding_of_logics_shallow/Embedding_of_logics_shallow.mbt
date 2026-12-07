// Translated from upstream Tutorial/Embedding_of_logics_shallow.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Tutorial/Embedding_of_logics_shallow")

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
/// `false_def`
pub fn false_def() -> @kernel.Thm {
  thm_store.get("false_def")
}

///|
/// true_def
fn step_7() -> Unit raise {
  thm_store.set("true_def", @define.define_(@term_syntax.parse_term("(True : (Num) -> Bool) == ((t : Num) => true)")))
}

///|
/// `true_def`
pub fn true_def() -> @kernel.Thm {
  thm_store.get("true_def")
}

///|
/// not_def
fn step_8() -> Unit raise {
  thm_store.set("not_def", @define.define_(@term_syntax.parse_term("(Not : ((Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool)) == ((t : Num) => !p(t))")))
}

///|
/// `not_def`
pub fn not_def() -> @kernel.Thm {
  thm_store.get("not_def")
}

///|
/// and_def
fn step_9() -> Unit raise {
  thm_store.set("and_def", @define.define_(@term_syntax.parse_term("(op_amp_amp : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) && q(t))")))
}

///|
/// `and_def`
pub fn and_def() -> @kernel.Thm {
  thm_store.get("and_def")
}

///|
/// or_def
fn step_10() -> Unit raise {
  thm_store.set("or_def", @define.define_(@term_syntax.parse_term("(op_bar_bar : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) || q(t))")))
}

///|
/// `or_def`
pub fn or_def() -> @kernel.Thm {
  thm_store.get("or_def")
}

///|
/// imp_def
fn step_11() -> Unit raise {
  thm_store.set("imp_def", @define.define_(@term_syntax.parse_term("(op_minus_minus_gt : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) → q(t))")))
}

///|
/// `imp_def`
pub fn imp_def() -> @kernel.Thm {
  thm_store.get("imp_def")
}

///|
/// iff_def
fn step_12() -> Unit raise {
  thm_store.set("iff_def", @define.define_(@term_syntax.parse_term("(op_lt_minus_gt : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) == q(t))")))
}

///|
/// `iff_def`
pub fn iff_def() -> @kernel.Thm {
  thm_store.get("iff_def")
}

///|
/// forever
fn step_13() -> Unit raise {
  thm_store.set("forever", @define.define_(@term_syntax.parse_term("(forever : ((Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool)) == ((t : Num) => ∀ t' : Num, t <= t' → p(t'))")))
}

///|
/// `forever`
pub fn forever() -> @kernel.Thm {
  thm_store.get("forever")
}

///|
/// sometime
fn step_14() -> Unit raise {
  thm_store.set("sometime", @define.define_(@term_syntax.parse_term("(sometime : ((Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool)) == ((t : Num) => ∃ t' : Num, t <= t' && p(t'))")))
}

///|
/// `sometime`
pub fn sometime() -> @kernel.Thm {
  thm_store.get("sometime")
}

///|
/// next
fn step_15() -> Unit raise {
  thm_store.set("next", @define.define_(@term_syntax.parse_term("(next : ((Num) -> _, Num) -> _)((p : (Num) -> _)) == ((t : Num) => p(t + 1))")))
}

///|
/// `next`
pub fn next() -> @kernel.Thm {
  thm_store.get("next")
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
/// `until`
pub fn until() -> @kernel.Thm {
  thm_store.get("until")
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
