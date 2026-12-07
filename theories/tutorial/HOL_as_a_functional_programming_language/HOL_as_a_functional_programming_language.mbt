// Translated from upstream Tutorial/HOL_as_a_functional_programming_language.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Tutorial/HOL_as_a_functional_programming_language")

///|
/// `ite`
#derive(Eq, Compare, Hash, Debug)
pub(all) enum Ite {
  False
  True
  Atomic(Int64)
  Ite(Ite, Ite, Ite)
}

///|
/// `norm`
pub fn norm_v1(x1 : Ite) -> Ite raise {
  let e = x1
  match e {
    Ite::Ite(Ite::False, _, z) => norm_v1(z)
    Ite::Ite(Ite::True, y_1, _) => norm_v1(y_1)
    Ite::Ite(Ite::Atomic(i), y_2, z_2) => {
      let t2 = norm_v1(z_2)
      let t3 = norm_v1(y_2)
      Ite::Ite(Ite::Atomic(i), t3, t2)
    }
    Ite::Ite(Ite::Ite(u, v, w), y_3, z_3) => {
      let t4 = Ite::Ite(w, y_3, z_3)
      norm_v1(Ite::Ite(u, Ite::Ite(v, y_3, z_3), t4))
    }
    _ => e
  }
}

///|
/// `ite_INDUCT`
pub fn ite_induct() -> @kernel.Thm {
  thm_store.get("ite_INDUCT")
}

///|
/// `ite_RECURSION`
pub fn ite_recursion() -> @kernel.Thm {
  thm_store.get("ite_RECURSION")
}

///|
/// ite_INDUCT, ite_RECURSION
fn step_1() -> Unit raise {
  let (ite_induct, ite_recursion) = @ind_types.define_type("enum Ite { False; True; Atomic(Num); Ite(Ite, Ite, Ite) }")
  thm_store.set("ite_INDUCT", ite_induct)
  thm_store.set("ite_RECURSION", ite_recursion)
}

///|
/// eth
fn step_2() -> Unit raise {
  thm_store.set("eth", @define.prove_general_recursive_function_exists(@term_syntax.parse_term("∃ norm : (Ite) -> Ite, norm(False) == False && norm(True) == True && (∀ i : Num, norm(Atomic(i)) == Atomic(i)) && (∀ y : Ite, ∀ z : Ite, norm(Ite(False, y, z)) == norm(z)) && (∀ y : Ite, ∀ z : Ite, norm(Ite(True, y, z)) == norm(y)) && (∀ i : Num, ∀ y : Ite, ∀ z : Ite, norm(Ite(Atomic(i), y, z)) == Ite(Atomic(i), norm(y), norm(z))) && (∀ u : Ite, ∀ v : Ite, ∀ w : Ite, ∀ y : Ite, ∀ z : Ite, norm(Ite(Ite(u, v, w), y, z)) == norm(Ite(u, Ite(v, y, z), Ite(w, y, z))))")))
}

///|
/// `eth`
pub fn eth() -> @kernel.Thm {
  thm_store.get("eth")
}

///|
/// sizeof
fn step_3() -> Unit raise {
  thm_store.set("sizeof", @define.define_(@term_syntax.parse_term("(sizeof : (Ite) -> Num)(False) == 1 && sizeof(True) == 1 && sizeof(Atomic((i : Num))) == 1 && sizeof(Ite((x : Ite), (y : Ite), (z : Ite))) == sizeof(x) * (1 + (sizeof(y) + sizeof(z)))")))
}

///|
/// `sizeof`
pub fn sizeof_() -> @kernel.Thm {
  thm_store.get("sizeof")
}

///|
/// eth'
fn step_4() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([@wf.wf_measure(), @wf.measure_le(), @wf.measure(), sizeof_()]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("MEASURE(sizeof)")), t5), @int.arith_tac)
  let th = @tactics.prove(@lib.hd(@kernel.hyp(eth())), t6)
  thm_store.set("eth'", @bool.prove_hyp(th, eth()))
}

///|
/// `eth'`
pub fn eth_p() -> @kernel.Thm {
  thm_store.get("eth'")
}

///|
/// norm
fn step_5() -> Unit raise {
  thm_store.set("norm", @nums.new_specification(@list.List(["norm"]))(eth_p()))
}

///|
/// `norm`
pub fn norm() -> @kernel.Thm {
  thm_store.get("norm")
}

///|
/// SIZEOF_INDUCT
fn step_6() -> Unit raise {
  let t7 = @bool.ispec(@term_syntax.parse_term("sizeof"), @wf.wf_measure())
  thm_store.set("SIZEOF_INDUCT", @simp.rewrite_rule(@list.List([@wf.wf_ind(), @wf.measure()]))(t7))
}

///|
/// `SIZEOF_INDUCT`
pub fn sizeof_induct() -> @kernel.Thm {
  thm_store.get("SIZEOF_INDUCT")
}

///|
/// SIZEOF_NZ
fn step_7() -> Unit raise {
  let t8 = @simp.simp_tac(@list.List([sizeof_(), @arith.add_eq_0(), @arith.mult_eq_0(), @calc_num.arith()]))
  let t9 = @tactics.then_tac(@tactics.match_mp_tac(ite_induct()), t8)
  thm_store.set("SIZEOF_NZ", @tactics.prove(@term_syntax.parse_term("∀ e : Ite, !(sizeof(e) == 0)"), t9))
}

///|
/// `SIZEOF_NZ`
pub fn sizeof_nz() -> @kernel.Thm {
  thm_store.get("SIZEOF_NZ")
}

///|
/// ITE_INDUCT
fn step_8() -> Unit raise {
  let t28 = @simp.rewrite_tac(@list.List([@arith.mult_eq_0(), sizeof_nz()]))
  let t27 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((b : Num) == 0) && !((c : Num) == 0) → (a : Num) < b + a + c")))
  let t26 = @simp.rewrite_tac(@list.List([@arith.add_assoc(), @arith.lt_add_rcancel()]))
  let t25 = @simp.rewrite_tac(@list.List([@arith.mult_ac(), @arith.add_ac(), @arith.lt_add_lcancel()]))
  let t24 = @simp.rewrite_tac(@list.List([@arith.left_add_distrib(), @arith.right_add_distrib(), @arith.mult_clauses()]))
  let t23 = @tactics.try_tac(@int.arith_tac)
  let t22 = @simp.rewrite_tac(@list.List([sizeof_()]))
  let t21 = @tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t19 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t18 = @tactics.repeat_tac(@tactics.conj_tac)
  let t17 = @tactics.pop_assum_list(fn(x14 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let ths = x14
    let t16 = @tactics.first(@lib.mapfilter(@tactics.match_mp_tac, ths))
    @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t16)
  })
  let t13 = @tactics.match_mp_tac(ite_induct())
  let t12 = @simp.asm_rewrite_tac(@list.List([]))
  let t11 = @tactics.match_mp_tac(ite_induct())
  let t10 = @tactics.match_mp_tac(sizeof_induct())
  let t29 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t10), t11), t12), t13), t17), t18), t19), t21), t22), t23), t24), t25), t26), t27), t28)
  thm_store.set("ITE_INDUCT", @tactics.prove(@term_syntax.parse_term("∀ P : (Ite) -> Bool, P(False) && P(True) && (∀ i : Num, P(Atomic(i))) && (∀ y : Ite, ∀ z : Ite, P(z) → P(Ite(False, y, z))) && (∀ y : Ite, ∀ z : Ite, P(y) → P(Ite(True, y, z))) && (∀ i : Num, ∀ y : Ite, ∀ z : Ite, P(y) && P(z) → P(Ite(Atomic(i), y, z))) && (∀ u : Ite, ∀ v : Ite, ∀ w : Ite, ∀ x : _, ∀ y : Ite, ∀ z : Ite, P(Ite(u, Ite(v, y, z), Ite(w, y, z))) → P(Ite(Ite(u, v, w), y, z))) → (∀ e : Ite, P(e))"), t29))
}

///|
/// `ITE_INDUCT`
pub fn ite_induct_v1() -> @kernel.Thm {
  thm_store.get("ITE_INDUCT")
}

///|
/// normalized
fn step_9() -> Unit raise {
  thm_store.set("normalized", @define.define_(@term_syntax.parse_term("(normalized : (Ite) -> Bool)(False) == true && normalized(True) == true && normalized(Atomic((a : Num))) == true && normalized(Ite(False, (x : Ite), (y : Ite))) == false && normalized(Ite(True, x, y)) == false && normalized(Ite(Atomic(a), x, y)) == (normalized(x) && normalized(y)) && normalized(Ite(Ite((u : Ite), (v : Ite), (w : Ite)), x, y)) == false")))
}

///|
/// `normalized`
pub fn normalized() -> @kernel.Thm {
  thm_store.get("normalized")
}

///|
/// NORMALIZED_NORM
fn step_10() -> Unit raise {
  let t30 = @simp.rewrite_tac(@list.List([norm(), normalized()]))
  let t31 = @tactics.then_tac(@tactics.match_mp_tac(ite_induct_v1()), t30)
  thm_store.set("NORMALIZED_NORM", @tactics.prove(@term_syntax.parse_term("∀ e : Ite, normalized(norm(e))"), t31))
}

///|
/// `NORMALIZED_NORM`
pub fn normalized_norm() -> @kernel.Thm {
  thm_store.get("NORMALIZED_NORM")
}

///|
/// NORMALIZED_INDUCT
fn step_11() -> Unit raise {
  let t34 = @meson.asm_meson_tac(@list.List([normalized()]))
  let t33 = @tactics.match_mp_tac(ite_induct())
  let t32 = @simp.asm_rewrite_tac(@list.List([normalized()]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.match_mp_tac(ite_induct())), t32), t33), t34)
  thm_store.set("NORMALIZED_INDUCT", @tactics.prove(@term_syntax.parse_term("(P : (Ite) -> Bool)(False) && P(True) && (∀ i : Num, P(Atomic(i))) && (∀ i : Num, ∀ x : Ite, ∀ y : Ite, P(x) && P(y) → P(Ite(Atomic(i), x, y))) → (∀ e : Ite, normalized(e) → P(e))"), t35))
}

///|
/// `NORMALIZED_INDUCT`
pub fn normalized_induct() -> @kernel.Thm {
  thm_store.get("NORMALIZED_INDUCT")
}

///|
/// holds
fn step_12() -> Unit raise {
  thm_store.set("holds", @define.define_(@term_syntax.parse_term("(holds : ((Num) -> Bool, Ite) -> Bool)((v : (Num) -> Bool), False) == false && holds(v, True) == true && holds(v, Atomic((i : Num))) == v(i) && holds(v, Ite((b : Ite), (x : Ite), (y : Ite))) == (if holds(v, b) { holds(v, x) } else { holds(v, y) })")))
}

///|
/// `holds`
pub fn holds() -> @kernel.Thm {
  thm_store.get("holds")
}

///|
/// HOLDS_NORM
fn step_13() -> Unit raise {
  let t38 = @tactics.conv_tac(@class.taut)
  let t37 = @tactics.repeat_tac(@tactics.strip_tac)
  let t36 = @simp.simp_tac(@list.List([holds(), norm()]))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(ite_induct_v1()), t36), t37), t38)
  thm_store.set("HOLDS_NORM", @tactics.prove(@term_syntax.parse_term("∀ e : Ite, ∀ v : (Num) -> Bool, holds(v, norm(e)) == holds(v, e)"), t39))
}

///|
/// `HOLDS_NORM`
pub fn holds_norm() -> @kernel.Thm {
  thm_store.get("HOLDS_NORM")
}

///|
/// taut
fn step_14() -> Unit raise {
  thm_store.set("taut", @define.define_(@term_syntax.parse_term("(taut : ((List[Num], List[Num]), Ite) -> Bool)(((t : List[Num]), (f : List[Num])), False) == false && taut((t, f), True) == true && taut((t, f), Atomic((i : Num))) == MEM(i, t) && taut((t, f), Ite(Atomic(i), (x : Ite), (y : Ite))) == (if MEM(i, t) { taut((t, f), x) } else { if MEM(i, f) { taut((t, f), y) } else { taut((CONS(i, t), f), x) && taut((t, CONS(i, f)), y) } })")))
}

///|
/// `taut`
pub fn taut() -> @kernel.Thm {
  thm_store.get("taut")
}

///|
/// tautology
fn step_15() -> Unit raise {
  thm_store.set("tautology", @define.define_(@term_syntax.parse_term("(tautology : (Ite) -> Bool)((e : Ite)) == taut((NIL, NIL), norm(e))")))
}

///|
/// `tautology`
pub fn tautology() -> @kernel.Thm {
  thm_store.get("tautology")
}

///|
/// NORMALIZED_TAUT
fn step_16() -> Unit raise {
  let t54 = @meson.meson_tac(@list.List([]))
  let t53 = @simp.asm_rewrite_tac(@list.List([@theorems.and_forall_thm()]))
  let t51 = @meson.meson(@list.List([]), @term_syntax.parse_term("(∀ a : _, !(a == (i : _) && MEM(a, (f : List[_])))) == !MEM(i, f)"))
  let t52 = @simp.asm_simp_tac(@list.List([@lists.mem(), @theorems.right_or_distrib(), @theorems.left_or_distrib(), @meson.meson(@list.List([]), @term_syntax.parse_term("(∀ a : _, !(MEM(a, (t : List[_])) && a == (i : _))) == !MEM(i, t)")), t51]))
  let t47 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_simp_tac(@list.List([]))))
  let t48 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t47)
  let t46 = @meson.asm_meson_tac(@list.List([]))
  let t45 = @list.List([@tactics.all_tac, @tactics.disch_then(@tactics.match_mp_tac)])
  let t49 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t45), t46)
  let t44 = @meson.asm_meson_tac(@list.List([]))
  let t43 = @tactics.exists_tac(@term_syntax.parse_term("(a : Num) => MEM(a, (t : List[Num]))"))
  let t50 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t43), t44), t49, t48])
  let t42 = @tactics.repeat_tac(@tactics.conj_tac)
  let t41 = @simp.rewrite_tac(@list.List([@class.not_forall_thm()]))
  let t40 = @simp.rewrite_tac(@list.List([holds(), taut()]))
  let t55 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(normalized_induct()), t40), t41), t42), t50), t52), t53), @tactics.ap_term_tac), @tactics.abs_tac), t54)
  thm_store.set("NORMALIZED_TAUT", @tactics.prove(@term_syntax.parse_term("∀ e : Ite, normalized(e) → (∀ f : List[Num], ∀ t : List[Num], (∀ a : Num, !(MEM(a, t) && MEM(a, f))) → taut((t, f), e) == (∀ v : (Num) -> Bool, (∀ a : Num, MEM(a, t) → v(a)) && (∀ a : Num, MEM(a, f) → !v(a)) → holds(v, e)))"), t55))
}

///|
/// `NORMALIZED_TAUT`
pub fn normalized_taut() -> @kernel.Thm {
  thm_store.get("NORMALIZED_TAUT")
}

///|
/// TAUTOLOGY
fn step_17() -> Unit raise {
  let t56 = @meson.meson_tac(@list.List([tautology(), holds_norm(), normalized_taut(), @lists.mem(), normalized_norm()]))
  thm_store.set("TAUTOLOGY", @tactics.prove(@term_syntax.parse_term("∀ e : Ite, tautology(e) == (∀ v : (Num) -> Bool, holds(v, e))"), t56))
}

///|
/// `TAUTOLOGY`
pub fn tautology_v1() -> @kernel.Thm {
  thm_store.get("TAUTOLOGY")
}

///|
/// HOLDS_BACK
fn step_18() -> Unit raise {
  let t57 = @tactics.conv_tac(@class.taut)
  let t58 = @tactics.then_tac(@simp.rewrite_tac(@list.List([holds()])), t57)
  thm_store.set("HOLDS_BACK", @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Bool, false == holds(v, False) && true == holds(v, True) && (∀ i : Num, v(i) == holds(v, Atomic(i))) && (∀ p : Ite, !holds(v, p) == holds(v, Ite(p, False, True))) && (∀ p : Ite, ∀ q : Ite, (holds(v, p) && holds(v, q)) == holds(v, Ite(p, q, False))) && (∀ p : Ite, ∀ q : Ite, (holds(v, p) || holds(v, q)) == holds(v, Ite(p, True, q))) && (∀ p : Ite, ∀ q : Ite, (holds(v, p) == holds(v, q)) == holds(v, Ite(p, q, Ite(q, False, True)))) && (∀ p : Ite, ∀ q : Ite, (holds(v, p) → holds(v, q)) == holds(v, Ite(p, q, True)))"), t58))
}

///|
/// `HOLDS_BACK`
pub fn holds_back() -> @kernel.Thm {
  thm_store.get("HOLDS_BACK")
}

///|
/// COND_CONV
fn step_19() -> Unit raise {
  cond_conv_c.set(@simp.gen_rewrite_conv(fn(x59 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x59
  }, @list.List([@class.cond_clauses()])))
}

///|
let cond_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("COND_CONV")

///|
/// `COND_CONV`
pub fn cond_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (cond_conv_c.get())(x)
}

///|
/// AND_CONV
fn step_20() -> Unit raise {
  and_conv_c.set(@simp.gen_rewrite_conv(fn(x60 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x60
  }, @list.List([@class.taut(@term_syntax.parse_term("(false && (a : Bool)) == false && (true && a) == a"))])))
}

///|
let and_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("AND_CONV")

///|
/// `AND_CONV`
pub fn and_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (and_conv_c.get())(x)
}

///|
/// OR_CONV
fn step_21() -> Unit raise {
  or_conv_c.set(@simp.gen_rewrite_conv(fn(x61 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x61
  }, @list.List([@class.taut(@term_syntax.parse_term("(false || (a : Bool)) == a && (true || a) == true"))])))
}

///|
let or_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("OR_CONV")

///|
/// `OR_CONV`
pub fn or_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (or_conv_c.get())(x)
}

///|
/// `COMPUTE_DEPTH_CONV`
pub fn compute_depth_conv(x62 : (@kernel.Term) -> @kernel.Thm raise, x63 : @kernel.Term) -> @kernel.Thm raise {
  let conv = x62
  let tm = x63
  if @class.is_cond(tm) {
    @equal.thenc(@equal.thenc(@equal.rator_conv(@equal.land_conv((x64 : @kernel.Term) => compute_depth_conv(conv, x64))), cond_conv), (x65 : @kernel.Term) => compute_depth_conv(conv, x65))(tm)
  } else {
    if @basics.is_conj(tm) {
      @equal.thenc(@equal.thenc(@equal.land_conv((x66 : @kernel.Term) => compute_depth_conv(conv, x66)), and_conv), (x67 : @kernel.Term) => compute_depth_conv(conv, x67))(tm)
    } else {
      if @basics.is_disj(tm) {
        @equal.thenc(@equal.thenc(@equal.land_conv((x68 : @kernel.Term) => compute_depth_conv(conv, x68)), or_conv), (x69 : @kernel.Term) => compute_depth_conv(conv, x69))(tm)
      } else {
        let t72 = @equal.try_conv(@equal.thenc(conv, (x71 : @kernel.Term) => compute_depth_conv(conv, x71)))
        @equal.thenc(@equal.sub_conv((x70 : @kernel.Term) => compute_depth_conv(conv, x70)), t72)(tm)
      }
    }
  }
}

///|
/// Tutorial/HOL_as_a_functional_programming_language.ml:168
fn step_22() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("∀ v : (Num) -> Bool, v(1) || v(2) || v(3) || v(4) || v(5) || v(6) || !v(1) || !v(2) || !v(3) || !v(4) || !v(5) || !v(6)")))
}

///|
/// Tutorial/HOL_as_a_functional_programming_language.ml:171
fn step_23() -> Unit raise {
  let t79 = @simp.rewrite_tac(@list.List([@equal.gsym(tautology_v1()), tautology()]))
  let t77 = @term_syntax.parse_term("(v : (Num) -> Bool)")
  let t78 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> Bool)"), t77)
  let t76 = @tactics.disch_then(fn(x74 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x74
    @simp.rewrite_tac(@list.List([th]))
  })
  let t73 = @tactics.match_mp_tac(@theorems.mono_forall())
  ignore(@tactics.e(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(holds_back()), t73), @tactics.gen_tac), t76), t78), t79)))
}

///|
/// Tutorial/HOL_as_a_functional_programming_language.ml:176
fn step_24() -> Unit raise {
  ignore(@lib.time(@tactics.e, @simp.gen_rewrite_tac(fn(x80 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    fn(x81 : @kernel.Term) -> @kernel.Thm raise {
      compute_depth_conv(x80, x81)
    }
  }, @list.List([norm(), taut(), @lists.mem(), @calc_num.arith_eq()]))))
}

///|
/// Tutorial/HOL_as_a_functional_programming_language.ml:178
fn step_25() -> Unit raise {
  ignore(@tactics.b())
  ignore(@lib.time(@tactics.e, @simp.rewrite_tac(@list.List([norm(), taut(), @lists.mem(), @calc_num.arith_eq()]))))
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
}
