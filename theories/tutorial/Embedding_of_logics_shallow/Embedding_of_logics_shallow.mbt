// Translated from upstream Tutorial/Embedding_of_logics_shallow.ml; edit this file directly.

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
  false_def_c.set(@define.define_(@term_syntax.parse_term("(False : (Num) -> Bool) == ((t : Num) => false)")))
}

///|
let false_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("false_def")

///|
/// `false_def`
pub fn false_def() -> @kernel.Thm {
  false_def_c.get()
}

///|
/// true_def
fn step_7() -> Unit raise {
  true_def_c.set(@define.define_(@term_syntax.parse_term("(True : (Num) -> Bool) == ((t : Num) => true)")))
}

///|
let true_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("true_def")

///|
/// `true_def`
pub fn true_def() -> @kernel.Thm {
  true_def_c.get()
}

///|
/// not_def
fn step_8() -> Unit raise {
  not_def_c.set(@define.define_(@term_syntax.parse_term("(Not : ((Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool)) == ((t : Num) => !p(t))")))
}

///|
let not_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("not_def")

///|
/// `not_def`
pub fn not_def() -> @kernel.Thm {
  not_def_c.get()
}

///|
/// and_def
fn step_9() -> Unit raise {
  and_def_c.set(@define.define_(@term_syntax.parse_term("(op_amp_amp : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) && q(t))")))
}

///|
let and_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("and_def")

///|
/// `and_def`
pub fn and_def() -> @kernel.Thm {
  and_def_c.get()
}

///|
/// or_def
fn step_10() -> Unit raise {
  or_def_c.set(@define.define_(@term_syntax.parse_term("(op_bar_bar : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) || q(t))")))
}

///|
let or_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("or_def")

///|
/// `or_def`
pub fn or_def() -> @kernel.Thm {
  or_def_c.get()
}

///|
/// imp_def
fn step_11() -> Unit raise {
  imp_def_c.set(@define.define_(@term_syntax.parse_term("(op_minus_minus_gt : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) → q(t))")))
}

///|
let imp_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_def")

///|
/// `imp_def`
pub fn imp_def() -> @kernel.Thm {
  imp_def_c.get()
}

///|
/// iff_def
fn step_12() -> Unit raise {
  iff_def_c.set(@define.define_(@term_syntax.parse_term("(op_lt_minus_gt : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => p(t) == q(t))")))
}

///|
let iff_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("iff_def")

///|
/// `iff_def`
pub fn iff_def() -> @kernel.Thm {
  iff_def_c.get()
}

///|
/// forever
fn step_13() -> Unit raise {
  forever_c.set(@define.define_(@term_syntax.parse_term("(forever : ((Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool)) == ((t : Num) => ∀ t' : Num, t <= t' → p(t'))")))
}

///|
let forever_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("forever")

///|
/// `forever`
pub fn forever() -> @kernel.Thm {
  forever_c.get()
}

///|
/// sometime
fn step_14() -> Unit raise {
  sometime_c.set(@define.define_(@term_syntax.parse_term("(sometime : ((Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool)) == ((t : Num) => ∃ t' : Num, t <= t' && p(t'))")))
}

///|
let sometime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sometime")

///|
/// `sometime`
pub fn sometime() -> @kernel.Thm {
  sometime_c.get()
}

///|
/// next
fn step_15() -> Unit raise {
  next_c.set(@define.define_(@term_syntax.parse_term("(next : ((Num) -> _, Num) -> _)((p : (Num) -> _)) == ((t : Num) => p(t + 1))")))
}

///|
let next_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("next")

///|
/// `next`
pub fn next() -> @kernel.Thm {
  next_c.get()
}

///|
/// Tutorial/Embedding_of_logics_shallow.ml:20
fn step_16() -> Unit {
  @printer.parse_as_infix("until", (17L, "right"))
}

///|
/// until
fn step_17() -> Unit raise {
  until_c.set(@define.define_(@term_syntax.parse_term("(until : ((Num) -> Bool, (Num) -> Bool, Num) -> Bool)((p : (Num) -> Bool), (q : (Num) -> Bool)) == ((t : Num) => ∃ t' : Num, t <= t' && (∀ t'' : Num, t <= t'' && t'' < t' → p(t'')) && q(t'))")))
}

///|
let until_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("until")

///|
/// `until`
pub fn until() -> @kernel.Thm {
  until_c.get()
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
