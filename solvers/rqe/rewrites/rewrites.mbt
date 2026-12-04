// Translated from upstream Rqe/rewrites.ml; edit this file directly.

///|
/// NUM_REWRITES
fn step_1() -> Unit raise {
  let t1 = @int.arith_rule(@term_syntax.parse_term("(x : Num) * 1 == x"))
  let t2 = @int.arith_rule(@term_syntax.parse_term("1 * (x : Num) == x"))
  let t3 = @int.arith_rule(@term_syntax.parse_term("0 + (x : Num) == x"))
  num_rewrites_c.set(Ref::{ val: @list.List([@arith.lt_trans(), @arith.let_trans(), @arith.lte_trans(), @arith.le_trans(), @arith.gt(), @arith.ge(), @arith.pre(), @int.arith_rule(@term_syntax.parse_term("(x : Num) + 0 == x")), t3, t2, t1]) })
}

///|
let num_rewrites_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("NUM_REWRITES")

///|
/// `NUM_REWRITES`
pub fn num_rewrites() -> Ref[@list.List[@kernel.Thm]] {
  num_rewrites_c.get()
}

///|
/// NUM_SIMP_TAC
fn step_2() -> Unit raise {
  num_simp_tac_c.set(@simp.rewrite_tac(num_rewrites().val))
}

///|
let num_simp_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("NUM_SIMP_TAC")

///|
/// `NUM_SIMP_TAC`
pub fn num_simp_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (num_simp_tac_c.get())(x)
}

///|
/// `extend_num_rewrites`
pub fn extend_num_rewrites(x4 : @list.List[@kernel.Thm]) -> Unit {
  let l = x4
  {
    num_rewrites().val = (num_rewrites().val).concat(l)
    ()
  }
}

///|
/// REAL_REWRITES
fn step_3() -> Unit raise {
  let t5 = @int.arith_rule(@term_syntax.parse_term("(x : Real) - x == real_of_num(0)"))
  let t6 = @int.arith_rule(@term_syntax.parse_term("-(-(x : Real) * (y : Real)) == x * y"))
  let t7 = @int.arith_rule(@term_syntax.parse_term("-real_of_num(1) * -real_of_num(1) == real_of_num(1)"))
  let t8 = @int.arith_rule(@term_syntax.parse_term("-real_of_num(1) * (x : Real) == -x"))
  real_rewrites_c.set(Ref::{ val: @list.List([@realax.real_mul_lid(), @analysis.real_mul_rid(), @analysis.real_mul_rzero(), @analysis.real_mul_lzero(), @realarith.real_lt_trans(), @realarith.real_let_trans(), @analysis.real_lte_trans(), @analysis.real_le_trans(), @analysis.real_le_mul(), @analysis.real_not_lt(), @realarith.real_lt_refl(), @analysis.real_le_refl(), @calc_int.real_add_rid(), @realax.real_add_lid(), @realax.real_add_ldistrib(), @real.real_add_rdistrib(), @analysis.real_neg_0(), @analysis.real_neg_mul2(), @real.real_of_num_lt(), @real.real_max_max(), @realax.real_pow(), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - real_of_num(0) == x")), @analysis.real_not_lt(), @analysis.real_not_le(), @real.real_inv_inv(), @real.real_inv_mul(), @realax.real_gt(), @realax.real_ge(), @real.real_pow_1(), t8, t7, t6, t5, @real.real_pow_one(), @analysis.real_neg_neg()]) })
}

///|
let real_rewrites_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("REAL_REWRITES")

///|
/// `REAL_REWRITES`
pub fn real_rewrites() -> Ref[@list.List[@kernel.Thm]] {
  real_rewrites_c.get()
}

///|
/// REAL_ELIM
fn step_4() -> Unit {
  real_elim_c.set(Ref::{ val: @list.List([@real.real_lt_inv(), @realax.real_add_sym(), @realax.real_add_assoc(), @realax.real_mul_sym(), @realax.real_mul_assoc(), @analysis.real_lt_le(), @analysis.real_le_lt(), @realax.real_div()]) })
}

///|
let real_elim_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("REAL_ELIM")

///|
/// `REAL_ELIM`
pub fn real_elim() -> Ref[@list.List[@kernel.Thm]] {
  real_elim_c.get()
}

///|
/// REAL_SIMP_TAC
fn step_5() -> Unit raise {
  real_simp_tac_c.set(@simp.rewrite_tac(real_rewrites().val))
}

///|
let real_simp_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("REAL_SIMP_TAC")

///|
/// `REAL_SIMP_TAC`
pub fn real_simp_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (real_simp_tac_c.get())(x)
}

///|
/// REAL_SOLVE_TAC
fn step_6() -> Unit raise {
  let t9 = real_elim().val
  real_solve_tac_c.set(@meson.asm_meson_tac((real_rewrites().val).concat(t9)))
}

///|
let real_solve_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("REAL_SOLVE_TAC")

///|
/// `REAL_SOLVE_TAC`
pub fn real_solve_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (real_solve_tac_c.get())(x)
}

///|
/// `extend_real_rewrites`
pub fn extend_real_rewrites(x10 : @list.List[@kernel.Thm]) -> Unit {
  let l = x10
  {
    real_rewrites().val = (real_rewrites().val).concat(l)
    ()
  }
}

///|
/// BASIC_REWRITES
fn step_7() -> Unit {
  let t11 = num_rewrites().val
  basic_rewrites_c.set(Ref::{ val: (real_rewrites().val).concat(t11) })
}

///|
let basic_rewrites_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("BASIC_REWRITES")

///|
/// `BASIC_REWRITES`
pub fn basic_rewrites() -> Ref[@list.List[@kernel.Thm]] {
  basic_rewrites_c.get()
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
}
