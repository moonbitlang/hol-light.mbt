// Translated from upstream Rqe/signs_thms.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Rqe/signs_thms")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// pth_0g, pth_0l, pth_gg, pth_gl, pth_lg, pth_ll
fn step_1() -> Unit raise {
  let t9 = @drule.match_mp(@real.thm("REAL_LT_MUL"))
  let t11 = @tactics.disch_then(fn(x10 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x6 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s7 = @tactics.mp_tac(x6)
      fn(x8 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s7(x8)
      }
    })(t9(x10))
  })
  let t5 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t2 = @calc_rat.real_arith(@term_syntax.parse_term("!((p : Real) == real_of_num(0)) == (p < real_of_num(0) || p > real_of_num(0))"))
  let t3 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) > real_of_num(0)) == (real_of_num(0) < x) && (x < real_of_num(0)) == (real_of_num(0) < -x)")), t2]))
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@analysis.thm("REAL_MUL_RZERO")])), t3), t4), t5), t11), @calc_rat.real_arith_tac)
  let t13 = (@term_syntax.parse_term("((p : Real) == real_of_num(0) → (c : Real) > real_of_num(0) → c * p == real_of_num(0)) && (p == real_of_num(0) → c < real_of_num(0) → c * p == real_of_num(0)) && (p > real_of_num(0) → c > real_of_num(0) → c * p > real_of_num(0)) && (p > real_of_num(0) → c < real_of_num(0) → c * p < real_of_num(0)) && (p < real_of_num(0) → c > real_of_num(0) → c * p < real_of_num(0)) && (p < real_of_num(0) → c < real_of_num(0) → c * p > real_of_num(0))"), t12)
  match @bool.conjuncts_rule((fn(x1 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x1.0, x1.1)
  })(t13)) {
    More(pth_0g, tail=More(pth_0l, tail=More(pth_gg, tail=More(pth_gl, tail=More(pth_lg, tail=More(pth_ll, tail=Empty)))))) => {
      thm_store.set("pth_0g", pth_0g)
      thm_store.set("pth_0l", pth_0l)
      thm_store.set("pth_gg", pth_gg)
      thm_store.set("pth_gl", pth_gl)
      thm_store.set("pth_lg", pth_lg)
      thm_store.set("pth_ll", pth_ll)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:1:4")
  }
}

///|
/// pth_nzg
fn step_2() -> Unit raise {
  let t14 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@basic.thm("NEQ"), @realarith.thm("REAL_ENTIRE")])), @calc_rat.real_arith_tac)])
  thm_store.set("pth_nzg", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("op_lt_gt((p : Real), real_of_num(0)) → (c : Real) > real_of_num(0) → op_lt_gt(c * p, real_of_num(0))"), t14))
}

///|
/// pth_nzl
fn step_3() -> Unit raise {
  let t15 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@basic.thm("NEQ"), @realarith.thm("REAL_ENTIRE")])), @calc_rat.real_arith_tac)])
  thm_store.set("pth_nzl", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("op_lt_gt((p : Real), real_of_num(0)) → (c : Real) < real_of_num(0) → op_lt_gt(c * p, real_of_num(0))"), t15))
}

///|
/// signs_lem01
fn step_4() -> Unit raise {
  let t16 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.thm("REAL_MUL_LT"), @rqe_real.thm("REAL_MUL_GT"), @realax.thm("real_gt")]))])
  thm_store.set("signs_lem01", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) < real_of_num(0) → (p : Real) < real_of_num(0) → c * p == (p' : Real) → p' > real_of_num(0)"), t16))
}

///|
/// signs_lem02
fn step_5() -> Unit raise {
  let t17 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.thm("REAL_MUL_LT"), @rqe_real.thm("REAL_MUL_GT"), @realax.thm("real_gt")]))])
  thm_store.set("signs_lem02", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) > real_of_num(0) → (p : Real) < real_of_num(0) → c * p == (p' : Real) → p' < real_of_num(0)"), t17))
}

///|
/// signs_lem03
fn step_6() -> Unit raise {
  let t18 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.thm("REAL_MUL_LT"), @rqe_real.thm("REAL_MUL_GT"), @realax.thm("real_gt")]))])
  thm_store.set("signs_lem03", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) < real_of_num(0) → (p : Real) > real_of_num(0) → c * p == (p' : Real) → p' < real_of_num(0)"), t18))
}

///|
/// signs_lem04
fn step_7() -> Unit raise {
  let t19 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.thm("REAL_MUL_LT"), @rqe_real.thm("REAL_MUL_GT"), @realax.thm("real_gt")]))])
  thm_store.set("signs_lem04", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) > real_of_num(0) → (p : Real) > real_of_num(0) → c * p == (p' : Real) → p' > real_of_num(0)"), t19))
}

///|
/// signs_lem05
fn step_8() -> Unit raise {
  let t20 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.thm("REAL_MUL_LT"), @rqe_real.thm("REAL_MUL_GT"), @realax.thm("real_gt"), @analysis.thm("REAL_MUL_RZERO")]))])
  thm_store.set("signs_lem05", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) < real_of_num(0) → (p : Real) == real_of_num(0) → c * p == (p' : Real) → p' == real_of_num(0)"), t20))
}

///|
/// signs_lem06
fn step_9() -> Unit raise {
  let t21 = @list.List([@meson.asm_meson_tac(@list.List([@rqe_real.thm("REAL_MUL_LT"), @rqe_real.thm("REAL_MUL_GT"), @realax.thm("real_gt"), @analysis.thm("REAL_MUL_RZERO")]))])
  thm_store.set("signs_lem06", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) > real_of_num(0) → (p : Real) == real_of_num(0) → c * p == (p' : Real) → p' == real_of_num(0)"), t21))
}

///|
/// signs_lem07
fn step_10() -> Unit raise {
  let t22 = @list.List([@meson.asm_meson_tac(@list.List([@basic.thm("NEQ"), @rqe_real.thm("REAL_MUL_LT"), @rqe_real.thm("REAL_MUL_GT"), @realax.thm("real_gt"), @analysis.thm("REAL_MUL_RZERO"), @realarith.thm("REAL_ENTIRE"), @rqe_real.thm("REAL_GT_IMP_NZ")]))])
  thm_store.set("signs_lem07", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) < real_of_num(0) → op_lt_gt((p : Real), real_of_num(0)) → c * p == (p' : Real) → op_lt_gt(p', real_of_num(0))"), t22))
}

///|
/// signs_lem08
fn step_11() -> Unit raise {
  let t23 = @list.List([@meson.asm_meson_tac(@list.List([@basic.thm("NEQ"), @rqe_real.thm("REAL_MUL_LT"), @rqe_real.thm("REAL_MUL_GT"), @realax.thm("real_gt"), @analysis.thm("REAL_MUL_RZERO"), @realarith.thm("REAL_ENTIRE"), @analysis.thm("REAL_LT_IMP_NZ")]))])
  thm_store.set("signs_lem08", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(c : Real) > real_of_num(0) → op_lt_gt((p : Real), real_of_num(0)) → c * p == (p' : Real) → op_lt_gt(p', real_of_num(0))"), t23))
}

///|
/// signs_lem002
fn step_12() -> Unit raise {
  let t24 = @list.List([@meson.meson_tac(@list.List([@basic.thm("NEQ")]))])
  thm_store.set("signs_lem002", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ p : Real, p == real_of_num(0) || op_lt_gt(p, real_of_num(0))"), t24))
}

///|
/// signs_lem003
fn step_13() -> Unit raise {
  thm_store.set("signs_lem003", @class.taut(@term_syntax.parse_term("(a : Bool) || (b : Bool) → (a → (x : Bool)) → (b → (y : Bool)) → a && x || b && y")))
}

///|
/// sz_z_thm
fn step_14() -> Unit {
  sz_z_thm_c.set(Ref::{ val: @bool.thm("TRUTH") })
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
  sz_nz_thm_c.set(Ref::{ val: @bool.thm("TRUTH") })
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
  let t25 = @simp.rewrite_tac(@list.List([@basic.thm("NEQ")]))
  let t31 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t25), t29), t30), @calc_rat.real_arith_tac)
  thm_store.set("PULL_CASES_THM", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ p : Bool, ∀ p0 : Bool, ∀ p1 : Bool, (a == real_of_num(0) && p == p0 || op_lt_gt(a, real_of_num(0)) && p == p1) == (p == (a == real_of_num(0) && p0 || op_lt_gt(a, real_of_num(0)) && p1))"), t31))
}

///|
/// signs_lem0002
fn step_17() -> Unit raise {
  let t32 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@basic.thm("NEQ")])), @calc_rat.real_arith_tac)
  thm_store.set("signs_lem0002", @tactics.prove(@term_syntax.parse_term("∀ p : Real, op_lt_gt(p, real_of_num(0)) → p > real_of_num(0) || p < real_of_num(0)"), t32))
}

///|
/// signs_lem0003
fn step_18() -> Unit raise {
  thm_store.set("signs_lem0003", @class.taut(@term_syntax.parse_term("(a : Bool) || (b : Bool) → (a → (x : Bool)) → (b → (y : Bool)) → a && x || b && y")))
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
  let t34 = @simp.rewrite_tac(@list.List([@basic.thm("NEQ")]))
  let t33 = @tactics.repeat_tac(@tactics.strip_tac)
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@basic.thm("NEQ")])), t33), t34), t38), t39), t43)
  thm_store.set("PULL_CASES_THM_NZ", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ p : Bool, ∀ p1 : Bool, ∀ p2 : Bool, op_lt_gt(a, real_of_num(0)) → (a > real_of_num(0) && p == p1 || a < real_of_num(0) && p == p2) == (p == (a > real_of_num(0) && p1 || a < real_of_num(0) && p2))"), t44))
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
