// Translated from upstream Rqe/signs_thms.ml; edit this file directly.

///|
let pth_0g_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pth_0g")

///|
/// `pth_0g`
pub fn pth_0g() -> @kernel.Thm {
  pth_0g_c.get()
}

///|
let pth_0l_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pth_0l")

///|
/// `pth_0l`
pub fn pth_0l() -> @kernel.Thm {
  pth_0l_c.get()
}

///|
let pth_gg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pth_gg")

///|
/// `pth_gg`
pub fn pth_gg() -> @kernel.Thm {
  pth_gg_c.get()
}

///|
let pth_gl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pth_gl")

///|
/// `pth_gl`
pub fn pth_gl() -> @kernel.Thm {
  pth_gl_c.get()
}

///|
let pth_lg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pth_lg")

///|
/// `pth_lg`
pub fn pth_lg() -> @kernel.Thm {
  pth_lg_c.get()
}

///|
let pth_ll_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pth_ll")

///|
/// `pth_ll`
pub fn pth_ll() -> @kernel.Thm {
  pth_ll_c.get()
}

///|
/// pth_0g, pth_0l, pth_gg, pth_gl, pth_lg, pth_ll
fn step_1() -> Unit raise {
  let t9 = @drule.match_mp(@real.real_lt_mul())
  let t11 = @tactics.disch_then(fn(x10 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x6 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s7 = @tactics.mp_tac(x6)
      fn(x8 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s7(x8)
      }
    })(t9(x10))
  })
  let t5 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t2 = @calc_rat.real_arith(@term_syntax.parse_term("!((p : Real) == real_of_num(0)) == (p < real_of_num(0) || p > real_of_num(0))"))
  let t3 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) > real_of_num(0)) == (real_of_num(0) < x) && (x < real_of_num(0)) == (real_of_num(0) < -x)")), t2]))
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@analysis.real_mul_rzero()])), t3), t4), t5), t11), @calc_rat.real_arith_tac)
  let t13 = (@term_syntax.parse_term("((p : Real) == real_of_num(0) → (c : Real) > real_of_num(0) → c * p == real_of_num(0)) && (p == real_of_num(0) → c < real_of_num(0) → c * p == real_of_num(0)) && (p > real_of_num(0) → c > real_of_num(0) → c * p > real_of_num(0)) && (p > real_of_num(0) → c < real_of_num(0) → c * p < real_of_num(0)) && (p < real_of_num(0) → c > real_of_num(0) → c * p < real_of_num(0)) && (p < real_of_num(0) → c < real_of_num(0) → c * p > real_of_num(0))"), t12)
  match @bool.conjuncts_rule((fn(x1 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1.0, x1.1)
  })(t13)) {
    More(pth_0g, tail=More(pth_0l, tail=More(pth_gg, tail=More(pth_gl, tail=More(pth_lg, tail=More(pth_ll, tail=Empty)))))) => {
      pth_0g_c.set(pth_0g)
      pth_0l_c.set(pth_0l)
      pth_gg_c.set(pth_gg)
      pth_gl_c.set(pth_gl)
      pth_lg_c.set(pth_lg)
      pth_ll_c.set(pth_ll)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:1:4")
  }
}

///|
/// pth_nzg
fn step_2() -> Unit raise {
  let t14 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@basic.neq(), @realarith.real_entire()])), @calc_rat.real_arith_tac)])
  pth_nzg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("op_lt_gt((p : Real), real_of_num(0)) → (c : Real) > real_of_num(0) → op_lt_gt(c * p, real_of_num(0))"), t14))
}

///|
let pth_nzg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pth_nzg")

///|
/// `pth_nzg`
pub fn pth_nzg() -> @kernel.Thm {
  pth_nzg_c.get()
}

///|
/// pth_nzl
fn step_3() -> Unit raise {
  let t15 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@basic.neq(), @realarith.real_entire()])), @calc_rat.real_arith_tac)])
  pth_nzl_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("op_lt_gt((p : Real), real_of_num(0)) → (c : Real) < real_of_num(0) → op_lt_gt(c * p, real_of_num(0))"), t15))
}

///|
let pth_nzl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("pth_nzl")

///|
/// `pth_nzl`
pub fn pth_nzl() -> @kernel.Thm {
  pth_nzl_c.get()
}

///|
/// signs_lem01
fn step_4() -> Unit raise {
  let t16 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))])
  signs_lem01_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) < real_of_num(0) → (p : Real) < real_of_num(0) → c * p == (p' : Real) → p' > real_of_num(0)"), t16))
}

///|
let signs_lem01_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem01")

///|
/// `signs_lem01`
pub fn signs_lem01() -> @kernel.Thm {
  signs_lem01_c.get()
}

///|
/// signs_lem02
fn step_5() -> Unit raise {
  let t17 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))])
  signs_lem02_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) > real_of_num(0) → (p : Real) < real_of_num(0) → c * p == (p' : Real) → p' < real_of_num(0)"), t17))
}

///|
let signs_lem02_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem02")

///|
/// `signs_lem02`
pub fn signs_lem02() -> @kernel.Thm {
  signs_lem02_c.get()
}

///|
/// signs_lem03
fn step_6() -> Unit raise {
  let t18 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))])
  signs_lem03_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) < real_of_num(0) → (p : Real) > real_of_num(0) → c * p == (p' : Real) → p' < real_of_num(0)"), t18))
}

///|
let signs_lem03_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem03")

///|
/// `signs_lem03`
pub fn signs_lem03() -> @kernel.Thm {
  signs_lem03_c.get()
}

///|
/// signs_lem04
fn step_7() -> Unit raise {
  let t19 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt()]))])
  signs_lem04_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) > real_of_num(0) → (p : Real) > real_of_num(0) → c * p == (p' : Real) → p' > real_of_num(0)"), t19))
}

///|
let signs_lem04_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem04")

///|
/// `signs_lem04`
pub fn signs_lem04() -> @kernel.Thm {
  signs_lem04_c.get()
}

///|
/// signs_lem05
fn step_8() -> Unit raise {
  let t20 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt(), @analysis.real_mul_rzero()]))])
  signs_lem05_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) < real_of_num(0) → (p : Real) == real_of_num(0) → c * p == (p' : Real) → p' == real_of_num(0)"), t20))
}

///|
let signs_lem05_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem05")

///|
/// `signs_lem05`
pub fn signs_lem05() -> @kernel.Thm {
  signs_lem05_c.get()
}

///|
/// signs_lem06
fn step_9() -> Unit raise {
  let t21 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt(), @analysis.real_mul_rzero()]))])
  signs_lem06_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) > real_of_num(0) → (p : Real) == real_of_num(0) → c * p == (p' : Real) → p' == real_of_num(0)"), t21))
}

///|
let signs_lem06_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem06")

///|
/// `signs_lem06`
pub fn signs_lem06() -> @kernel.Thm {
  signs_lem06_c.get()
}

///|
/// signs_lem07
fn step_10() -> Unit raise {
  let t22 = @list.List([@meson.asm_meson_tac(@list.List([@basic.neq(), @rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt(), @analysis.real_mul_rzero(), @realarith.real_entire(), @rqe_real.real_gt_imp_nz()]))])
  signs_lem07_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) < real_of_num(0) → op_lt_gt((p : Real), real_of_num(0)) → c * p == (p' : Real) → op_lt_gt(p', real_of_num(0))"), t22))
}

///|
let signs_lem07_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem07")

///|
/// `signs_lem07`
pub fn signs_lem07() -> @kernel.Thm {
  signs_lem07_c.get()
}

///|
/// signs_lem08
fn step_11() -> Unit raise {
  let t23 = @list.List([@meson.asm_meson_tac(@list.List([@basic.neq(), @rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt(), @analysis.real_mul_rzero(), @realarith.real_entire(), @analysis.real_lt_imp_nz()]))])
  signs_lem08_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) > real_of_num(0) → op_lt_gt((p : Real), real_of_num(0)) → c * p == (p' : Real) → op_lt_gt(p', real_of_num(0))"), t23))
}

///|
let signs_lem08_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem08")

///|
/// `signs_lem08`
pub fn signs_lem08() -> @kernel.Thm {
  signs_lem08_c.get()
}

///|
/// signs_lem002
fn step_12() -> Unit raise {
  let t24 = @list.List([@meson.meson_tac(@list.List([@basic.neq()]))])
  signs_lem002_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : Real, p == real_of_num(0) || op_lt_gt(p, real_of_num(0))"), t24))
}

///|
let signs_lem002_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem002")

///|
/// `signs_lem002`
pub fn signs_lem002() -> @kernel.Thm {
  signs_lem002_c.get()
}

///|
/// signs_lem003
fn step_13() -> Unit raise {
  signs_lem003_c.set(@class.taut(@term_syntax.parse_term("(a : Bool) || (b : Bool) → (a → (x : Bool)) → (b → (y : Bool)) → a && x || b && y")))
}

///|
let signs_lem003_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem003")

///|
/// `signs_lem003`
pub fn signs_lem003() -> @kernel.Thm {
  signs_lem003_c.get()
}

///|
/// sz_z_thm
fn step_14() -> Unit {
  sz_z_thm_c.set(Ref::{ val: @bool.truth() })
}

///|
let sz_z_thm_c : @lib.Cell[Ref[@kernel.Thm]] = @lib.Cell::new("sz_z_thm")

///|
/// `sz_z_thm`
pub fn sz_z_thm() -> Ref[@kernel.Thm] {
  sz_z_thm_c.get()
}

///|
/// sz_nz_thm
fn step_15() -> Unit {
  sz_nz_thm_c.set(Ref::{ val: @bool.truth() })
}

///|
let sz_nz_thm_c : @lib.Cell[Ref[@kernel.Thm]] = @lib.Cell::new("sz_nz_thm")

///|
/// `sz_nz_thm`
pub fn sz_nz_thm() -> Ref[@kernel.Thm] {
  sz_nz_thm_c.get()
}

///|
/// PULL_CASES_THM
fn step_16() -> Unit raise {
  let t30 = @simp.asm_rewrite_tac(@list.List([]))
  let t26 = @term_syntax.parse_term("(p2 : Bool)")
  let t27 = @term_syntax.parse_term("(p1 : Bool)")
  let t28 = @term_syntax.parse_term("(p0 : Bool)")
  let t29 = @tactics.map_every(@class.bool_cases_tac, @list.List([@term_syntax.parse_term("(p : Bool)"), t28, t27, t26]))
  let t25 = @simp.rewrite_tac(@list.List([@basic.neq()]))
  let t31 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t25), t29), t30), @calc_rat.real_arith_tac)
  pull_cases_thm_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ p : Bool, ∀ p0 : Bool, ∀ p1 : Bool, (a == real_of_num(0) && p == p0 || op_lt_gt(a, real_of_num(0)) && p == p1) == (p == (a == real_of_num(0) && p0 || op_lt_gt(a, real_of_num(0)) && p1))"), t31))
}

///|
let pull_cases_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PULL_CASES_THM")

///|
/// `PULL_CASES_THM`
pub fn pull_cases_thm() -> @kernel.Thm {
  pull_cases_thm_c.get()
}

///|
/// signs_lem0002
fn step_17() -> Unit raise {
  let t32 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@basic.neq()])), @calc_rat.real_arith_tac)
  signs_lem0002_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Real, op_lt_gt(p, real_of_num(0)) → p > real_of_num(0) || p < real_of_num(0)"), t32))
}

///|
let signs_lem0002_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem0002")

///|
/// `signs_lem0002`
pub fn signs_lem0002() -> @kernel.Thm {
  signs_lem0002_c.get()
}

///|
/// signs_lem0003
fn step_18() -> Unit raise {
  signs_lem0003_c.set(@class.taut(@term_syntax.parse_term("(a : Bool) || (b : Bool) → (a → (x : Bool)) → (b → (y : Bool)) → a && x || b && y")))
}

///|
let signs_lem0003_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("signs_lem0003")

///|
/// `signs_lem0003`
pub fn signs_lem0003() -> @kernel.Thm {
  signs_lem0003_c.get()
}

///|
/// PULL_CASES_THM_NZ
fn step_19() -> Unit raise {
  let t43 = @tactics.try_tac(@tactics.then_tac(@tactics.pop_assum(fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s41 = @tactics.mp_tac(x40)
    fn(x42 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s41(x42)
    }
  }), @calc_rat.real_arith_tac))
  let t39 = @simp.asm_rewrite_tac(@list.List([]))
  let t35 = @term_syntax.parse_term("(p2 : Bool)")
  let t36 = @term_syntax.parse_term("(p1 : Bool)")
  let t37 = @term_syntax.parse_term("(p0 : Bool)")
  let t38 = @tactics.map_every(@class.bool_cases_tac, @list.List([@term_syntax.parse_term("(p : Bool)"), t37, t36, t35]))
  let t34 = @simp.rewrite_tac(@list.List([@basic.neq()]))
  let t33 = @tactics.repeat_tac(@tactics.strip_tac)
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@basic.neq()])), t33), t34), t38), t39), t43)
  pull_cases_thm_nz_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ p : Bool, ∀ p1 : Bool, ∀ p2 : Bool, op_lt_gt(a, real_of_num(0)) → (a > real_of_num(0) && p == p1 || a < real_of_num(0) && p == p2) == (p == (a > real_of_num(0) && p1 || a < real_of_num(0) && p2))"), t44))
}

///|
let pull_cases_thm_nz_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PULL_CASES_THM_NZ")

///|
/// `PULL_CASES_THM_NZ`
pub fn pull_cases_thm_nz() -> @kernel.Thm {
  pull_cases_thm_nz_c.get()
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
}
