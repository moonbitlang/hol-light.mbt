// Translated from upstream IEEE/float.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("IEEE/float")

///|
/// is_valid_flformat
fn step_1() -> Unit raise {
  thm_store.set("is_valid_flformat", @define.define_(@term_syntax.parse_term("(is_valid_flformat : ((Num, Num)) -> Bool)(((r : Num), (p : Num))) == (1 < r && EVEN(r) && 1 < p)")))
}

///|
/// `is_valid_flformat`
pub fn is_valid_flformat() -> @kernel.Thm {
  thm_store.get("is_valid_flformat")
}

///|
/// flformat_typbij
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([is_valid_flformat()]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(2, 2)")), t1), @int.arith_tac)
  thm_store.set("flformat_typbij", @class.new_type_definition("flformat", ("mk_flformat", "dest_flformat"), @tactics.prove(@term_syntax.parse_term("∃ fmt : (Num, Num), is_valid_flformat(fmt)"), t2)))
}

///|
/// `flformat_typbij`
pub fn flformat_typbij() -> @kernel.Thm {
  thm_store.get("flformat_typbij")
}

///|
/// flr
fn step_3() -> Unit raise {
  thm_store.set("flr", @define.define_(@term_syntax.parse_term("(flr : (Flformat) -> Num)((fmt : Flformat)) == FST(dest_flformat(fmt))")))
}

///|
/// `flr`
pub fn flr() -> @kernel.Thm {
  thm_store.get("flr")
}

///|
/// flp
fn step_4() -> Unit raise {
  thm_store.set("flp", @define.define_(@term_syntax.parse_term("(flp : (Flformat) -> Num)((fmt : Flformat)) == SND(dest_flformat(fmt))")))
}

///|
/// `flp`
pub fn flp() -> @kernel.Thm {
  thm_store.get("flp")
}

///|
/// is_frac_and_exp
fn step_5() -> Unit raise {
  thm_store.set("is_frac_and_exp", @define.define_(@term_syntax.parse_term("(is_frac_and_exp : (Flformat, Real, Num, Int) -> Bool)((fmt : Flformat), (x : Real), (f : Num), (e : Int)) == (0 < f && f < EXP(flr(fmt), flp(fmt)) && abs(x) == real_of_num(f) * ipow(real_of_num(flr(fmt)), e - int_of_num(flp(fmt)) + int_of_num(1)))")))
}

///|
/// `is_frac_and_exp`
pub fn is_frac_and_exp() -> @kernel.Thm {
  thm_store.get("is_frac_and_exp")
}

///|
/// is_float
fn step_6() -> Unit raise {
  thm_store.set("is_float", @define.define_(@term_syntax.parse_term("(is_float : (Flformat, Real) -> Bool)((fmt : Flformat), (x : Real)) == (∃ f : Num, ∃ e : Int, is_frac_and_exp(fmt, x, f, e))")))
}

///|
/// `is_float`
pub fn is_float() -> @kernel.Thm {
  thm_store.get("is_float")
}

///|
/// to_fformat
fn step_7() -> Unit raise {
  thm_store.set("to_fformat", @define.define_(@term_syntax.parse_term("(to_fformat : (Flformat, Int) -> Fformat)((fmt : Flformat), (e : Int)) == mk_fformat((flr(fmt), flp(fmt), e))")))
}

///|
/// `to_fformat`
pub fn to_fformat() -> @kernel.Thm {
  thm_store.get("to_fformat")
}

///|
/// greatest_e
fn step_8() -> Unit raise {
  thm_store.set("greatest_e", @define.define_(@term_syntax.parse_term("(greatest_e : (Flformat, Real) -> Int)((fmt : Flformat), (x : Real)) == sup_int({(z : Int) | ipow(real_of_num(flr(fmt)), z) <= abs(x)})")))
}

///|
/// `greatest_e`
pub fn greatest_e() -> @kernel.Thm {
  thm_store.get("greatest_e")
}

///|
/// greatest_m
fn step_9() -> Unit raise {
  thm_store.set("greatest_m", @define.define_(@term_syntax.parse_term("(greatest_m : (Flformat, Real) -> Num)((fmt : Flformat), (x : Real)) == sup_num({(m : Num) | real_of_num(m) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) <= abs(x)})")))
}

///|
/// `greatest_m`
pub fn greatest_m() -> @kernel.Thm {
  thm_store.get("greatest_m")
}

///|
/// greatest_r
fn step_10() -> Unit raise {
  thm_store.set("greatest_r", @define.define_(@term_syntax.parse_term("(greatest_r : (Flformat, Real) -> Real)((fmt : Flformat), (x : Real)) == (if real_of_num(0) <= x { x - real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) } else { x + real_of_num(greatest_m(fmt, x)) * ipow(real_of_num(flr(fmt)), greatest_e(fmt, x)) })")))
}

///|
/// `greatest_r`
pub fn greatest_r() -> @kernel.Thm {
  thm_store.get("greatest_r")
}

///|
/// flround
fn step_11() -> Unit raise {
  thm_store.set("flround", @define.define_(@term_syntax.parse_term("(flround : (Flformat, Roundmode, Real) -> Real)((fmt : Flformat), (mode : Roundmode), (x : Real)) == LET((m : Num) => (e : Int) => (y : Real) => LET_END(if real_of_num(0) <= x { real_of_num(m) * ipow(real_of_num(flr(fmt)), e) + fround(to_fformat(fmt, e), mode, y) } else { -(real_of_num(m) * ipow(real_of_num(flr(fmt)), e)) + fround(to_fformat(fmt, e), mode, y) }), greatest_m(fmt, x), greatest_e(fmt, x), greatest_r(fmt, x))")))
}

///|
/// `flround`
pub fn flround() -> @kernel.Thm {
  thm_store.get("flround")
}

///|
/// fl_eps
fn step_12() -> Unit raise {
  thm_store.set("fl_eps", @define.define_(@term_syntax.parse_term("(fl_eps : (Flformat) -> Real)((fmt : Flformat)) == ipow(real_of_num(flr(fmt)), int_of_num(1) - int_of_num(flp(fmt))) / real_of_num(2)")))
}

///|
/// `fl_eps`
pub fn fl_eps() -> @kernel.Thm {
  thm_store.get("fl_eps")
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
