// Translated from upstream Multivariate/cvectors.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Multivariate/cvectors")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// `SINGLE`
pub fn[TA, TB] single(x1 : (@list.List[TB]) -> TA raise, x2 : TB) -> TA raise {
  let f = x1
  let x = x2
  f(@list.List([x]))
}

///|
/// `distrib`
pub fn[TA, TB] distrib(x3 : @list.List[(TB) -> TA raise], x4 : TB) -> @list.List[TA] raise {
  let fs = x3
  let x = x4
  @lib.map(fn(x5 : (TB) -> TA raise) -> TA raise {
    let f = x5
    f(x)
  }, fs)
}

///|
/// `DISTRIB`
pub fn[TA] distrib_v1(x6 : @list.List[(TA) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise], x7 : TA) -> @tactics.Tactic raise {
  let ttacs = x6
  let x = x7
  @tactics.every(distrib(ttacs, x))
}

///|
/// REWRITE_TACS
fn step_1() -> Unit {
  rewrite_tacs_c.set((x10 : @list.List[@kernel.Thm]) => @tactics.map_every((x9 : @kernel.Thm) => single(@simp.rewrite_tac, x9), x10))
}

///|
let rewrite_tacs_c : @lib.Cell[(@list.List[@kernel.Thm]) -> @tactics.Tactic raise] = @lib.Cell::new("REWRITE_TACS")

///|
/// `REWRITE_TACS`
pub fn rewrite_tacs(x : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  (rewrite_tacs_c.get())(x)
}

///|
/// `GCONJUNCTS`
pub fn gconjuncts(x11 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let thm = x11
  @lib.map(@bool.gen_all, @bool.conjuncts_rule(@bool.spec_all(thm)))
}

///|
/// COMPONENT_LE_NORM_ALT
fn step_2() -> Unit raise {
  let t12 = @meson.meson_tac(@list.List([@real.thm("REAL_ABS_LE"), @vectors.thm("COMPONENT_LE_NORM"), @realax.thm("REAL_LE_TRANS")]))
  thm_store.set("COMPONENT_LE_NORM_ALT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[Real, N], Num) -> Real)(x, i) <= (norm : (Cart[Real, N]) -> Real)(x)"), t12))
}

///|
/// RE_IM_NORM
fn step_3() -> Unit raise {
  let t15 = @simp.simp_tac(@list.List([@vectors.thm("COMPONENT_LE_NORM")]))
  let t14 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2")]))
  let t16 = @tactics.orelse_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("COMPONENT_LE_NORM_ALT")), t14), @int.arith_tac), t15)
  let t13 = @tactics.repeat_tac(@tactics.conj_tac)
  let t17 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("RE_DEF"), @complexes.thm("IM_DEF")])), @tactics.gen_tac), t13), t16)
  thm_store.set("RE_IM_NORM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], Re(x) <= norm(x) && Im(x) <= norm(x) && abs(Re(x)) <= norm(x) && abs(Im(x)) <= norm(x)"), t17))
}

///|
/// RE_NORM, IM_NORM, ABS_RE_NORM, ABS_IM_NORM
fn step_4() -> Unit raise {
  match gconjuncts(thm_store.get("RE_IM_NORM")) {
    More(re_norm, tail=More(im_norm, tail=More(abs_re_norm, tail=More(abs_im_norm, tail=Empty)))) => {
      thm_store.set("RE_NORM", re_norm)
      thm_store.set("IM_NORM", im_norm)
      thm_store.set("ABS_RE_NORM", abs_re_norm)
      thm_store.set("ABS_IM_NORM", abs_im_norm)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:62:4")
  }
}

///|
/// NORM_RE
fn step_5() -> Unit raise {
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.spec_all(thm_store.get("ABS_RE_NORM")))), @calc_rat.real_arith_tac)
  thm_store.set("NORM_RE", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], real_of_num(0) <= norm(x) + Re(x) && real_of_num(0) <= norm(x) - Re(x)"), t18))
}

///|
/// NORM_RE_ADD, NORM_RE_SUB
fn step_6() -> Unit raise {
  match gconjuncts(thm_store.get("NORM_RE")) {
    More(norm_re_add, tail=More(norm_re_sub, tail=Empty)) => {
      thm_store.set("NORM_RE_ADD", norm_re_add)
      thm_store.set("NORM_RE_SUB", norm_re_sub)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:68:4")
  }
}

///|
/// NORM2_ADD_REAL
fn step_7() -> Unit raise {
  let t19 = @simp.simp_tac(@list.List([@complexes.thm("real"), @complexes.thm("complex_norm"), @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @complexes.thm("IM_MUL_II"), @calc_int.thm("REAL_NEG_0"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID"), @real.thm("REAL_POW_ZERO"), @int.arith_rule(@term_syntax.parse_term("!(2 == 0)")), @real.thm("REAL_LE_POW_2"), @real.thm("SQRT_POW_2"), @realarith.thm("REAL_LE_ADD")]))
  thm_store.set("NORM2_ADD_REAL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], real(x) && real(y) → pow(norm(x + ii * y), 2) == pow(norm(x), 2) + pow(norm(y), 2)"), t19))
}

///|
/// COMPLEX_EQ_RCANCEL_IMP
fn step_8() -> Unit raise {
  let t20 = @bool.spec_all(@complexes.thm("COMPLEX_EQ_MUL_RCANCEL"))
  thm_store.set("COMPLEX_EQ_RCANCEL_IMP", @bool.gen_all(@drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("(p : Bool) == ((r : Bool) || (q : Bool)) → p && !r → q")))(t20)))
}

///|
/// COMPLEX_BALANCE_DIV_MUL
fn step_9() -> Unit raise {
  let t30 = @simp.asm_rewrite_tac(@list.List([]))
  let t31 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.simple_complex_arith(@term_syntax.parse_term("(y : Cart[Real, 2]) / (z : Cart[Real, 2]) * (t : Cart[Real, 2]) * z == y / z * z * t"))])), t30)
  let t32 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t31])
  let t29 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, 2]) == (y : Cart[Real, 2]) / (z : Cart[Real, 2]) * (t : Cart[Real, 2])) == (x * z == y / z * t * z)"), (x28 : @kernel.Thm) => single(@simp.rewrite_tac, x28))
  let t27 = @tactics.pop_assum(fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x21
    let t24 = @term_syntax.parse_term("(z : Cart[Real, 2])")
    let t25 = @bool.specl(@list.List([@term_syntax.parse_term("(x : Cart[Real, 2])"), t24]), @complexes.thm("COMPLEX_DIV_RMUL"))
    let t26 = @tactics.assume_tac(@simp.rewrite_rule(@list.List([x]))(t25))
    let t23 = @bool.spec_all(@complexes.thm("COMPLEX_EQ_MUL_RCANCEL"))
    @tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([x]))(t23)), t26)
  })
  let t33 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t27), t29), t32)
  thm_store.set("COMPLEX_BALANCE_DIV_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], ∀ z : Cart[Real, 2], ∀ t : Cart[Real, 2], !(z == Cx(real_of_num(0))) → (x == y / z * t) == (x * z == y * t)"), t33))
}

///|
/// CSQRT_MUL_LCX_LT
fn step_10() -> Unit raise {
  let t163 = @meson.asm_meson_tac(@list.List([@real.thm("SQRT_MUL"), thm_store.get("NORM_RE_SUB")]))
  let t164 = @tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("Im((y : Cart[Real, 2])) / abs(Im(y)) * (sqrt((x : Real)) * (sqrt(norm(y) - Re(y)) / sqrt(real_of_num(2)))) == Im(y) / abs(Im(y)) * (sqrt(x) * sqrt(norm(y) - Re(y)) / sqrt(real_of_num(2)))"), fn(x160 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s161 = @tactics.assume_tac(x160)
    fn(x162 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s161(x162)
    }
  }), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t163)
  let t159 = @meson.asm_meson_tac(@list.List([@real.thm("SQRT_MUL"), thm_store.get("NORM_RE_ADD")]))
  let t165 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("sqrt((x : Real)) * (sqrt(norm((y : Cart[Real, 2])) + Re(y)) / sqrt(real_of_num(2))) == sqrt(x) * sqrt(norm(y) + Re(y)) / sqrt(real_of_num(2))"), fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s157 = @tactics.assume_tac(x156)
    fn(x158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s157(x158)
    }
  }), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t159), t164])
  let t155 = @simp.simp_tac(@list.List([@complexes.thm("RE"), @complexes.thm("IM")]))
  let t154 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_EQ")]))
  let t153 = @list.List([@simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")])), @tactics.all_tac])
  let t152 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) <= (x : Real)"), fn(x149 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s150 = @tactics.assume_tac(x149)
    fn(x151 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s150(x151)
    }
  })
  let t148 = @simp.asm_simp_tac(@list.List([]))
  let t146 = @list.List([@simp.simp_tac(@list.List([thm_store.get("NORM_RE_ADD")])), @calc_rat.real_arith_tac])
  let t147 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("SQRT_DIV")])), @tactics.conj_tac), t146), @tactics.all_tac])
  let t145 = @tactics.subgoal_then(@term_syntax.parse_term("sqrt((norm((y : Cart[Real, 2])) + Re(y)) / real_of_num(2)) == sqrt(norm(y) + Re(y)) / sqrt(real_of_num(2))"), fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s143 = @tactics.assume_tac(x142)
    fn(x144 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s143(x144)
    }
  })
  let t139 = @simp.simp_tac(@list.List([thm_store.get("NORM_RE_ADD")]))
  let t140 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_MUL_EQ"), @realarith.thm("REAL_LT_IMP_LE")])), t139), @calc_rat.real_arith_tac])
  let t141 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("SQRT_DIV")])), @tactics.conj_tac), t140), @tactics.all_tac])
  let t138 = @tactics.subgoal_then(@term_syntax.parse_term("sqrt((x : Real) * (norm((y : Cart[Real, 2])) + Re(y)) / real_of_num(2)) == sqrt(x * (norm(y) + Re(y))) / sqrt(real_of_num(2))"), fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s136 = @tactics.assume_tac(x135)
    fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s136(x137)
    }
  })
  let t134 = @simp.asm_simp_tac(@list.List([]))
  let t132 = @list.List([@simp.simp_tac(@list.List([thm_store.get("NORM_RE_SUB")])), @calc_rat.real_arith_tac])
  let t133 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("SQRT_DIV")])), @tactics.conj_tac), t132), @tactics.all_tac])
  let t131 = @tactics.subgoal_then(@term_syntax.parse_term("sqrt((norm((y : Cart[Real, 2])) - Re(y)) / real_of_num(2)) == sqrt(norm(y) - Re(y)) / sqrt(real_of_num(2))"), fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s129 = @tactics.assume_tac(x128)
    fn(x130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s129(x130)
    }
  })
  let t127 = @simp.asm_simp_tac(@list.List([]))
  let t124 = @simp.simp_tac(@list.List([thm_store.get("NORM_RE_SUB")]))
  let t125 = @list.List([@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_MUL_EQ"), @realarith.thm("REAL_LT_IMP_LE")])), t124), @calc_rat.real_arith_tac])
  let t126 = @list.List([@tactics.thenl(@tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("SQRT_DIV")])), @tactics.conj_tac), t125), @tactics.all_tac])
  let t123 = @tactics.subgoal_then(@term_syntax.parse_term("sqrt((x : Real) * (norm((y : Cart[Real, 2])) - Re(y)) / real_of_num(2)) == sqrt(x * (norm(y) - Re(y))) / sqrt(real_of_num(2))"), fn(x120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s121 = @tactics.assume_tac(x120)
    fn(x122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s121(x122)
    }
  })
  let t119 = @simp.asm_simp_tac(@list.List([]))
  let t118 = @list.List([@simp.simp_tac(@list.List([@real.thm("REAL_MUL_AC")])), @tactics.all_tac])
  let t117 = @tactics.subgoal_then(@term_syntax.parse_term("sqrt((x : Real)) * (Im((y : Cart[Real, 2])) / abs(Im(y)) * sqrt((norm(y) - Re(y)) / real_of_num(2))) == Im(y) / abs(Im(y)) * (sqrt(x) * sqrt((norm(y) - Re(y)) / real_of_num(2)))"), fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s115 = @tactics.assume_tac(x114)
    fn(x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s115(x116)
    }
  })
  let t113 = @simp.asm_simp_tac(@list.List([]))
  let t111 = @simp.simp_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t110 = @simp.simp_tac(@list.List([@realax.thm("REAL_MUL_LID")]))
  let t109 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), @real.thm("REAL_LT_IMP_NZ")]))
  let t108 = @list.List([@simp.simp_tac(@list.List([@real.thm("REAL_MUL_AC")])), @tactics.all_tac])
  let t107 = @tactics.subgoal_then(@term_syntax.parse_term("Im((y : Cart[Real, 2])) * ((x : Real) * (inv(x) * inv(abs(Im(y))))) == Im(y) * (x * inv(x) * inv(abs(Im(y))))"), fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s105 = @tactics.assume_tac(x104)
    fn(x106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s105(x106)
    }
  })
  let t103 = @simp.once_rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t102 = @simp.simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t101 = @simp.simp_tac(@list.List([@real.thm("REAL_INV_MUL")]))
  let t112 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@realax.thm("real_div")])), t101), t102), t103), t107), t108), t109), t110), t111), @tactics.all_tac])
  let t100 = @tactics.subgoal_then(@term_syntax.parse_term("(x : Real) * Im((y : Cart[Real, 2])) / (x * abs(Im(y))) == Im(y) / abs(Im(y))"), fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s98 = @tactics.assume_tac(x97)
    fn(x99 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s98(x99)
    }
  })
  let t95 = @equal.gsym(@real.thm("REAL_SUB_LDISTRIB"))
  let t96 = @simp.simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_ADD_LDISTRIB")), t95]))
  let t94 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_REFL"))]))
  let t93 = @simp.simp_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t92 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_REFL"))]))
  let t91 = @tactics.pop_assum(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s89 = @tactics.mp_tac(x88)
    fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s89(x90)
    }
  })
  let t87 = @simp.simp_tac(@list.List([@vectors.thm("NORM_MUL")]))
  let t86 = @simp.rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_rule(@list.List([@complexes.thm("CX_DEF"), @complexes.thm("complex_mul"), @complexes.thm("RE"), @complexes.thm("IM"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID"), @real.thm("REAL_SUB_RZERO")]))(@complexes.thm("COMPLEX_CMUL")))]))
  let t83 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) < (y : Real) && y < x)"))]))
  let t84 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) < (y : Real) && !(x <= y))"))]))
  let t85 = @list.List([@simp.simp_tac(@list.List([@calc_int.thm("REAL_NEG_0"), @real.thm("SQRT_0"), @calc_int.thm("REAL_MUL_RZERO")])), t84, t83, @tactics.all_tac])
  let t75 = @simp.simp_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t74 = @simp.simp_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t76 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s72 = @tactics.mp_tac(x71)
    fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s72(x73)
    }
  })), t74), t75)
  let t70 = @simp.simp_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t69 = @simp.simp_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s67 = @tactics.mp_tac(x66)
    fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s67(x68)
    }
  })), t69), t70)
  let t65 = @meson.meson_tac(@list.List([@real.thm("REAL_LT_IMP_NZ")]))
  let t64 = @simp.simp_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t78 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x61 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s62 = @tactics.mp_tac(x61)
    fn(x63 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s62(x63)
    }
  })), t64), t65)
  let t60 = @meson.meson_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE"), @real.thm("SQRT_MUL")]))
  let t59 = @simp.simp_tac(@list.List([@equal.gsym(@real.thm("REAL_NEG_GT0"))]))
  let t58 = @simp.simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real)) == (y < real_of_num(0))"))]))
  let t57 = @tactics.repeat_tac(@tactics.pop_assum(fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s55 = @tactics.mp_tac(x54)
    fn(x56 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s55(x56)
    }
  }))
  let t79 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("REAL_NEG_RMUL")])), t57), t58), t59), t60)
  let t80 = @meson.asm_meson_tac(@list.List([@real.thm("REAL_LE_MUL_EQ"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) <= (y : Real)) == (real_of_num(0) > y)"))]))
  let t53 = @meson.meson_tac(@list.List([@real.thm("REAL_LT_IMP_NZ")]))
  let t52 = @simp.simp_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s50 = @tactics.mp_tac(x49)
    fn(x51 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s50(x51)
    }
  })), t52), t53)
  let t48 = @simp.asm_rewrite_tac(@list.List([@real.thm("SQRT_0"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t47 = @tactics.repeat_tac(@tactics.strip_tac)
  let t46 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @real.thm("REAL_MUL_POS_LE")]))
  let t82 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x43 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s44 = @tactics.mp_tac(x43)
    fn(x45 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s44(x45)
    }
  })), t46), t47), t48), t81, t80, t79, t78, t77, t76, @tactics.all_tac])
  let t42 = @simp.asm_simp_tac(@list.List([@complexes.thm("IM"), @complexes.thm("RE"), @calc_int.thm("REAL_MUL_RZERO"), @real.thm("SQRT_MUL")]))
  let t39 = @drule.match_mp(@realarith.thm("REAL_LT_IMP_LE"))
  let t41 = @tactics.first_assum(fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x36 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s37 = @tactics.assume_tac(x36)
      fn(x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s37(x38)
      }
    })(t39(x40))
  })
  let t35 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t34 = @tactics.repeat_tac(@tactics.strip_tac)
  let t166 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("csqrt"), @complexes.thm("complex_mul"), @complexes.thm("IM"), @complexes.thm("RE"), @complexes.thm("IM_CX"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID"), @complexes.thm("RE_CX"), @real.thm("REAL_SUB_RZERO")])), t34), t35), t41), t42), t82), t85), t86), t87), t91), t92), @tactics.disch_tac), t93), t94), t96), t100), t112), t113), t117), t118), t119), t123), t126), t127), t131), t133), t134), t138), t141), t145), t147), t148), t152), t153), t154), t155), @tactics.conj_tac), t165)
  thm_store.set("CSQRT_MUL_LCX_LT", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Cart[Real, 2], real_of_num(0) < x → csqrt(Cx(x) * y) == Cx(sqrt(x)) * csqrt(y)"), t166))
}

///|
/// CSQRT_MUL_LCX
fn step_11() -> Unit raise {
  let t170 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO"), @real.thm("SQRT_0"), @complexes.thm("CSQRT_0")]))
  let t169 = @simp.expand_tac("x")
  let t168 = @simp.asm_simp_tac(@list.List([thm_store.get("CSQRT_MUL_LCX_LT")]))
  let t167 = @tactics.repeat_tac(@tactics.strip_tac)
  let t171 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_LT")])), t167), t168), t169), t170)
  thm_store.set("CSQRT_MUL_LCX", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Cart[Real, 2], real_of_num(0) <= x → csqrt(Cx(x) * y) == Cx(sqrt(x)) * csqrt(y)"), t171))
}

///|
/// REAL_ADD_POW_2
fn step_12() -> Unit raise {
  thm_store.set("REAL_ADD_POW_2", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, pow(x + y, 2) == pow(x, 2) + (pow(y, 2) + real_of_num(2) * (x * y))"), @calc_rat.real_arith_tac))
}

///|
/// COMPLEX_ADD_POW_2
fn step_13() -> Unit raise {
  let t172 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POW_2")])), @complexes.simple_complex_arith_tac)
  thm_store.set("COMPLEX_ADD_POW_2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], pow(x + y, 2) == pow(x, 2) + (pow(y, 2) + Cx(real_of_num(2)) * (x * y))"), t172))
}

///|
/// Multivariate/cvectors.ml:201
fn step_14() -> Unit raise {
  @vectors.prioritize_vector(())
}

///|
/// FINITE_INTER_ENUM
fn step_15() -> Unit raise {
  let t173 = @meson.meson_tac(@list.List([@sets.thm("FINITE_INTER"), @iterate.thm("FINITE_NUMSEG")]))
  thm_store.set("FINITE_INTER_ENUM", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ n : Num, FINITE(INTER(s, op_dot_dot(0, n)))"), t173))
}

///|
/// NORM_PASTECART_GE1
fn step_16() -> Unit raise {
  let t174 = @meson.meson_tac(@list.List([@cart.thm("FSTCART_PASTECART"), @vectors.thm("NORM_FSTCART")]))
  thm_store.set("NORM_PASTECART_GE1", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ y : Cart[Real, _], norm(x) <= norm(pastecart(x, y))"), t174))
}

///|
/// NORM_PASTECART_GE2
fn step_17() -> Unit raise {
  let t175 = @meson.meson_tac(@list.List([@cart.thm("SNDCART_PASTECART"), @vectors.thm("NORM_SNDCART")]))
  thm_store.set("NORM_PASTECART_GE2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, _], ∀ y : Cart[Real, _], norm(y) <= norm(pastecart(x, y))"), t175))
}

///|
/// SUMS_PASTECART
fn step_18() -> Unit raise {
  let t176 = @equal.gsym(@topology.thm("LIM_PASTECART_EQ"))
  let t177 = @simp.simp_tac(@list.List([@topology.thm("sums"), thm_store.get("FINITE_INTER_ENUM"), @equal.gsym(@vectors.thm("PASTECART_VSUM")), t176]))
  thm_store.set("SUMS_PASTECART", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ f1 : (Num) -> Cart[Real, N], ∀ f2 : (Num) -> Cart[Real, M], ∀ l1 : Cart[Real, N], ∀ l2 : Cart[Real, M], (sums(f1, l1, s) && sums(f2, l2, s)) == sums((x : Num) => pastecart(f1(x), f2(x)), pastecart(l1, l2), s)"), t177))
}

///|
/// LINEAR_SUMS
fn step_19() -> Unit raise {
  let t178 = @simp.rewrite_rule(@list.List([@trivia.thm("o_DEF"), @topology.thm("CONTINUOUS_AT_SEQUENTIALLY")]))(@topology.thm("LINEAR_CONTINUOUS_AT"))
  let t179 = @simp.simp_tac(@list.List([@topology.thm("sums"), thm_store.get("FINITE_INTER_ENUM"), @equal.gsym(@vectors.thm("LINEAR_VSUM")), t178]))
  thm_store.set("LINEAR_SUMS", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ f : (Num) -> Cart[Real, _], ∀ l : Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], linear(g) → sums(f, l, s) → sums(o(g, f), g(l), s)"), t179))
}

///|
/// real_of_complex
fn step_20() -> Unit raise {
  thm_store.set("real_of_complex", @pair.new_definition(@term_syntax.parse_term("(real_of_complex : (Cart[Real, 2]) -> Real)((c : Cart[Real, 2])) == select((r : Real) => c == Cx(r))")))
}

///|
/// REAL_OF_COMPLEX
fn step_21() -> Unit raise {
  let t180 = @meson.meson_tac(@list.List([@complexes.thm("REAL"), thm_store.get("real_of_complex")]))
  thm_store.set("REAL_OF_COMPLEX", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], real(c) → Cx(real_of_complex(c)) == c"), t180))
}

///|
/// REAL_OF_COMPLEX_RE
fn step_22() -> Unit raise {
  let t181 = @meson.meson_tac(@list.List([@complexes.thm("RE_CX"), thm_store.get("REAL_OF_COMPLEX")]))
  thm_store.set("REAL_OF_COMPLEX_RE", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], real(c) → real_of_complex(c) == Re(c)"), t181))
}

///|
/// REAL_OF_COMPLEX_CX
fn step_23() -> Unit raise {
  let t182 = @simp.simp_tac(@list.List([@complexes.thm("REAL_CX"), thm_store.get("REAL_OF_COMPLEX_RE"), @complexes.thm("RE_CX")]))
  thm_store.set("REAL_OF_COMPLEX_CX", @tactics.prove(@term_syntax.parse_term("∀ r : Real, real_of_complex(Cx(r)) == r"), t182))
}

///|
/// REAL_OF_COMPLEX_NORM
fn step_24() -> Unit raise {
  let t183 = @meson.meson_tac(@list.List([@complexes.thm("REAL_NORM"), thm_store.get("REAL_OF_COMPLEX_RE")]))
  thm_store.set("REAL_OF_COMPLEX_NORM", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], real(c) → norm(c) == abs(real_of_complex(c))"), t183))
}

///|
/// REAL_OF_COMPLEX_ADD
fn step_25() -> Unit raise {
  let t184 = @meson.meson_tac(@list.List([@complexes.thm("REAL_ADD"), thm_store.get("REAL_OF_COMPLEX_RE"), @complexes.thm("RE_ADD")]))
  thm_store.set("REAL_OF_COMPLEX_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], real(x) && real(y) → real_of_complex(x + y) == real_of_complex(x) + real_of_complex(y)"), t184))
}

///|
/// REAL_MUL
fn step_26() -> Unit raise {
  let t185 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("real")])), @complexes.simple_complex_arith_tac)
  thm_store.set("REAL_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], real(x) && real(y) → real(x * y)"), t185))
}

///|
/// REAL_OF_COMPLEX_MUL
fn step_27() -> Unit raise {
  let t186 = @meson.meson_tac(@list.List([thm_store.get("REAL_MUL"), thm_store.get("REAL_OF_COMPLEX"), @complexes.thm("CX_MUL"), thm_store.get("REAL_OF_COMPLEX_CX")]))
  thm_store.set("REAL_OF_COMPLEX_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], ∀ y : Cart[Real, 2], real(x) && real(y) → real_of_complex(x * y) == real_of_complex(x) * real_of_complex(y)"), t186))
}

///|
/// REAL_OF_COMPLEX_0
fn step_28() -> Unit raise {
  let t188 = @simp.asm_simp_tac(@list.List([thm_store.get("REAL_OF_COMPLEX_CX"), @complexes.thm("CX_INJ")]))
  let t187 = @tactics.repeat_tac(@tactics.strip_tac)
  let t189 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@complexes.thm("REAL_EXISTS")])), t187), t188)
  thm_store.set("REAL_OF_COMPLEX_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], real(x) → (real_of_complex(x) == real_of_num(0)) == (x == Cx(real_of_num(0)))"), t189))
}

///|
/// REAL_COMPLEX_ADD_CNJ
fn step_29() -> Unit raise {
  let t190 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_ADD_CNJ"), @complexes.thm("REAL_CX")]))
  thm_store.set("REAL_COMPLEX_ADD_CNJ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, 2], real(cnj(x) + x) && real(x + cnj(x))"), t190))
}

///|
/// vector_const
fn step_30() -> Unit raise {
  thm_store.set("vector_const", @pair.new_definition(@term_syntax.parse_term("(vector_const : (A) -> Cart[A, N])((k : A)) == lambda((i : Num) => k)")))
}

///|
/// vector_map
fn step_31() -> Unit raise {
  thm_store.set("vector_map", @pair.new_definition(@term_syntax.parse_term("(vector_map : ((A) -> B, Cart[A, N]) -> Cart[B, N])((f : (A) -> B), (v : Cart[A, N])) == lambda((i : Num) => f(op_dollar(v, i)))")))
}

///|
/// vector_map2
fn step_32() -> Unit raise {
  thm_store.set("vector_map2", @pair.new_definition(@term_syntax.parse_term("(vector_map2 : ((A, B) -> C, Cart[A, N], Cart[B, N]) -> Cart[C, N])((f : (A, B) -> C), (v1 : Cart[A, N]), (v2 : Cart[B, N])) == lambda((i : Num) => f(op_dollar(v1, i), op_dollar(v2, i)))")))
}

///|
/// vector_map3
fn step_33() -> Unit raise {
  thm_store.set("vector_map3", @pair.new_definition(@term_syntax.parse_term("(vector_map3 : ((A, B, C) -> D, Cart[A, N], Cart[B, N], Cart[C, N]) -> Cart[D, N])((f : (A, B, C) -> D), (v1 : Cart[A, N]), (v2 : Cart[B, N]), (v3 : Cart[C, N])) == lambda((i : Num) => f(op_dollar(v1, i), op_dollar(v2, i), op_dollar(v3, i)))")))
}

///|
/// FINITE_INDEX_INRANGE_2
fn step_34() -> Unit raise {
  let t191 = @meson.meson_tac(@list.List([@cart.thm("FINITE_INDEX_WORKS")]))
  let t192 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@cart.thm("finite_index")])), t191)
  thm_store.set("FINITE_INDEX_INRANGE_2", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∃ k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (∀ x : Cart[A, N], (op_dollar : (Cart[A, N], Num) -> A)(x, i) == (op_dollar : (Cart[A, N], Num) -> A)(x, k)) && (∀ x : Cart[B, N], (op_dollar : (Cart[B, N], Num) -> B)(x, i) == (op_dollar : (Cart[B, N], Num) -> B)(x, k)) && (∀ x : Cart[C, N], (op_dollar : (Cart[C, N], Num) -> C)(x, i) == (op_dollar : (Cart[C, N], Num) -> C)(x, k)) && (∀ x : Cart[D, N], (op_dollar : (Cart[D, N], Num) -> D)(x, i) == (op_dollar : (Cart[D, N], Num) -> D)(x, k))"), t192))
}

///|
/// `COMPONENT_TAC`
pub fn component_tac(x193 : @kernel.Thm) -> @tactics.Tactic raise {
  let x = x193
  let t196 = @simp.asm_simp_tac(@list.List([x, @cart.thm("LAMBDA_BETA")]))
  let t195 = @tactics.choose_tac(@bool.spec_all(thm_store.get("FINITE_INDEX_INRANGE_2")))
  @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t195), t196)
}

///|
/// VECTOR_CONST_COMPONENT
fn step_35() -> Unit raise {
  let t197 = component_tac(thm_store.get("vector_const"))
  thm_store.set("VECTOR_CONST_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ k : A, (op_dollar : (Cart[A, N], Num) -> A)((vector_const : (A) -> Cart[A, N])(k), i) == k"), t197))
}

///|
/// VECTOR_MAP_COMPONENT
fn step_36() -> Unit raise {
  let t198 = component_tac(thm_store.get("vector_map"))
  thm_store.set("VECTOR_MAP_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ f : (A) -> B, ∀ v : Cart[A, N], op_dollar(vector_map(f, v), i) == f(op_dollar(v, i))"), t198))
}

///|
/// VECTOR_MAP2_COMPONENT
fn step_37() -> Unit raise {
  let t199 = component_tac(thm_store.get("vector_map2"))
  thm_store.set("VECTOR_MAP2_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ f : (A, B) -> C, ∀ v1 : Cart[A, N], ∀ v2 : Cart[B, N], op_dollar(vector_map2(f, v1, v2), i) == f(op_dollar(v1, i), op_dollar(v2, i))"), t199))
}

///|
/// VECTOR_MAP3_COMPONENT
fn step_38() -> Unit raise {
  let t200 = component_tac(thm_store.get("vector_map3"))
  thm_store.set("VECTOR_MAP3_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ f : (A, B, C) -> D, ∀ v1 : Cart[A, N], ∀ v2 : Cart[B, N], ∀ v3 : Cart[C, N], op_dollar(vector_map3(f, v1, v2, v3), i) == f(op_dollar(v1, i), op_dollar(v2, i), op_dollar(v3, i))"), t200))
}

///|
/// COMMON_TAC
fn step_39() -> Unit raise {
  let t202 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @trivia.thm("o_DEF")]))
  let t201 = @simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")]))
  common_tac_v1_c.set(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("vector_const"), thm_store.get("vector_map"), thm_store.get("vector_map2"), thm_store.get("vector_map3")])), t201), t202))
}

///|
let common_tac_v1_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("COMMON_TAC")

///|
/// `COMMON_TAC`
pub fn common_tac_v1(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (common_tac_v1_c.get())(x)
}

///|
/// VECTOR_MAP_VECTOR_CONST
fn step_40() -> Unit raise {
  thm_store.set("VECTOR_MAP_VECTOR_CONST", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, ∀ k : A, (vector_map : ((A) -> B, Cart[A, N]) -> Cart[B, N])(f, (vector_const : (A) -> Cart[A, N])(k)) == (vector_const : (B) -> Cart[B, N])(f(k))"), common_tac_v1))
}

///|
/// VECTOR_MAP_VECTOR_MAP
fn step_41() -> Unit raise {
  thm_store.set("VECTOR_MAP_VECTOR_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (C) -> A, ∀ v : Cart[C, N], vector_map(f, vector_map(g, v)) == vector_map(o(f, g), v)"), common_tac_v1))
}

///|
/// VECTOR_MAP_VECTOR_MAP2
fn step_42() -> Unit raise {
  thm_store.set("VECTOR_MAP_VECTOR_MAP2", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (C, D) -> A, ∀ u : Cart[C, N], ∀ v : Cart[D, N], vector_map(f, vector_map2(g, u, v)) == vector_map2((x : C) => (y : D) => f(g(x, y)), u, v)"), common_tac_v1))
}

///|
/// VECTOR_MAP2_LVECTOR_CONST
fn step_43() -> Unit raise {
  thm_store.set("VECTOR_MAP2_LVECTOR_CONST", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> C, ∀ k : A, ∀ v : Cart[B, N], vector_map2(f, vector_const(k), v) == vector_map(f(k), v)"), common_tac_v1))
}

///|
/// VECTOR_MAP2_RVECTOR_CONST
fn step_44() -> Unit raise {
  thm_store.set("VECTOR_MAP2_RVECTOR_CONST", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> C, ∀ k : B, ∀ v : Cart[A, N], vector_map2(f, v, vector_const(k)) == vector_map((x : A) => f(x, k), v)"), common_tac_v1))
}

///|
/// VECTOR_MAP2_LVECTOR_MAP
fn step_45() -> Unit raise {
  thm_store.set("VECTOR_MAP2_LVECTOR_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> C, ∀ g : (D) -> A, ∀ v1 : Cart[D, N], ∀ v2 : Cart[B, N], vector_map2(f, vector_map(g, v1), v2) == vector_map2(o(f, g), v1, v2)"), common_tac_v1))
}

///|
/// VECTOR_MAP2_RVECTOR_MAP
fn step_46() -> Unit raise {
  thm_store.set("VECTOR_MAP2_RVECTOR_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> C, ∀ g : (D) -> B, ∀ v1 : Cart[A, N], ∀ v2 : Cart[D, N], vector_map2(f, v1, vector_map(g, v2)) == vector_map2((x : A) => (y : D) => f(x, g(y)), v1, v2)"), common_tac_v1))
}

///|
/// VECTOR_MAP2_LVECTOR_MAP2
fn step_47() -> Unit raise {
  thm_store.set("VECTOR_MAP2_LVECTOR_MAP2", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> C, ∀ g : (D, E) -> A, ∀ v1 : Cart[D, N], ∀ v2 : Cart[E, N], ∀ v3 : Cart[B, N], vector_map2(f, vector_map2(g, v1, v2), v3) == vector_map3((x : D) => (y : E) => f(g(x, y)), v1, v2, v3)"), common_tac_v1))
}

///|
/// VECTOR_MAP2_RVECTOR_MAP2
fn step_48() -> Unit raise {
  thm_store.set("VECTOR_MAP2_RVECTOR_MAP2", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> C, ∀ g : (D, E) -> B, ∀ v1 : Cart[A, N], ∀ v2 : Cart[D, N], ∀ v3 : Cart[E, N], vector_map2(f, v1, vector_map2(g, v2, v3)) == vector_map3((x : A) => (y : D) => (z : E) => f(x, g(y, z)), v1, v2, v3)"), common_tac_v1))
}

///|
/// VECTOR_MAP_SIMP_TAC
fn step_49() -> Unit raise {
  vector_map_simp_tac_c.set(@simp.rewrite_tac(@list.List([thm_store.get("VECTOR_MAP_VECTOR_CONST"), thm_store.get("VECTOR_MAP2_LVECTOR_CONST"), thm_store.get("VECTOR_MAP2_RVECTOR_CONST"), thm_store.get("VECTOR_MAP_VECTOR_MAP"), thm_store.get("VECTOR_MAP2_RVECTOR_MAP"), thm_store.get("VECTOR_MAP2_LVECTOR_MAP"), thm_store.get("VECTOR_MAP2_RVECTOR_MAP2"), thm_store.get("VECTOR_MAP2_LVECTOR_MAP2"), thm_store.get("VECTOR_MAP_VECTOR_MAP2")])))
}

///|
let vector_map_simp_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("VECTOR_MAP_SIMP_TAC")

///|
/// `VECTOR_MAP_SIMP_TAC`
pub fn vector_map_simp_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (vector_map_simp_tac_c.get())(x)
}

///|
/// `VECTOR_MAP_PROPERTY_TAC`
pub fn vector_map_property_tac(x203 : @list.List[@kernel.Thm], x204 : @kernel.Thm) -> @tactics.Tactic raise {
  let fs = x203
  let prop = x204
  let t207 = @simp.rewrite_tac(@list.List([thm_store.get("VECTOR_MAP_COMPONENT"), thm_store.get("VECTOR_MAP2_COMPONENT"), thm_store.get("VECTOR_MAP3_COMPONENT"), thm_store.get("VECTOR_CONST_COMPONENT"), @trivia.thm("o_DEF"), prop]))
  let t206 = @simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")]))
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(fs), vector_map_simp_tac), t206), t207)
}

///|
/// `VECTOR_MAP_PROPERTY`
pub fn vector_map_property(x208 : @kernel.Term, x209 : @list.List[@kernel.Thm], x210 : @kernel.Thm) -> @kernel.Thm raise {
  let thm = x208
  let f = x209
  let prop = x210
  @tactics.prove(thm, vector_map_property_tac(f, prop))
}

///|
/// COMPLEX_VECTOR_MAP
fn step_50() -> Unit raise {
  let t212 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @cart.thm("LAMBDA_BETA"), @vectors.thm("VECTOR_2"), @complexes.thm("RE_DEF"), @complexes.thm("IM_DEF")]))
  let t211 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.eq_tac))
  let t213 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("vector_map"), @class.thm("FUN_EQ_THM"), @complexes.thm("complex")])), t211), t212)
  thm_store.set("COMPLEX_VECTOR_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ g : (Real) -> Real, (f == vector_map(g)) == (∀ z : Cart[Real, 2], f(z) == complex((g(Re(z)), g(Im(z)))))"), t213))
}

///|
/// COMPLEX_NEG_IS_A_MAP
fn step_51() -> Unit raise {
  let t214 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_VECTOR_MAP"), @complexes.thm("complex_neg")]))
  thm_store.set("COMPLEX_NEG_IS_A_MAP", @tactics.prove(@term_syntax.parse_term("(op_minus_minus : (Cart[Real, 2]) -> Cart[Real, 2]) == (vector_map : ((Real) -> Real, Cart[Real, 2]) -> Cart[Real, 2])(op_minus_minus)"), t214))
}

///|
/// VECTOR_NEG_IS_A_MAP
fn step_52() -> Unit raise {
  let t215 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @cart.thm("CART_EQ"), @vectors.thm("VECTOR_NEG_COMPONENT"), thm_store.get("VECTOR_MAP_COMPONENT")]))
  thm_store.set("VECTOR_NEG_IS_A_MAP", @tactics.prove(@term_syntax.parse_term("(op_minus_minus : (Cart[Real, N]) -> Cart[Real, N]) == (vector_map : ((Real) -> Real, Cart[Real, N]) -> Cart[Real, N])(op_minus_minus)"), t215))
}

///|
/// VECTOR_MAP_VECTOR_MAP_ALT
fn step_53() -> Unit raise {
  let t216 = @simp.simp_tac(@list.List([@trivia.thm("o_DEF"), @class.thm("FUN_EQ_THM"), thm_store.get("VECTOR_MAP_VECTOR_MAP")]))
  thm_store.set("VECTOR_MAP_VECTOR_MAP_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[A, N]) -> Cart[B, N], ∀ g : (Cart[C, N]) -> Cart[A, N], ∀ f' : (A) -> B, ∀ g' : (C) -> A, f == vector_map(f') && g == vector_map(g') → o(f, g) == vector_map(o(f', g'))"), t216))
}

///|
/// COMPLEX_VECTOR_MAP2
fn step_54() -> Unit raise {
  let t218 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @cart.thm("LAMBDA_BETA"), @vectors.thm("VECTOR_2"), @complexes.thm("RE_DEF"), @complexes.thm("IM_DEF")]))
  let t217 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.eq_tac))
  let t219 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("vector_map2"), @class.thm("FUN_EQ_THM"), @complexes.thm("complex")])), t217), t218)
  thm_store.set("COMPLEX_VECTOR_MAP2", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2], ∀ g : (Real, Real) -> Real, (f == vector_map2(g)) == (∀ z1 : Cart[Real, 2], ∀ z2 : Cart[Real, 2], f(z1, z2) == complex((g(Re(z1), Re(z2)), g(Im(z1), Im(z2)))))"), t219))
}

///|
/// VECTOR_MAP2_RVECTOR_MAP_ALT
fn step_55() -> Unit raise {
  let t220 = @simp.simp_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("VECTOR_MAP2_RVECTOR_MAP")]))
  thm_store.set("VECTOR_MAP2_RVECTOR_MAP_ALT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2], ∀ g : (Cart[Real, 2]) -> Cart[Real, 2], ∀ f' : (Real, Real) -> Real, ∀ g' : (Real) -> Real, f == vector_map2(f') && g == vector_map(g') → ((x : Cart[Real, 2]) => (y : Cart[Real, 2]) => f(x, g(y))) == vector_map2((x : Real) => (y : Real) => f'(x, g'(y)))"), t220))
}

///|
/// COMPLEX_ADD_IS_A_MAP
fn step_56() -> Unit raise {
  let t221 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_VECTOR_MAP2"), @complexes.thm("complex_add")]))
  thm_store.set("COMPLEX_ADD_IS_A_MAP", @tactics.prove(@term_syntax.parse_term("(op_plus : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2]) == (vector_map2 : ((Real, Real) -> Real, Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])(op_plus)"), t221))
}

///|
/// VECTOR_ADD_IS_A_MAP
fn step_57() -> Unit raise {
  let t222 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @cart.thm("CART_EQ"), @vectors.thm("VECTOR_ADD_COMPONENT"), thm_store.get("VECTOR_MAP2_COMPONENT")]))
  thm_store.set("VECTOR_ADD_IS_A_MAP", @tactics.prove(@term_syntax.parse_term("(op_plus : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]) == (vector_map2 : ((Real, Real) -> Real, Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(op_plus)"), t222))
}

///|
/// COMPLEX_SUB_IS_A_MAP
fn step_58() -> Unit raise {
  let t228 = @simp.rewrite_tac(@list.List([thm_store.get("COMPLEX_NEG_IS_A_MAP"), thm_store.get("COMPLEX_ADD_IS_A_MAP")]))
  let t227 = @tactics.match_mp_tac(thm_store.get("VECTOR_MAP2_RVECTOR_MAP_ALT"))
  let t226 = @simp.rewrite_tac(@list.List([@complexes.thm("complex_sub"), @realax.thm("real_sub")]))
  let t224 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t225 = @simp.once_rewrite_tac(@list.List([@tactics.prove(@term_syntax.parse_term("op_minus == ((x : Real) => (y : Real) => x - y)"), t224)]))
  let t223 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t229 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@tactics.prove(@term_syntax.parse_term("op_minus == ((x : Cart[Real, 2]) => (y : Cart[Real, 2]) => x - y)"), t223)])), t225), t226), t227), t228)
  thm_store.set("COMPLEX_SUB_IS_A_MAP", @tactics.prove(@term_syntax.parse_term("(op_minus : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2]) == (vector_map2 : ((Real, Real) -> Real, Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2])(op_minus)"), t229))
}

///|
/// VECTOR_SUB_IS_A_MAP
fn step_59() -> Unit raise {
  let t230 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @cart.thm("CART_EQ"), @vectors.thm("VECTOR_SUB_COMPONENT"), thm_store.get("VECTOR_MAP2_COMPONENT")]))
  thm_store.set("VECTOR_SUB_IS_A_MAP", @tactics.prove(@term_syntax.parse_term("(op_minus : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N]) == (vector_map2 : ((Real, Real) -> Real, Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(op_minus)"), t230))
}

///|
/// `COMMON_TAC`
pub fn common_tac_v2(x231 : @kernel.Thm) -> @tactics.Tactic raise {
  let x = x231
  let t248 = @simp.rewrite_rule(@list.List([@cart.thm("DIMINDEX_FINITE_SUM")]))
  let t250 = @tactics.repeat_tac(@tactics.pop_assum(fn(x249 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x245 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s246 = @tactics.mp_tac(x245)
      fn(x247 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s246(x247)
      }
    })(t248(x249))
  }))
  let t244 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA")]))
  let t243 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= (i : Num) - (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && i - (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool))"), fn(x240 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s241 = @tactics.assume_tac(x240)
    fn(x242 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s241(x242)
    }
  })
  let t239 = @simp.rewrite_tac(@list.List([]))
  let t238 = @tactics.pop_assum(fn(x235 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s236 = @tactics.mp_tac(x235)
    fn(x237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s236(x237)
    }
  })
  let t234 = @tactics.repeat_tac(@class.cond_cases_tac)
  let t233 = @tactics.repeat_tac(@tactics.strip_tac)
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("pastecart"), x, @cart.thm("LAMBDA_BETA")])), t233), t234), t238), t239), t243), t244), t250), @int.arith_tac)
}

///|
/// PASTECART_VECTOR_MAP
fn step_60() -> Unit raise {
  let t251 = common_tac_v2(thm_store.get("vector_map"))
  thm_store.set("PASTECART_VECTOR_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, ∀ x : Cart[A, N], ∀ y : Cart[A, M], pastecart(vector_map(f, x), vector_map(f, y)) == vector_map(f, pastecart(x, y))"), t251))
}

///|
/// PASTECART_VECTOR_MAP2
fn step_61() -> Unit raise {
  let t252 = common_tac_v2(thm_store.get("vector_map2"))
  thm_store.set("PASTECART_VECTOR_MAP2", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> C, ∀ x1 : Cart[A, N], ∀ x2 : Cart[B, N], ∀ y1 : Cart[A, M], ∀ y2 : Cart[B, M], pastecart(vector_map2(f, x1, x2), vector_map2(f, y1, y2)) == vector_map2(f, pastecart(x1, y1), pastecart(x2, y2))"), t252))
}

///|
/// vector_zip
fn step_62() -> Unit raise {
  thm_store.set("vector_zip", @pair.new_definition(@term_syntax.parse_term("(vector_zip : (Cart[A, N], Cart[B, N]) -> Cart[(A, B), N])((v1 : Cart[A, N]), (v2 : Cart[B, N])) == lambda((i : Num) => (op_dollar(v1, i), op_dollar(v2, i)))")))
}

///|
/// VECTOR_ZIP_COMPONENT
fn step_63() -> Unit raise {
  let t256 = @simp.asm_simp_tac(@list.List([thm_store.get("vector_zip"), @cart.thm("LAMBDA_BETA")]))
  let t254 = @bool.spec_all(thm_store.get("FINITE_INDEX_INRANGE_2"))
  let t253 = @term_syntax.parse_type("C")
  let t255 = @tactics.choose_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("(A, B)"), t253)]), t254))
  let t257 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t255), t256)
  thm_store.set("VECTOR_ZIP_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ v1 : Cart[A, N], ∀ v2 : Cart[B, N], op_dollar(vector_zip(v1, v2), i) == (op_dollar(v1, i), op_dollar(v2, i))"), t257))
}

///|
/// vector_unzip
fn step_64() -> Unit raise {
  thm_store.set("vector_unzip", @pair.new_definition(@term_syntax.parse_term("(vector_unzip : (Cart[(A, B), N]) -> (Cart[A, N], Cart[B, N]))((v : Cart[(A, B), N])) == (vector_map(FST, v), vector_map(SND, v))")))
}

///|
/// VECTOR_UNZIP_COMPONENT
fn step_65() -> Unit raise {
  let t258 = @simp.rewrite_tac(@list.List([thm_store.get("vector_unzip"), thm_store.get("VECTOR_MAP_COMPONENT")]))
  thm_store.set("VECTOR_UNZIP_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ v : Cart[(A, B), N], op_dollar(FST(vector_unzip(v)), i) == FST(op_dollar(v, i)) && op_dollar(SND(vector_unzip(v)), i) == SND(op_dollar(v, i))"), t258))
}

///|
/// VECTOR_MAP2_AS_VECTOR_MAP
fn step_66() -> Unit raise {
  let t259 = @simp.rewrite_tac(@list.List([@cart.thm("CART_EQ"), thm_store.get("VECTOR_MAP2_COMPONENT"), thm_store.get("VECTOR_MAP_COMPONENT"), thm_store.get("VECTOR_ZIP_COMPONENT"), @pair.thm("UNCURRY_DEF")]))
  thm_store.set("VECTOR_MAP2_AS_VECTOR_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> C, ∀ v1 : Cart[A, N], ∀ v2 : Cart[B, N], vector_map2(f, v1, v2) == vector_map(UNCURRY(f), vector_zip(v1, v2))"), t259))
}

///|
/// Multivariate/cvectors.ml:480
fn step_67() -> Unit raise {
  @preterm.make_overloadable("%", @term_syntax.parse_type("(A, B) -> B"))
}

///|
/// `prioritize_cvector`
pub fn prioritize_cvector(x260 : Unit) -> Unit raise {
  let _ = x260
  @preterm.overload_interface("--", @term_syntax.parse_term("(cvector_neg : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])"))
  @preterm.overload_interface("+", @term_syntax.parse_term("(cvector_add : (Cart[Cart[Real, 2], N], Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])"))
  @preterm.overload_interface("-", @term_syntax.parse_term("(cvector_sub : (Cart[Cart[Real, 2], N], Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])"))
  @preterm.overload_interface("%", @term_syntax.parse_term("(cvector_mul : (Cart[Real, 2], Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])"))
}

///|
/// cvector_zero
fn step_68() -> Unit raise {
  thm_store.set("cvector_zero", @pair.new_definition(@term_syntax.parse_term("(cvector_zero : Cart[Cart[Real, 2], N]) == vector_const(Cx(real_of_num(0)))")))
}

///|
/// cvector_neg
fn step_69() -> Unit raise {
  thm_store.set("cvector_neg", @pair.new_definition(@term_syntax.parse_term("(cvector_neg : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N]) == vector_map(op_minus_minus)")))
}

///|
/// cvector_add
fn step_70() -> Unit raise {
  thm_store.set("cvector_add", @pair.new_definition(@term_syntax.parse_term("(cvector_add : (Cart[Cart[Real, 2], N], Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N]) == vector_map2(op_plus)")))
}

///|
/// cvector_sub
fn step_71() -> Unit raise {
  thm_store.set("cvector_sub", @pair.new_definition(@term_syntax.parse_term("(cvector_sub : (Cart[Cart[Real, 2], N], Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N]) == vector_map2(op_minus)")))
}

///|
/// cvector_mul
fn step_72() -> Unit raise {
  thm_store.set("cvector_mul", @pair.new_definition(@term_syntax.parse_term("(cvector_mul : (Cart[Real, 2], Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])((a : Cart[Real, 2])) == vector_map(op_star(a))")))
}

///|
/// Multivariate/cvectors.ml:503
fn step_73() -> Unit raise {
  @preterm.overload_interface("%", @term_syntax.parse_term("(op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])"))
}

///|
/// Multivariate/cvectors.ml:504
fn step_74() -> Unit raise {
  prioritize_cvector(())
}

///|
/// CVECTOR_ZERO_COMPONENT
fn step_75() -> Unit raise {
  let t261 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_zero"), thm_store.get("VECTOR_CONST_COMPONENT")]))
  thm_store.set("CVECTOR_ZERO_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ i : Num, (op_dollar : (Cart[Cart[Real, 2], N], Num) -> Cart[Real, 2])((cvector_zero : Cart[Cart[Real, 2], N]), i) == Cx(real_of_num(0))"), t261))
}

///|
/// CVECTOR_NON_ZERO
fn step_76() -> Unit raise {
  let t270 = @meson.meson_tac(@list.List([]))
  let t269 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  let t271 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x268 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x262 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s263 = @equal.rator_conv(x262)
      fn(x264 : @kernel.Term) -> @kernel.Thm raise {
        s263(x264)
      }
    })((fn(x265 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s266 = @equal.once_depth_conv(x265)
      fn(x267 : @kernel.Term) -> @kernel.Thm raise {
        s266(x267)
      }
    })(x268))
  }, @list.List([@cart.thm("CART_EQ")]))), t269), t270)
  thm_store.set("CVECTOR_NON_ZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], !(x == (cvector_zero : Cart[Cart[Real, 2], N])) == (∃ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !((op_dollar : (Cart[Cart[Real, 2], N], Num) -> Cart[Real, 2])(x, i) == Cx(real_of_num(0))))"), t271))
}

///|
/// CVECTOR_ADD_COMPONENT
fn step_77() -> Unit raise {
  let t272 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_add"), thm_store.get("VECTOR_MAP2_COMPONENT")]))
  thm_store.set("CVECTOR_ADD_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ X : Cart[Cart[Real, 2], N], ∀ Y : Cart[Cart[Real, 2], N], ∀ i : Num, op_dollar(X + Y, i) == op_dollar(X, i) + op_dollar(Y, i)"), t272))
}

///|
/// CVECTOR_SUB_COMPONENT
fn step_78() -> Unit raise {
  let t273 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_sub"), thm_store.get("VECTOR_MAP2_COMPONENT")]))
  thm_store.set("CVECTOR_SUB_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ X : Cart[Cart[Real, 2], N], ∀ Y : Cart[Cart[Real, 2], N], ∀ i : Num, op_dollar(X - Y, i) == op_dollar(X, i) - op_dollar(Y, i)"), t273))
}

///|
/// CVECTOR_NEG_COMPONENT
fn step_79() -> Unit raise {
  let t274 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_neg"), thm_store.get("VECTOR_MAP_COMPONENT")]))
  thm_store.set("CVECTOR_NEG_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ X : Cart[Cart[Real, 2], N], ∀ i : Num, op_dollar(-X, i) == -op_dollar(X, i)"), t274))
}

///|
/// CVECTOR_MUL_COMPONENT
fn step_80() -> Unit raise {
  let t275 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_mul"), thm_store.get("VECTOR_MAP_COMPONENT")]))
  thm_store.set("CVECTOR_MUL_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ X : Cart[Cart[Real, 2], N], ∀ i : Num, op_dollar(cvector_mul(c, X), i) == c * op_dollar(X, i)"), t275))
}

///|
/// CVECTOR_ARITH_TAC
fn step_81() -> Unit raise {
  let renamed_lambda_beta : (@kernel.Thm) -> @kernel.Thm raise = fn(x276 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x276
    if (@basics.dest_fun_ty(@kernel.type_of(@lib.funpow(3, @kernel.rand, @kernel.concl(th)))).0 == @kernel.aty) {
      @kernel.inst_type(@list.List([(@kernel.aty, @basics.bty), (@basics.bty, @kernel.aty)]), @cart.thm("LAMBDA_BETA"))
    } else {
      @cart.thm("LAMBDA_BETA")
    }
  }
  let t297 = @tactics.disch_then(fn(x295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x295
    @simp.rewrite_tac(@list.List([@drule.match_mp(renamed_lambda_beta(th_1))(th_1)]))
  })
  let t294 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_zero"), thm_store.get("cvector_add"), thm_store.get("cvector_sub"), thm_store.get("cvector_neg"), thm_store.get("cvector_mul"), thm_store.get("vector_map"), thm_store.get("vector_map2"), thm_store.get("vector_const")]))
  let t293 = @tactics.try_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) → (a → b) → a → c"))))
  let t291 = @class.taut(@term_syntax.parse_term("(((a : Bool) → (b : Bool)) || (a → (c : Bool))) == (a → b || c)"))
  let t292 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) → (b : Bool)) && (a → (c : Bool))) == (a → b && c)")), t291]))
  let t290 = @tactics.try_tac(@tactics.match_mp_tac(@theorems.thm("MONO_FORALL")))
  let t289 = @tactics.try_tac(@tactics.eq_tac)
  let t288 = @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")]))
  let t287 = @simp.gen_rewrite_tac(fn(x284 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s285 = @equal.once_depth_conv(x284)
    fn(x286 : @kernel.Term) -> @kernel.Thm raise {
      s285(x286)
    }
  }, @list.List([@cart.thm("CART_EQ")]))
  let t283 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t282 = @tactics.repeat_tac(@tactics.pop_assum(fn(x279 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s280 = @tactics.mp_tac(x279)
    fn(x281 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s280(x281)
    }
  }))
  let t278 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.orelse_tac(@tactics.gen_tac, @tactics.conj_tac), @tactics.disch_tac), @tactics.eq_tac))
  cvector_arith_tac_c.set(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  }), t278), t282), t283), t287), t288), t289), t290), @tactics.gen_tac), t292), t293), t294), t297), @complexes.simple_complex_arith_tac))
}

///|
let cvector_arith_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("CVECTOR_ARITH_TAC")

///|
/// `CVECTOR_ARITH_TAC`
pub fn cvector_arith_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (cvector_arith_tac_c.get())(x)
}

///|
/// `CVECTOR_ARITH`
pub fn cvector_arith(x298 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x298
  @tactics.prove(tm, cvector_arith_tac)
}

///|
/// `CVECTOR_MAP_PROPERTY`
pub fn cvector_map_property_v1(x299 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
  let thm = x299
  (x301 : @kernel.Thm) => vector_map_property(thm, @list.List([thm_store.get("cvector_zero"), thm_store.get("cvector_add"), thm_store.get("cvector_sub"), thm_store.get("cvector_neg"), thm_store.get("cvector_mul")]), x301)
}

///|
/// CVECTOR_ADD_SYM
fn step_82() -> Unit raise {
  thm_store.set("CVECTOR_ADD_SYM", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], x + y == y + x"))(@complexes.thm("COMPLEX_ADD_SYM")))
}

///|
/// CVECTOR_ADD_ASSOC
fn step_83() -> Unit raise {
  thm_store.set("CVECTOR_ADD_ASSOC", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], ∀ z : Cart[Cart[Real, 2], N], x + (y + z) == x + y + z"))(@complexes.thm("COMPLEX_ADD_ASSOC")))
}

///|
/// CVECTOR_ADD_ID
fn step_84() -> Unit raise {
  let t302 = @bool.conj(@complexes.thm("COMPLEX_ADD_RID"), @complexes.thm("COMPLEX_ADD_LID"))
  thm_store.set("CVECTOR_ADD_ID", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], x + cvector_zero == x && cvector_zero + x == x"))(t302))
}

///|
/// CVECTOR_ADD_RID, CVECTOR_ADD_LID
fn step_85() -> Unit raise {
  match gconjuncts(thm_store.get("CVECTOR_ADD_ID")) {
    More(cvector_add_rid, tail=More(cvector_add_lid, tail=Empty)) => {
      thm_store.set("CVECTOR_ADD_RID", cvector_add_rid)
      thm_store.set("CVECTOR_ADD_LID", cvector_add_lid)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:573:4")
  }
}

///|
/// CVECTOR_ADD_INV
fn step_86() -> Unit raise {
  let t303 = @bool.conj(@complexes.thm("COMPLEX_ADD_RINV"), @complexes.thm("COMPLEX_ADD_LINV"))
  thm_store.set("CVECTOR_ADD_INV", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], x + -x == cvector_zero && -x + x == cvector_zero"))(t303))
}

///|
/// CVECTOR_MUL_ASSOC
fn step_87() -> Unit raise {
  thm_store.set("CVECTOR_MUL_ASSOC", cvector_map_property_v1(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], cvector_mul(a, cvector_mul(b, x)) == cvector_mul(a * b, x)"))(@complexes.thm("COMPLEX_MUL_ASSOC")))
}

///|
/// CVECTOR_SUB_LDISTRIB
fn step_88() -> Unit raise {
  thm_store.set("CVECTOR_SUB_LDISTRIB", cvector_map_property_v1(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cvector_mul(c, x - y) == cvector_mul(c, x) - cvector_mul(c, y)"))(@complexes.thm("COMPLEX_SUB_LDISTRIB")))
}

///|
/// CVECTOR_SCALAR_RDIST
fn step_89() -> Unit raise {
  thm_store.set("CVECTOR_SCALAR_RDIST", cvector_map_property_v1(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], cvector_mul(a + b, x) == cvector_mul(a, x) + cvector_mul(b, x)"))(@complexes.thm("COMPLEX_ADD_RDISTRIB")))
}

///|
/// CVECTOR_MUL_ID
fn step_90() -> Unit raise {
  thm_store.set("CVECTOR_MUL_ID", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cvector_mul(Cx(real_of_num(1)), x) == x"))(@complexes.thm("COMPLEX_MUL_LID")))
}

///|
/// CVECTOR_SUB_REFL
fn step_91() -> Unit raise {
  thm_store.set("CVECTOR_SUB_REFL", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], x - x == cvector_zero"))(@complexes.thm("COMPLEX_SUB_REFL")))
}

///|
/// CVECTOR_SUB_RADD
fn step_92() -> Unit raise {
  thm_store.set("CVECTOR_SUB_RADD", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], x - (x + y) == -y"))(@complexes.thm("COMPLEX_ADD_SUB2")))
}

///|
/// CVECTOR_NEG_SUB
fn step_93() -> Unit raise {
  thm_store.set("CVECTOR_NEG_SUB", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], -(x - y) == y - x"))(@complexes.thm("COMPLEX_NEG_SUB")))
}

///|
/// CVECTOR_SUB_EQ
fn step_94() -> Unit raise {
  thm_store.set("CVECTOR_SUB_EQ", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], (x - y == cvector_zero) == (x == y)"))(@complexes.thm("COMPLEX_SUB_0")))
}

///|
/// CVECTOR_MUL_LZERO
fn step_95() -> Unit raise {
  thm_store.set("CVECTOR_MUL_LZERO#v1", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], _], cvector_mul(Cx(real_of_num(0)), x) == cvector_zero"))(@complexes.thm("COMPLEX_MUL_LZERO")))
}

///|
/// CVECTOR_SUB_ADD
fn step_96() -> Unit raise {
  thm_store.set("CVECTOR_SUB_ADD", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], x - y + y == x"))(@complexes.thm("COMPLEX_SUB_ADD")))
}

///|
/// CVECTOR_SUB_ADD2
fn step_97() -> Unit raise {
  thm_store.set("CVECTOR_SUB_ADD2", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], y + (x - y) == x"))(@complexes.thm("COMPLEX_SUB_ADD2")))
}

///|
/// CVECTOR_ADD_LDISTRIB
fn step_98() -> Unit raise {
  thm_store.set("CVECTOR_ADD_LDISTRIB", cvector_map_property_v1(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cvector_mul(c, x + y) == cvector_mul(c, x) + cvector_mul(c, y)"))(@complexes.thm("COMPLEX_ADD_LDISTRIB")))
}

///|
/// CVECTOR_ADD_RDISTRIB
fn step_99() -> Unit raise {
  thm_store.set("CVECTOR_ADD_RDISTRIB", cvector_map_property_v1(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], cvector_mul(a + b, x) == cvector_mul(a, x) + cvector_mul(b, x)"))(@complexes.thm("COMPLEX_ADD_RDISTRIB")))
}

///|
/// CVECTOR_SUB_RDISTRIB
fn step_100() -> Unit raise {
  thm_store.set("CVECTOR_SUB_RDISTRIB", cvector_map_property_v1(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], cvector_mul(a - b, x) == cvector_mul(a, x) - cvector_mul(b, x)"))(@complexes.thm("COMPLEX_SUB_RDISTRIB")))
}

///|
/// CVECTOR_ADD_SUB
fn step_101() -> Unit raise {
  thm_store.set("CVECTOR_ADD_SUB", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], x + y - x == y"))(@complexes.thm("COMPLEX_ADD_SUB")))
}

///|
/// CVECTOR_EQ_ADDR
fn step_102() -> Unit raise {
  thm_store.set("CVECTOR_EQ_ADDR", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], (x + y == x) == (y == cvector_zero)"))(@complexes.thm("COMPLEX_EQ_ADD_LCANCEL_0")))
}

///|
/// CVECTOR_SUB
fn step_103() -> Unit raise {
  thm_store.set("CVECTOR_SUB", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], x - y == x + -y"))(@complexes.thm("complex_sub")))
}

///|
/// CVECTOR_SUB_RZERO
fn step_104() -> Unit raise {
  thm_store.set("CVECTOR_SUB_RZERO", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], x - cvector_zero == x"))(@complexes.thm("COMPLEX_SUB_RZERO")))
}

///|
/// CVECTOR_MUL_RZERO
fn step_105() -> Unit raise {
  thm_store.set("CVECTOR_MUL_RZERO", cvector_map_property_v1(@term_syntax.parse_term("∀ c : Cart[Real, 2], (cvector_mul : (Cart[Real, 2], Cart[Cart[Real, 2], _]) -> Cart[Cart[Real, 2], _])(c, (cvector_zero : Cart[Cart[Real, 2], _])) == (cvector_zero : Cart[Cart[Real, 2], _])"))(@complexes.thm("COMPLEX_MUL_RZERO")))
}

///|
/// CVECTOR_MUL_LZERO
fn step_106() -> Unit raise {
  thm_store.set("CVECTOR_MUL_LZERO", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cvector_mul(Cx(real_of_num(0)), x) == cvector_zero"))(@complexes.thm("COMPLEX_MUL_LZERO")))
}

///|
/// CVECTOR_MUL_EQ_0
fn step_107() -> Unit raise {
  let t323 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CVECTOR_MUL_RZERO"), thm_store.get("CVECTOR_MUL_LZERO")]))
  let t324 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t323)
  let t320 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  let t319 = @simp.gen_rewrite_tac(fn(x318 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x312 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s313 = @equal.rand_conv(x312)
      fn(x314 : @kernel.Term) -> @kernel.Thm raise {
        s313(x314)
      }
    })((fn(x315 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s316 = @equal.depth_conv(x315)
      fn(x317 : @kernel.Term) -> @kernel.Thm raise {
        s316(x317)
      }
    })(x318))
  }, @list.List([@cart.thm("CART_EQ")]))
  let t311 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CVECTOR_MUL_COMPONENT"), thm_store.get("CVECTOR_ZERO_COMPONENT"), @complexes.thm("COMPLEX_ENTIRE")]))
  let t321 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x310 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x304 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s305 = @equal.rator_conv(x304)
      fn(x306 : @kernel.Term) -> @kernel.Thm raise {
        s305(x306)
      }
    })((fn(x307 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s308 = @equal.depth_conv(x307)
      fn(x309 : @kernel.Term) -> @kernel.Thm raise {
        s308(x309)
      }
    })(x310))
  }, @list.List([@cart.thm("CART_EQ")])), t311), t319), t320)
  let t322 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t321])
  let t325 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("(a : Cart[Real, 2]) == Cx(real_of_num(0))")), t322), t324])
  let t326 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t325)
  thm_store.set("CVECTOR_MUL_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], (cvector_mul(a, x) == cvector_zero) == (a == Cx(real_of_num(0)) || x == cvector_zero)"), t326))
}

///|
/// CVECTOR_NEG_MINUS1
fn step_108() -> Unit raise {
  let t327 = @equal.gsym(@complexes.thm("COMPLEX_NEG_MINUS1"))
  thm_store.set("CVECTOR_NEG_MINUS1", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], -x == cvector_mul(-Cx(real_of_num(1)), x)"))(t327))
}

///|
/// CVECTOR_SUB_LZERO
fn step_109() -> Unit raise {
  thm_store.set("CVECTOR_SUB_LZERO", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cvector_zero - x == -x"))(@complexes.thm("COMPLEX_SUB_LZERO")))
}

///|
/// CVECTOR_NEG_NEG
fn step_110() -> Unit raise {
  thm_store.set("CVECTOR_NEG_NEG", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], --x == x"))(@complexes.thm("COMPLEX_NEG_NEG")))
}

///|
/// CVECTOR_MUL_LNEG
fn step_111() -> Unit raise {
  thm_store.set("CVECTOR_MUL_LNEG", cvector_map_property_v1(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], cvector_mul(-c, x) == -cvector_mul(c, x)"))(@complexes.thm("COMPLEX_MUL_LNEG")))
}

///|
/// CVECTOR_MUL_RNEG
fn step_112() -> Unit raise {
  thm_store.set("CVECTOR_MUL_RNEG", cvector_map_property_v1(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], cvector_mul(c, -x) == -cvector_mul(c, x)"))(@complexes.thm("COMPLEX_MUL_RNEG")))
}

///|
/// CVECTOR_NEG_0
fn step_113() -> Unit raise {
  thm_store.set("CVECTOR_NEG_0", cvector_map_property_v1(@term_syntax.parse_term("-(cvector_zero : Cart[Cart[Real, 2], _]) == (cvector_zero : Cart[Cart[Real, 2], _])"))(@complexes.thm("COMPLEX_NEG_0")))
}

///|
/// CVECTOR_NEG_EQ_0
fn step_114() -> Unit raise {
  thm_store.set("CVECTOR_NEG_EQ_0", cvector_map_property_v1(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], (-x == cvector_zero) == (x == cvector_zero)"))(@complexes.thm("COMPLEX_NEG_EQ_0")))
}

///|
/// CVECTOR_ADD_AC
fn step_115() -> Unit raise {
  let t328 = @meson.meson_tac(@list.List([thm_store.get("CVECTOR_ADD_SYM"), thm_store.get("CVECTOR_ADD_ASSOC")]))
  thm_store.set("CVECTOR_ADD_AC", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], ∀ z : Cart[Cart[Real, 2], N], x + y == y + x && x + y + z == x + (y + z) && x + (y + z) == y + (x + z)"), t328))
}

///|
/// CVECTOR_MUL_LCANCEL
fn step_116() -> Unit raise {
  let t329 = @meson.meson_tac(@list.List([thm_store.get("CVECTOR_MUL_EQ_0"), thm_store.get("CVECTOR_SUB_LDISTRIB"), thm_store.get("CVECTOR_SUB_EQ")]))
  thm_store.set("CVECTOR_MUL_LCANCEL", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], (cvector_mul(a, x) == cvector_mul(a, y)) == (a == Cx(real_of_num(0)) || x == y)"), t329))
}

///|
/// CVECTOR_MUL_RCANCEL
fn step_117() -> Unit raise {
  let t330 = @meson.meson_tac(@list.List([thm_store.get("CVECTOR_MUL_EQ_0"), thm_store.get("CVECTOR_SUB_RDISTRIB"), @complexes.thm("COMPLEX_SUB_0"), thm_store.get("CVECTOR_SUB_EQ")]))
  thm_store.set("CVECTOR_MUL_RCANCEL", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], (cvector_mul(a, x) == cvector_mul(b, x)) == (a == b || x == cvector_zero)"), t330))
}

///|
/// clinear
fn step_118() -> Unit raise {
  thm_store.set("clinear", @pair.new_definition(@term_syntax.parse_term("(clinear : ((Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N]) -> Bool)((f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N])) == ((∀ x : Cart[Cart[Real, 2], M], ∀ y : Cart[Cart[Real, 2], M], f(x + y) == f(x) + f(y)) && (∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], M], f(cvector_mul(c, x)) == cvector_mul(c, f(x))))")))
}

///|
/// `COMMON_TAC`
pub fn common_tac(x331 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let additional_thms = x331
  let t335 = @simp.simp_tac((additional_thms.prepend(thm_store.get("CVECTOR_MUL_COMPONENT"))).prepend(thm_store.get("CVECTOR_ADD_COMPONENT")))
  let t334 = @simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")]))
  let t333 = @tactics.repeat_tac(@tactics.strip_tac)
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("clinear")])), t333), t334), t335), @complexes.simple_complex_arith_tac)
}

///|
/// CLINEAR_COMPOSE_CMUL
fn step_119() -> Unit raise {
  let t336 = common_tac(@list.List([]))
  thm_store.set("CLINEAR_COMPOSE_CMUL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ c : Cart[Real, 2], clinear(f) → clinear((x : Cart[Cart[Real, 2], M]) => cvector_mul(c, f(x)))"), t336))
}

///|
/// CLINEAR_COMPOSE_NEG
fn step_120() -> Unit raise {
  let t337 = common_tac(@list.List([thm_store.get("CVECTOR_NEG_COMPONENT")]))
  thm_store.set("CLINEAR_COMPOSE_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], clinear(f) → clinear((x : Cart[Cart[Real, 2], M]) => -f(x))"), t337))
}

///|
/// CLINEAR_COMPOSE_ADD
fn step_121() -> Unit raise {
  let t338 = common_tac(@list.List([]))
  thm_store.set("CLINEAR_COMPOSE_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ g : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], clinear(f) && clinear(g) → clinear((x : Cart[Cart[Real, 2], M]) => f(x) + g(x))"), t338))
}

///|
/// CLINEAR_COMPOSE_SUB
fn step_122() -> Unit raise {
  let t339 = common_tac(@list.List([thm_store.get("CVECTOR_SUB_COMPONENT")]))
  thm_store.set("CLINEAR_COMPOSE_SUB", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ g : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], clinear(f) && clinear(g) → clinear((x : Cart[Cart[Real, 2], M]) => f(x) - g(x))"), t339))
}

///|
/// CLINEAR_COMPOSE
fn step_123() -> Unit raise {
  let t340 = @simp.simp_tac(@list.List([thm_store.get("clinear"), @trivia.thm("o_THM")]))
  thm_store.set("CLINEAR_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ g : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], _], clinear(f) && clinear(g) → clinear(o(g, f))"), t340))
}

///|
/// CLINEAR_ID
fn step_124() -> Unit raise {
  let t341 = @simp.rewrite_tac(@list.List([thm_store.get("clinear")]))
  thm_store.set("CLINEAR_ID", @tactics.prove(@term_syntax.parse_term("clinear((x : Cart[Cart[Real, 2], N]) => x)"), t341))
}

///|
/// CLINEAR_I
fn step_125() -> Unit raise {
  let t342 = @simp.rewrite_tac(@list.List([@trivia.thm("I_DEF"), thm_store.get("CLINEAR_ID")]))
  thm_store.set("CLINEAR_I", @tactics.prove(@term_syntax.parse_term("(clinear : ((Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N]) -> Bool)((I : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N]))"), t342))
}

///|
/// CLINEAR_ZERO
fn step_126() -> Unit raise {
  let t343 = common_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  thm_store.set("CLINEAR_ZERO", @tactics.prove(@term_syntax.parse_term("(clinear : ((Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N]) -> Bool)((x : Cart[Cart[Real, 2], M]) => (cvector_zero : Cart[Cart[Real, 2], N]))"), t343))
}

///|
/// CLINEAR_NEGATION
fn step_127() -> Unit raise {
  let t344 = common_tac(@list.List([thm_store.get("CVECTOR_NEG_COMPONENT")]))
  thm_store.set("CLINEAR_NEGATION", @tactics.prove(@term_syntax.parse_term("(clinear : ((Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N]) -> Bool)((op_minus_minus : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N]))"), t344))
}

///|
/// CLINEAR_VMUL_COMPONENT
fn step_128() -> Unit raise {
  let t345 = common_tac(@list.List([]))
  thm_store.set("CLINEAR_VMUL_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ v : Cart[Cart[Real, 2], P], ∀ k : Num, (clinear : ((Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N]) -> Bool)(f) && 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (clinear : ((Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], P]) -> Bool)((x : Cart[Cart[Real, 2], M]) => (cvector_mul : (Cart[Real, 2], Cart[Cart[Real, 2], P]) -> Cart[Cart[Real, 2], P])((op_dollar : (Cart[Cart[Real, 2], N], Num) -> Cart[Real, 2])(f(x), k), v))"), t345))
}

///|
/// CLINEAR_0
fn step_129() -> Unit raise {
  let t346 = @meson.meson_tac(@list.List([thm_store.get("CVECTOR_MUL_LZERO"), thm_store.get("clinear")]))
  thm_store.set("CLINEAR_0", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], clinear(f) → f(cvector_zero) == cvector_zero"), t346))
}

///|
/// CLINEAR_CMUL
fn step_130() -> Unit raise {
  let t347 = @simp.simp_tac(@list.List([thm_store.get("clinear")]))
  thm_store.set("CLINEAR_CMUL", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], M], clinear(f) → f(cvector_mul(c, x)) == cvector_mul(c, f(x))"), t347))
}

///|
/// CLINEAR_NEG
fn step_131() -> Unit raise {
  let t348 = @simp.simp_tac(@list.List([thm_store.get("CLINEAR_CMUL")]))
  let t349 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([thm_store.get("CVECTOR_NEG_MINUS1")])), t348)
  thm_store.set("CLINEAR_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ x : Cart[Cart[Real, 2], M], clinear(f) → f(-x) == -f(x)"), t349))
}

///|
/// CLINEAR_ADD
fn step_132() -> Unit raise {
  let t350 = @simp.simp_tac(@list.List([thm_store.get("clinear")]))
  thm_store.set("CLINEAR_ADD", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ x : Cart[Cart[Real, 2], M], ∀ y : Cart[Cart[Real, 2], M], clinear(f) → f(x + y) == f(x) + f(y)"), t350))
}

///|
/// CLINEAR_SUB
fn step_133() -> Unit raise {
  let t351 = @simp.simp_tac(@list.List([thm_store.get("CVECTOR_SUB"), thm_store.get("CLINEAR_ADD"), thm_store.get("CLINEAR_NEG")]))
  thm_store.set("CLINEAR_SUB", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ x : Cart[Cart[Real, 2], M], ∀ y : Cart[Cart[Real, 2], M], clinear(f) → f(x - y) == f(x) - f(y)"), t351))
}

///|
/// CLINEAR_INJECTIVE_0
fn step_134() -> Unit raise {
  let t353 = @meson.meson_tac(@list.List([thm_store.get("CVECTOR_SUB_RZERO")]))
  let t352 = @simp.simp_tac(@list.List([thm_store.get("CVECTOR_SUB_RZERO"), @equal.gsym(thm_store.get("CLINEAR_SUB"))]))
  let t354 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("CVECTOR_SUB_EQ"))])), t352), t353)
  thm_store.set("CLINEAR_INJECTIVE_0", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], clinear(f) → (∀ x : Cart[Cart[Real, 2], M], ∀ y : Cart[Cart[Real, 2], M], f(x) == f(y) → x == y) == (∀ x : Cart[Cart[Real, 2], M], f(x) == cvector_zero → x == cvector_zero)"), t354))
}

///|
/// CLINEAR_FSTCART_SNDCART
fn step_135() -> Unit raise {
  let t355 = @int.arith_rule(@term_syntax.parse_term("(x : Num) <= (b : Num) → x + (a : Num) <= a + b"))
  let t356 = @simp.simp_tac(@list.List([thm_store.get("clinear"), @cart.thm("fstcart"), @cart.thm("sndcart"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), thm_store.get("CVECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), @cart.thm("DIMINDEX_FINITE_SUM"), @int.arith_rule(@term_syntax.parse_term("(x : Num) <= (a : Num) → x <= a + (b : Num)")), t355]))
  thm_store.set("CLINEAR_FSTCART_SNDCART", @tactics.prove(@term_syntax.parse_term("(clinear : ((Cart[Cart[Real, 2], Finite_sum[_, _]]) -> Cart[Cart[Real, 2], _]) -> Bool)((fstcart : (Cart[Cart[Real, 2], Finite_sum[_, _]]) -> Cart[Cart[Real, 2], _])) && (clinear : ((Cart[Cart[Real, 2], Finite_sum[_, _]]) -> Cart[Cart[Real, 2], _]) -> Bool)((sndcart : (Cart[Cart[Real, 2], Finite_sum[_, _]]) -> Cart[Cart[Real, 2], _]))"), t356))
}

///|
/// FSTCART_CLINEAR
fn step_136() -> Unit raise {
  thm_store.set("FSTCART_CLINEAR", @bool.conjunct1(thm_store.get("CLINEAR_FSTCART_SNDCART")))
}

///|
/// SNDCART_CLINEAR
fn step_137() -> Unit raise {
  thm_store.set("SNDCART_CLINEAR", @bool.conjunct2(thm_store.get("CLINEAR_FSTCART_SNDCART")))
}

///|
/// FSTCART_SNDCART_CVECTOR_ZERO
fn step_138() -> Unit raise {
  let t357 = @int.arith_rule(@term_syntax.parse_term("(x : Num) <= (b : Num) → x + (a : Num) <= a + b"))
  let t358 = @simp.simp_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT"), @cart.thm("fstcart"), @cart.thm("sndcart"), @cart.thm("LAMBDA_BETA"), @cart.thm("CART_EQ"), @cart.thm("DIMINDEX_FINITE_SUM"), @int.arith_rule(@term_syntax.parse_term("(x : Num) <= (a : Num) → x <= a + (b : Num)")), t357]))
  thm_store.set("FSTCART_SNDCART_CVECTOR_ZERO", @tactics.prove(@term_syntax.parse_term("(fstcart : (Cart[Cart[Real, 2], Finite_sum[_, _]]) -> Cart[Cart[Real, 2], _])((cvector_zero : Cart[Cart[Real, 2], Finite_sum[_, _]])) == (cvector_zero : Cart[Cart[Real, 2], _]) && (sndcart : (Cart[Cart[Real, 2], Finite_sum[_, _]]) -> Cart[Cart[Real, 2], _])((cvector_zero : Cart[Cart[Real, 2], Finite_sum[_, _]])) == (cvector_zero : Cart[Cart[Real, 2], _])"), t358))
}

///|
/// FSTCART_CVECTOR_ZERO
fn step_139() -> Unit raise {
  thm_store.set("FSTCART_CVECTOR_ZERO", @bool.conjunct1(thm_store.get("FSTCART_SNDCART_CVECTOR_ZERO")))
}

///|
/// SNDCART_CVECTOR_ZERO
fn step_140() -> Unit raise {
  thm_store.set("SNDCART_CVECTOR_ZERO", @bool.conjunct2(thm_store.get("FSTCART_SNDCART_CVECTOR_ZERO")))
}

///|
/// FSTCART_SNDCART_CVECTOR_ADD
fn step_141() -> Unit raise {
  let t359 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([thm_store.get("clinear")]))(thm_store.get("CLINEAR_FSTCART_SNDCART"))]))
  thm_store.set("FSTCART_SNDCART_CVECTOR_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], Finite_sum[M, N]], ∀ y : Cart[Cart[Real, 2], Finite_sum[M, N]], fstcart(x + y) == fstcart(x) + fstcart(y) && sndcart(x + y) == sndcart(x) + sndcart(y)"), t359))
}

///|
/// FSTCART_SNDCART_CVECTOR_MUL
fn step_142() -> Unit raise {
  let t360 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([thm_store.get("clinear")]))(thm_store.get("CLINEAR_FSTCART_SNDCART"))]))
  thm_store.set("FSTCART_SNDCART_CVECTOR_MUL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], Finite_sum[M, N]], ∀ c : Cart[Real, 2], fstcart(cvector_mul(c, x)) == cvector_mul(c, fstcart(x)) && sndcart(cvector_mul(c, x)) == cvector_mul(c, sndcart(x))"), t360))
}

///|
/// `PASTECART_TAC`
pub fn pastecart_tac(x361 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let xs = x361
  @simp.rewrite_tac(((xs.prepend(@cart.thm("SNDCART_PASTECART"))).prepend(@cart.thm("FSTCART_PASTECART"))).prepend(@cart.thm("PASTECART_EQ")))
}

///|
/// PASTECART_CVECTOR_ZERO
fn step_143() -> Unit raise {
  let t363 = pastecart_tac(@list.List([thm_store.get("FSTCART_SNDCART_CVECTOR_ZERO")]))
  thm_store.set("PASTECART_CVECTOR_ZERO", @tactics.prove(@term_syntax.parse_term("(pastecart : (Cart[Cart[Real, 2], N], Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], Finite_sum[N, M]])((cvector_zero : Cart[Cart[Real, 2], N]), (cvector_zero : Cart[Cart[Real, 2], M])) == (cvector_zero : Cart[Cart[Real, 2], Finite_sum[N, M]])"), t363))
}

///|
/// PASTECART_EQ_CVECTOR_ZERO
fn step_144() -> Unit raise {
  let t364 = pastecart_tac(@list.List([thm_store.get("FSTCART_SNDCART_CVECTOR_ZERO")]))
  thm_store.set("PASTECART_EQ_CVECTOR_ZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], M], (pastecart(x, y) == cvector_zero) == (x == cvector_zero && y == cvector_zero)"), t364))
}

///|
/// PASTECART_CVECTOR_ADD
fn step_145() -> Unit raise {
  let t365 = pastecart_tac(@list.List([thm_store.get("FSTCART_SNDCART_CVECTOR_ADD")]))
  thm_store.set("PASTECART_CVECTOR_ADD", @tactics.prove(@term_syntax.parse_term("∀ x1 : Cart[Cart[Real, 2], N], ∀ y2 : _, ∀ x2 : Cart[Cart[Real, 2], N], ∀ y2 : Cart[Cart[Real, 2], M], pastecart(x1, (y1 : Cart[Cart[Real, 2], M])) + pastecart(x2, y2) == pastecart(x1 + x2, y1 + y2)"), t365))
}

///|
/// PASTECART_CVECTOR_MUL
fn step_146() -> Unit raise {
  let t366 = pastecart_tac(@list.List([thm_store.get("FSTCART_SNDCART_CVECTOR_MUL")]))
  thm_store.set("PASTECART_CVECTOR_MUL", @tactics.prove(@term_syntax.parse_term("∀ x1 : Cart[Cart[Real, 2], _], ∀ x2 : _, ∀ c : Cart[Real, 2], pastecart(cvector_mul(c, x1), cvector_mul(c, (y1 : Cart[Cart[Real, 2], _]))) == cvector_mul(c, pastecart(x1, y1))"), t366))
}

///|
/// cvector_re
fn step_147() -> Unit raise {
  thm_store.set("cvector_re", @pair.new_definition(@term_syntax.parse_term("(cvector_re : (Cart[Cart[Real, 2], N]) -> Cart[Real, N]) == vector_map(Re)")))
}

///|
/// cvector_im
fn step_148() -> Unit raise {
  thm_store.set("cvector_im", @pair.new_definition(@term_syntax.parse_term("(cvector_im : (Cart[Cart[Real, 2], N]) -> Cart[Real, N]) == vector_map(Im)")))
}

///|
/// vector_to_cvector
fn step_149() -> Unit raise {
  thm_store.set("vector_to_cvector", @pair.new_definition(@term_syntax.parse_term("(vector_to_cvector : (Cart[Real, N]) -> Cart[Cart[Real, 2], N]) == vector_map(Cx)")))
}

///|
/// CVECTOR_RE_COMPONENT
fn step_150() -> Unit raise {
  let t367 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_re"), thm_store.get("VECTOR_MAP_COMPONENT")]))
  thm_store.set("CVECTOR_RE_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ i : Num, op_dollar(cvector_re(x), i) == Re(op_dollar(x, i))"), t367))
}

///|
/// CVECTOR_IM_COMPONENT
fn step_151() -> Unit raise {
  let t368 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_im"), thm_store.get("VECTOR_MAP_COMPONENT")]))
  thm_store.set("CVECTOR_IM_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ i : Num, op_dollar(cvector_im(x), i) == Im(op_dollar(x, i))"), t368))
}

///|
/// VECTOR_TO_CVECTOR_COMPONENT
fn step_152() -> Unit raise {
  let t369 = @simp.rewrite_tac(@list.List([thm_store.get("vector_to_cvector"), thm_store.get("VECTOR_MAP_COMPONENT")]))
  thm_store.set("VECTOR_TO_CVECTOR_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ i : Num, op_dollar(vector_to_cvector(x), i) == Cx(op_dollar(x, i))"), t369))
}

///|
/// VECTOR_TO_CVECTOR_ZERO
fn step_153() -> Unit raise {
  let t370 = @simp.rewrite_tac(@list.List([thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), thm_store.get("CVECTOR_ZERO_COMPONENT"), @vectors.thm("VEC_COMPONENT")]))
  let t371 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t370)
  thm_store.set("VECTOR_TO_CVECTOR_ZERO", @tactics.prove(@term_syntax.parse_term("(vector_to_cvector : (Cart[Real, N]) -> Cart[Cart[Real, 2], N])((vec : (Num) -> Cart[Real, N])(0)) == (cvector_zero : Cart[Cart[Real, 2], N])"), t371))
}

///|
/// VECTOR_TO_CVECTOR_ZERO_EQ
fn step_154() -> Unit raise {
  let t374 = @simp.simp_tac(@list.List([thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), thm_store.get("CVECTOR_ZERO_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @complexes.thm("CX_INJ")]))
  let t373 = @simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")]))
  let t372 = @simp.simp_tac(@list.List([thm_store.get("VECTOR_TO_CVECTOR_ZERO")]))
  let t375 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t372), t373), t374)
  thm_store.set("VECTOR_TO_CVECTOR_ZERO_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], (vector_to_cvector(x) == cvector_zero) == (x == vec(0))"), t375))
}

///|
/// CVECTOR_ZERO_VEC0
fn step_155() -> Unit raise {
  let t377 = @meson.meson_tac(@list.List([]))
  let t376 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT"), thm_store.get("CVECTOR_RE_COMPONENT"), thm_store.get("CVECTOR_IM_COMPONENT"), @vectors.thm("VEC_COMPONENT"), @complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX")]))
  let t378 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t376), t377)
  thm_store.set("CVECTOR_ZERO_VEC0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], (x == cvector_zero) == (cvector_re(x) == vec(0) && cvector_im(x) == vec(0))"), t378))
}

///|
/// VECTOR_TO_CVECTOR_MUL
fn step_156() -> Unit raise {
  let t379 = @simp.rewrite_tac(@list.List([thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @complexes.thm("CX_MUL")]))
  let t380 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t379)
  thm_store.set("VECTOR_TO_CVECTOR_MUL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Cart[Real, N], vector_to_cvector(op_pct(a, x)) == cvector_mul(Cx(a), vector_to_cvector(x))"), t380))
}

///|
/// CVECTOR_EQ
fn step_157() -> Unit raise {
  let t383 = @meson.meson_tac(@list.List([]))
  let t382 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD"), @complexes.thm("RE_MUL_II"), @calc_int.thm("REAL_NEG_0"), @calc_int.thm("REAL_ADD_RID"), @realax.thm("REAL_ADD_LID"), @complexes.thm("IM_MUL_II")]))
  let t381 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), thm_store.get("CVECTOR_RE_COMPONENT"), thm_store.get("CVECTOR_IM_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT")]))
  let t384 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t381), t382), t383)
  thm_store.set("CVECTOR_EQ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Real, N], ∀ z : Cart[Real, N], (x == vector_to_cvector(y) + cvector_mul(ii, vector_to_cvector(z))) == (cvector_re(x) == y && cvector_im(x) == z)"), t384))
}

///|
/// CVECTOR_RE_VECTOR_TO_CVECTOR
fn step_158() -> Unit raise {
  let t385 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_RE_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), @complexes.thm("RE_CX")]))
  let t386 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t385)
  thm_store.set("CVECTOR_RE_VECTOR_TO_CVECTOR", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], cvector_re(vector_to_cvector(x)) == x"), t386))
}

///|
/// CVECTOR_IM_VECTOR_TO_CVECTOR
fn step_159() -> Unit raise {
  let t387 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_IM_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), @complexes.thm("IM_CX"), @vectors.thm("VEC_COMPONENT")]))
  let t388 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t387)
  thm_store.set("CVECTOR_IM_VECTOR_TO_CVECTOR", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], cvector_im(vector_to_cvector(x)) == vec(0)"), t388))
}

///|
/// CVECTOR_IM_VECTOR_TO_CVECTOR_IM
fn step_160() -> Unit raise {
  let t389 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_IM_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), @complexes.thm("IM_CX"), @vectors.thm("VEC_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX")]))
  let t390 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t389)
  thm_store.set("CVECTOR_IM_VECTOR_TO_CVECTOR_IM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], cvector_im(cvector_mul(ii, vector_to_cvector(x))) == x"), t390))
}

///|
/// VECTOR_TO_CVECTOR_CVECTOR_RE_IM
fn step_161() -> Unit raise {
  let t391 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_EQ")]))
  let t392 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@theorems.thm("EQ_SYM"))), t391)
  thm_store.set("VECTOR_TO_CVECTOR_CVECTOR_RE_IM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], vector_to_cvector(cvector_re(x)) + cvector_mul(ii, vector_to_cvector(cvector_im(x))) == x"), t392))
}

///|
/// CVECTOR_IM_VECTOR_TO_CVECTOR_RE_IM
fn step_162() -> Unit raise {
  let t393 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_IM_COMPONENT"), thm_store.get("CVECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), @complexes.thm("IM_ADD"), @complexes.thm("IM_CX"), @complexes.thm("IM_MUL_II"), @complexes.thm("RE_CX"), @realax.thm("REAL_ADD_LID")]))
  let t394 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t393)
  thm_store.set("CVECTOR_IM_VECTOR_TO_CVECTOR_RE_IM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], cvector_im(vector_to_cvector(x) + cvector_mul(ii, vector_to_cvector(y))) == y"), t394))
}

///|
/// CVECTOR_RE_VECTOR_TO_CVECTOR_RE_IM
fn step_163() -> Unit raise {
  let t395 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_RE_COMPONENT"), thm_store.get("CVECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), @complexes.thm("RE_ADD"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), @complexes.thm("RE_CX"), @complexes.thm("RE_MUL_CX"), @complexes.thm("RE_II"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID")]))
  let t396 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t395)
  thm_store.set("CVECTOR_RE_VECTOR_TO_CVECTOR_RE_IM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], cvector_re(vector_to_cvector(x) + cvector_mul(ii, vector_to_cvector(y))) == x"), t396))
}

///|
/// CVECTOR_RE_ADD
fn step_164() -> Unit raise {
  let t397 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_RE_COMPONENT"), @vectors.thm("VECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_ADD_COMPONENT"), @complexes.thm("RE_ADD")]))
  let t398 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t397)
  thm_store.set("CVECTOR_RE_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cvector_re(x + y) == cvector_re(x) + cvector_re(y)"), t398))
}

///|
/// CVECTOR_IM_ADD
fn step_165() -> Unit raise {
  let t399 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_IM_COMPONENT"), @vectors.thm("VECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_ADD_COMPONENT"), @complexes.thm("IM_ADD")]))
  let t400 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t399)
  thm_store.set("CVECTOR_IM_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cvector_im(x + y) == cvector_im(x) + cvector_im(y)"), t400))
}

///|
/// CVECTOR_RE_MUL
fn step_166() -> Unit raise {
  let t401 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_RE_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), @complexes.thm("RE_MUL_CX")]))
  let t402 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t401)
  thm_store.set("CVECTOR_RE_MUL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Cart[Cart[Real, 2], N], cvector_re(cvector_mul(Cx(a), x)) == op_pct(a, cvector_re(x))"), t402))
}

///|
/// CVECTOR_IM_MUL
fn step_167() -> Unit raise {
  let t403 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_IM_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), @complexes.thm("IM_MUL_CX")]))
  let t404 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t403)
  thm_store.set("CVECTOR_IM_MUL", @tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ x : Cart[Cart[Real, 2], N], cvector_im(cvector_mul(Cx(a), x)) == op_pct(a, cvector_im(x))"), t404))
}

///|
/// CVECTOR_RE_VECTOR_MAP
fn step_168() -> Unit raise {
  let t405 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_re"), thm_store.get("VECTOR_MAP_VECTOR_MAP")]))
  thm_store.set("CVECTOR_RE_VECTOR_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Cart[Real, 2], ∀ v : Cart[A, N], cvector_re(vector_map(f, v)) == vector_map(o(Re, f), v)"), t405))
}

///|
/// CVECTOR_IM_VECTOR_MAP
fn step_169() -> Unit raise {
  let t406 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_im"), thm_store.get("VECTOR_MAP_VECTOR_MAP")]))
  thm_store.set("CVECTOR_IM_VECTOR_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Cart[Real, 2], ∀ v : Cart[A, N], cvector_im(vector_map(f, v)) == vector_map(o(Im, f), v)"), t406))
}

///|
/// VECTOR_MAP_CVECTOR_RE
fn step_170() -> Unit raise {
  let t407 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_re"), thm_store.get("VECTOR_MAP_VECTOR_MAP")]))
  thm_store.set("VECTOR_MAP_CVECTOR_RE", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> A, ∀ v : Cart[Cart[Real, 2], N], vector_map(f, cvector_re(v)) == vector_map(o(f, Re), v)"), t407))
}

///|
/// VECTOR_MAP_CVECTOR_IM
fn step_171() -> Unit raise {
  let t408 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_im"), thm_store.get("VECTOR_MAP_VECTOR_MAP")]))
  thm_store.set("VECTOR_MAP_CVECTOR_IM", @tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> A, ∀ v : Cart[Cart[Real, 2], N], vector_map(f, cvector_im(v)) == vector_map(o(f, Im), v)"), t408))
}

///|
/// CVECTOR_RE_VECTOR_MAP2
fn step_172() -> Unit raise {
  let t409 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_re"), thm_store.get("VECTOR_MAP_VECTOR_MAP2")]))
  thm_store.set("CVECTOR_RE_VECTOR_MAP2", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> Cart[Real, 2], ∀ v1 : Cart[A, N], ∀ v2 : Cart[B, N], cvector_re(vector_map2(f, v1, v2)) == vector_map2((x : A) => (y : B) => Re(f(x, y)), v1, v2)"), t409))
}

///|
/// CVECTOR_IM_VECTOR_MAP2
fn step_173() -> Unit raise {
  let t410 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_im"), thm_store.get("VECTOR_MAP_VECTOR_MAP2")]))
  thm_store.set("CVECTOR_IM_VECTOR_MAP2", @tactics.prove(@term_syntax.parse_term("∀ f : (A, B) -> Cart[Real, 2], ∀ v1 : Cart[A, N], ∀ v2 : Cart[B, N], cvector_im(vector_map2(f, v1, v2)) == vector_map2((x : A) => (y : B) => Im(f(x, y)), v1, v2)"), t410))
}

///|
/// cvector_flatten
fn step_174() -> Unit raise {
  thm_store.set("cvector_flatten", @pair.new_definition(@term_syntax.parse_term("(cvector_flatten : (Cart[Cart[Real, 2], N]) -> Cart[Real, Finite_sum[N, N]])((v : Cart[Cart[Real, 2], N])) == pastecart(cvector_re(v), cvector_im(v))")))
}

///|
/// FLATTEN_RE_IM_COMPONENT
fn step_175() -> Unit raise {
  let t411 = @simp.simp_tac(@list.List([@arith.thm("MULT_2"), @equal.gsym(@cart.thm("DIMINDEX_FINITE_SUM")), thm_store.get("cvector_flatten"), @cart.thm("pastecart"), @cart.thm("LAMBDA_BETA")]))
  thm_store.set("FLATTEN_RE_IM_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Cart[Real, 2], N], ∀ i : Num, 1 <= i && i <= 2 * (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[Real, Finite_sum[N, N]], Num) -> Real)((cvector_flatten : (Cart[Cart[Real, 2], N]) -> Cart[Real, Finite_sum[N, N]])(v), i) == (if i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) { (op_dollar : (Cart[Real, N], Num) -> Real)((cvector_re : (Cart[Cart[Real, 2], N]) -> Cart[Real, N])(v), i) } else { (op_dollar : (Cart[Real, N], Num) -> Real)((cvector_im : (Cart[Cart[Real, 2], N]) -> Cart[Real, N])(v), i - (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) })"), t411))
}

///|
/// complex_vector
fn step_176() -> Unit raise {
  thm_store.set("complex_vector", @pair.new_definition(@term_syntax.parse_term("(complex_vector : ((Cart[Real, N], Cart[Real, N])) -> Cart[Cart[Real, 2], N])(((v1 : Cart[Real, N]), (v2 : Cart[Real, N]))) == vector_map2((x : Real) => (y : Real) => Cx(x) + ii * Cx(y), v1, v2)")))
}

///|
/// COMPLEX_VECTOR_TRANSPOSE
fn step_177() -> Unit raise {
  let t412 = @simp.simp_tac(@list.List([thm_store.get("complex_vector"), thm_store.get("CVECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), thm_store.get("VECTOR_MAP2_COMPONENT")]))
  let t413 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")])), t412)
  thm_store.set("COMPLEX_VECTOR_TRANSPOSE", @tactics.prove(@term_syntax.parse_term("∀ v1 : Cart[Real, N], ∀ v2 : Cart[Real, N], complex_vector((v1, v2)) == vector_to_cvector(v1) + cvector_mul(ii, vector_to_cvector(v2))"), t413))
}

///|
/// cvector_unflatten
fn step_178() -> Unit raise {
  thm_store.set("cvector_unflatten", @pair.new_definition(@term_syntax.parse_term("(cvector_unflatten : (Cart[Real, Finite_sum[N, N]]) -> Cart[Cart[Real, 2], N])((v : Cart[Real, Finite_sum[N, N]])) == complex_vector((fstcart(v), sndcart(v)))")))
}

///|
/// UNFLATTEN_FLATTEN
fn step_179() -> Unit raise {
  let t414 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_DEF"), @trivia.thm("I_DEF"), thm_store.get("cvector_flatten"), thm_store.get("cvector_unflatten"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART"), thm_store.get("COMPLEX_VECTOR_TRANSPOSE"), thm_store.get("VECTOR_TO_CVECTOR_CVECTOR_RE_IM")]))
  thm_store.set("UNFLATTEN_FLATTEN", @tactics.prove(@term_syntax.parse_term("(o : ((Cart[Real, Finite_sum[N, N]]) -> Cart[Cart[Real, 2], N], (Cart[Cart[Real, 2], N]) -> Cart[Real, Finite_sum[N, N]], Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])((cvector_unflatten : (Cart[Real, Finite_sum[N, N]]) -> Cart[Cart[Real, 2], N]), (cvector_flatten : (Cart[Cart[Real, 2], N]) -> Cart[Real, Finite_sum[N, N]])) == (I : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])"), t414))
}

///|
/// FLATTEN_UNFLATTEN
fn step_180() -> Unit raise {
  let t415 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_DEF"), @trivia.thm("I_DEF"), thm_store.get("cvector_flatten"), thm_store.get("cvector_unflatten"), @cart.thm("PASTECART_FST_SND"), thm_store.get("COMPLEX_VECTOR_TRANSPOSE"), thm_store.get("CVECTOR_RE_VECTOR_TO_CVECTOR_RE_IM"), thm_store.get("CVECTOR_IM_VECTOR_TO_CVECTOR_RE_IM")]))
  thm_store.set("FLATTEN_UNFLATTEN", @tactics.prove(@term_syntax.parse_term("(o : ((Cart[Cart[Real, 2], N]) -> Cart[Real, Finite_sum[N, N]], (Cart[Real, Finite_sum[N, N]]) -> Cart[Cart[Real, 2], N], Cart[Real, Finite_sum[N, N]]) -> Cart[Real, Finite_sum[N, N]])((cvector_flatten : (Cart[Cart[Real, 2], N]) -> Cart[Real, Finite_sum[N, N]]), (cvector_unflatten : (Cart[Real, Finite_sum[N, N]]) -> Cart[Cart[Real, 2], N])) == (I : (Cart[Real, Finite_sum[N, N]]) -> Cart[Real, Finite_sum[N, N]])"), t415))
}

///|
/// FLATTEN_CLINEAR
fn step_181() -> Unit raise {
  let t423 = @simp.simp_tac(@list.List([thm_store.get("VECTOR_MAP2_COMPONENT"), @vectors.thm("VECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_ADD_COMPONENT"), @complexes.thm("CX_ADD"), @vectors.thm("VECTOR_MUL_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), @vectors.thm("FSTCART_CMUL"), @vectors.thm("SNDCART_CMUL"), @complexes.thm("CX_MUL")]))
  let t422 = @simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")]))
  let t421 = @tactics.assum_list(fn(x420 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @simp.rewrite_tac(((x419 : @list.List[@kernel.Thm]) => @lib.map(@equal.gsym, x419))(x420))
  })
  let t418 = @simp.rewrite_tac(@lib.map(@equal.gsym, @list.List([thm_store.get("CVECTOR_RE_ADD"), thm_store.get("CVECTOR_IM_ADD"), thm_store.get("CVECTOR_RE_MUL"), thm_store.get("CVECTOR_IM_MUL")])))
  let t417 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.ap_term_tac, @tactics.mk_comb_tac))
  let t416 = @tactics.repeat_tac(@tactics.strip_tac)
  let t424 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("clinear"), @vectors.thm("linear"), thm_store.get("cvector_flatten"), thm_store.get("cvector_unflatten"), @trivia.thm("o_DEF"), @vectors.thm("FSTCART_ADD"), @vectors.thm("SNDCART_ADD"), @vectors.thm("PASTECART_ADD"), thm_store.get("complex_vector"), @equal.gsym(@vectors.thm("PASTECART_CMUL"))])), t416), t417), t418), @tactics.ap_term_tac), t421), @tactics.ap_term_tac), t422), t423), @complexes.simple_complex_arith_tac)
  thm_store.set("FLATTEN_CLINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], M], clinear(f) → linear(o(cvector_flatten, o(f, cvector_unflatten)))"), t424))
}

///|
/// FLATTEN_MAP
fn step_182() -> Unit raise {
  let t425 = @simp.simp_tac(@list.List([thm_store.get("cvector_flatten"), thm_store.get("CVECTOR_RE_VECTOR_MAP"), thm_store.get("CVECTOR_IM_VECTOR_MAP"), @equal.gsym(thm_store.get("PASTECART_VECTOR_MAP")), thm_store.get("VECTOR_MAP_CVECTOR_RE"), thm_store.get("VECTOR_MAP_CVECTOR_IM"), @trivia.thm("o_DEF"), @complexes.thm("IM_DEF"), @complexes.thm("RE_DEF"), thm_store.get("VECTOR_MAP_COMPONENT")]))
  thm_store.set("FLATTEN_MAP", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2]) -> Cart[Real, 2], ∀ g : (Real) -> Real, f == vector_map(g) → (∀ x : Cart[Cart[Real, 2], N], cvector_flatten(vector_map(f, x)) == vector_map(g, cvector_flatten(x)))"), t425))
}

///|
/// FLATTEN_NEG
fn step_183() -> Unit raise {
  let t426 = @simp.rewrite_tac(@list.List([thm_store.get("VECTOR_NEG_IS_A_MAP")]))
  let t427 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cvector_neg"), @drule.match_mp(thm_store.get("FLATTEN_MAP"))(thm_store.get("COMPLEX_NEG_IS_A_MAP"))])), t426)
  thm_store.set("FLATTEN_NEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cvector_flatten(-x) == -cvector_flatten(x)"), t427))
}

///|
/// CVECTOR_NEG_ALT
fn step_184() -> Unit raise {
  let t428 = @simp.rewrite_rule(@list.List([@trivia.thm("o_DEF"), @class.thm("FUN_EQ_THM"), @trivia.thm("I_DEF")]))(thm_store.get("UNFLATTEN_FLATTEN"))
  let t429 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FLATTEN_NEG")), t428]))
  thm_store.set("CVECTOR_NEG_ALT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], -x == cvector_unflatten(-cvector_flatten(x))"), t429))
}

///|
/// FLATTEN_MAP2
fn step_185() -> Unit raise {
  let t432 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @complexes.thm("IM_DEF"), @complexes.thm("RE_DEF"), thm_store.get("VECTOR_MAP2_COMPONENT"), @trivia.thm("o_DEF")]))
  let t431 = @tactics.repeat_tac(@tactics.mk_comb_tac)
  let t430 = @simp.rewrite_tac(@list.List([thm_store.get("cvector_re"), thm_store.get("cvector_im"), thm_store.get("VECTOR_MAP2_LVECTOR_MAP"), thm_store.get("VECTOR_MAP2_RVECTOR_MAP")]))
  let t433 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("cvector_flatten"), thm_store.get("CVECTOR_RE_VECTOR_MAP2"), thm_store.get("CVECTOR_IM_VECTOR_MAP2"), thm_store.get("CVECTOR_RE_VECTOR_MAP2"), @equal.gsym(thm_store.get("PASTECART_VECTOR_MAP2"))])), t430), t431), t432)
  thm_store.set("FLATTEN_MAP2", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 2], Cart[Real, 2]) -> Cart[Real, 2], ∀ g : (Real, Real) -> Real, f == vector_map2(g) → (∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cvector_flatten(vector_map2(f, x, y)) == vector_map2(g, cvector_flatten(x), cvector_flatten(y)))"), t433))
}

///|
/// FLATTEN_ADD
fn step_186() -> Unit raise {
  let t434 = @simp.rewrite_tac(@list.List([thm_store.get("VECTOR_ADD_IS_A_MAP")]))
  let t435 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cvector_add"), @drule.match_mp(thm_store.get("FLATTEN_MAP2"))(thm_store.get("COMPLEX_ADD_IS_A_MAP"))])), t434)
  thm_store.set("FLATTEN_ADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cvector_flatten(x + y) == cvector_flatten(x) + cvector_flatten(y)"), t435))
}

///|
/// CVECTOR_ADD_ALT
fn step_187() -> Unit raise {
  let t436 = @simp.rewrite_rule(@list.List([@trivia.thm("o_DEF"), @class.thm("FUN_EQ_THM"), @trivia.thm("I_DEF")]))(thm_store.get("UNFLATTEN_FLATTEN"))
  let t437 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FLATTEN_ADD")), t436]))
  thm_store.set("CVECTOR_ADD_ALT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], x + y == cvector_unflatten(cvector_flatten(x) + cvector_flatten(y))"), t437))
}

///|
/// FLATTEN_SUB
fn step_188() -> Unit raise {
  let t438 = @simp.rewrite_tac(@list.List([thm_store.get("VECTOR_SUB_IS_A_MAP")]))
  let t439 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cvector_sub"), @drule.match_mp(thm_store.get("FLATTEN_MAP2"))(thm_store.get("COMPLEX_SUB_IS_A_MAP"))])), t438)
  thm_store.set("FLATTEN_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cvector_flatten(x - y) == cvector_flatten(x) - cvector_flatten(y)"), t439))
}

///|
/// CVECTOR_SUB_ALT
fn step_189() -> Unit raise {
  let t440 = @simp.rewrite_rule(@list.List([@trivia.thm("o_DEF"), @class.thm("FUN_EQ_THM"), @trivia.thm("I_DEF")]))(thm_store.get("UNFLATTEN_FLATTEN"))
  let t441 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FLATTEN_SUB")), t440]))
  thm_store.set("CVECTOR_SUB_ALT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], x - y == cvector_unflatten(cvector_flatten(x) - cvector_flatten(y))"), t441))
}

///|
/// cvector_cnj
fn step_190() -> Unit raise {
  thm_store.set("cvector_cnj", @pair.new_definition(@term_syntax.parse_term("(cvector_cnj : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N]) == vector_map(cnj)")))
}

///|
/// `CVECTOR_MAP_PROPERTY`
pub fn cvector_map_property(x442 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
  let thm = x442
  (x444 : @kernel.Thm) => vector_map_property(thm, @list.List([thm_store.get("cvector_zero"), thm_store.get("cvector_add"), thm_store.get("cvector_sub"), thm_store.get("cvector_neg"), thm_store.get("cvector_mul"), thm_store.get("cvector_cnj"), thm_store.get("cvector_re"), thm_store.get("cvector_im")]), x444)
}

///|
/// CVECTOR_CNJ_ADD
fn step_191() -> Unit raise {
  thm_store.set("CVECTOR_CNJ_ADD", cvector_map_property(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cvector_cnj(x + y) == cvector_cnj(x) + cvector_cnj(y)"))(@complexes.thm("CNJ_ADD")))
}

///|
/// CVECTOR_CNJ_SUB
fn step_192() -> Unit raise {
  thm_store.set("CVECTOR_CNJ_SUB", cvector_map_property(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cvector_cnj(x - y) == cvector_cnj(x) - cvector_cnj(y)"))(@complexes.thm("CNJ_SUB")))
}

///|
/// CVECTOR_CNJ_NEG
fn step_193() -> Unit raise {
  thm_store.set("CVECTOR_CNJ_NEG", cvector_map_property(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cvector_cnj(-x) == -cvector_cnj(x)"))(@complexes.thm("CNJ_NEG")))
}

///|
/// CVECTOR_RE_CNJ
fn step_194() -> Unit raise {
  thm_store.set("CVECTOR_RE_CNJ", cvector_map_property(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cvector_re(cvector_cnj(x)) == cvector_re(x)"))(@complexes.thm("RE_CNJ")))
}

///|
/// CVECTOR_IM_CNJ
fn step_195() -> Unit raise {
  let t445 = vector_map_property_tac(@list.List([thm_store.get("cvector_im"), thm_store.get("cvector_cnj"), thm_store.get("VECTOR_NEG_IS_A_MAP")]), @complexes.thm("IM_CNJ"))
  thm_store.set("CVECTOR_IM_CNJ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cvector_im(cvector_cnj(x)) == -cvector_im(x)"), t445))
}

///|
/// CVECTOR_CNJ_CNJ
fn step_196() -> Unit raise {
  thm_store.set("CVECTOR_CNJ_CNJ", cvector_map_property(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cvector_cnj(cvector_cnj(x)) == x"))(@complexes.thm("CNJ_CNJ")))
}

///|
/// Multivariate/cvectors.ml:1163
fn step_197() -> Unit raise {
  @vectors.prioritize_vector(())
}

///|
/// Multivariate/cvectors.ml:1165
fn step_198() -> Unit {
  @printer.parse_as_infix("ccross", (20L, "right"))
}

///|
/// ccross
fn step_199() -> Unit raise {
  thm_store.set("ccross", @pair.new_definition(@term_syntax.parse_term("(ccross : (Cart[Cart[Real, 2], 3], Cart[Cart[Real, 2], 3]) -> Cart[Cart[Real, 2], 3])((x : Cart[Cart[Real, 2], 3]), (y : Cart[Cart[Real, 2], 3])) == vector([op_dollar(x, 2) * op_dollar(y, 3) - op_dollar(x, 3) * op_dollar(y, 2), op_dollar(x, 3) * op_dollar(y, 1) - op_dollar(x, 1) * op_dollar(y, 3), op_dollar(x, 1) * op_dollar(y, 2) - op_dollar(x, 2) * op_dollar(y, 1)])")))
}

///|
/// CCROSS_COMPONENT
fn step_200() -> Unit raise {
  let t446 = @simp.rewrite_tac(@list.List([thm_store.get("ccross"), @vectors.thm("VECTOR_3")]))
  thm_store.set("CCROSS_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], op_dollar(ccross(x, y), 1) == op_dollar(x, 2) * op_dollar(y, 3) - op_dollar(x, 3) * op_dollar(y, 2) && op_dollar(ccross(x, y), 2) == op_dollar(x, 3) * op_dollar(y, 1) - op_dollar(x, 1) * op_dollar(y, 3) && op_dollar(ccross(x, y), 3) == op_dollar(x, 1) * op_dollar(y, 2) - op_dollar(x, 2) * op_dollar(y, 1)"), t446))
}

///|
/// CART_EQ3
fn step_201() -> Unit raise {
  let t451 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_3"), @vectors.thm("FORALL_3")]))
  let t452 = @tactics.then_tac(@simp.gen_rewrite_tac(fn(x448 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s449 = ((x447 : (@kernel.Term) -> @kernel.Thm raise) => @equal.path_conv("rbrblr", x447))(x448)
    fn(x450 : @kernel.Term) -> @kernel.Thm raise {
      s449(x450)
    }
  }, @list.List([@cart.thm("CART_EQ")])), t451)
  thm_store.set("CART_EQ3", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], (x == y) == (op_dollar(x, 1) == op_dollar(y, 1) && op_dollar(x, 2) == op_dollar(y, 2) && op_dollar(x, 3) == op_dollar(y, 3))"), t452))
}

///|
/// `CCROSS_TAC`
pub fn ccross_tac(x453 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let lemmas = x453
  @tactics.then_tac(@simp.rewrite_tac((lemmas.prepend(thm_store.get("CCROSS_COMPONENT"))).prepend(thm_store.get("CART_EQ3"))), @complexes.simple_complex_arith_tac)
}

///|
/// CCROSS_LZERO
fn step_202() -> Unit raise {
  let t455 = ccross_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  thm_store.set("CCROSS_LZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ccross(cvector_zero, x) == cvector_zero"), t455))
}

///|
/// CCROSS_RZERO
fn step_203() -> Unit raise {
  let t456 = ccross_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  thm_store.set("CCROSS_RZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ccross(x, cvector_zero) == cvector_zero"), t456))
}

///|
/// CCROSS_SKEW
fn step_204() -> Unit raise {
  let t457 = ccross_tac(@list.List([thm_store.get("CVECTOR_NEG_COMPONENT")]))
  thm_store.set("CCROSS_SKEW", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], ccross(x, y) == -ccross(y, x)"), t457))
}

///|
/// CCROSS_REFL
fn step_205() -> Unit raise {
  let t458 = ccross_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  thm_store.set("CCROSS_REFL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ccross(x, x) == cvector_zero"), t458))
}

///|
/// CCROSS_LADD
fn step_206() -> Unit raise {
  let t459 = ccross_tac(@list.List([thm_store.get("CVECTOR_ADD_COMPONENT")]))
  thm_store.set("CCROSS_LADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], ∀ z : Cart[Cart[Real, 2], 3], ccross(x + y, z) == ccross(x, z) + ccross(y, z)"), t459))
}

///|
/// CCROSS_RADD
fn step_207() -> Unit raise {
  let t460 = ccross_tac(@list.List([thm_store.get("CVECTOR_ADD_COMPONENT")]))
  thm_store.set("CCROSS_RADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], ∀ z : Cart[Cart[Real, 2], 3], ccross(x, y + z) == ccross(x, y) + ccross(x, z)"), t460))
}

///|
/// CCROSS_LMUL
fn step_208() -> Unit raise {
  let t461 = ccross_tac(@list.List([thm_store.get("CVECTOR_MUL_COMPONENT")]))
  thm_store.set("CCROSS_LMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], ccross(cvector_mul(c, x), y) == cvector_mul(c, ccross(x, y))"), t461))
}

///|
/// CCROSS_RMUL
fn step_209() -> Unit raise {
  let t462 = ccross_tac(@list.List([thm_store.get("CVECTOR_MUL_COMPONENT")]))
  thm_store.set("CCROSS_RMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], ccross(x, cvector_mul(c, y)) == cvector_mul(c, ccross(x, y))"), t462))
}

///|
/// CCROSS_LNEG
fn step_210() -> Unit raise {
  let t463 = ccross_tac(@list.List([thm_store.get("CVECTOR_NEG_COMPONENT")]))
  thm_store.set("CCROSS_LNEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], ccross(-x, y) == -ccross(x, y)"), t463))
}

///|
/// CCROSS_RNEG
fn step_211() -> Unit raise {
  let t464 = ccross_tac(@list.List([thm_store.get("CVECTOR_NEG_COMPONENT")]))
  thm_store.set("CCROSS_RNEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], ccross(x, -y) == -ccross(x, y)"), t464))
}

///|
/// CCROSS_JACOBI
fn step_212() -> Unit raise {
  let t465 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_ADD_COMPONENT"), thm_store.get("CCROSS_COMPONENT"), thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  let t466 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CART_EQ3")])), t465), @complexes.simple_complex_arith_tac)
  thm_store.set("CCROSS_JACOBI", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], ∀ z : Cart[Cart[Real, 2], 3], ccross(x, ccross(y, z)) + (ccross(y, ccross(z, x)) + ccross(z, ccross(x, y))) == cvector_zero"), t466))
}

///|
/// Multivariate/cvectors.ml:1247
fn step_213() -> Unit raise {
  @complexes.prioritize_complex(())
}

///|
/// Multivariate/cvectors.ml:1249
fn step_214() -> Unit {
  @printer.parse_as_infix("cdot", (20L, "right"))
}

///|
/// cdot
fn step_215() -> Unit raise {
  thm_store.set("cdot", @pair.new_definition(@term_syntax.parse_term("(cdot : (Cart[Cart[Real, 2], N], Cart[Cart[Real, 2], N]) -> Cart[Real, 2])((x : Cart[Cart[Real, 2], N]), (y : Cart[Cart[Real, 2], N])) == (vsum : ((Num) -> Bool, (Num) -> Cart[Real, 2]) -> Cart[Real, 2])(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Cart[Real, 2], N], Num) -> Cart[Real, 2])(x, i) * cnj((op_dollar : (Cart[Cart[Real, 2], N], Num) -> Cart[Real, 2])(y, i)))")))
}

///|
/// CDOT_SYM
fn step_216() -> Unit raise {
  let t470 = @simp.rewrite_tac(@list.List([@complexes.thm("CNJ_MUL"), @complexes.thm("CNJ_CNJ"), @complexes.thm("COMPLEX_MUL_SYM")]))
  let t467 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t468 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t467)
  let t469 = @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.spec_all(@complexes.thm("CNJ_VSUM")))(t468)]))
  let t471 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t469), t470)
  thm_store.set("CDOT_SYM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cdot(x, y) == cnj(cdot(y, x))"), t471))
}

///|
/// REAL_CDOT_SELF
fn step_217() -> Unit raise {
  let t472 = @simp.rewrite_tac(@list.List([@complexes.thm("REAL_CNJ"), @equal.gsym(thm_store.get("CDOT_SYM"))]))
  thm_store.set("REAL_CDOT_SELF", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], real(cdot(x, x))"), t472))
}

///|
/// CDOT_LADD
fn step_218() -> Unit raise {
  let t483 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_ADD_COMPONENT")]))
  let t481 = @equal.gsym(@complexes.thm("COMPLEX_ADD_RDISTRIB"))
  let t479 = @term_syntax.parse_term("cnj(op_dollar((z : Cart[Cart[Real, 2], N]), (x' : Num)))")
  let t480 = @term_syntax.parse_term("op_dollar((y : Cart[Cart[Real, 2], N]), (x' : Num))")
  let t482 = @simp.rewrite_tac(@list.List([@bool.specl(@list.List([@term_syntax.parse_term("op_dollar((x : Cart[Cart[Real, 2], N]), (x' : Num))"), t480, t479]), t481)]))
  let t478 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t477 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t476 = @tactics.repeat_tac(@tactics.gen_tac)
  let t473 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t474 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t473)
  let t475 = @simp.rewrite_tac(@list.List([@drule.match_mp(@equal.gsym(@vectors.thm("VSUM_ADD")))(t474)]))
  let t484 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t475), t476), t477), @tactics.gen_tac), @tactics.disch_tac), t478), t482), t483)
  thm_store.set("CDOT_LADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], ∀ z : Cart[Cart[Real, 2], N], cdot(x + y, z) == cdot(x, z) + cdot(y, z)"), t484))
}

///|
/// CDOT_RADD
fn step_219() -> Unit raise {
  let t495 = @simp.rewrite_tac(@list.List([@complexes.thm("CNJ_ADD"), thm_store.get("CVECTOR_ADD_COMPONENT")]))
  let t493 = @equal.gsym(@complexes.thm("COMPLEX_ADD_LDISTRIB"))
  let t491 = @term_syntax.parse_term("cnj(op_dollar((z : Cart[Cart[Real, 2], N]), (x' : Num)))")
  let t492 = @term_syntax.parse_term("cnj(op_dollar((y : Cart[Cart[Real, 2], N]), (x' : Num)))")
  let t494 = @simp.rewrite_tac(@list.List([@bool.specl(@list.List([@term_syntax.parse_term("op_dollar((x : Cart[Cart[Real, 2], N]), (x' : Num))"), t492, t491]), t493)]))
  let t490 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t489 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t488 = @tactics.repeat_tac(@tactics.gen_tac)
  let t485 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t486 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t485)
  let t487 = @simp.rewrite_tac(@list.List([@drule.match_mp(@equal.gsym(@vectors.thm("VSUM_ADD")))(t486)]))
  let t496 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t487), t488), t489), @tactics.gen_tac), @tactics.disch_tac), t490), t494), t495)
  thm_store.set("CDOT_RADD", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], ∀ z : Cart[Cart[Real, 2], N], cdot(x, y + z) == cdot(x, y) + cdot(x, z)"), t496))
}

///|
/// CDOT_LSUB
fn step_220() -> Unit raise {
  let t507 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_SUB_COMPONENT")]))
  let t505 = @equal.gsym(@complexes.thm("COMPLEX_SUB_RDISTRIB"))
  let t503 = @term_syntax.parse_term("cnj(op_dollar((z : Cart[Cart[Real, 2], N]), (x' : Num)))")
  let t504 = @term_syntax.parse_term("op_dollar((y : Cart[Cart[Real, 2], N]), (x' : Num))")
  let t506 = @simp.rewrite_tac(@list.List([@bool.specl(@list.List([@term_syntax.parse_term("op_dollar((x : Cart[Cart[Real, 2], N]), (x' : Num))"), t504, t503]), t505)]))
  let t502 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t501 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t500 = @tactics.repeat_tac(@tactics.gen_tac)
  let t497 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t498 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t497)
  let t499 = @simp.rewrite_tac(@list.List([@drule.match_mp(@equal.gsym(@vectors.thm("VSUM_SUB")))(t498)]))
  let t508 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t499), t500), t501), @tactics.gen_tac), @tactics.disch_tac), t502), t506), t507)
  thm_store.set("CDOT_LSUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], ∀ z : Cart[Cart[Real, 2], N], cdot(x - y, z) == cdot(x, z) - cdot(y, z)"), t508))
}

///|
/// CDOT_RSUB
fn step_221() -> Unit raise {
  let t519 = @simp.rewrite_tac(@list.List([@complexes.thm("CNJ_SUB"), thm_store.get("CVECTOR_SUB_COMPONENT")]))
  let t517 = @equal.gsym(@complexes.thm("COMPLEX_SUB_LDISTRIB"))
  let t515 = @term_syntax.parse_term("cnj(op_dollar((z : Cart[Cart[Real, 2], N]), (x' : Num)))")
  let t516 = @term_syntax.parse_term("cnj(op_dollar((y : Cart[Cart[Real, 2], N]), (x' : Num)))")
  let t518 = @simp.rewrite_tac(@list.List([@bool.specl(@list.List([@term_syntax.parse_term("op_dollar((x : Cart[Cart[Real, 2], N]), (x' : Num))"), t516, t515]), t517)]))
  let t514 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t513 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t512 = @tactics.repeat_tac(@tactics.gen_tac)
  let t509 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t510 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t509)
  let t511 = @simp.rewrite_tac(@list.List([@drule.match_mp(@equal.gsym(@vectors.thm("VSUM_SUB")))(t510)]))
  let t520 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t511), t512), t513), @tactics.gen_tac), @tactics.disch_tac), t514), t518), t519)
  thm_store.set("CDOT_RSUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], ∀ z : Cart[Cart[Real, 2], N], cdot(x, y - z) == cdot(x, y) - cdot(x, z)"), t520))
}

///|
/// CDOT_LMUL
fn step_222() -> Unit raise {
  let t524 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_MUL_COMPONENT"), @equal.gsym(@complexes.thm("COMPLEX_MUL_ASSOC"))]))
  let t521 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t522 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t521)
  let t523 = @simp.rewrite_tac(@list.List([@drule.match_mp(@equal.gsym(@complexes.thm("VSUM_COMPLEX_LMUL")))(t522)]))
  let t525 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t523), t524)
  thm_store.set("CDOT_LMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cdot(cvector_mul(c, x), y) == c * cdot(x, y)"), t525))
}

///|
/// CDOT_RMUL
fn step_223() -> Unit raise {
  let t529 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_MUL_COMPONENT"), @complexes.thm("CNJ_MUL"), @complexes.thm("COMPLEX_MUL_AC")]))
  let t526 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t527 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t526)
  let t528 = @simp.rewrite_tac(@list.List([@drule.match_mp(@equal.gsym(@complexes.thm("VSUM_COMPLEX_LMUL")))(t527)]))
  let t530 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t528), t529)
  thm_store.set("CDOT_RMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], ∀ x : Cart[Cart[Real, 2], _], ∀ y : Cart[Cart[Real, 2], _], cdot(x, cvector_mul(c, y)) == cnj(c) * cdot(x, y)"), t530))
}

///|
/// CDOT_LNEG
fn step_224() -> Unit raise {
  let t537 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_NEG_LMUL")]))
  let t536 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_NEG_MINUS1"))]))
  let t535 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_NEG_COMPONENT")]))
  let t532 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t533 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t532)
  let t534 = @simp.rewrite_tac(@list.List([@drule.match_mp(@equal.gsym(@complexes.thm("VSUM_COMPLEX_LMUL")))(t533)]))
  let t531 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NEG_MINUS1")]))
  let t538 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t531), t534), t535), t536), t537)
  thm_store.set("CDOT_LNEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cdot(-x, y) == -cdot(x, y)"), t538))
}

///|
/// CDOT_RNEG
fn step_225() -> Unit raise {
  let t544 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_NEG_COMPONENT"), @complexes.thm("CNJ_NEG"), @complexes.thm("COMPLEX_NEG_RMUL")]))
  let t543 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_NEG_MINUS1"))]))
  let t540 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t541 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t540)
  let t542 = @simp.rewrite_tac(@list.List([@drule.match_mp(@equal.gsym(@complexes.thm("VSUM_COMPLEX_LMUL")))(t541)]))
  let t539 = @simp.once_rewrite_tac(@list.List([@complexes.thm("COMPLEX_NEG_MINUS1")]))
  let t545 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t539), t542), t543), t544)
  thm_store.set("CDOT_RNEG", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cdot(x, -y) == -cdot(x, y)"), t545))
}

///|
/// CDOT_LZERO
fn step_226() -> Unit raise {
  let t547 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_LZERO"), @equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @vectors.thm("VSUM_0")]))
  let t546 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  let t548 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t546), t547)
  thm_store.set("CDOT_LZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cdot(cvector_zero, x) == Cx(real_of_num(0))"), t548))
}

///|
/// CNJ_ZERO
fn step_227() -> Unit raise {
  let t549 = @simp.rewrite_tac(@list.List([@complexes.thm("cnj"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("CX_DEF"), @calc_int.thm("REAL_NEG_0")]))
  thm_store.set("CNJ_ZERO", @tactics.prove(@term_syntax.parse_term("cnj(Cx(real_of_num(0))) == Cx(real_of_num(0))"), t549))
}

///|
/// CDOT_RZERO
fn step_228() -> Unit raise {
  let t552 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_RZERO"), @equal.gsym(@complexes.thm("COMPLEX_VEC_0")), @vectors.thm("VSUM_0")]))
  let t551 = @simp.rewrite_tac(@list.List([thm_store.get("CNJ_ZERO")]))
  let t550 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  let t553 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t550), t551), t552)
  thm_store.set("CDOT_RZERO", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cdot(x, cvector_zero) == Cx(real_of_num(0))"), t553))
}

///|
/// CDOT3
fn step_229() -> Unit raise {
  let t555 = @simp.rewrite_tac(@list.List([@vectors.thm("VSUM_3")]))
  let t554 = @simp.simp_tac(@list.List([@cart.thm("DIMINDEX_3")]))
  let t556 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot")])), t554), t555)
  thm_store.set("CDOT3", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], cdot(x, y) == op_dollar(x, 1) * cnj(op_dollar(y, 1)) + (op_dollar(x, 2) * cnj(op_dollar(y, 2)) + op_dollar(x, 3) * cnj(op_dollar(y, 3)))"), t556))
}

///|
/// ADD_CDOT_SYM
fn step_230() -> Unit raise {
  let t557 = @meson.meson_tac(@list.List([thm_store.get("CDOT_SYM"), @complexes.thm("COMPLEX_ADD_CNJ")]))
  thm_store.set("ADD_CDOT_SYM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cdot(x, y) + cdot(y, x) == Cx(real_of_num(2) * Re(cdot(x, y)))"), t557))
}

///|
/// CCROSS_LREAL
fn step_231() -> Unit raise {
  let t559 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t558 = @tactics.repeat_tac(@tactics.strip_tac)
  let t560 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CART_EQ3"), thm_store.get("CVECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), thm_store.get("CCROSS_COMPONENT"), @cross.thm("CROSS_COMPONENTS"), thm_store.get("CVECTOR_RE_COMPONENT"), thm_store.get("CVECTOR_IM_COMPONENT"), @complexes.thm("complex_mul"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("CX_DEF"), @complexes.thm("complex_sub"), @complexes.thm("complex_neg"), @complexes.thm("complex_add"), @complexes.thm("RE"), @complexes.thm("IM"), @complexes.thm("RE_II"), @complexes.thm("IM_II")])), t558), @tactics.ap_term_tac), t559), @int.arith_tac)
  thm_store.set("CCROSS_LREAL", @tactics.prove(@term_syntax.parse_term("∀ r : Cart[Real, 3], ∀ c : Cart[Cart[Real, 2], 3], ccross(vector_to_cvector(r), c) == vector_to_cvector(cross(r, cvector_re(c))) + cvector_mul(ii, vector_to_cvector(cross(r, cvector_im(c))))"), t560))
}

///|
/// CCROSS_RREAL
fn step_232() -> Unit raise {
  let t562 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t561 = @tactics.repeat_tac(@tactics.strip_tac)
  let t563 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CART_EQ3"), thm_store.get("CVECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), thm_store.get("CCROSS_COMPONENT"), @cross.thm("CROSS_COMPONENTS"), thm_store.get("CVECTOR_RE_COMPONENT"), thm_store.get("CVECTOR_IM_COMPONENT"), @complexes.thm("complex_mul"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("CX_DEF"), @complexes.thm("complex_sub"), @complexes.thm("complex_neg"), @complexes.thm("complex_add"), @complexes.thm("RE"), @complexes.thm("IM"), @complexes.thm("RE_II"), @complexes.thm("IM_II")])), t561), @tactics.ap_term_tac), t562), @int.arith_tac)
  thm_store.set("CCROSS_RREAL", @tactics.prove(@term_syntax.parse_term("∀ r : Cart[Real, 3], ∀ c : Cart[Cart[Real, 2], 3], ccross(c, vector_to_cvector(r)) == vector_to_cvector(cross(cvector_re(c), r)) + cvector_mul(ii, vector_to_cvector(cross(cvector_im(c), r)))"), t563))
}

///|
/// CDOT_LREAL
fn step_233() -> Unit raise {
  let t585 = @equal.gsym(@calc_int.thm("REAL_MUL_RNEG"))
  let t586 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_NEG_MINUS1")), t585]))
  let t584 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("SUM_LMUL"))]))
  let t583 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("CX_MUL"))]))
  let t582 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t581 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t580 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_POLY_NEG_CLAUSES")]))
  let t579 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_CX"), @complexes.thm("RE_CNJ"), @complexes.thm("IM_MUL_CX"), @complexes.thm("IM_CNJ")]))
  let t576 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t577 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t576)
  let t578 = @simp.rewrite_tac(@list.List([@drule.match_mp(@complexes.thm("IM_VSUM"))(t577)]))
  let t573 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t574 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t573)
  let t575 = @simp.rewrite_tac(@list.List([@drule.match_mp(@complexes.thm("RE_VSUM"))(t574)]))
  let t572 = @simp.gen_rewrite_tac(fn(x571 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x565 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s566 = @equal.rator_conv(x565)
      fn(x567 : @kernel.Term) -> @kernel.Thm raise {
        s566(x567)
      }
    })((fn(x568 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s569 = @equal.once_depth_conv(x568)
      fn(x570 : @kernel.Term) -> @kernel.Thm raise {
        s569(x570)
      }
    })(x571))
  }, @list.List([@complexes.thm("COMPLEX_EXPAND")]))
  let t564 = @tactics.repeat_tac(@tactics.gen_tac)
  let t587 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot"), @vectors.thm("dot"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), thm_store.get("CVECTOR_RE_COMPONENT"), thm_store.get("CVECTOR_IM_COMPONENT")])), t564), t572), t575), t578), t579), t580), t581), t582), t583), t584), t586)
  thm_store.set("CDOT_LREAL", @tactics.prove(@term_syntax.parse_term("∀ r : Cart[Real, _], ∀ c : Cart[Cart[Real, 2], _], cdot(vector_to_cvector(r), c) == Cx(dot(r, cvector_re(c))) - ii * Cx(dot(r, cvector_im(c)))"), t587))
}

///|
/// CDOT_RREAL
fn step_234() -> Unit raise {
  let t604 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_MUL_CX"), @complexes.thm("RE_CNJ"), @complexes.thm("IM_MUL_CX"), @complexes.thm("IM_CNJ")]))
  let t603 = @simp.rewrite_tac(@list.List([@complexes.thm("CNJ_CX")]))
  let t600 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t601 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t600)
  let t602 = @simp.rewrite_tac(@list.List([@drule.match_mp(@complexes.thm("IM_VSUM"))(t601)]))
  let t597 = @bool.gen_all(@bool.conjunct1(@bool.spec_all(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")]))(@iterate.thm("HAS_SIZE_NUMSEG_1")))))
  let t598 = @bool.spec(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t597)
  let t599 = @simp.rewrite_tac(@list.List([@drule.match_mp(@complexes.thm("RE_VSUM"))(t598)]))
  let t596 = @simp.gen_rewrite_tac(fn(x595 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x589 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s590 = @equal.rator_conv(x589)
      fn(x591 : @kernel.Term) -> @kernel.Thm raise {
        s590(x591)
      }
    })((fn(x592 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s593 = @equal.once_depth_conv(x592)
      fn(x594 : @kernel.Term) -> @kernel.Thm raise {
        s593(x594)
      }
    })(x595))
  }, @list.List([@complexes.thm("COMPLEX_EXPAND")]))
  let t588 = @tactics.repeat_tac(@tactics.gen_tac)
  let t605 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cdot"), @vectors.thm("dot"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), thm_store.get("CVECTOR_RE_COMPONENT"), thm_store.get("CVECTOR_IM_COMPONENT")])), t588), t596), t599), t602), t603), t604)
  thm_store.set("CDOT_RREAL", @tactics.prove(@term_syntax.parse_term("∀ r : Cart[Real, _], ∀ c : Cart[Cart[Real, 2], _], cdot(c, vector_to_cvector(r)) == Cx(dot(cvector_re(c), r)) + ii * Cx(dot(cvector_im(c), r))"), t605))
}

///|
/// cnorm2
fn step_235() -> Unit raise {
  thm_store.set("cnorm2", @pair.new_definition(@term_syntax.parse_term("(cnorm2 : (Cart[Cart[Real, 2], N]) -> Real)((v : Cart[Cart[Real, 2], N])) == real_of_complex(cdot(v, v))")))
}

///|
/// CX_CNORM2
fn step_236() -> Unit raise {
  let t606 = @simp.simp_tac(@list.List([thm_store.get("cnorm2"), thm_store.get("REAL_CDOT_SELF"), thm_store.get("REAL_OF_COMPLEX")]))
  thm_store.set("CX_CNORM2", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Cart[Real, 2], N], Cx(cnorm2(v)) == cdot(v, v)"), t606))
}

///|
/// CNORM2_CVECTOR_ZERO
fn step_237() -> Unit raise {
  let t607 = @simp.rewrite_tac(@list.List([thm_store.get("cnorm2"), thm_store.get("CDOT_RZERO"), thm_store.get("REAL_OF_COMPLEX_CX")]))
  thm_store.set("CNORM2_CVECTOR_ZERO", @tactics.prove(@term_syntax.parse_term("(cnorm2 : (Cart[Cart[Real, 2], N]) -> Real)((cvector_zero : Cart[Cart[Real, 2], N])) == real_of_num(0)"), t607))
}

///|
/// CNORM2_MODULUS
fn step_238() -> Unit raise {
  let t608 = @simp.rewrite_tac(@list.List([thm_store.get("cnorm2"), thm_store.get("cdot"), @complexes.thm("COMPLEX_MUL_CNJ"), @complexes.thm("COMPLEX_POW_2"), @equal.gsym(@complexes.thm("CX_MUL")), @complexes.thm("VSUM_CX_NUMSEG"), @vectors.thm("dot"), thm_store.get("VECTOR_MAP_COMPONENT"), thm_store.get("REAL_OF_COMPLEX_CX")]))
  thm_store.set("CNORM2_MODULUS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cnorm2(x) == dot(vector_map(norm, x), vector_map(norm, x))"), t608))
}

///|
/// CNORM2_EQ_0
fn step_239() -> Unit raise {
  let t626 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_ZERO_COMPONENT")]))
  let t625 = @simp.gen_rewrite_tac(fn(x624 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x618 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s619 = @equal.rand_conv(x618)
      fn(x620 : @kernel.Term) -> @kernel.Thm raise {
        s619(x620)
      }
    })((fn(x621 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s622 = @equal.depth_conv(x621)
      fn(x623 : @kernel.Term) -> @kernel.Thm raise {
        s622(x623)
      }
    })(x624))
  }, @list.List([@cart.thm("CART_EQ")]))
  let t617 = @simp.rewrite_tac(@list.List([@vectors.thm("VEC_COMPONENT"), thm_store.get("VECTOR_MAP_COMPONENT"), @complexes.thm("COMPLEX_NORM_ZERO")]))
  let t616 = @simp.gen_rewrite_tac(fn(x615 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x609 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s610 = @equal.rator_conv(x609)
      fn(x611 : @kernel.Term) -> @kernel.Thm raise {
        s610(x611)
      }
    })((fn(x612 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s613 = @equal.depth_conv(x612)
      fn(x614 : @kernel.Term) -> @kernel.Thm raise {
        s613(x614)
      }
    })(x615))
  }, @list.List([@cart.thm("CART_EQ")]))
  let t627 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CNORM2_MODULUS"), @complexes.thm("CX_INJ"), @vectors.thm("DOT_EQ_0")])), @tactics.gen_tac), t616), t617), t625), t626)
  thm_store.set("CNORM2_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], (cnorm2(x) == real_of_num(0)) == (x == cvector_zero)"), t627))
}

///|
/// CDOT_EQ_0
fn step_240() -> Unit raise {
  let t634 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("cnorm2")), thm_store.get("CNORM2_EQ_0")]))
  let t631 = @drule.match_mp(@meson.meson(@list.List([thm_store.get("REAL_OF_COMPLEX_CX")]), @term_syntax.parse_term("(x : Cart[Real, 2]) == Cx((y : Real)) → real_of_complex(x) == y")))
  let t633 = @tactics.disch_then(fn(x632 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x628 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s629 = @tactics.mp_tac(x628)
      fn(x630 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s629(x630)
      }
    })(t631(x632))
  })
  let t635 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) == (q : Bool)) == ((p → q) && (q → p))")), thm_store.get("CDOT_LZERO")])), @tactics.gen_tac), t633), t634)
  thm_store.set("CDOT_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], (cdot(x, x) == Cx(real_of_num(0))) == (x == cvector_zero)"), t635))
}

///|
/// CNORM2_POS
fn step_241() -> Unit raise {
  let t636 = @simp.rewrite_tac(@list.List([thm_store.get("CNORM2_MODULUS"), @vectors.thm("DOT_POS_LE")]))
  thm_store.set("CNORM2_POS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], real_of_num(0) <= cnorm2(x)"), t636))
}

///|
/// CDOT_SELF_POS
fn step_242() -> Unit raise {
  let t637 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("cnorm2")), thm_store.get("CNORM2_POS")]))
  thm_store.set("CDOT_SELF_POS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], real_of_num(0) <= real_of_complex(cdot(x, x))"), t637))
}

///|
/// CNORM2_MUL
fn step_243() -> Unit raise {
  let t638 = @equal.gsym(@complexes.thm("CX_POW"))
  let t639 = @simp.simp_tac(@list.List([thm_store.get("cnorm2"), thm_store.get("CDOT_LMUL"), thm_store.get("CDOT_RMUL"), @complexes.simple_complex_arith(@term_syntax.parse_term("(x : Cart[Real, 2]) * (cnj(x) * (y : Cart[Real, 2])) == x * cnj(x) * y")), @complexes.thm("COMPLEX_MUL_CNJ"), thm_store.get("REAL_OF_COMPLEX_CX"), thm_store.get("REAL_OF_COMPLEX_MUL"), @complexes.thm("REAL_CX"), thm_store.get("REAL_CDOT_SELF"), t638]))
  thm_store.set("CNORM2_MUL", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], cnorm2(cvector_mul(a, x)) == pow(norm(a), 2) * cnorm2(x)"), t639))
}

///|
/// CNORM2_NORM2_2
fn step_244() -> Unit raise {
  let t646 = @equal.gsym(@realarith.thm("REAL_POW_2"))
  let t647 = @simp.simp_tac(@list.List([@equal.gsym(@complexes.thm("CX_ADD")), thm_store.get("REAL_OF_COMPLEX_CX"), t646, @vectors.thm("DOT_POS_LE"), @real.thm("SQRT_POW_2")]))
  let t642 = @equal.gsym(@vectors.thm("dot"))
  let t643 = @equal.gsym(@vectors.thm("dot"))
  let t644 = @equal.gsym(@complexes.thm("CX_POW"))
  let t645 = @simp.simp_tac(@list.List([@meson.meson(@list.List([@iterate.thm("CARD_NUMSEG_1"), @iterate.thm("HAS_SIZE_NUMSEG_1"), @sets.thm("FINITE_HAS_SIZE")]), @term_syntax.parse_term("FINITE(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))")), @vectors.thm("VSUM_ADD"), t644, @complexes.thm("VSUM_CX"), t643, @realarith.thm("REAL_POW_2"), t642]))
  let t640 = @complexes.simple_complex_arith(@term_syntax.parse_term("(x : Cart[Real, 2]) - -Cx(real_of_num(1)) * (y : Cart[Real, 2]) == x + y"))
  let t641 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.thm("COMPLEX_POW_2")), @complexes.thm("COMPLEX_POW_II_2"), t640]))
  let t648 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cnorm2"), @vectors.thm("vector_norm"), thm_store.get("cdot"), thm_store.get("CVECTOR_ADD_COMPONENT"), thm_store.get("CVECTOR_MUL_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), @complexes.thm("CNJ_ADD"), @complexes.thm("CNJ_CX"), @complexes.thm("CNJ_MUL"), @complexes.thm("CNJ_II"), @complexes.thm("COMPLEX_ADD_RDISTRIB"), @complexes.thm("COMPLEX_ADD_LDISTRIB"), @complexes.simple_complex_arith(@term_syntax.parse_term("(x : Cart[Real, 2]) * x + x * (-ii * (y : Cart[Real, 2])) + (ii * y * x + ii * y * (-ii * y)) == x * x - ii * ii * (y * y)"))])), t641), t645), t647)
  thm_store.set("CNORM2_NORM2_2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], cnorm2(vector_to_cvector(x) + cvector_mul(ii, vector_to_cvector(y))) == pow(norm(x), 2) + pow(norm(y), 2)"), t648))
}

///|
/// CNORM2_NORM2
fn step_245() -> Unit raise {
  let t656 = @simp.rewrite_tac(@list.List([thm_store.get("CNORM2_NORM2_2")]))
  let t657 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x655 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x649 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s650 = @equal.rator_conv(x649)
      fn(x651 : @kernel.Term) -> @kernel.Thm raise {
        s650(x651)
      }
    })((fn(x652 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s653 = @equal.once_depth_conv(x652)
      fn(x654 : @kernel.Term) -> @kernel.Thm raise {
        s653(x654)
      }
    })(x655))
  }, @list.List([@equal.gsym(thm_store.get("VECTOR_TO_CVECTOR_CVECTOR_RE_IM"))]))), t656)
  thm_store.set("CNORM2_NORM2", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Cart[Real, 2], N], cnorm2(v) == pow(norm(cvector_re(v)), 2) + pow(norm(cvector_im(v)), 2)"), t657))
}

///|
/// CNORM2_ALT
fn step_246() -> Unit raise {
  let t658 = @simp.simp_tac(@list.List([thm_store.get("cnorm2"), thm_store.get("REAL_OF_COMPLEX_NORM"), thm_store.get("REAL_CDOT_SELF"), @theorems.thm("EQ_SYM_EQ"), @real.thm("REAL_ABS_REFL"), @simp.rewrite_rule(@list.List([thm_store.get("cnorm2")]))(thm_store.get("CNORM2_POS"))]))
  thm_store.set("CNORM2_ALT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cnorm2(x) == norm(cdot(x, x))"), t658))
}

///|
/// CNORM2_SUB
fn step_247() -> Unit raise {
  let t659 = @tactics.repeat_tac(@tactics.gen_tac)
  let t660 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cnorm2"), thm_store.get("CDOT_LSUB"), thm_store.get("CDOT_RSUB")])), t659), @tactics.ap_term_tac), @complexes.simple_complex_arith_tac)
  thm_store.set("CNORM2_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], cnorm2(x - y) == cnorm2(y - x)"), t660))
}

///|
/// CNORM2_VECTOR_TO_CVECTOR
fn step_248() -> Unit raise {
  let t661 = @simp.rewrite_tac(@list.List([thm_store.get("CNORM2_ALT"), thm_store.get("CDOT_RREAL"), thm_store.get("CVECTOR_RE_VECTOR_TO_CVECTOR"), thm_store.get("CVECTOR_IM_VECTOR_TO_CVECTOR"), @vectors.thm("DOT_LZERO"), @complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_ADD_RID"), @vectors.thm("DOT_SQUARE_NORM"), @complexes.thm("CX_POW"), @complexes.thm("COMPLEX_NORM_POW"), @complexes.thm("COMPLEX_NORM_CX"), @real.thm("REAL_POW2_ABS")]))
  thm_store.set("CNORM2_VECTOR_TO_CVECTOR", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], cnorm2(vector_to_cvector(x)) == pow(norm(x), 2)"), t661))
}

///|
/// cnorm
fn step_249() -> Unit raise {
  thm_store.set("cnorm", @pair.new_definition(@term_syntax.parse_term("(cnorm : (Cart[Cart[Real, 2], N]) -> Real) == o(sqrt, cnorm2)")))
}

///|
/// Multivariate/cvectors.ml:1533
fn step_250() -> Unit raise {
  @preterm.overload_interface("norm", @term_syntax.parse_term("(cnorm : (Cart[Cart[Real, 2], N]) -> Real)"))
}

///|
/// CNORM_CVECTOR_ZERO
fn step_251() -> Unit raise {
  let t662 = @simp.rewrite_tac(@list.List([thm_store.get("cnorm"), thm_store.get("CNORM2_CVECTOR_ZERO"), @trivia.thm("o_DEF"), @real.thm("SQRT_0")]))
  thm_store.set("CNORM_CVECTOR_ZERO", @tactics.prove(@term_syntax.parse_term("(norm : (Cart[Cart[Real, 2], N]) -> Real)((cvector_zero : Cart[Cart[Real, 2], N])) == real_of_num(0)"), t662))
}

///|
/// CNORM_POW_2
fn step_252() -> Unit raise {
  let t663 = @simp.simp_tac(@list.List([thm_store.get("cnorm"), @trivia.thm("o_DEF"), @real.thm("SQRT_POW_2"), thm_store.get("CNORM2_POS")]))
  thm_store.set("CNORM_POW_2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], pow(norm(x), 2) == cnorm2(x)"), t663))
}

///|
/// CNORM_NORM_2
fn step_253() -> Unit raise {
  let t664 = @simp.rewrite_tac(@list.List([thm_store.get("cnorm"), @trivia.thm("o_DEF"), thm_store.get("CNORM2_NORM2_2")]))
  thm_store.set("CNORM_NORM_2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], norm(vector_to_cvector(x) + cvector_mul(ii, vector_to_cvector(y))) == sqrt(pow(norm(x), 2) + pow(norm(y), 2))"), t664))
}

///|
/// CNORM_NORM
fn step_254() -> Unit raise {
  let t672 = @simp.rewrite_tac(@list.List([thm_store.get("CNORM_NORM_2")]))
  let t673 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x671 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x665 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s666 = @equal.rator_conv(x665)
      fn(x667 : @kernel.Term) -> @kernel.Thm raise {
        s666(x667)
      }
    })((fn(x668 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s669 = @equal.once_depth_conv(x668)
      fn(x670 : @kernel.Term) -> @kernel.Thm raise {
        s669(x670)
      }
    })(x671))
  }, @list.List([@equal.gsym(thm_store.get("VECTOR_TO_CVECTOR_CVECTOR_RE_IM"))]))), t672)
  thm_store.set("CNORM_NORM", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Cart[Real, 2], N], norm(v) == sqrt(pow(norm(cvector_re(v)), 2) + pow(norm(cvector_im(v)), 2))"), t673))
}

///|
/// CNORM_MUL
fn step_255() -> Unit raise {
  let t674 = @simp.simp_tac(@list.List([thm_store.get("cnorm"), @trivia.thm("o_DEF"), thm_store.get("CNORM2_MUL"), @real.thm("REAL_LE_POW_2"), @real.thm("SQRT_MUL"), thm_store.get("CNORM2_POS"), @vectors.thm("NORM_POS_LE"), @real.thm("POW_2_SQRT")]))
  thm_store.set("CNORM_MUL", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], norm(cvector_mul(a, x)) == norm(a) * norm(x)"), t674))
}

///|
/// CNORM_EQ_0
fn step_256() -> Unit raise {
  let t675 = @simp.simp_tac(@list.List([thm_store.get("cnorm"), @trivia.thm("o_DEF"), @real.thm("SQRT_EQ_0"), thm_store.get("CNORM2_POS"), thm_store.get("CNORM2_EQ_0")]))
  thm_store.set("CNORM_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], (norm(x) == real_of_num(0)) == (x == cvector_zero)"), t675))
}

///|
/// CNORM_POS
fn step_257() -> Unit raise {
  let t676 = @simp.simp_tac(@list.List([thm_store.get("cnorm"), @trivia.thm("o_DEF"), @real.thm("SQRT_POS_LE"), thm_store.get("CNORM2_POS")]))
  thm_store.set("CNORM_POS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], real_of_num(0) <= norm(x)"), t676))
}

///|
/// CNORM_SUB
fn step_258() -> Unit raise {
  let t677 = @simp.rewrite_tac(@list.List([thm_store.get("cnorm"), @trivia.thm("o_DEF"), thm_store.get("CNORM2_SUB")]))
  thm_store.set("CNORM_SUB", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], norm(x - y) == norm(y - x)"), t677))
}

///|
/// CNORM_VECTOR_TO_CVECTOR
fn step_259() -> Unit raise {
  let t678 = @simp.simp_tac(@list.List([thm_store.get("cnorm"), @trivia.thm("o_DEF"), thm_store.get("CNORM2_VECTOR_TO_CVECTOR"), @real.thm("POW_2_SQRT"), @vectors.thm("NORM_POS_LE")]))
  thm_store.set("CNORM_VECTOR_TO_CVECTOR", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], norm(vector_to_cvector(x)) == norm(x)"), t678))
}

///|
/// CNORM_BASIS
fn step_260() -> Unit raise {
  let t679 = @simp.simp_tac(@list.List([@vectors.thm("NORM_BASIS"), thm_store.get("CNORM_VECTOR_TO_CVECTOR")]))
  thm_store.set("CNORM_BASIS", @tactics.prove(@term_syntax.parse_term("∀ k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Cart[Real, 2], N]) -> Real)((vector_to_cvector : (Cart[Real, N]) -> Cart[Cart[Real, 2], N])((basis : (Num) -> Cart[Real, N])(k))) == real_of_num(1)"), t679))
}

///|
/// CNORM_BASIS_1
fn step_261() -> Unit raise {
  let t680 = @simp.simp_tac(@list.List([@vectors.thm("NORM_BASIS_1"), thm_store.get("CNORM_VECTOR_TO_CVECTOR")]))
  thm_store.set("CNORM_BASIS_1", @tactics.prove(@term_syntax.parse_term("(norm : (Cart[Real, N]) -> Real)((basis : (Num) -> Cart[Real, N])(1)) == real_of_num(1)"), t680))
}

///|
/// CVECTOR_CHOOSE_SIZE
fn step_262() -> Unit raise {
  let t681 = @meson.meson_tac(@list.List([@vectors.thm("VECTOR_CHOOSE_SIZE"), thm_store.get("CNORM_VECTOR_TO_CVECTOR")]))
  thm_store.set("CVECTOR_CHOOSE_SIZE", @tactics.prove(@term_syntax.parse_term("∀ c : Real, real_of_num(0) <= c → (∃ x : Cart[Cart[Real, 2], N], norm(x) == c)"), t681))
}

///|
/// cunit
fn step_263() -> Unit raise {
  thm_store.set("cunit", @pair.new_definition(@term_syntax.parse_term("(cunit : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])((X : Cart[Cart[Real, 2], N])) == cvector_mul(inv(Cx(norm(X))), X)")))
}

///|
/// CUNIT_CVECTOR_ZERO
fn step_264() -> Unit raise {
  let t682 = @simp.rewrite_tac(@list.List([thm_store.get("cunit"), thm_store.get("CNORM_CVECTOR_ZERO"), @complexes.thm("COMPLEX_INV_0"), thm_store.get("CVECTOR_MUL_LZERO")]))
  thm_store.set("CUNIT_CVECTOR_ZERO", @tactics.prove(@term_syntax.parse_term("(cunit : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])((cvector_zero : Cart[Cart[Real, 2], N])) == (cvector_zero : Cart[Cart[Real, 2], N])"), t682))
}

///|
/// CDOT_CUNIT_MUL_CUNIT
fn step_265() -> Unit raise {
  let t688 = @simp.asm_simp_tac(@list.List([thm_store.get("cnorm2"), thm_store.get("REAL_OF_COMPLEX"), thm_store.get("REAL_CDOT_SELF"), thm_store.get("CDOT_EQ_0"), thm_store.get("CNORM2_CVECTOR_ZERO"), thm_store.get("CVECTOR_MUL_RZERO"), thm_store.get("CNORM2_EQ_0"), @complexes.thm("COMPLEX_MUL_LINV"), thm_store.get("CVECTOR_MUL_ID")]))
  let t684 = @equal.gsym(@realarith.thm("REAL_POW_2"))
  let t685 = @equal.gsym(@complexes.thm("CX_MUL"))
  let t686 = @equal.gsym(@complexes.thm("COMPLEX_INV_MUL"))
  let t687 = @simp.simp_tac(@list.List([thm_store.get("cunit"), thm_store.get("CVECTOR_MUL_ASSOC"), thm_store.get("CDOT_LMUL"), @complexes.simple_complex_arith(@term_syntax.parse_term("(x : Cart[Real, 2]) * (y : Cart[Real, 2]) * x == x * x * y")), t686, t685, t684, thm_store.get("cnorm"), @trivia.thm("o_DEF"), thm_store.get("CNORM2_POS"), @real.thm("SQRT_POW_2")]))
  let t683 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CUNIT_CVECTOR_ZERO"), thm_store.get("CDOT_LZERO"), thm_store.get("CVECTOR_MUL_LZERO")]))
  let t689 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(x : Cart[Cart[Real, 2], N]) == cvector_zero"))), t683), t687), t688)
  thm_store.set("CDOT_CUNIT_MUL_CUNIT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], cvector_mul(cdot(cunit(x), x), cunit(x)) == x"), t689))
}

///|
/// collinear_cvectors
fn step_266() -> Unit raise {
  thm_store.set("collinear_cvectors", @pair.new_definition(@term_syntax.parse_term("(collinear_cvectors : (Cart[Cart[Real, 2], N], Cart[Cart[Real, 2], N]) -> Bool)((x : Cart[Cart[Real, 2], N]), (y : Cart[Cart[Real, 2], N])) == (∃ a : Cart[Real, 2], y == cvector_mul(a, x) || x == cvector_mul(a, y))")))
}

///|
/// COLLINEAR_CVECTORS_SYM
fn step_267() -> Unit raise {
  let t690 = @meson.meson_tac(@list.List([]))
  let t691 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("collinear_cvectors")])), t690)
  thm_store.set("COLLINEAR_CVECTORS_SYM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], collinear_cvectors(x, y) == collinear_cvectors(y, x)"), t691))
}

///|
/// COLLINEAR_CVECTORS_0
fn step_268() -> Unit raise {
  let t693 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_MUL_LZERO")]))
  let t692 = @tactics.exists_tac(@term_syntax.parse_term("Cx(real_of_num(0))"))
  let t694 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("collinear_cvectors")])), @tactics.gen_tac), t692), t693)
  thm_store.set("COLLINEAR_CVECTORS_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], collinear_cvectors(x, cvector_zero)"), t694))
}

///|
/// NON_NULL_COLLINEARS
fn step_269() -> Unit raise {
  let t700 = @simp.asm_simp_tac(@list.List([@complexes.thm("COMPLEX_MUL_LINV"), thm_store.get("CVECTOR_MUL_ID")]))
  let t699 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_INV_EQ_0"), thm_store.get("CVECTOR_MUL_ASSOC")]))
  let t701 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("inv((a : Cart[Real, 2]))")), t699), t700)
  let t702 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("CVECTOR_MUL_LZERO")])), t701])
  let t703 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!((a : Cart[Real, 2]) == Cx(real_of_num(0)))"), fn(x696 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s697 = @tactics.assume_tac(x696)
    fn(x698 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s697(x698)
    }
  }), t702)
  let t704 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("CVECTOR_MUL_LZERO")])), t703])
  let t695 = @tactics.repeat_tac(@tactics.strip_tac)
  let t705 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("collinear_cvectors")])), t695), t704)
  thm_store.set("NON_NULL_COLLINEARS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], collinear_cvectors(x, y) && !(x == cvector_zero) && !(y == cvector_zero) → (∃ a : Cart[Real, 2], !(a == Cx(real_of_num(0))) && y == cvector_mul(a, x))"), t705))
}

///|
/// COLLINEAR_LNONNULL
fn step_270() -> Unit raise {
  let t709 = @meson.asm_meson_tac(@list.List([thm_store.get("NON_NULL_COLLINEARS")]))
  let t708 = @meson.asm_meson_tac(@list.List([thm_store.get("CVECTOR_MUL_LZERO")]))
  let t707 = @tactics.exists_tac(@term_syntax.parse_term("Cx(real_of_num(0))"))
  let t710 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t707), t708), t709])
  let t706 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Cart[Real, 2], N]) == cvector_zero"))
  let t711 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t706), t710)
  thm_store.set("COLLINEAR_LNONNULL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], collinear_cvectors(x, y) && !(x == cvector_zero) → (∃ a : Cart[Real, 2], y == cvector_mul(a, x))"), t711))
}

///|
/// COLLINEAR_RNONNULL
fn step_271() -> Unit raise {
  let t712 = @meson.meson_tac(@list.List([thm_store.get("COLLINEAR_LNONNULL"), thm_store.get("COLLINEAR_CVECTORS_SYM")]))
  thm_store.set("COLLINEAR_RNONNULL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], collinear_cvectors(x, y) && !(y == cvector_zero) → (∃ a : Cart[Real, 2], x == cvector_mul(a, y))"), t712))
}

///|
/// COLLINEAR_RUNITREAL
fn step_272() -> Unit raise {
  let t736 = @simp.rewrite_rule(@list.List([@vectors.thm("NORM_EQ_1")]))
  let t738 = @tactics.pop_assum(fn(x737 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let x_1 = x734
      @simp.rewrite_tac(@list.List([x_1, @complexes.thm("COMPLEX_MUL_RID")]))
    })(t736(x737))
  })
  let t733 = @simp.rewrite_tac(@list.List([thm_store.get("CDOT_LMUL"), thm_store.get("CDOT_LREAL"), thm_store.get("CVECTOR_RE_VECTOR_TO_CVECTOR"), thm_store.get("CVECTOR_IM_VECTOR_TO_CVECTOR"), @vectors.thm("DOT_RZERO"), @complexes.thm("COMPLEX_MUL_RZERO"), @complexes.thm("COMPLEX_SUB_RZERO")]))
  let t732 = @tactics.first_x_assum(fn(x725 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x725
    @tactics.first_x_assum(fn(x727 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x727
      let t730 = @bool.conj(y, x)
      let t731 = @drule.match_mp(thm_store.get("COLLINEAR_RNONNULL"))(t730)
      @tactics.choose_then((x729 : @kernel.Thm) => single(@simp.once_rewrite_tac, x729))(t731)
    })
  })
  let t721 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("∀ x : Real, x == real_of_num(1) → !(x == real_of_num(0))")))
  let t719 = @simp.rewrite_rule(@list.List([@vectors.thm("NORM_EQ_0"), @equal.gsym(thm_store.get("VECTOR_TO_CVECTOR_ZERO_EQ"))]))
  let t724 = @tactics.pop_assum((x723 : @kernel.Thm) => distrib_v1(@list.List([fn(x713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s714 = @tactics.assume_tac(x713)
    fn(x715 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s714(x715)
    }
  }, fn(x722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x720 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x716 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s717 = @tactics.assume_tac(x716)
        fn(x718 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s717(x718)
        }
      })(t719(x720))
    })(t721(x722))
  }]), x723))
  let t739 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t724), t732), t733), t738)
  thm_store.set("COLLINEAR_RUNITREAL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Real, N], collinear_cvectors(x, vector_to_cvector(y)) && norm(y) == real_of_num(1) → x == cvector_mul(cdot(x, vector_to_cvector(y)), vector_to_cvector(y))"), t739))
}

///|
/// CCROSS_COLLINEAR_CVECTORS
fn step_273() -> Unit raise {
  let t759 = @meson.asm_meson_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t758 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_BALANCE_DIV_MUL")]))
  let t757 = @tactics.exists_tac(@term_syntax.parse_term("op_dollar((y : Cart[Cart[Real, 2], 3]), 1) / op_dollar((x : Cart[Cart[Real, 2], 3]), 1)"))
  let t760 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t757), t758), t759)
  let t754 = @meson.asm_meson_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t753 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_BALANCE_DIV_MUL")]))
  let t752 = @tactics.exists_tac(@term_syntax.parse_term("op_dollar((y : Cart[Cart[Real, 2], 3]), 2) / op_dollar((x : Cart[Cart[Real, 2], 3]), 2)"))
  let t755 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t752), t753), t754)
  let t749 = @meson.asm_meson_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC")]))
  let t748 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLEX_BALANCE_DIV_MUL")]))
  let t747 = @tactics.exists_tac(@term_syntax.parse_term("op_dollar((y : Cart[Cart[Real, 2], 3]), 3) / op_dollar((x : Cart[Cart[Real, 2], 3]), 3)"))
  let t750 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t747), t748), t749)
  let t746 = @simp.asm_rewrite_tac(@list.List([@complexes.thm("COMPLEX_POLY_CLAUSES")]))
  let t745 = @tactics.exists_tac(@term_syntax.parse_term("Cx(real_of_num(0))"))
  let t751 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.disch_tac), t745), t746), t750])
  let t756 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("op_dollar((x : Cart[Cart[Real, 2], 3]), 3) == Cx(real_of_num(0))")), t751), t755])
  let t761 = @list.List([@tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("op_dollar((x : Cart[Cart[Real, 2], 3]), 2) == Cx(real_of_num(0))")), t756), t760])
  let t744 = @class.asm_cases_tac(@term_syntax.parse_term("op_dollar((x : Cart[Cart[Real, 2], 3]), 1) == Cx(real_of_num(0))"))
  let t762 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s742 = @tactics.mp_tac(x741)
    fn(x743 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s742(x743)
    }
  })), t744), t761), @complexes.simple_complex_arith_tac])
  let t740 = @tactics.repeat_tac(@tactics.gen_tac)
  let t763 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ccross"), thm_store.get("collinear_cvectors"), thm_store.get("CART_EQ3"), @vectors.thm("VECTOR_3"), thm_store.get("CVECTOR_ZERO_COMPONENT"), @complexes.thm("COMPLEX_SUB_0"), thm_store.get("CVECTOR_MUL_COMPONENT")])), t740), @tactics.eq_tac), t762)
  thm_store.set("CCROSS_COLLINEAR_CVECTORS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], 3], ∀ y : Cart[Cart[Real, 2], 3], (ccross(x, y) == cvector_zero) == collinear_cvectors(x, y)"), t763))
}

///|
/// CVECTOR_MUL_INV
fn step_274() -> Unit raise {
  let t764 = @simp.asm_simp_tac(@list.List([thm_store.get("CVECTOR_MUL_ASSOC"), @meson.meson(@list.List([]), @term_syntax.parse_term("((p : Bool) || (q : Bool)) == (!p → q)")), @complexes.thm("COMPLEX_MUL_LINV"), thm_store.get("CVECTOR_MUL_ID")]))
  let t765 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t764)
  thm_store.set("CVECTOR_MUL_INV", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], !(a == Cx(real_of_num(0))) && x == cvector_mul(a, y) → y == cvector_mul(inv(a), x)"), t765))
}

///|
/// CVECTOR_MUL_INV2
fn step_275() -> Unit raise {
  let t767 = @meson.asm_meson_tac(@list.List([thm_store.get("CVECTOR_MUL_LZERO"), thm_store.get("CVECTOR_MUL_INV")]))
  let t766 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Cart[Real, 2]) == Cx(real_of_num(0))"))
  let t768 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t766), t767)
  thm_store.set("CVECTOR_MUL_INV2", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, 2], ∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], !(x == cvector_zero) && x == cvector_mul(a, y) → y == cvector_mul(inv(a), x)"), t768))
}

///|
/// COLLINEAR_CVECTORS_VECTOR_TO_CVECTOR
fn step_276() -> Unit raise {
  let t792 = @simp.rewrite_tac(@list.List([]))
  let t791 = @tactics.exists_tac(@term_syntax.parse_term("Cx((c : Real))"))
  let t793 = @tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("VECTOR_TO_CVECTOR_MUL")])), t791), t792)
  let t790 = @simp.asm_rewrite_tac(@list.List([thm_store.get("VECTOR_TO_CVECTOR_ZERO"), thm_store.get("CVECTOR_MUL_LZERO")]))
  let t794 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("Cx(real_of_num(0))")), t790)
  let t789 = @simp.asm_simp_tac(@list.List([]))
  let t788 = @tactics.exists_tac(@term_syntax.parse_term("Re(inv((a : Cart[Real, 2])))"))
  let t787 = @tactics.repeat_tac(@tactics.strip_tac)
  let t786 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_MUL_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_CX"), @complexes.thm("RE_MUL_CX")]))
  let t785 = @simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")]))
  let t784 = @tactics.pop_assum(fn(x781 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s782 = @tactics.mp_tac(x781)
    fn(x783 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s782(x783)
    }
  })
  let t779 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("CVECTOR_MUL_INV2")]))])
  let t780 = @tactics.subgoal_tac("", @term_syntax.parse_term("vector_to_cvector((y : Cart[Real, N])) == cvector_mul(inv((a : Cart[Real, 2])), vector_to_cvector((x : Cart[Real, N])))"), t779)
  let t778 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("VECTOR_TO_CVECTOR_ZERO_EQ"))]))
  let t795 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("((p : Bool) || (q : Bool)) == (!p → q)"))])), t778), @tactics.disch_tac), t780), t784), t785), t786), t787), t788), t789)
  let t777 = @simp.asm_simp_tac(@list.List([]))
  let t776 = @tactics.exists_tac(@term_syntax.parse_term("Re((a : Cart[Real, 2]))"))
  let t775 = @tactics.repeat_tac(@tactics.strip_tac)
  let t774 = @simp.rewrite_tac(@list.List([thm_store.get("CVECTOR_MUL_COMPONENT"), thm_store.get("VECTOR_TO_CVECTOR_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_CX"), @complexes.thm("RE_MUL_CX")]))
  let t773 = @simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")]))
  let t796 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x770 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s771 = @tactics.mp_tac(x770)
    fn(x772 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s771(x772)
    }
  }), t773), t774), t775), @tactics.disj2_tac), t776), t777), t795, t794, t793])
  let t769 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.strip_tac, @tactics.eq_tac))
  let t797 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA_ALT"), thm_store.get("collinear_cvectors")])), t769), t796)
  thm_store.set("COLLINEAR_CVECTORS_VECTOR_TO_CVECTOR", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], collinear_cvectors(vector_to_cvector(x), vector_to_cvector(y)) == collinear({vec(0), x, y})"), t797))
}

///|
/// corthogonal
fn step_277() -> Unit raise {
  thm_store.set("corthogonal", @pair.new_definition(@term_syntax.parse_term("(corthogonal : (Cart[Cart[Real, 2], N], Cart[Cart[Real, 2], N]) -> Bool)((x : Cart[Cart[Real, 2], N]), (y : Cart[Cart[Real, 2], N])) == (cdot(x, y) == Cx(real_of_num(0)))")))
}

///|
/// CORTHOGONAL_SYM
fn step_278() -> Unit raise {
  let t798 = @meson.meson_tac(@list.List([thm_store.get("corthogonal"), thm_store.get("CDOT_SYM"), thm_store.get("CNJ_ZERO")]))
  thm_store.set("CORTHOGONAL_SYM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], corthogonal(x, y) == corthogonal(y, x)"), t798))
}

///|
/// CORTHOGONAL_0
fn step_279() -> Unit raise {
  let t799 = @simp.rewrite_tac(@list.List([thm_store.get("corthogonal"), thm_store.get("CDOT_LZERO"), thm_store.get("CDOT_RZERO")]))
  thm_store.set("CORTHOGONAL_0", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], corthogonal(cvector_zero, x) && corthogonal(x, cvector_zero)"), t799))
}

///|
/// CORTHOGONAL_LZERO, CORTHOGONAL_RZERO
fn step_280() -> Unit raise {
  match gconjuncts(thm_store.get("CORTHOGONAL_0")) {
    More(corthogonal_lzero, tail=More(corthogonal_rzero, tail=Empty)) => {
      thm_store.set("CORTHOGONAL_LZERO", corthogonal_lzero)
      thm_store.set("CORTHOGONAL_RZERO", corthogonal_rzero)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:1749:4")
  }
}

///|
/// CORTHOGONAL_COLLINEAR_CVECTORS
fn step_281() -> Unit raise {
  let t806 = @meson.asm_meson_tac(@list.List([thm_store.get("CVECTOR_MUL_LZERO")]))
  let t805 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CDOT_RMUL"), thm_store.get("CDOT_LMUL"), @complexes.thm("COMPLEX_ENTIRE"), @equal.gsym(thm_store.get("cnorm2")), thm_store.get("CDOT_EQ_0"), @complexes.thm("CNJ_EQ_0")]))
  let t804 = @tactics.pop_assum(fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s802 = @tactics.mp_tac(x801)
    fn(x803 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s802(x803)
    }
  })
  let t800 = @tactics.repeat_tac(@tactics.strip_tac)
  let t807 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("collinear_cvectors"), thm_store.get("corthogonal")])), t800), t804), t805), t806)
  thm_store.set("CORTHOGONAL_COLLINEAR_CVECTORS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], collinear_cvectors(x, y) && !(x == cvector_zero) && !(y == cvector_zero) → !corthogonal(x, y)"), t807))
}

///|
/// CORTHOGONAL_MUL_CLAUSES
fn step_282() -> Unit raise {
  let t808 = @meson.meson_tac(@list.List([]))
  let t809 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("corthogonal"), thm_store.get("CDOT_RMUL"), thm_store.get("CDOT_LMUL"), @complexes.thm("COMPLEX_ENTIRE"), @complexes.thm("CNJ_EQ_0")])), t808)
  thm_store.set("CORTHOGONAL_MUL_CLAUSES", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], _], ∀ y : Cart[Cart[Real, 2], _], ∀ a : Cart[Real, 2], (corthogonal(x, y) → corthogonal(x, cvector_mul(a, y))) && (corthogonal(x, y) || a == Cx(real_of_num(0))) == corthogonal(x, cvector_mul(a, y)) && (corthogonal(x, y) → corthogonal(cvector_mul(a, x), y)) && (corthogonal(x, y) || a == Cx(real_of_num(0))) == corthogonal(cvector_mul(a, x), y)"), t809))
}

///|
/// CORTHOGONAL_RMUL, CORTHOGONAL_RMUL_EQ, CORTHOGONAL_LMUL, CORTHOGONAL_LMUL_EQ
fn step_283() -> Unit raise {
  match gconjuncts(thm_store.get("CORTHOGONAL_MUL_CLAUSES")) {
    More(corthogonal_rmul, tail=More(corthogonal_rmul_eq, tail=More(corthogonal_lmul, tail=More(corthogonal_lmul_eq, tail=Empty)))) => {
      thm_store.set("CORTHOGONAL_RMUL", corthogonal_rmul)
      thm_store.set("CORTHOGONAL_RMUL_EQ", corthogonal_rmul_eq)
      thm_store.set("CORTHOGONAL_LMUL", corthogonal_lmul)
      thm_store.set("CORTHOGONAL_LMUL_EQ", corthogonal_lmul_eq)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:1770:4")
  }
}

///|
/// CORTHOGONAL_LRMUL_CLAUSES
fn step_284() -> Unit raise {
  let t810 = @meson.meson_tac(@list.List([thm_store.get("CORTHOGONAL_MUL_CLAUSES")]))
  thm_store.set("CORTHOGONAL_LRMUL_CLAUSES", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], _], ∀ y : Cart[Cart[Real, 2], _], ∀ a : Cart[Real, 2], ∀ b : Cart[Real, 2], (corthogonal(x, y) → corthogonal(cvector_mul(a, x), cvector_mul(b, y))) && (corthogonal(x, y) || a == Cx(real_of_num(0)) || b == Cx(real_of_num(0))) == corthogonal(cvector_mul(a, x), cvector_mul(b, y))"), t810))
}

///|
/// CORTHOGONAL_LRMUL, CORTHOGONAL_LRMUL_EQ
fn step_285() -> Unit raise {
  match gconjuncts(thm_store.get("CORTHOGONAL_LRMUL_CLAUSES")) {
    More(corthogonal_lrmul, tail=More(corthogonal_lrmul_eq, tail=Empty)) => {
      thm_store.set("CORTHOGONAL_LRMUL", corthogonal_lrmul)
      thm_store.set("CORTHOGONAL_LRMUL_EQ", corthogonal_lrmul_eq)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:1780:4")
  }
}

///|
/// CORTHOGONAL_REAL_CLAUSES
fn step_286() -> Unit raise {
  let t812 = @tactics.conv_tac(@calc_rat.real_field)
  let t811 = @simp.rewrite_tac(@list.List([@complexes.thm("RE_DEF"), @complexes.thm("CX_DEF"), @complexes.thm("IM_DEF"), @complexes.thm("complex"), @complexes.thm("complex_mul"), @vectors.thm("VECTOR_2"), @complexes.thm("ii")]))
  let t813 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("corthogonal"), @vectors.thm("orthogonal"), thm_store.get("CDOT_LREAL"), thm_store.get("CDOT_RREAL"), @complexes.thm("COMPLEX_SUB_0"), @complexes.thm("COMPLEX_EQ"), @complexes.thm("RE_CX"), @complexes.thm("IM_CX"), @complexes.thm("RE_SUB"), @complexes.thm("IM_SUB"), @complexes.thm("RE_ADD"), @complexes.thm("IM_ADD")])), t811), t812)
  thm_store.set("CORTHOGONAL_REAL_CLAUSES", @tactics.prove(@term_syntax.parse_term("∀ r : Cart[Real, _], ∀ c : Cart[Cart[Real, 2], _], corthogonal(c, vector_to_cvector(r)) == (orthogonal(cvector_re(c), r) && orthogonal(cvector_im(c), r)) && corthogonal(vector_to_cvector(r), c) == (orthogonal(r, cvector_re(c)) && orthogonal(r, cvector_im(c)))"), t813))
}

///|
/// CORTHOGONAL_RREAL, CORTHOGONAL_LREAL
fn step_287() -> Unit raise {
  match gconjuncts(thm_store.get("CORTHOGONAL_REAL_CLAUSES")) {
    More(corthogonal_rreal, tail=More(corthogonal_lreal, tail=Empty)) => {
      thm_store.set("CORTHOGONAL_RREAL", corthogonal_rreal)
      thm_store.set("CORTHOGONAL_LREAL", corthogonal_lreal)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:1794:4")
  }
}

///|
/// CORTHOGONAL_UNIT
fn step_288() -> Unit raise {
  let t814 = @meson.meson_tac(@list.List([thm_store.get("CORTHOGONAL_0")]))
  let t815 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("cunit"), @equal.gsym(thm_store.get("CORTHOGONAL_MUL_CLAUSES")), @complexes.thm("COMPLEX_INV_EQ_0"), @complexes.thm("CX_INJ"), thm_store.get("CNORM_EQ_0")])), t814)
  thm_store.set("CORTHOGONAL_UNIT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], corthogonal(x, cunit(y)) == corthogonal(x, y) && corthogonal(cunit(x), y) == corthogonal(x, y)"), t815))
}

///|
/// CORTHOGONAL_RUNIT, CORTHOGONAL_LUNIT
fn step_289() -> Unit raise {
  match gconjuncts(thm_store.get("CORTHOGONAL_UNIT")) {
    More(corthogonal_runit, tail=More(corthogonal_lunit, tail=Empty)) => {
      thm_store.set("CORTHOGONAL_RUNIT", corthogonal_runit)
      thm_store.set("CORTHOGONAL_LUNIT", corthogonal_lunit)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:1805:4")
  }
}

///|
/// CORTHOGONAL_PROJECTION
fn step_290() -> Unit raise {
  let t825 = @simp.asm_simp_tac(@list.List([thm_store.get("CDOT_EQ_0"), @complexes.thm("COMPLEX_MUL_RINV"), @complexes.thm("COMPLEX_MUL_RID"), @complexes.thm("COMPLEX_SUB_REFL")]))
  let t824 = @simp.simp_tac(@list.List([thm_store.get("CNORM2_POS"), @complexes.thm("CX_SQRT"), thm_store.get("cnorm2"), thm_store.get("REAL_CDOT_SELF"), thm_store.get("REAL_OF_COMPLEX"), @complexes.thm("CSQRT")]))
  let t822 = @equal.gsym(@complexes.thm("COMPLEX_POW_2"))
  let t823 = @simp.rewrite_tac(@list.List([@complexes.thm("COMPLEX_MUL_AC"), @equal.gsym(@complexes.thm("COMPLEX_INV_MUL")), t822, thm_store.get("cnorm"), @trivia.thm("o_DEF"), @complexes.thm("CSQRT")]))
  let t818 = @bool.spec_all(@complexes.thm("REAL_CX"))
  let t819 = @drule.match_mp(@complexes.thm("REAL_INV"))(t818)
  let t820 = @simp.rewrite_rule(@list.List([@complexes.thm("REAL_CNJ")]))(t819)
  let t821 = @simp.rewrite_tac(@list.List([thm_store.get("CDOT_LSUB"), thm_store.get("cunit"), thm_store.get("CVECTOR_MUL_ASSOC"), @equal.gsym(thm_store.get("cnorm2")), thm_store.get("CDOT_LMUL"), thm_store.get("CDOT_RMUL"), t820]))
  let t817 = @simp.asm_rewrite_tac(@list.List([thm_store.get("corthogonal"), thm_store.get("CDOT_RZERO")]))
  let t816 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Cart[Real, 2], N]) == cvector_zero"))
  let t826 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t816), t817), t821), t823), t824), t825)
  thm_store.set("CORTHOGONAL_PROJECTION", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], corthogonal(x - cvector_mul(cdot(x, cunit(y)), cunit(y)), y)"), t826))
}

///|
/// CDOT_PYTHAGOREAN
fn step_291() -> Unit raise {
  let t827 = @simp.simp_tac(@list.List([thm_store.get("corthogonal"), thm_store.get("cnorm2"), thm_store.get("CDOT_LADD"), thm_store.get("CDOT_RADD"), @complexes.thm("COMPLEX_ADD_RID"), @complexes.thm("COMPLEX_ADD_LID"), thm_store.get("REAL_OF_COMPLEX_ADD"), thm_store.get("REAL_CDOT_SELF"), @meson.meson(@list.List([thm_store.get("CDOT_SYM"), thm_store.get("CNJ_ZERO")]), @term_syntax.parse_term("cdot((x : Cart[Cart[Real, 2], _]), (y : Cart[Cart[Real, 2], _])) == Cx(real_of_num(0)) → cdot(y, x) == Cx(real_of_num(0))"))]))
  thm_store.set("CDOT_PYTHAGOREAN", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], corthogonal(x, y) → cnorm2(x + y) == cnorm2(x) + cnorm2(y)"), t827))
}

///|
/// CDOT_CAUCHY_SCHWARZ_POW_2
fn step_292() -> Unit raise {
  let t855 = @equal.gsym(@realarith.thm("REAL_POW_2"))
  let t856 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), thm_store.get("CNORM2_EQ_0"), @realarith.thm("REAL_MUL_RID"), @equal.gsym(@complexes.thm("CX_ADD")), thm_store.get("REAL_OF_COMPLEX_CX"), t855, @real.thm("REAL_LE_ADDL"), @realax.thm("REAL_LE_MUL"), thm_store.get("CNORM2_POS")]))
  let t849 = @equal.gsym(@complexes.thm("CX_INV"))
  let t850 = @equal.gsym(@complexes.thm("CX_POW"))
  let t851 = @equal.gsym(@complexes.thm("COMPLEX_POW_2"))
  let t852 = @equal.gsym(@complexes.thm("CX_MUL"))
  let t853 = @equal.gsym(@complexes.thm("CX_SQRT"))
  let t854 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("cnorm2")), t853, thm_store.get("CNORM2_POS"), t852, t851, t850, @real.thm("SQRT_POW_2"), t849]))
  let t847 = @bool.spec_all(thm_store.get("REAL_CDOT_SELF"))
  let t848 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(thm_store.get("REAL_OF_COMPLEX"))(t847))]))
  let t846 = @simp.asm_simp_tac(@list.List([thm_store.get("CDOT_EQ_0"), @complexes.thm("COMPLEX_MUL_RINV"), @complexes.thm("COMPLEX_MUL_LID"), @complexes.thm("COMPLEX_MUL_CNJ"), @equal.gsym(@complexes.thm("COMPLEX_INV_MUL"))]))
  let t845 = @simp.rewrite_tac(@list.List([@complexes.simple_complex_arith(@term_syntax.parse_term("(x : Cart[Real, 2]) * ((y : Cart[Real, 2]) * inv(x) * x * ((z : Cart[Real, 2]) * inv((x' : Cart[Real, 2])) * inv(x'))) == y * z * (x * inv(x) * (x * (inv(x') * inv(x'))))"))]))
  let t844 = @simp.simp_tac(@list.List([@complexes.thm("CX_SQRT"), thm_store.get("CNORM2_POS"), @complexes.thm("CSQRT"), thm_store.get("CX_CNORM2")]))
  let t837 = @bool.spec_all(@complexes.thm("REAL_CX"))
  let t838 = @drule.match_mp(@complexes.thm("REAL_INV"))(t837)
  let t839 = @simp.rewrite_rule(@list.List([@complexes.thm("REAL_CNJ")]))(t838)
  let t840 = @equal.gsym(thm_store.get("cnorm2"))
  let t841 = @equal.gsym(@complexes.thm("COMPLEX_POW_2"))
  let t842 = @equal.gsym(@complexes.thm("COMPLEX_INV_MUL"))
  let t835 = @bool.spec_all(@complexes.thm("REAL_CX"))
  let t836 = @drule.match_mp(@complexes.thm("REAL_INV"))(t835)
  let t843 = rewrite_tacs(@list.List([thm_store.get("cunit"), thm_store.get("CDOT_RMUL"), thm_store.get("CVECTOR_MUL_ASSOC"), @simp.rewrite_rule(@list.List([@complexes.thm("REAL_CNJ")]))(t836), @complexes.thm("COMPLEX_MUL_AC"), t842, t841, thm_store.get("cnorm"), @trivia.thm("o_DEF"), @complexes.thm("CSQRT"), @complexes.thm("COMPLEX_ADD_LDISTRIB"), thm_store.get("cnorm2"), thm_store.get("CDOT_RMUL"), @complexes.thm("CNJ_MUL"), thm_store.get("CDOT_LMUL"), t840, t839]))
  let t833 = @equal.gsym(thm_store.get("REAL_OF_COMPLEX_MUL"))
  let t834 = @simp.simp_tac(@list.List([thm_store.get("cnorm2"), @equal.gsym(thm_store.get("REAL_OF_COMPLEX_ADD")), thm_store.get("REAL_CDOT_SELF"), @complexes.thm("REAL_ADD"), t833]))
  let t832 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CORTHOGONAL_MUL_CLAUSES")), thm_store.get("CORTHOGONAL_RUNIT"), thm_store.get("CORTHOGONAL_PROJECTION")]))
  let t831 = @tactics.match_mp_tac(@bool.gen_all(@drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : _, ∀ y : _, (P : (_, _) -> Bool)(x, y) → (f : (_, _) -> Real)(x, y) == (g : (_, _) -> Real)(x, y)) → P((x : _), (y : _)) && (a : Real) <= g(x, y) * (b : Real) → a <= f(x, y) * b")))(thm_store.get("CDOT_PYTHAGOREAN"))))
  let t830 = @simp.once_rewrite_tac(@list.List([@drule.match_mp(@meson.meson(@list.List([thm_store.get("CVECTOR_SUB_ADD")]), @term_syntax.parse_term("(∀ x : Cart[Cart[Real, 2], N], ∀ y : _, (p : (Cart[Cart[Real, 2], N], _) -> Bool)(x - (f : (Cart[Cart[Real, 2], N], _) -> Cart[Cart[Real, 2], N])(x, y), y)) → cnorm2((x : Cart[Cart[Real, 2], N])) * (z : Real) == cnorm2(x - f(x, (y : _)) + f(x, y)) * z")))(thm_store.get("CORTHOGONAL_PROJECTION"))]))
  let t829 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CNORM2_CVECTOR_ZERO"), thm_store.get("CDOT_RZERO"), @complexes.thm("COMPLEX_NORM_0"), @realarith.thm("REAL_POW_2"), @calc_int.thm("REAL_MUL_RZERO"), thm_store.get("REAL_OF_COMPLEX_CX"), @realax.thm("REAL_LE_REFL")]))
  let t828 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Cart[Real, 2], N]) == cvector_zero"))
  let t857 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t828), t829), t830), t831), t832), t834), t843), t844), t845), t846), t848), t854), t856)
  thm_store.set("CDOT_CAUCHY_SCHWARZ_POW_2", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], pow(norm(cdot(x, y)), 2) <= cnorm2(x) * cnorm2(y)"), t857))
}

///|
/// CDOT_CAUCHY_SCHWARZ
fn step_293() -> Unit raise {
  let t860 = @simp.simp_tac(@list.List([@vectors.thm("NORM_POS_LE"), thm_store.get("CNORM_POS"), @realax.thm("REAL_LE_MUL"), @real.thm("REAL_POW_MUL"), thm_store.get("CNORM_POW_2"), thm_store.get("CDOT_CAUCHY_SCHWARZ_POW_2")]))
  let t858 = @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) && abs(x) <= abs(y) → x <= y"))
  let t859 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@real.thm("REAL_LE_SQUARE_ABS")]))(t858))
  let t861 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t859), t860)
  thm_store.set("CDOT_CAUCHY_SCHWARZ", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], norm(cdot(x, y)) <= norm(x) * norm(y)"), t861))
}

///|
/// CDOT_CAUCHY_SCHWARZ_POW_2_EQUAL
fn step_294() -> Unit raise {
  let t894 = @equal.gsym(thm_store.get("CNORM2_ALT"))
  let t895 = @equal.gsym(@complexes.thm("CX_POW"))
  let t896 = @simp.simp_tac(@list.List([@complexes.thm("COMPLEX_MUL_CNJ"), @equal.gsym(thm_store.get("cnorm2")), @complexes.thm("COMPLEX_NORM_CNJ"), t895, thm_store.get("REAL_OF_COMPLEX_MUL"), @complexes.thm("REAL_CX"), thm_store.get("REAL_CDOT_SELF"), thm_store.get("REAL_OF_COMPLEX_CX"), t894]))
  let t893 = @simp.asm_rewrite_tac(@list.List([thm_store.get("cnorm2"), thm_store.get("CDOT_LMUL"), thm_store.get("CDOT_RMUL"), @complexes.thm("COMPLEX_NORM_MUL"), @complexes.thm("COMPLEX_MUL_ASSOC")]))
  let t892 = @tactics.repeat_tac(@tactics.strip_tac)
  let t897 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("collinear_cvectors")])), t892), t893), t896), @complexes.simple_complex_arith_tac)
  let t891 = @meson.meson_tac(@list.List([]))
  let t887 = @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (y : Real) + x) == (y == real_of_num(0))"))
  let t888 = @equal.gsym(@complexes.thm("CX_POW"))
  let t889 = @equal.gsym(@realarith.thm("REAL_POW_2"))
  let t890 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), thm_store.get("CNORM2_EQ_0"), @realarith.thm("REAL_MUL_RID"), @equal.gsym(@complexes.thm("CX_ADD")), thm_store.get("REAL_OF_COMPLEX_CX"), t889, @real.thm("REAL_LE_ADDL"), @realax.thm("REAL_LE_MUL"), thm_store.get("CNORM2_POS"), t888, @real.thm("REAL_POW_ONE"), @complexes.thm("COMPLEX_MUL_RID"), @complexes.thm("COMPLEX_MUL_CNJ"), t887, @realarith.thm("REAL_ENTIRE"), thm_store.get("CNORM2_EQ_0"), thm_store.get("CVECTOR_SUB_EQ"), thm_store.get("collinear_cvectors")]))
  let t881 = @equal.gsym(@complexes.thm("CX_INV"))
  let t882 = @equal.gsym(@complexes.thm("CX_POW"))
  let t883 = @equal.gsym(@complexes.thm("COMPLEX_POW_2"))
  let t884 = @equal.gsym(@complexes.thm("CX_MUL"))
  let t885 = @equal.gsym(@complexes.thm("CX_SQRT"))
  let t886 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("cnorm2")), t885, thm_store.get("CNORM2_POS"), t884, t883, t882, @real.thm("SQRT_POW_2"), t881, @real.thm("REAL_POW_INV")]))
  let t879 = @bool.spec_all(thm_store.get("REAL_CDOT_SELF"))
  let t880 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(thm_store.get("REAL_OF_COMPLEX"))(t879))]))
  let t878 = @simp.rewrite_tac(@list.List([@complexes.simple_complex_arith(@term_syntax.parse_term("(x : Cart[Real, 2]) * ((y : Cart[Real, 2]) * inv(x) * x * ((z : Cart[Real, 2]) * inv((x' : Cart[Real, 2])) * inv(x'))) == y * z * (x * inv(x) * (x * (inv(x') * inv(x'))))"))]))
  let t877 = @simp.simp_tac(@list.List([@complexes.thm("CX_SQRT"), thm_store.get("CNORM2_POS"), @complexes.thm("CSQRT"), thm_store.get("CX_CNORM2")]))
  let t870 = @bool.spec_all(@complexes.thm("REAL_CX"))
  let t871 = @drule.match_mp(@complexes.thm("REAL_INV"))(t870)
  let t872 = @simp.rewrite_rule(@list.List([@complexes.thm("REAL_CNJ")]))(t871)
  let t873 = @equal.gsym(thm_store.get("cnorm2"))
  let t874 = @equal.gsym(@complexes.thm("COMPLEX_POW_2"))
  let t875 = @equal.gsym(@complexes.thm("COMPLEX_INV_MUL"))
  let t868 = @bool.spec_all(@complexes.thm("REAL_CX"))
  let t869 = @drule.match_mp(@complexes.thm("REAL_INV"))(t868)
  let t876 = rewrite_tacs(@list.List([thm_store.get("cunit"), thm_store.get("CDOT_RMUL"), thm_store.get("CVECTOR_MUL_ASSOC"), @simp.rewrite_rule(@list.List([@complexes.thm("REAL_CNJ")]))(t869), @complexes.thm("COMPLEX_MUL_AC"), t875, t874, thm_store.get("cnorm"), @trivia.thm("o_DEF"), @complexes.thm("CSQRT"), @complexes.thm("COMPLEX_ADD_LDISTRIB"), thm_store.get("cnorm2"), thm_store.get("CDOT_RMUL"), @complexes.thm("CNJ_MUL"), thm_store.get("CDOT_LMUL"), t873, t872]))
  let t866 = @equal.gsym(thm_store.get("REAL_OF_COMPLEX_MUL"))
  let t867 = @simp.simp_tac(@list.List([thm_store.get("cnorm2"), @equal.gsym(thm_store.get("REAL_OF_COMPLEX_ADD")), thm_store.get("REAL_CDOT_SELF"), @complexes.thm("REAL_ADD"), t866]))
  let t865 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("CORTHOGONAL_MUL_CLAUSES")), thm_store.get("CORTHOGONAL_RUNIT"), thm_store.get("CORTHOGONAL_PROJECTION")]))
  let t864 = @tactics.match_mp_tac(@bool.gen_all(@drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : _, ∀ y : _, (P : (_, _) -> Bool)(x, y) → (g : (_, _) -> Real)(x, y) == (f : (_, _) -> Real)(x, y)) → P((x : _), (y : _)) && ((a : Real) == f(x, y) * (z : Real) → (R : Bool)) → a == g(x, y) * z → R")))(thm_store.get("CDOT_PYTHAGOREAN"))))
  let t898 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@drule.match_mp(@meson.meson(@list.List([thm_store.get("CVECTOR_SUB_ADD")]), @term_syntax.parse_term("(∀ x : Cart[Cart[Real, 2], N], ∀ y : _, (p : (Cart[Cart[Real, 2], N], _) -> Bool)(x - (f : (Cart[Cart[Real, 2], N], _) -> Cart[Cart[Real, 2], N])(x, y), y)) → cnorm2((x : Cart[Cart[Real, 2], N])) * (z : Real) == cnorm2(x - f(x, (y : _)) + f(x, y)) * z")))(thm_store.get("CORTHOGONAL_PROJECTION"))])), t864), t865), t867), t876), t877), t878), t880), t886), t890), t891), t897])
  let t863 = @simp.asm_rewrite_tac(@list.List([thm_store.get("CNORM2_CVECTOR_ZERO"), thm_store.get("CDOT_RZERO"), @complexes.thm("COMPLEX_NORM_0"), @realarith.thm("REAL_POW_2"), @calc_int.thm("REAL_MUL_RZERO"), thm_store.get("REAL_OF_COMPLEX_CX"), thm_store.get("COLLINEAR_CVECTORS_0")]))
  let t862 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Cart[Cart[Real, 2], N]) == cvector_zero"))
  let t899 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t862), t863), @tactics.eq_tac), t898)
  thm_store.set("CDOT_CAUCHY_SCHWARZ_POW_2_EQUAL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], (pow(norm(cdot(x, y)), 2) == cnorm2(x) * cnorm2(y)) == collinear_cvectors(x, y)"), t899))
}

///|
/// CDOT_CAUCHY_SCHWARZ_EQUAL
fn step_295() -> Unit raise {
  let t901 = @simp.simp_tac(@list.List([@vectors.thm("NORM_POS_LE"), thm_store.get("CNORM_POS"), @realax.thm("REAL_LE_MUL"), @real.thm("REAL_POW_MUL"), thm_store.get("CNORM_POW_2"), thm_store.get("CDOT_CAUCHY_SCHWARZ_POW_2_EQUAL")]))
  let t900 = @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == (y : Real)) == (abs(x) == abs(y) && (real_of_num(0) <= x && real_of_num(0) <= y || x < real_of_num(0) && y < real_of_num(0)))"))
  let t902 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@real.thm("REAL_EQ_SQUARE_ABS")]))(t900)])), t901)
  thm_store.set("CDOT_CAUCHY_SCHWARZ_EQUAL", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], (norm(cdot(x, y)) == norm(x) * norm(y)) == collinear_cvectors(x, y)"), t902))
}

///|
/// CNORM_TRIANGLE
fn step_296() -> Unit raise {
  let t907 = @meson.meson_tac(@list.List([thm_store.get("CDOT_CAUCHY_SCHWARZ"), thm_store.get("RE_NORM"), @realax.thm("REAL_LE_TRANS")]))
  let t905 = @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) + (real_of_num(2) * (y : Real) + (z : Real)) <= x + (z + real_of_num(2) * (t : Real))) == (y <= t)"))
  let t906 = @simp.simp_tac(@list.List([thm_store.get("CNORM_POS"), @realarith.thm("REAL_LE_ADD"), thm_store.get("REAL_ADD_POW_2"), thm_store.get("CNORM_POW_2"), thm_store.get("cnorm2"), thm_store.get("CDOT_LADD"), thm_store.get("CDOT_RADD"), @complexes.simple_complex_arith(@term_syntax.parse_term("(x : Cart[Real, 2]) + (y : Cart[Real, 2]) + ((z : Cart[Real, 2]) + (t : Cart[Real, 2])) == x + (y + z + t)")), thm_store.get("ADD_CDOT_SYM"), thm_store.get("REAL_OF_COMPLEX_ADD"), thm_store.get("REAL_CDOT_SELF"), @complexes.thm("REAL_CX"), @complexes.thm("REAL_ADD"), thm_store.get("REAL_OF_COMPLEX_CX"), t905]))
  let t903 = @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= abs((y : Real)) && real_of_num(0) <= x && real_of_num(0) <= y → x <= y"))
  let t904 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@real.thm("REAL_LE_SQUARE_ABS")]))(t903))
  let t908 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t904), t906), t907)
  thm_store.set("CNORM_TRIANGLE", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], norm(x + y) <= norm(x) + norm(y)"), t908))
}

///|
/// REAL_ABS_SUB_CNORM
fn step_297() -> Unit raise {
  let t909 = @term_syntax.parse_term("(y : Cart[Cart[Real, 2], N]) - (x : Cart[Cart[Real, 2], N])")
  let t910 = @bool.specl(@list.List([@term_syntax.parse_term("(x : Cart[Cart[Real, 2], N])"), t909]), thm_store.get("CNORM_TRIANGLE"))
  let lemma = @simp.rewrite_rule(@list.List([thm_store.get("CVECTOR_SUB_ADD2"), @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= (y : Real) + (z : Real)) == (x - y <= z)"))]))(t910)
  let t914 = @simp.rewrite_tac(@list.List([lemma, @simp.once_rewrite_rule(@list.List([thm_store.get("CNORM_SUB")]))(lemma)]))
  let t913 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_NEG_SUB")]))
  let t912 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) <= (y : Real)) == (-y <= x)"))]))
  let t911 = @tactics.match_mp_tac(@drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : _, ∀ y : _, (P : (_, _) -> Bool)(x, y) == (Q : (_, _) -> Bool)(x, y)) → Q((x : _), (y : _)) → P(x, y)")))(@real.thm("REAL_ABS_BOUNDS")))
  let t915 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t911), t912), t913), t914)
  thm_store.set("REAL_ABS_SUB_CNORM", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Cart[Real, 2], N], ∀ y : Cart[Cart[Real, 2], N], abs(norm(x) - norm(y)) <= norm(x - y)"), t915))
}

///|
/// cvsum
fn step_298() -> Unit raise {
  thm_store.set("cvsum", @pair.new_definition(@term_syntax.parse_term("(cvsum : ((A) -> Bool, (A) -> Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])((s : (A) -> Bool), (f : (A) -> Cart[Cart[Real, 2], N])) == lambda((i : Num) => vsum(s, (x : A) => op_dollar(f(x), i)))")))
}

///|
/// csummable
fn step_299() -> Unit raise {
  thm_store.set("csummable", @pair.new_definition(@term_syntax.parse_term("(csummable : ((Num) -> Bool, (Num) -> Cart[Cart[Real, 2], N]) -> Bool)((s : (Num) -> Bool), (f : (Num) -> Cart[Cart[Real, 2], N])) == (summable(s, o(cvector_re, f)) && summable(s, o(cvector_im, f)))")))
}

///|
/// cinfsum
fn step_300() -> Unit raise {
  thm_store.set("cinfsum", @pair.new_definition(@term_syntax.parse_term("(cinfsum : ((Num) -> Bool, (Num) -> Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], N])((s : (Num) -> Bool), (f : (Num) -> Cart[Cart[Real, 2], N])) == vector_to_cvector(infsum(s, (x : Num) => cvector_re(f(x)))) + cvector_mul(ii, vector_to_cvector(infsum(s, (x : Num) => cvector_im(f(x)))))")))
}

///|
/// CSUMMABLE_FLATTEN_CVECTOR
fn step_301() -> Unit raise {
  let t931 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX"), @trivia.thm("o_DEF"), @cart.thm("PASTECART_FST_SND")]))
  let t930 = @tactics.exists_tac(@term_syntax.parse_term("fstcart((l : Cart[Real, Finite_sum[N, N]]))"))
  let t929 = @tactics.exists_tac(@term_syntax.parse_term("o(cvector_re, (f : (Num) -> Cart[Cart[Real, 2], N]))"))
  let t926 = @bool.spec_all(thm_store.get("SUMS_PASTECART"))
  let t925 = @term_syntax.parse_type("M")
  let t927 = @kernel.inst_type(@list.List([(@term_syntax.parse_type("N"), t925)]), t926)
  let t928 = @tactics.match_mp_tac(@bool.gen_all(@drule.match_mp(@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool)) == (r : Bool) → r → q")))(t927)))
  let t932 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("sndcart((l : Cart[Real, Finite_sum[N, N]]))")), t928), t929), t930), t931)
  let t924 = @simp.asm_rewrite_tac(@list.List([@class.thm("ETA_AX"), @trivia.thm("o_DEF"), @cart.thm("PASTECART_FST_SND")]))
  let t923 = @tactics.exists_tac(@term_syntax.parse_term("sndcart((l : Cart[Real, Finite_sum[N, N]]))"))
  let t922 = @tactics.exists_tac(@term_syntax.parse_term("o(cvector_im, (f : (Num) -> Cart[Cart[Real, 2], N]))"))
  let t919 = @bool.spec_all(thm_store.get("SUMS_PASTECART"))
  let t918 = @term_syntax.parse_type("M")
  let t920 = @kernel.inst_type(@list.List([(@term_syntax.parse_type("N"), t918)]), t919)
  let t921 = @tactics.match_mp_tac(@bool.gen_all(@drule.match_mp(@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool)) == (r : Bool) → r → p")))(t920)))
  let t933 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("fstcart((l : Cart[Real, Finite_sum[N, N]]))")), t921), t922), t923), t924)
  let t917 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("SUMS_PASTECART"))]))
  let t934 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("pastecart((l : Cart[Real, N]), (l' : Cart[Real, N]))")), t917), t933, t932])
  let t916 = @tactics.repeat_tac(@tactics.orelse_tac(@tactics.strip_tac, @tactics.eq_tac))
  let t935 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("csummable"), @topology.thm("summable"), thm_store.get("cvector_flatten"), @trivia.thm("o_DEF")])), t916), t934)
  thm_store.set("CSUMMABLE_FLATTEN_CVECTOR", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ f : (Num) -> Cart[Cart[Real, 2], N], csummable(s, f) == summable(s, o(cvector_flatten, f))"), t935))
}

///|
/// FLATTEN_CINFSUM
fn step_302() -> Unit raise {
  let t936 = @simp.simp_tac(@list.List([thm_store.get("cinfsum"), thm_store.get("cvector_unflatten"), thm_store.get("COMPLEX_VECTOR_TRANSPOSE"), @vectors.thm("LINEAR_FSTCART"), @vectors.thm("LINEAR_SNDCART"), thm_store.get("CSUMMABLE_FLATTEN_CVECTOR"), @equal.gsym(@topology.thm("INFSUM_LINEAR")), @trivia.thm("o_DEF"), thm_store.get("cvector_flatten"), @cart.thm("FSTCART_PASTECART"), @cart.thm("SNDCART_PASTECART")]))
  thm_store.set("FLATTEN_CINFSUM", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ f : (Num) -> Cart[Cart[Real, 2], N], csummable(s, f) → cinfsum(s, f) == cvector_unflatten(infsum(s, o(cvector_flatten, f)))"), t936))
}

///|
/// CSUMMABLE_LINEAR
fn step_303() -> Unit raise {
  let t948 = @simp.asm_simp_tac(@list.List([@equal.gsym(@trivia.thm("o_DEF"))]))
  let t949 = @tactics.then_tac(@tactics.match_mp_tac(@topology.thm("SUMMABLE_LINEAR")), t948)
  let t947 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF"), @trivia.thm("I_DEF"), @class.thm("FUN_EQ_THM")]))(thm_store.get("UNFLATTEN_FLATTEN"))]))
  let t946 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t950 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t946), t947), t949])
  let t945 = @tactics.subgoal_then(@term_syntax.parse_term("o(cvector_flatten, o((h : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], M]), (f : (Num) -> Cart[Cart[Real, 2], N]))) == ((n : Num) => o(cvector_flatten, o(h, cvector_unflatten), cvector_flatten(f(n))))"), (x944 : @kernel.Thm) => single(@simp.rewrite_tac, x944))
  let t941 = @drule.match_mp(thm_store.get("FLATTEN_CLINEAR"))
  let t943 = @tactics.pop_assum(fn(x942 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x938 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s939 = @tactics.assume_tac(x938)
      fn(x940 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s939(x940)
      }
    })(t941(x942))
  })
  let t937 = @tactics.repeat_tac(@tactics.strip_tac)
  let t951 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("CSUMMABLE_FLATTEN_CVECTOR")])), t937), t943), t945), t950)
  thm_store.set("CSUMMABLE_LINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Cart[Cart[Real, 2], N], ∀ h : (Cart[Cart[Real, 2], N]) -> Cart[Cart[Real, 2], M], ∀ s : (Num) -> Bool, csummable(s, f) && clinear(h) → csummable(s, o(h, f))"), t951))
}

///|
/// CINFSUM_LINEAR
fn step_304() -> Unit raise {
  let t971 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @simp.rewrite_rule(@list.List([@trivia.thm("o_DEF"), @trivia.thm("I_DEF"), @class.thm("FUN_EQ_THM")]))(thm_store.get("UNFLATTEN_FLATTEN"))]))
  let t972 = @tactics.then_tac(@tactics.first_assum(fn(x967 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x_1 = x967
    @tactics.first_assum(fn(x969 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x969
      @simp.rewrite_tac(@list.List([@drule.match_mp(@drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@topology.thm("INFSUM_LINEAR")))(x_1))(y)]))
    })
  }), t971)
  let t966 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@trivia.thm("o_DEF"), @trivia.thm("I_DEF"), @class.thm("FUN_EQ_THM")]))(thm_store.get("UNFLATTEN_FLATTEN"))]))
  let t965 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t973 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t965), t966), t972])
  let t964 = @tactics.subgoal_then(@term_syntax.parse_term("o(cvector_flatten, o((h : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N]), (f : (Num) -> Cart[Cart[Real, 2], M]))) == ((n : Num) => o(cvector_flatten, o(h, cvector_unflatten), o(cvector_flatten, f, n)))"), (x963 : @kernel.Thm) => single(@simp.rewrite_tac, x963))
  let t960 = @drule.match_mp(thm_store.get("FLATTEN_CLINEAR"))
  let t962 = @tactics.pop_assum(fn(x961 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x957 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s958 = @tactics.assume_tac(x957)
      fn(x959 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s958(x959)
      }
    })(t960(x961))
  })
  let t956 = @tactics.repeat_tac(@tactics.strip_tac)
  let t955 = @simp.simp_tac(@list.List([thm_store.get("FLATTEN_CINFSUM"), thm_store.get("CSUMMABLE_FLATTEN_CVECTOR")]))
  let t954 = @tactics.disch_then(fn(x952 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x952
    @tactics.mp_tac(@bool.conj(@drule.match_mp(thm_store.get("CSUMMABLE_LINEAR"))(x), x))
  })
  let t974 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t954), t955), t956), t962), t964), t973)
  thm_store.set("CINFSUM_LINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Cart[Cart[Real, 2], M], ∀ h : (Cart[Cart[Real, 2], M]) -> Cart[Cart[Real, 2], N], ∀ s : (Num) -> Bool, csummable(s, f) && clinear(h) → cinfsum(s, o(h, f)) == h(cinfsum(s, f))"), t974))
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
  step_21()
  step_22()
  step_23()
  step_24()
  step_25()
  step_26()
  step_27()
  step_28()
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
  step_126()
  step_127()
  step_128()
  step_129()
  step_130()
  step_131()
  step_132()
  step_133()
  step_134()
  step_135()
  step_136()
  step_137()
  step_138()
  step_139()
  step_140()
  step_141()
  step_142()
  step_143()
  step_144()
  step_145()
  step_146()
  step_147()
  step_148()
  step_149()
  step_150()
  step_151()
  step_152()
  step_153()
  step_154()
  step_155()
  step_156()
  step_157()
  step_158()
  step_159()
  step_160()
  step_161()
  step_162()
  step_163()
  step_164()
  step_165()
  step_166()
  step_167()
  step_168()
  step_169()
  step_170()
  step_171()
  step_172()
  step_173()
  step_174()
  step_175()
  step_176()
  step_177()
  step_178()
  step_179()
  step_180()
  step_181()
  step_182()
  step_183()
  step_184()
  step_185()
  step_186()
  step_187()
  step_188()
  step_189()
  step_190()
  step_191()
  step_192()
  step_193()
  step_194()
  step_195()
  step_196()
  step_197()
  step_198()
  step_199()
  step_200()
  step_201()
  step_202()
  step_203()
  step_204()
  step_205()
  step_206()
  step_207()
  step_208()
  step_209()
  step_210()
  step_211()
  step_212()
  step_213()
  step_214()
  step_215()
  step_216()
  step_217()
  step_218()
  step_219()
  step_220()
  step_221()
  step_222()
  step_223()
  step_224()
  step_225()
  step_226()
  step_227()
  step_228()
  step_229()
  step_230()
  step_231()
  step_232()
  step_233()
  step_234()
  step_235()
  step_236()
  step_237()
  step_238()
  step_239()
  step_240()
  step_241()
  step_242()
  step_243()
  step_244()
  step_245()
  step_246()
  step_247()
  step_248()
  step_249()
  step_250()
  step_251()
  step_252()
  step_253()
  step_254()
  step_255()
  step_256()
  step_257()
  step_258()
  step_259()
  step_260()
  step_261()
  step_262()
  step_263()
  step_264()
  step_265()
  step_266()
  step_267()
  step_268()
  step_269()
  step_270()
  step_271()
  step_272()
  step_273()
  step_274()
  step_275()
  step_276()
  step_277()
  step_278()
  step_279()
  step_280()
  step_281()
  step_282()
  step_283()
  step_284()
  step_285()
  step_286()
  step_287()
  step_288()
  step_289()
  step_290()
  step_291()
  step_292()
  step_293()
  step_294()
  step_295()
  step_296()
  step_297()
  step_298()
  step_299()
  step_300()
  step_301()
  step_302()
  step_303()
  step_304()
}
