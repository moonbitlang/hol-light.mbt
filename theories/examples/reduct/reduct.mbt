// Translated from upstream Examples/reduct.ml; edit this file directly.

///|
/// fld
fn step_1() -> Unit raise {
  fld_c.set(@pair.new_definition(@term_syntax.parse_term("(fld : ((_, _) -> Bool, _) -> Bool)((R : (_, _) -> Bool)) == {(x : _) | ∃ y : _, R(x, y) || R(y, x)}")))
}

///|
let fld_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("fld")

///|
/// `fld`
pub fn fld() -> @kernel.Thm {
  fld_c.get()
}

///|
/// NORMAL
fn step_2() -> Unit raise {
  normal_c.set(@pair.new_definition(@term_syntax.parse_term("(NORMAL : ((A, A) -> Bool, A) -> Bool)((R : (A, A) -> Bool), (x : A)) == !(∃ y : A, R(x, y))")))
}

///|
let normal_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL")

///|
/// `NORMAL`
pub fn normal() -> @kernel.Thm {
  normal_c.get()
}

///|
/// CR
fn step_3() -> Unit raise {
  cr_c.set(@pair.new_definition(@term_syntax.parse_term("(CR : ((A, A) -> Bool) -> Bool)((R : (A, A) -> Bool)) == (∀ x : A, ∀ y1 : A, ∀ y2 : A, R(x, y1) && R(x, y2) → (∃ z : A, R(y1, z) && R(y2, z)))")))
}

///|
let cr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CR")

///|
/// `CR`
pub fn cr() -> @kernel.Thm {
  cr_c.get()
}

///|
/// WCR
fn step_4() -> Unit raise {
  wcr_c.set(@pair.new_definition(@term_syntax.parse_term("(WCR : ((A, A) -> Bool) -> Bool)((R : (A, A) -> Bool)) == (∀ x : A, ∀ y1 : A, ∀ y2 : A, R(x, y1) && R(x, y2) → (∃ z : A, RTC(R, y1, z) && RTC(R, y2, z)))")))
}

///|
let wcr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WCR")

///|
/// `WCR`
pub fn wcr() -> @kernel.Thm {
  wcr_c.get()
}

///|
/// WN
fn step_5() -> Unit raise {
  wn_c.set(@pair.new_definition(@term_syntax.parse_term("(WN : ((A, A) -> Bool) -> Bool)((R : (A, A) -> Bool)) == (∀ x : A, ∃ y : A, RTC(R, x, y) && NORMAL(R, y))")))
}

///|
let wn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WN")

///|
/// `WN`
pub fn wn() -> @kernel.Thm {
  wn_c.get()
}

///|
/// SN
fn step_6() -> Unit raise {
  sn_c.set(@pair.new_definition(@term_syntax.parse_term("(SN : ((A, A) -> Bool) -> Bool)((R : (A, A) -> Bool)) == !(∃ seq : (Num) -> A, ∀ n : Num, R(seq(n), seq(SUC(n))))")))
}

///|
let sn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SN")

///|
/// `SN`
pub fn sn() -> @kernel.Thm {
  sn_c.get()
}

///|
/// TREE
fn step_7() -> Unit raise {
  tree_c.set(@pair.new_definition(@term_syntax.parse_term("(TREE : ((A, A) -> Bool) -> Bool)((R : (A, A) -> Bool)) == ((∀ y : A, !TC(R, y, y)) && (∃ a : A, IN(a, fld(R)) && (∀ y : A, IN(y, fld(R)) → y == a || TC(R, a, y) && existsunique((x : A) => R(x, y)))))")))
}

///|
let tree_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TREE")

///|
/// `TREE`
pub fn tree() -> @kernel.Thm {
  tree_c.get()
}

///|
/// LF
fn step_8() -> Unit raise {
  lf_c.set(@pair.new_definition(@term_syntax.parse_term("(LF : ((A, A) -> Bool) -> Bool)((R : (A, A) -> Bool)) == (∀ x : A, FINITE({(y : A) | R(x, y)}))")))
}

///|
let lf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LF")

///|
/// `LF`
pub fn lf() -> @kernel.Thm {
  lf_c.get()
}

///|
/// SN_WF
fn step_9() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([sn(), @wf.wf_dchain(), @rstc.inv()]))
  sn_wf_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, SN(R) == WF(INV(R))"), t1))
}

///|
let sn_wf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SN_WF")

///|
/// `SN_WF`
pub fn sn_wf() -> @kernel.Thm {
  sn_wf_c.get()
}

///|
/// SN_PRESERVE
fn step_10() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([]))
  let t3 = @tactics.then_tac(@simp.rewrite_tac(@list.List([sn_wf(), @wf.wf(), @rstc.inv()])), t2)
  sn_preserve_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, SN(R) == (∀ P : (A) -> Bool, (∀ x : A, P(x) → (∃ y : A, P(y) && R(x, y))) → !(∃ x : A, P(x)))"), t3))
}

///|
let sn_preserve_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SN_PRESERVE")

///|
/// `SN_PRESERVE`
pub fn sn_preserve() -> @kernel.Thm {
  sn_preserve_c.get()
}

///|
/// SN_NOETHERIAN
fn step_11() -> Unit raise {
  let t4 = @simp.rewrite_tac(@list.List([@wf.wf_ind(), sn_wf(), @rstc.inv()]))
  sn_noetherian_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, SN(R) == (∀ P : (A) -> Bool, (∀ x : A, (∀ y : A, R(x, y) → P(y)) → P(x)) → (∀ x : A, P(x)))"), t4))
}

///|
let sn_noetherian_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SN_NOETHERIAN")

///|
/// `SN_NOETHERIAN`
pub fn sn_noetherian() -> @kernel.Thm {
  sn_noetherian_c.get()
}

///|
/// NORMAL_TC
fn step_12() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([@rstc.tc_cases_r(), @rstc.tc_inc()]))
  let t6 = @tactics.then_tac(@simp.rewrite_tac(@list.List([normal()])), t5)
  normal_tc_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, NORMAL(TC(R), (x : A)) == NORMAL(R, x)"), t6))
}

///|
let normal_tc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_TC")

///|
/// `NORMAL_TC`
pub fn normal_tc() -> @kernel.Thm {
  normal_tc_c.get()
}

///|
/// NORMAL_RTC
fn step_13() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([]))
  let t7 = @simp.rewrite_tac(@list.List([normal(), @rstc.rtc(), @rstc.rc_explicit()]))
  let t9 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(normal_tc())])), t7), t8)
  normal_rtc_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, NORMAL(R, (x : A)) → (∀ y : A, RTC(R, x, y) == (x == y))"), t9))
}

///|
let normal_rtc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORMAL_RTC")

///|
/// `NORMAL_RTC`
pub fn normal_rtc() -> @kernel.Thm {
  normal_rtc_c.get()
}

///|
/// WN_TC
fn step_14() -> Unit raise {
  let t10 = @simp.rewrite_tac(@list.List([wn(), normal_tc(), @rstc.rtc(), @rstc.tc_idemp()]))
  wn_tc_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, WN(TC(R)) == WN(R)"), t10))
}

///|
let wn_tc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("WN_TC")

///|
/// `WN_TC`
pub fn wn_tc() -> @kernel.Thm {
  wn_tc_c.get()
}

///|
/// SN_TC
fn step_15() -> Unit raise {
  let t11 = @tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([sn_wf(), @equal.gsym(@rstc.tc_inv()), @rstc.wf_tc()])))
  sn_tc_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, SN(TC(R)) == SN(R)"), t11))
}

///|
let sn_tc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SN_TC")

///|
/// `SN_TC`
pub fn sn_tc() -> @kernel.Thm {
  sn_tc_c.get()
}

///|
/// SN_WN
fn step_16() -> Unit raise {
  let t21 = @meson.meson_tac(@list.List([@rstc.rtc_refl(), @rstc.rtc_trans_l()]))
  let t20 = @simp.rewrite_tac(@list.List([@rstc.inv(), normal()]))
  let t16 = @term_syntax.parse_term("(y : A) => RTC((R : (A, A) -> Bool), (a : A), y)")
  let t19 = @tactics.pop_assum(fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s14 = @tactics.mp_tac(x13)
      fn(x15 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s14(x15)
      }
    })(((x17 : @kernel.Thm) => @bool.spec(t16, x17))(x18))
  })
  let t12 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : A)"))
  let t22 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([sn_wf(), @wf.wf(), wn()]))), @tactics.disch_tac), t12), t19), t20), t21)
  sn_wn_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, SN(R) → WN(R)"), t22))
}

///|
let sn_wn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SN_WN")

///|
/// `SN_WN`
pub fn sn_wn() -> @kernel.Thm {
  sn_wn_c.get()
}

///|
/// RC_CR
fn step_17() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([]))
  let t24 = @tactics.then_tac(@simp.rewrite_tac(@list.List([cr(), @rstc.rc_explicit()])), t23)
  rc_cr_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, CR(R) → CR(RC(R))"), t24))
}

///|
let rc_cr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RC_CR")

///|
/// `RC_CR`
pub fn rc_cr() -> @kernel.Thm {
  rc_cr_c.get()
}

///|
/// STRIP_LEMMA
fn step_18() -> Unit raise {
  let t28 = @meson.asm_meson_tac(@list.List([@rstc.tc_inc(), @rstc.tc_trans()]))
  let t27 = @tactics.match_mp_tac(@rstc.tc_induct())
  let t26 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.right_imp_forall_thm())]))
  let t25 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) → (c : Bool)) == (a → b → c)"))]))
  let t29 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t25), t26), t27), t28)
  strip_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ S : (A, A) -> Bool, (∀ x : A, ∀ y1 : A, ∀ y2 : A, R(x, y1) && S(x, y2) → (∃ z : A, S(y1, z) && R(y2, z))) → (∀ x : A, ∀ y1 : A, ∀ y2 : A, TC(R, x, y1) && S(x, y2) → (∃ z : A, S(y1, z) && TC(R, y2, z)))"), t29))
}

///|
let strip_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STRIP_LEMMA")

///|
/// `STRIP_LEMMA`
pub fn strip_lemma() -> @kernel.Thm {
  strip_lemma_c.get()
}

///|
/// TC_CR
fn step_19() -> Unit raise {
  let t34 = @simp.asm_rewrite_tac(@list.List([]))
  let t33 = @rstc.rule_induct_tac(strip_lemma())
  let t32 = @simp.once_rewrite_tac(@list.List([@theorems.conj_sym()]))
  let t31 = @tactics.repeat_tac(@tactics.gen_tac)
  let t30 = @tactics.match_mp_tac(strip_lemma())
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([cr()]))), @tactics.disch_tac), t30), t31), t32), t33), t34)
  tc_cr_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, CR(R) → CR(TC(R))"), t35))
}

///|
let tc_cr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TC_CR")

///|
/// `TC_CR`
pub fn tc_cr() -> @kernel.Thm {
  tc_cr_c.get()
}

///|
/// RTC_CR
fn step_20() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([rc_cr(), tc_cr()]))
  let t37 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@rstc.rtc()])), t36)
  rtc_cr_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, CR(R) → CR(RTC(R))"), t37))
}

///|
let rtc_cr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RTC_CR")

///|
/// `RTC_CR`
pub fn rtc_cr() -> @kernel.Thm {
  rtc_cr_c.get()
}

///|
/// STC_CR
fn step_21() -> Unit raise {
  let t39 = @meson.meson_tac(@list.List([@rstc.rstc_inc_rtc(), @rstc.rstc_sym(), @rstc.rstc_trans()]))
  let t38 = @meson.asm_meson_tac(@list.List([@rstc.rtc_refl(), @rstc.rtc_inc(), @rstc.rtc_trans()]))
  let t40 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@rstc.rstc_induct())), t38), t39])
  let t41 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([cr()]))), @tactics.eq_tac), t40)
  stc_cr_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, CR(RTC(R)) == (∀ x : A, ∀ y : A, RSTC(R, x, y) → (∃ z : A, RTC(R, x, z) && RTC(R, y, z)))"), t41))
}

///|
let stc_cr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("STC_CR")

///|
/// `STC_CR`
pub fn stc_cr() -> @kernel.Thm {
  stc_cr_c.get()
}

///|
/// NORM_CR
fn step_22() -> Unit raise {
  let t42 = @meson.asm_meson_tac(@list.List([@rstc.rtc_trans()]))
  let t43 = @list.List([@meson.meson_tac(@list.List([normal_rtc()])), t42])
  let t44 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([cr(), wn()]))), @tactics.disch_tac), @tactics.eq_tac), t43)
  norm_cr_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, WN(R) → CR(RTC(R)) == (∀ x : A, ∀ y1 : A, ∀ y2 : A, RTC(R, x, y1) && NORMAL(R, y1) && RTC(R, x, y2) && NORMAL(R, y2) → y1 == y2)"), t44))
}

///|
let norm_cr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NORM_CR")

///|
/// `NORM_CR`
pub fn norm_cr() -> @kernel.Thm {
  norm_cr_c.get()
}

///|
/// CR_NORM
fn step_23() -> Unit raise {
  let t50 = @simp.rewrite_tac(@list.List([@theorems.conj_assoc()]))
  let t49 = @tactics.disch_then(fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x47
    @simp.rewrite_tac(@list.List([@drule.match_mp(norm_cr())(th)]))
  })
  let t46 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == (c : Bool)) → (a && b) == (a && c)")))
  let t45 = @simp.rewrite_tac(@list.List([@theorems.forall_and_thm(), @equal.gsym(wn())]))
  let t51 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@theorems.exists_unique_thm()]))), t45), t46), t49), t50)
  cr_norm_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, (WN(R) && CR(RTC(R))) == (∀ x : A, existsunique((y : A) => RTC(R, x, y) && NORMAL(R, y)))"), t51))
}

///|
let cr_norm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CR_NORM")

///|
/// `CR_NORM`
pub fn cr_norm() -> @kernel.Thm {
  cr_norm_c.get()
}

///|
/// NEWMAN_LEMMA
fn step_24() -> Unit raise {
  let t99 = @meson.asm_meson_tac(@list.List([@rstc.rtc_trans()]))
  let t96 = @simp.gen_rewrite_rule(fn(x95 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x95
  }, @list.List([wcr()]))
  let t98 = @tactics.first_assum(fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s93 = @tactics.mp_tac(x92)
      fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s93(x94)
      }
    })(t96(x97))
  })
  let t89 = @meson.asm_meson_tac(@list.List([normal()]))
  let t90 = @meson.asm_meson_tac(@list.List([normal()]))
  let t91 = @list.List([@meson.asm_meson_tac(@list.List([])), t90, t89, @tactics.all_tac])
  let t86 = @term_syntax.parse_term("(z1 : A)")
  let t88 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s84 = @tactics.assume_tac(x83)
    fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s84(x85)
    }
  }, (x87 : @kernel.Thm) => @tactics.x_choose_tac(t86, x87)))
  let t80 = @term_syntax.parse_term("(z2 : A)")
  let t82 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s78 = @tactics.assume_tac(x77)
    fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s78(x79)
    }
  }, (x81 : @kernel.Thm) => @tactics.x_choose_tac(t80, x81)))
  let t76 = @simp.once_rewrite_tac(@list.List([@rstc.rtc_cases_r()]))
  let t74 = @term_syntax.parse_term("RTC((R : (A, A) -> Bool), (x : A), (y2 : A))")
  let t75 = @tactics.map_every(fn(x71 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s72 = @tactics.undisch_tac(x71)
    fn(x73 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s72(x73)
    }
  }, @list.List([@term_syntax.parse_term("RTC((R : (A, A) -> Bool), (x : A), (y1 : A))"), t74]))
  let t70 = @tactics.repeat_tac(@tactics.strip_tac)
  let t69 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t68 = @simp.rewrite_tac(@list.List([@rstc.inv()]))
  let t65 = @simp.rewrite_rule(@list.List([@wf.wf_ind(), sn_wf()]))
  let t67 = @tactics.first_assum(fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t65(x66))
  })
  let t64 = @tactics.disch_then(fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x62
    @simp.rewrite_tac(@list.List([@drule.match_mp(norm_cr())(th_1)]))
  })
  let t61 = @tactics.disch_then(fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x58
    let t60 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.assume_tac(@simp.rewrite_rule(@list.List([wn()]))(th)), t60)
  })
  let t55 = @drule.match_mp(sn_wn())
  let t57 = @tactics.first_assum(fn(x56 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x52 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s53 = @tactics.mp_tac(x52)
      fn(x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s53(x54)
      }
    })(t55(x56))
  })
  let t100 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t57), t61), t64), t67), t68), t69), t70), t75), t76), t82), t88), t91), t98), t99)
  newman_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, SN(R) && WCR(R) → CR(RTC(R))"), t100))
}

///|
let newman_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEWMAN_LEMMA")

///|
/// `NEWMAN_LEMMA`
pub fn newman_lemma() -> @kernel.Thm {
  newman_lemma_c.get()
}

///|
/// LF_TC_FINITE
fn step_25() -> Unit raise {
  let t130 = @tactics.first_assum(fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s128 = @tactics.accept_tac(x127)
    fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s128(x129)
    }
  })
  let t126 = @tactics.first_assum(@tactics.match_mp_tac)
  let t125 = @simp.asm_rewrite_tac(@list.List([]))
  let t124 = @simp.rewrite_tac(@list.List([]))
  let t131 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x121 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s122 = @equal.land_conv(x121)
    fn(x123 : @kernel.Term) -> @kernel.Thm raise {
      s122(x123)
    }
  }, @list.List([@sets.in_elim_thm()]))), t124), @tactics.strip_tac), t125), t126), t130)
  let t120 = @simp.rewrite_tac(@list.List([@sets.in_(), @sets.in_elim_thm()]))
  let t119 = @simp.asm_rewrite_tac(@list.List([]))
  let t118 = @term_syntax.parse_term("{(z : A) | (R : (A, A) -> Bool)((x : A), z)}")
  let t132 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(z : A) => {(y : A) | TC((R : (A, A) -> Bool), z, y)}"), t118]), @sets.finite_image_expand())), t119), t120), t131])
  let t117 = @simp.asm_rewrite_tac(@list.List([@sets.finite_union(), @sets.finite_unions()]))
  let t115 = @meson.asm_meson_tac(@list.List([]))
  let t114 = @simp.asm_rewrite_tac(@list.List([]))
  let t113 = @simp.gen_rewrite_tac(fn(x110 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s111 = @equal.land_conv(x110)
    fn(x112 : @kernel.Term) -> @kernel.Thm raise {
      s111(x112)
    }
  }, @list.List([@rstc.tc_cases_r()]))
  let t109 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t108 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm()]))
  let t116 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_union(), @sets.in_unions()])), t108), t109), @tactics.gen_tac), t113), @tactics.ap_term_tac), @tactics.eq_tac), @tactics.strip_tac), t114), t115), @tactics.all_tac])
  let t107 = @tactics.subgoal_then(@term_syntax.parse_term("{(y : A) | TC((R : (A, A) -> Bool), (x : A), y)} == UNION({(y : A) | R(x, y)}, UNIONS({(s : (A) -> Bool) | ∃ z : A, R(x, z) && s == {(y : A) | TC(R, z, y)}}))"), fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s105 = @tactics.subst1_tac(x104)
    fn(x106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s105(x106)
    }
  })
  let t101 = @simp.rewrite_rule(@list.List([@wf.wf_ind(), sn_wf(), @rstc.inv()]))
  let t103 = @tactics.first_assum(fn(x102 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t101(x102))
  })
  let t133 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([lf()]))), @tactics.strip_tac), t103), @tactics.gen_tac), @tactics.disch_tac), t107), t116), t117), @tactics.conj_tac), t132)
  lf_tc_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, LF(R) && SN(R) → (∀ x : A, FINITE({(y : A) | TC(R, x, y)}))"), t133))
}

///|
let lf_tc_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LF_TC_FINITE")

///|
/// `LF_TC_FINITE`
pub fn lf_tc_finite() -> @kernel.Thm {
  lf_tc_finite_c.get()
}

///|
/// SN_NOLOOP
fn step_26() -> Unit raise {
  let t148 = @meson.meson_tac(@list.List([]))
  let t147 = @simp.rewrite_tac(@list.List([]))
  let t143 = @term_syntax.parse_term("(x : A) => x == (z : A)")
  let t146 = @tactics.disch_then(fn(x145 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s141 = @tactics.mp_tac(x140)
      fn(x142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s141(x142)
      }
    })(((x144 : @kernel.Thm) => @bool.spec(t143, x144))(x145))
  })
  let t139 = @tactics.disch_then(fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x137
    @tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(th))
  })
  let t136 = @simp.rewrite_tac(@list.List([sn_wf(), @rstc.inv(), @wf.wf()]))
  let t134 = @term_syntax.parse_term("(R : (A, A) -> Bool)")
  let t135 = @tactics.spec_tac(@term_syntax.parse_term("TC((R : (A, A) -> Bool))"), t134)
  let t149 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(sn_tc())]))), t135), @tactics.gen_tac), t136), t139), t146), t147), t148)
  sn_noloop_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, SN(R) → (∀ z : A, !TC(R, z, z))"), t149))
}

///|
let sn_noloop_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SN_NOLOOP")

///|
/// `SN_NOLOOP`
pub fn sn_noloop() -> @kernel.Thm {
  sn_noloop_c.get()
}

///|
/// RELPOW_RTC
fn step_27() -> Unit raise {
  let t151 = @meson.asm_meson_tac(@list.List([@rstc.rtc_refl(), @rstc.rtc_trans_l()]))
  let t150 = @simp.rewrite_tac(@list.List([@rstc.relpow()]))
  let t152 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t150), t151)
  relpow_rtc_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ n : Num, ∀ x : A, ∀ y : A, RELPOW(n, R, x, y) → RTC(R, x, y)"), t152))
}

///|
let relpow_rtc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RELPOW_RTC")

///|
/// `RELPOW_RTC`
pub fn relpow_rtc() -> @kernel.Thm {
  relpow_rtc_c.get()
}

///|
/// RTC_TC_LEMMA
fn step_28() -> Unit raise {
  let t153 = @simp.rewrite_tac(@list.List([@rstc.rtc(), @rstc.rc_explicit(), @theorems.disj_aci(), @theorems.eq_sym_eq()]))
  let t154 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm(), @sets.in_insert()])), t153)
  rtc_tc_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, {(y : A) | RTC(R, x, y)} == INSERT(x, {(y : A) | TC(R, x, y)})"), t154))
}

///|
let rtc_tc_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("RTC_TC_LEMMA")

///|
/// `RTC_TC_LEMMA`
pub fn rtc_tc_lemma() -> @kernel.Thm {
  rtc_tc_lemma_c.get()
}

///|
/// HAS_SIZE_SUBSET
fn step_29() -> Unit raise {
  let t155 = @meson.meson_tac(@list.List([@sets.card_subset()]))
  let t156 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.has_size()])), t155)
  has_size_subset_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) && SUBSET(s, t) → m <= n"), t156))
}

///|
let has_size_subset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HAS_SIZE_SUBSET")

///|
/// `HAS_SIZE_SUBSET`
pub fn has_size_subset() -> @kernel.Thm {
  has_size_subset_c.get()
}

///|
/// FC_FINITE_BOUND_LEMMA
fn step_30() -> Unit raise {
  let t231 = @tactics.undisch_tac(@term_syntax.parse_term("SUC((q : Num) + SUC(SUC((d : Num)))) <= (m : Num)"))
  let t230 = @tactics.first_assum(@tactics.match_mp_tac)
  let t229 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@arith.add_clauses()]))])
  let t228 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Num) -> A)((q : Num) + SUC((d : Num)))"))
  let t232 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@rstc.tc_trans_l())), t228), @tactics.conj_tac), t229), t230), t231), @int.arith_tac)
  let t227 = @tactics.undisch_tac(@term_syntax.parse_term("SUC(SUC((q : Num))) <= (m : Num)"))
  let t226 = @tactics.first_assum(@tactics.match_mp_tac)
  let t225 = @tactics.match_mp_tac(@rstc.tc_inc())
  let t233 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.add_clauses()])), @tactics.disch_tac), t225), t226), t227), @int.arith_tac), t232])
  let t223 = @term_syntax.parse_term("(d : Num)")
  let t224 = @tactics.spec_tac(@term_syntax.parse_term("(d : Num)"), t223)
  let t222 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Num)"))(fn(x219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s220 = @tactics.subst1_tac(x219)
    fn(x221 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s220(x221)
    }
  }))
  let t218 = @simp.rewrite_tac(@list.List([@arith.lt_exists()]))
  let t217 = @tactics.undisch_tac(@term_syntax.parse_term("(q : Num) < (p : Num)"))
  let t216 = @tactics.undisch_tac(@term_syntax.parse_term("SUC((p : Num)) <= (m : Num)"))
  let t215 = @tactics.subgoal_then(@term_syntax.parse_term("TC((R : (A, A) -> Bool), (f : (Num) -> A)((q : Num)), f((p : Num)))"), fn(x213 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x213
    @meson.asm_meson_tac(@list.List([th_2]))
  })
  let t212 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s207 = @tactics.assume_tac(x206)
    fn(x208 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s207(x208)
    }
  }, fn(x209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s210 = @tactics.mp_tac(x209)
    fn(x211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s210(x211)
    }
  }))
  let t205 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Num)"))
  let t204 = @simp.rewrite_tac(@list.List([@sets.in_elim_thm(), @class.not_exists_thm()]))
  let t203 = @tactics.conv_tac(@class.contrapos_conv)
  let t202 = @tactics.undisch_tac(@term_syntax.parse_term("IN((f : (Num) -> A)((p : Num)), {(z : A) | ∃ i : Num, i < p && z == f(i)})"))
  let t201 = @simp.asm_rewrite_tac(@list.List([@sets.finite_insert()]))
  let t200 = @tactics.first_assum(fn(x198 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x198
    @simp.rewrite_tac(@list.List([@drule.match_mp(@bool.conjunct2(@sets.card_clauses()))(th_1)]))
  })
  let t197 = @simp.rewrite_tac(@list.List([@sets.has_size()]))
  let t195 = @tactics.undisch_tac(@term_syntax.parse_term("SUC((p : Num)) <= (m : Num)"))
  let t196 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(@tactics.match_mp_tac), t195), @int.arith_tac), @tactics.all_tac])
  let t194 = @tactics.subgoal_then(@term_syntax.parse_term("HAS_SIZE({(z : A) | ∃ i : Num, i < (p : Num) && z == (f : (Num) -> A)(i)}, p)"), fn(x191 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s192 = @tactics.mp_tac(x191)
    fn(x193 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s192(x193)
    }
  })
  let t190 = @simp.rewrite_tac(@list.List([@sets.has_size(), @sets.card_clauses(), @nums.suc_inj()]))
  let t188 = @meson.meson_tac(@list.List([]))
  let t187 = @simp.rewrite_tac(@list.List([@arith.lt()]))
  let t189 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_insert(), @sets.in_elim_thm()])), t187), t188), @tactics.all_tac])
  let t186 = @tactics.subgoal_then(@term_syntax.parse_term("{(z : A) | ∃ i : Num, i < SUC((p : Num)) && z == (f : (Num) -> A)(i)} == INSERT(f(p), {(z : A) | ∃ i : Num, i < p && z == f(i)})"), fn(x183 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s184 = @tactics.subst1_tac(x183)
    fn(x185 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s184(x185)
    }
  })
  let t182 = @list.List([@simp.rewrite_tac(@list.List([@sets.has_size_0(), @sets.extension(), @sets.not_in_empty(), @sets.in_elim_thm(), @arith.lt()])), @tactics.all_tac])
  let t180 = @simp.asm_rewrite_tac(@list.List([]))
  let t179 = @tactics.exists_tac(@term_syntax.parse_term("{(y : A) | RTC((R : (A, A) -> Bool), (x : A), y)}"))
  let t178 = @tactics.exists_tac(@term_syntax.parse_term("{(z : A) | ∃ i : Num, i < (m : Num) && z == (f : (Num) -> A)(i)}"))
  let t181 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(has_size_subset()), t178), t179), t180)])
  let t177 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Num, p <= (m : Num) → HAS_SIZE({(z : A) | ∃ i : Num, i < p && z == (f : (Num) -> A)(i)}, p)"), fn(x174 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x174
    let t176 = @bool.spec(@term_syntax.parse_term("(m : Num)"), @arith.le_refl())
    @tactics.assume_tac(@drule.match_mp(th)(t176))
  })
  let t172 = @meson.asm_meson_tac(@list.List([relpow_rtc(), @arith.lt_imp_le()]))
  let t173 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @sets.in_elim_thm()])), t172), @tactics.all_tac])
  let t171 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET({(z : A) | ∃ i : Num, i < (m : Num) && z == (f : (Num) -> A)(i)}, {(y : A) | RTC((R : (A, A) -> Bool), (x : A), y)})"), fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s169 = @tactics.assume_tac(x168)
    fn(x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s169(x170)
    }
  })
  let t166 = @meson.asm_meson_tac(@list.List([@arith.lt_imp_le()]))
  let t165 = @simp.rewrite_tac(@list.List([@arith.le_suc_lt()]))
  let t167 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@rstc.relpow()]))), t165), t166), @tactics.all_tac])
  let t164 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, i <= (m : Num) → RELPOW(i, (R : (A, A) -> Bool), (x : A), (f : (Num) -> A)(i))"), fn(x161 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s162 = @tactics.assume_tac(x161)
    fn(x163 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s162(x163)
    }
  })
  let t157 = @simp.rewrite_rule(@list.List([@rstc.relpow_sequence()]))
  let t158 = @tactics.x_choose_then(@term_syntax.parse_term("(f : (Num) -> A)"))(@tactics.strip_assume_tac)
  let t160 = @tactics.first_assum(fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t158(t157(x159))
  })
  let t234 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t160), t164), t167), t171), t173), t177), t181), @nums.induct_tac), @tactics.disch_tac), t182), t186), t189), t190), t194), t196), t197), @tactics.strip_tac), t200), @class.cond_cases_tac), t201), t202), t203), @tactics.disch_tac), t204), t205), t212), t215), t216), t217), t218), t222), t224), @nums.induct_tac), t233)
  fc_finite_bound_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ z : A, !TC(R, z, z)) → (∀ n : Num, HAS_SIZE({(y : A) | RTC(R, (x : A), y)}, n) → (∀ m : Num, ∀ y : A, RELPOW(m, R, x, y) → m <= n))"), t234))
}

///|
let fc_finite_bound_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FC_FINITE_BOUND_LEMMA")

///|
/// `FC_FINITE_BOUND_LEMMA`
pub fn fc_finite_bound_lemma() -> @kernel.Thm {
  fc_finite_bound_lemma_c.get()
}

///|
/// FC_FINITE_BOUND
fn step_31() -> Unit raise {
  let t246 = @simp.asm_rewrite_tac(@list.List([@sets.has_size()]))
  let t243 = @drule.match_mp(fc_finite_bound_lemma())
  let t245 = @tactics.first_assum(fn(x244 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t243(x244))
  })
  let t242 = @tactics.exists_tac(@term_syntax.parse_term("CARD({(y : A) | RTC((R : (A, A) -> Bool), (x : A), y)})"))
  let t241 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x235 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s236 = @tactics.mp_tac(x235)
    fn(x237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s236(x237)
    }
  }, fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s239 = @tactics.assume_tac(x238)
    fn(x240 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s239(x240)
    }
  }))
  let t247 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t241), @tactics.disch_tac), t242), t245), t246)
  fc_finite_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, ∀ x : A, FINITE({(y : A) | RTC(R, x, y)}) && (∀ z : A, !TC(R, z, z)) → (∃ N : Num, ∀ n : Num, ∀ y : A, RELPOW(n, R, x, y) → n <= N)"), t247))
}

///|
let fc_finite_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FC_FINITE_BOUND")

///|
/// `FC_FINITE_BOUND`
pub fn fc_finite_bound() -> @kernel.Thm {
  fc_finite_bound_c.get()
}

///|
/// BOUND_SN
fn step_32() -> Unit raise {
  let t272 = @meson.asm_meson_tac(@list.List([]))
  let t271 = @simp.asm_rewrite_tac(@list.List([@rstc.relpow()]))
  let t270 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, RELPOW(n, (R : (A, A) -> Bool), (f : (Num) -> A)(0), f(n))"), fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x268
    @simp.rewrite_tac(@list.List([th]))
  })
  let t267 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.not_lt()), @arith.lt()]))
  let t262 = @term_syntax.parse_term("(f : (Num) -> A)(SUC((N : Num)))")
  let t263 = @list.List([@term_syntax.parse_term("SUC((N : Num))"), t262])
  let t266 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s260 = @tactics.mp_tac(x259)
      fn(x261 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s260(x261)
      }
    })(((x264 : @kernel.Thm) => @bool.specl(t263, x264))(x265))
  }))
  let t255 = @term_syntax.parse_term("(f : (Num) -> A)(0)")
  let t258 = @tactics.first_x_assum(fn(x257 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x252 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s253 = @tactics.mp_tac(x252)
      fn(x254 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s253(x254)
      }
    })(((x256 : @kernel.Thm) => @bool.spec(t255, x256))(x257))
  })
  let t249 = @term_syntax.parse_term("(f : (Num) -> A)")
  let t251 = @tactics.disch_then((x250 : @kernel.Thm) => @tactics.x_choose_tac(t249, x250))
  let t248 = @simp.rewrite_tac(@list.List([sn_wf(), @wf.wf_dchain(), @rstc.inv()]))
  let t273 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t248), t251), t258), t266), t267), t270), @nums.induct_tac), t271), t272)
  bound_sn_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, (∀ x : A, ∃ N : Num, ∀ n : Num, ∀ y : A, RELPOW(n, R, x, y) → n <= N) → SN(R)"), t273))
}

///|
let bound_sn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("BOUND_SN")

///|
/// `BOUND_SN`
pub fn bound_sn() -> @kernel.Thm {
  bound_sn_c.get()
}

///|
/// LF_SN_BOUND
fn step_33() -> Unit raise {
  let t280 = @simp.asm_rewrite_tac(@list.List([]))
  let t281 = @tactics.then_tac(@tactics.match_mp_tac(sn_noloop()), t280)
  let t279 = @simp.asm_rewrite_tac(@list.List([]))
  let t278 = @tactics.match_mp_tac(lf_tc_finite())
  let t277 = @simp.rewrite_tac(@list.List([rtc_tc_lemma(), @sets.finite_insert()]))
  let t276 = @term_syntax.parse_term("(x : A)")
  let t282 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.spec_tac(@term_syntax.parse_term("(x : A)"), t276), t277), t278), t279), t281])
  let t275 = @tactics.match_mp_tac(fc_finite_bound())
  let t274 = @simp.rewrite_tac(@list.List([bound_sn()]))
  let t283 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), @tactics.eq_tac), t274), @tactics.disch_tac), @tactics.gen_tac), t275), @tactics.conj_tac), t282)
  lf_sn_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, LF(R) → SN(R) == (∀ x : A, ∃ N : Num, ∀ n : Num, ∀ y : A, RELPOW(n, R, x, y) → n <= N)"), t283))
}

///|
let lf_sn_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LF_SN_BOUND")

///|
/// `LF_SN_BOUND`
pub fn lf_sn_bound() -> @kernel.Thm {
  lf_sn_bound_c.get()
}

///|
/// TREE_FLD
fn step_34() -> Unit raise {
  let t301 = @sets.set_tac(@list.List([]))
  let t300 = @simp.rewrite_tac(@list.List([fld()]))
  let t299 = @tactics.repeat_tac(@tactics.pop_assum(fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s297 = @tactics.mp_tac(x296)
    fn(x298 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s297(x298)
    }
  }))
  let t302 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@rstc.rtc_cases_l()])), t299), t300), t301)
  let t295 = @meson.meson_tac(@list.List([]))
  let t294 = @simp.rewrite_tac(@list.List([@rstc.rtc(), @rstc.rc_explicit()]))
  let t303 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.ante_res_then(fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s292 = @tactics.mp_tac(x291)
    fn(x293 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s292(x293)
    }
  })), t294), t295), t302])
  let t290 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t289 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()]))
  let t288 = @tactics.exists_tac(@term_syntax.parse_term("(a : A)"))
  let t287 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s285 = @tactics.assume_tac(x284)
    fn(x286 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s285(x286)
    }
  }, @tactics.x_choose_then(@term_syntax.parse_term("(a : A)"))(@tactics.strip_assume_tac)))
  let t304 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([tree()]))), t287), t288), t289), t290), @tactics.eq_tac), t303)
  tree_fld_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, TREE(R) → (∃ a : A, fld(R) == {(y : A) | RTC(R, a, y)})"), t304))
}

///|
let tree_fld_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TREE_FLD")

///|
/// `TREE_FLD`
pub fn tree_fld() -> @kernel.Thm {
  tree_fld_c.get()
}

///|
/// KOENIG_LEMMA
fn step_35() -> Unit raise {
  let t319 = @simp.asm_rewrite_tac(@list.List([]))
  let t318 = @tactics.match_mp_tac(lf_tc_finite())
  let t316 = @term_syntax.parse_term("(a : A)")
  let t317 = @tactics.spec_tac(@term_syntax.parse_term("(a : A)"), t316)
  let t315 = @simp.rewrite_tac(@list.List([rtc_tc_lemma(), @sets.finite_insert()]))
  let t311 = @drule.match_mp(tree_fld())
  let t312 = @tactics.x_choose_then(@term_syntax.parse_term("(a : A)"))(fn(x308 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s309 = @tactics.subst1_tac(x308)
    fn(x310 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s309(x310)
    }
  })
  let t314 = @tactics.disch_then(fn(x313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t312(t311(x313))
  })
  let t320 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(@tactics.conjuncts_then2(fn(x305 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s306 = @tactics.mp_tac(x305)
    fn(x307 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s306(x307)
    }
  }, @tactics.strip_assume_tac))), t314), t315), t317), t318), t319)
  koenig_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, TREE(R) && LF(R) && SN(R) → FINITE(fld(R))"), t320))
}

///|
let koenig_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("KOENIG_LEMMA")

///|
/// `KOENIG_LEMMA`
pub fn koenig_lemma() -> @kernel.Thm {
  koenig_lemma_c.get()
}

///|
/// JOINABLE
fn step_36() -> Unit raise {
  joinable_c.set(@pair.new_definition(@term_syntax.parse_term("(JOINABLE : ((_, _) -> Bool, _, _) -> Bool)((R : (_, _) -> Bool), (s : _), (t : _)) == (∃ u : _, RTC(R, s, u) && RTC(R, t, u))")))
}

///|
let joinable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JOINABLE")

///|
/// `JOINABLE`
pub fn joinable() -> @kernel.Thm {
  joinable_c.get()
}

///|
/// JOINABLE_REFL
fn step_37() -> Unit raise {
  let t321 = @meson.meson_tac(@list.List([@rstc.rtc_cases()]))
  let t322 = @tactics.then_tac(@simp.rewrite_tac(@list.List([joinable()])), t321)
  joinable_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (_, _) -> Bool, ∀ t : _, JOINABLE(R, t, t)"), t322))
}

///|
let joinable_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JOINABLE_REFL")

///|
/// `JOINABLE_REFL`
pub fn joinable_refl() -> @kernel.Thm {
  joinable_refl_c.get()
}

///|
/// JOINABLE_SYM
fn step_38() -> Unit raise {
  let t323 = @meson.meson_tac(@list.List([]))
  let t324 = @tactics.then_tac(@simp.rewrite_tac(@list.List([joinable()])), t323)
  joinable_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (_, _) -> Bool, ∀ s : _, ∀ t : _, JOINABLE(R, s, t) == JOINABLE(R, t, s)"), t324))
}

///|
let joinable_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JOINABLE_SYM")

///|
/// `JOINABLE_SYM`
pub fn joinable_sym() -> @kernel.Thm {
  joinable_sym_c.get()
}

///|
/// JOINABLE_TRANS_R
fn step_39() -> Unit raise {
  let t325 = @meson.meson_tac(@list.List([@rstc.rtc_cases_r()]))
  let t326 = @tactics.then_tac(@simp.rewrite_tac(@list.List([joinable()])), t325)
  joinable_trans_r_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (_, _) -> Bool, ∀ s : _, ∀ t : _, ∀ u : _, R(s, t) && JOINABLE(R, t, u) → JOINABLE(R, s, u)"), t326))
}

///|
let joinable_trans_r_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JOINABLE_TRANS_R")

///|
/// `JOINABLE_TRANS_R`
pub fn joinable_trans_r() -> @kernel.Thm {
  joinable_trans_r_c.get()
}

///|
/// CR_RSTC_JOINABLE
fn step_40() -> Unit raise {
  let t327 = @meson.asm_meson_tac(@list.List([@rstc.rstc_trans(), @rstc.rstc_sym(), @rstc.rstc_inc_rtc()]))
  let t328 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([stc_cr(), joinable()]))), t327)
  cr_rstc_joinable_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (A, A) -> Bool, CR(RTC(R)) → (∀ x : A, ∀ y : A, RSTC(R, x, y) == JOINABLE(R, x, y))"), t328))
}

///|
let cr_rstc_joinable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CR_RSTC_JOINABLE")

///|
/// `CR_RSTC_JOINABLE`
pub fn cr_rstc_joinable() -> @kernel.Thm {
  cr_rstc_joinable_c.get()
}

///|
/// JOINABLE_TRANS
fn step_41() -> Unit raise {
  let t329 = @meson.meson_tac(@list.List([@rstc.rtc_refl(), @rstc.rtc_trans(), @rstc.rtc_sym()]))
  let t330 = @tactics.then_tac(@simp.rewrite_tac(@list.List([cr(), joinable()])), t329)
  joinable_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ R : (_, _) -> Bool, CR(RTC(R)) == (∀ x : _, ∀ y : _, ∀ z : _, JOINABLE(R, x, y) && JOINABLE(R, y, z) → JOINABLE(R, x, z))"), t330))
}

///|
let joinable_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("JOINABLE_TRANS")

///|
/// `JOINABLE_TRANS`
pub fn joinable_trans() -> @kernel.Thm {
  joinable_trans_c.get()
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
}
