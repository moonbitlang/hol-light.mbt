// Translated from upstream IEEE/fixed.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("IEEE/fixed")

///|
/// is_valid_fformat
fn step_1() -> Unit raise {
  thm_store.set("is_valid_fformat", @define.define_(@term_syntax.parse_term("(is_valid_fformat : ((Num, Num, Int)) -> Bool)(((r : Num), (p : Num), (e : Int))) == (1 < r && EVEN(r) && 0 < p)")))
}

///|
/// `is_valid_fformat`
pub fn is_valid_fformat() -> @kernel.Thm {
  thm_store.get("is_valid_fformat")
}

///|
/// fformat_typbij
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([is_valid_fformat()]))
  let t2 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(2, 1, int_of_num(0))")), t1), @int.arith_tac)
  thm_store.set("fformat_typbij", @class.new_type_definition("fformat", ("mk_fformat", "dest_fformat"), @tactics.prove(@term_syntax.parse_term("∃ fmt : (Num, Num, Int), is_valid_fformat(fmt)"), t2)))
}

///|
/// `fformat_typbij`
pub fn fformat_typbij() -> @kernel.Thm {
  thm_store.get("fformat_typbij")
}

///|
/// fr
fn step_3() -> Unit raise {
  thm_store.set("fr", @define.define_(@term_syntax.parse_term("(fr : (Fformat) -> Num)((fmt : Fformat)) == FST(dest_fformat(fmt))")))
}

///|
/// `fr`
pub fn fr() -> @kernel.Thm {
  thm_store.get("fr")
}

///|
/// fp
fn step_4() -> Unit raise {
  thm_store.set("fp", @define.define_(@term_syntax.parse_term("(fp : (Fformat) -> Num)((fmt : Fformat)) == FST(SND(dest_fformat(fmt)))")))
}

///|
/// `fp`
pub fn fp() -> @kernel.Thm {
  thm_store.get("fp")
}

///|
/// fe
fn step_5() -> Unit raise {
  thm_store.set("fe", @define.define_(@term_syntax.parse_term("(fe : (Fformat) -> Int)((fmt : Fformat)) == SND(SND(dest_fformat(fmt)))")))
}

///|
/// `fe`
pub fn fe() -> @kernel.Thm {
  thm_store.get("fe")
}

///|
/// is_frac
fn step_6() -> Unit raise {
  thm_store.set("is_frac", @define.define_(@term_syntax.parse_term("(is_frac : (Fformat, Real, Num) -> Bool)((fmt : Fformat), (x : Real), (f : Num)) == (f <= EXP(fr(fmt), fp(fmt) - 1) && abs(x) == real_of_num(f) * ipow(real_of_num(fr(fmt)), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1)))")))
}

///|
/// `is_frac`
pub fn is_frac() -> @kernel.Thm {
  thm_store.get("is_frac")
}

///|
/// ff
fn step_7() -> Unit raise {
  thm_store.set("ff", @define.define_(@term_syntax.parse_term("(ff : (Fformat, Real) -> Num)((fmt : Fformat), (x : Real)) == select((f : Num) => is_frac(fmt, x, f))")))
}

///|
/// `ff`
pub fn ff() -> @kernel.Thm {
  thm_store.get("ff")
}

///|
/// is_fixed
fn step_8() -> Unit raise {
  thm_store.set("is_fixed", @define.define_(@term_syntax.parse_term("(is_fixed : (Fformat, Real) -> Bool)((fmt : Fformat), (x : Real)) == (∃ f : Num, is_frac(fmt, x, f))")))
}

///|
/// `is_fixed`
pub fn is_fixed() -> @kernel.Thm {
  thm_store.get("is_fixed")
}

///|
/// is_finite_fixed
fn step_9() -> Unit raise {
  is_finite_fixed_c.set(@term_syntax.parse_term("is_fixed((fmt : Fformat), (x : Real)) == (∃ f : Num, is_frac(fmt, x, f) && f < EXP(fr(fmt), fp(fmt) - 1))"))
}

///|
let is_finite_fixed_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("is_finite_fixed")

///|
/// `is_finite_fixed`
pub fn is_finite_fixed() -> @kernel.Term {
  is_finite_fixed_c.get()
}

///|
/// fulp
fn step_10() -> Unit raise {
  thm_store.set("fulp", @define.define_(@term_syntax.parse_term("(fulp : (Fformat) -> Real)((fmt : Fformat)) == ipow(real_of_num(fr(fmt)), fe(fmt) - int_of_num(fp(fmt)) + int_of_num(1))")))
}

///|
/// `fulp`
pub fn fulp() -> @kernel.Thm {
  thm_store.get("fulp")
}

///|
/// finf
fn step_11() -> Unit raise {
  thm_store.set("finf", @define.define_(@term_syntax.parse_term("(finf : (Fformat) -> Real)((fmt : Fformat)) == ipow(real_of_num(fr(fmt)), fe(fmt))")))
}

///|
/// `finf`
pub fn finf() -> @kernel.Thm {
  thm_store.get("finf")
}

///|
/// fixed
fn step_12() -> Unit raise {
  thm_store.set("fixed", @define.define_(@term_syntax.parse_term("(fixed : (Fformat, Real) -> Bool)((fmt : Fformat)) == {(x : Real) | is_fixed(fmt, x)}")))
}

///|
/// `fixed`
pub fn fixed() -> @kernel.Thm {
  thm_store.get("fixed")
}

///|
/// is_lb
fn step_13() -> Unit raise {
  thm_store.set("is_lb", @define.define_(@term_syntax.parse_term("(is_lb : (Fformat, Real, Real) -> Bool)((fmt : Fformat), (x : Real), (y : Real)) == (IN(y, fixed(fmt)) && y <= x)")))
}

///|
/// `is_lb`
pub fn is_lb() -> @kernel.Thm {
  thm_store.get("is_lb")
}

///|
/// is_glb
fn step_14() -> Unit raise {
  thm_store.set("is_glb", @define.define_(@term_syntax.parse_term("(is_glb : (Fformat, Real, Real) -> Bool)((fmt : Fformat), (x : Real), (y : Real)) == (is_lb(fmt, x, y) && (∀ y' : Real, is_lb(fmt, x, y') → y' <= y))")))
}

///|
/// `is_glb`
pub fn is_glb() -> @kernel.Thm {
  thm_store.get("is_glb")
}

///|
/// is_ub
fn step_15() -> Unit raise {
  thm_store.set("is_ub", @define.define_(@term_syntax.parse_term("(is_ub : (Fformat, Real, Real) -> Bool)((fmt : Fformat), (x : Real), (y : Real)) == (IN(y, fixed(fmt)) && x <= y)")))
}

///|
/// `is_ub`
pub fn is_ub() -> @kernel.Thm {
  thm_store.get("is_ub")
}

///|
/// is_lub
fn step_16() -> Unit raise {
  thm_store.set("is_lub", @define.define_(@term_syntax.parse_term("(is_lub : (Fformat, Real, Real) -> Bool)((fmt : Fformat), (x : Real), (y : Real)) == (is_ub(fmt, x, y) && (∀ y' : Real, is_ub(fmt, x, y') → y <= y'))")))
}

///|
/// `is_lub`
pub fn is_lub() -> @kernel.Thm {
  thm_store.get("is_lub")
}

///|
/// glb
fn step_17() -> Unit raise {
  thm_store.set("glb", @define.define_(@term_syntax.parse_term("(glb : (Fformat, Real) -> Real)((fmt : Fformat), (x : Real)) == sup({(y : Real) | IN(y, fixed(fmt)) && y <= x})")))
}

///|
/// `glb`
pub fn glb() -> @kernel.Thm {
  thm_store.get("glb")
}

///|
/// lub
fn step_18() -> Unit raise {
  thm_store.set("lub", @define.define_(@term_syntax.parse_term("(lub : (Fformat, Real) -> Real)((fmt : Fformat), (x : Real)) == inf({(y : Real) | IN(y, fixed(fmt)) && x <= y})")))
}

///|
/// `lub`
pub fn lub() -> @kernel.Thm {
  thm_store.get("lub")
}

///|
/// `roundmode_INDUCT`
pub fn roundmode_induct() -> @kernel.Thm {
  thm_store.get("roundmode_INDUCT")
}

///|
/// `roundmode_RECURSION`
pub fn roundmode_recursion() -> @kernel.Thm {
  thm_store.get("roundmode_RECURSION")
}

///|
/// roundmode_INDUCT, roundmode_RECURSION
fn step_19() -> Unit raise {
  let (roundmode_induct, roundmode_recursion) = @ind_types.define_type("enum Roundmode { To_near; To_zero; To_pinf; To_ninf }")
  thm_store.set("roundmode_INDUCT", roundmode_induct)
  thm_store.set("roundmode_RECURSION", roundmode_recursion)
}

///|
/// fround
fn step_20() -> Unit raise {
  thm_store.set("fround", @define.define_(@term_syntax.parse_term("(fround : (Fformat, Roundmode, Real) -> Real)((fmt : Fformat), To_near, (x : Real)) == LET((lo : Real) => (hi : Real) => LET_END(if closer(lo, hi, x) { lo } else { if closer(hi, lo, x) { hi } else { if EVEN(ff(fmt, lo)) { lo } else { hi } } }), glb(fmt, x), lub(fmt, x)) && fround(fmt, To_zero, x) == (if real_of_num(0) <= x { glb(fmt, x) } else { lub(fmt, x) }) && fround(fmt, To_pinf, x) == lub(fmt, x) && fround(fmt, To_ninf, x) == glb(fmt, x)")))
}

///|
/// `fround`
pub fn fround() -> @kernel.Thm {
  thm_store.get("fround")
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
  step_18()
  step_19()
  step_20()
}
