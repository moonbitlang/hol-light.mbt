// Translated from upstream Arithmetic/godel.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Arithmetic/godel")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// sigmapi_RULES, sigmapi_INDUCT, sigmapi_CASES
fn step_1() -> Unit raise {
  let (sigmapi_rules, sigmapi_induct, sigmapi_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ b : Bool, ∀ n : Num, (sigmapi : (Bool, Num, Form) -> Bool)(b, n, False)) && (∀ b : Bool, ∀ n : Num, sigmapi(b, n, True)) && (∀ b : Bool, ∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_eq_eq_eq(s, t))) && (∀ b : Bool, ∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt(s, t))) && (∀ b : Bool, ∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt_eq(s, t))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, sigmapi(!b, n, p) → sigmapi(b, n, Not(p))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, ∀ q : Form, sigmapi(b, n, p) && sigmapi(b, n, q) → sigmapi(b, n, op_amp_amp(p, q))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, ∀ q : Form, sigmapi(b, n, p) && sigmapi(b, n, q) → sigmapi(b, n, op_bar_bar(p, q))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, ∀ q : Form, sigmapi(!b, n, p) && sigmapi(b, n, q) → sigmapi(b, n, op_minus_minus_gt(p, q))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, ∀ q : Form, (∀ b : Bool, sigmapi(b, n, p)) && (∀ b : Bool, sigmapi(b, n, q)) → sigmapi(b, n, op_lt_minus_gt(p, q))) && (∀ n : Num, ∀ x : Num, ∀ p : Form, sigmapi(true, n, p) && !(n == 0) → sigmapi(true, n, op_q_q(x, p))) && (∀ n : Num, ∀ x : Num, ∀ p : Form, sigmapi(false, n, p) && !(n == 0) → sigmapi(false, n, op_bang_bang(x, p))) && (∀ b : Bool, ∀ n : Num, ∀ x : Num, ∀ p : Form, ∀ t : Term, sigmapi(b, n, p) && !IN(x, FVT(t)) → sigmapi(b, n, op_q_q(x, op_amp_amp(op_lt_lt(V(x), t), p)))) && (∀ b : Bool, ∀ n : Num, ∀ x : Num, ∀ p : Form, ∀ t : Term, sigmapi(b, n, p) && !IN(x, FVT(t)) → sigmapi(b, n, op_q_q(x, op_amp_amp(op_lt_lt_eq(V(x), t), p)))) && (∀ b : Bool, ∀ n : Num, ∀ x : Num, ∀ p : Form, ∀ t : Term, sigmapi(b, n, p) && !IN(x, FVT(t)) → sigmapi(b, n, op_bang_bang(x, op_minus_minus_gt(op_lt_lt(V(x), t), p)))) && (∀ b : Bool, ∀ n : Num, ∀ x : Num, ∀ p : Form, ∀ t : Term, sigmapi(b, n, p) && !IN(x, FVT(t)) → sigmapi(b, n, op_bang_bang(x, op_minus_minus_gt(op_lt_lt_eq(V(x), t), p)))) && (∀ b : Bool, ∀ c : Bool, ∀ n : Num, ∀ p : Form, sigmapi(b, n, p) → sigmapi(c, n + 1, p))"))
  thm_store.set("sigmapi_RULES", sigmapi_rules)
  thm_store.set("sigmapi_INDUCT", sigmapi_induct)
  thm_store.set("sigmapi_CASES", sigmapi_cases)
}

///|
/// SIGMA
fn step_2() -> Unit raise {
  thm_store.set("SIGMA", @pair.new_definition(@term_syntax.parse_term("(SIGMA : (Num, Form) -> Bool) == sigmapi(true)")))
}

///|
/// PI
fn step_3() -> Unit raise {
  thm_store.set("PI", @pair.new_definition(@term_syntax.parse_term("(PI : (Num, Form) -> Bool) == sigmapi(false)")))
}

///|
/// DELTA
fn step_4() -> Unit raise {
  thm_store.set("DELTA", @pair.new_definition(@term_syntax.parse_term("(DELTA : (Num, Form) -> Bool)((n : Num), (p : Form)) == (SIGMA(n, p) && PI(n, p))")))
}

///|
/// SIGMAPI_PROP
fn step_5() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([thm_store.get("sigmapi_RULES")]))
  let t19 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t18 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ACI")]))
  let t17 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t16 = @class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)"))
  let t15 = @simp.asm_rewrite_tac(@list.List([]))
  let t14 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(SUC((m : Num)) == (n : Num) + 1) == (n == m)")), @theorems.thm("UNWIND_THM2")]))
  let t13 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(0 == (n : Num) + 1)"))]))
  let t12 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM1"), @class.thm("FORALL_BOOL_THM")]))
  let t11 = @simp.rewrite_tac(@list.List([@fol.thm("form_DISTINCT"), @fol.thm("form_INJ")]))
  let t10 = @simp.gen_rewrite_tac(fn(x7 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s8 = @equal.land_conv(x7)
    fn(x9 : @kernel.Term) -> @kernel.Thm raise {
      s8(x9)
    }
  }, @list.List([thm_store.get("sigmapi_CASES")]))
  let t6 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5 = @simp.rewrite_tac(@list.List([@nums.thm("NOT_SUC"), @arith.thm("SUC_SUB1")]))
  let t4 = @simp.gen_rewrite_tac(fn(x1 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2 = @equal.depth_conv(x1)
    fn(x3 : @kernel.Term) -> @kernel.Thm raise {
      s2(x3)
    }
  }, @list.List([@theorems.thm("AND_FORALL_THM")]))
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("sigmapi_RULES")])), t4), @nums.induct_tac), t5), t6), t10), t11), t12), t13), t14), t15), t16), t17), t18), t19), t20)
  thm_store.set("SIGMAPI_PROP", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, ∀ b : Bool, sigmapi(b, n, False) == true) && (∀ n : Num, ∀ b : Bool, sigmapi(b, n, True) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_eq_eq_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, sigmapi(b, n, Not(p)) == sigmapi(!b, n, p)) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_amp_amp(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_bar_bar(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_minus_minus_gt(p, q)) == (sigmapi(!b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_lt_minus_gt(p, q)) == ((sigmapi(b, n, p) && sigmapi(!b, n, p)) && sigmapi(b, n, q) && sigmapi(!b, n, q)))"), t21))
}

///|
/// SIGMAPI_MONO_LEMMA
fn step_6() -> Unit raise {
  let t33 = @meson.asm_meson_tac(@list.List([thm_store.get("sigmapi_RULES")]))
  let t32 = @tactics.pop_assum(fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s30 = @tactics.mp_tac(x29)
    fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s30(x31)
    }
  })
  let t25 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n == n - 1 + 1")))
  let t27 = @tactics.first_x_assum(fn(x26 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s23 = @tactics.subst1_tac(x22)
      fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s23(x24)
      }
    })(t25(x26))
  })
  let t28 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t27)
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.repeat_tac(@tactics.strip_tac), t28])), t32), t33)
  thm_store.set("SIGMAPI_MONO_LEMMA", @tactics.prove(@term_syntax.parse_term("(∀ b : Bool, ∀ n : Num, ∀ p : Form, sigmapi(b, n, p) → sigmapi(b, n + 1, p)) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, !(n == 0) && sigmapi(b, n - 1, p) → sigmapi(b, n, p)) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, !(n == 0) && sigmapi(!b, n - 1, p) → sigmapi(b, n, p))"), t34))
}

///|
/// SIGMAPI_REV_EXISTS
fn step_7() -> Unit raise {
  let t44 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) < n + 1")), thm_store.get("sigmapi_RULES")]))
  let t43 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIGMAPI_PROP")]))
  let t42 = @tactics.repeat_tac(@tactics.strip_tac)
  let t41 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM1")]))
  let t40 = @simp.rewrite_tac(@list.List([@fol.thm("form_DISTINCT"), @fol.thm("form_INJ")]))
  let t39 = @simp.gen_rewrite_tac(fn(x36 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s37 = @equal.land_conv(x36)
    fn(x38 : @kernel.Term) -> @kernel.Thm raise {
      s37(x38)
    }
  }, @list.List([thm_store.get("sigmapi_CASES")]))
  let t35 = @tactics.repeat_tac(@tactics.gen_tac)
  let t45 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("num_WF")), @tactics.gen_tac), @tactics.disch_tac), t35), t39), t40), t41), t42), t43), t44)
  thm_store.set("SIGMAPI_REV_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_q_q(x, p)) → sigmapi(b, n, p)"), t45))
}

///|
/// SIGMAPI_REV_FORALL
fn step_8() -> Unit raise {
  let t55 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) < n + 1")), thm_store.get("sigmapi_RULES")]))
  let t54 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIGMAPI_PROP")]))
  let t53 = @tactics.repeat_tac(@tactics.strip_tac)
  let t52 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM1")]))
  let t51 = @simp.rewrite_tac(@list.List([@fol.thm("form_DISTINCT"), @fol.thm("form_INJ")]))
  let t50 = @simp.gen_rewrite_tac(fn(x47 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s48 = @equal.land_conv(x47)
    fn(x49 : @kernel.Term) -> @kernel.Thm raise {
      s48(x49)
    }
  }, @list.List([thm_store.get("sigmapi_CASES")]))
  let t46 = @tactics.repeat_tac(@tactics.gen_tac)
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("num_WF")), @tactics.gen_tac), @tactics.disch_tac), t46), t50), t51), t52), t53), t54), t55)
  thm_store.set("SIGMAPI_REV_FORALL", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_bang_bang(x, p)) → sigmapi(b, n, p)"), t56))
}

///|
/// SIGMAPI_CLAUSES_CODE
fn step_9() -> Unit raise {
  let t158 = @simp.asm_simp_tac(@list.List([@arith.thm("SUB_ADD"), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 1 <= n"))]))
  let t155 = @drule.match_mp(@lib.last(@bool.conjuncts_rule(thm_store.get("sigmapi_RULES"))))
  let t157 = @tactics.disch_then(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x152 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s153 = @tactics.mp_tac(x152)
      fn(x154 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s153(x154)
      }
    })(t155(x156))
  })
  let t150 = @drule.match_mp(thm_store.get("SIGMAPI_REV_FORALL"))
  let t159 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.choose_then(fn(x151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s148 = @tactics.mp_tac(x147)
      fn(x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s148(x149)
      }
    })(t150(x151))
  })), t157), t158)
  let t146 = @meson.asm_meson_tac(@list.List([]))
  let t145 = @simp.rewrite_tac(@list.List([@fol.thm("form_DISTINCT"), @fol.thm("form_INJ")]))
  let t144 = @simp.once_rewrite_tac(@list.List([thm_store.get("sigmapi_CASES")]))
  let t143 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t160 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("EXISTS_BOOL_THM")])), t143), t144), t145), t146), t159])
  let t142 = @simp.asm_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t161 = @tactics.thenl(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(b : Bool)")), t142), t160)
  let t141 = @simp.asm_simp_tac(@list.List([@arith.thm("SUB_ADD"), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 1 <= n"))]))
  let t138 = @drule.match_mp(@lib.last(@bool.conjuncts_rule(thm_store.get("sigmapi_RULES"))))
  let t140 = @tactics.disch_then(fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s136 = @tactics.mp_tac(x135)
      fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s136(x137)
      }
    })(t138(x139))
  })
  let t132 = @drule.match_mp(thm_store.get("SIGMAPI_REV_FORALL"))
  let t134 = @tactics.first_x_assum(@tactics.choose_then(fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s130 = @tactics.mp_tac(x129)
      fn(x131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s130(x131)
      }
    })(t132(x133))
  }))
  let t128 = @simp.asm_rewrite_tac(@list.List([]))
  let t162 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.disj_cases_then(fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s126 = @tactics.assume_tac(x125)
    fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s126(x127)
    }
  })), t128), t134), t140), t141)
  let t122 = @meson.asm_meson_tac(@list.List([]))
  let t121 = @simp.rewrite_tac(@list.List([@fol.thm("form_DISTINCT"), @fol.thm("form_INJ")]))
  let t120 = @simp.once_rewrite_tac(@list.List([thm_store.get("sigmapi_CASES")]))
  let t119 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t123 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("EXISTS_BOOL_THM")])), t119), t120), t121), t122)
  let t118 = @simp.asm_simp_tac(@list.List([@arith.thm("SUB_ADD"), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 1 <= n"))]))
  let t115 = @drule.match_mp(@lib.last(@bool.conjuncts_rule(thm_store.get("sigmapi_RULES"))))
  let t117 = @tactics.disch_then(fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s113 = @tactics.mp_tac(x112)
      fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s113(x114)
      }
    })(t115(x116))
  })
  let t110 = @drule.match_mp(thm_store.get("SIGMAPI_REV_EXISTS"))
  let t124 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.choose_then(fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s108 = @tactics.mp_tac(x107)
      fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s108(x109)
      }
    })(t110(x111))
  })), t117), t118), t123])
  let t106 = @simp.asm_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t163 = @tactics.thenl(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(b : Bool)")), t106), t124)
  let t105 = @simp.asm_simp_tac(@list.List([@arith.thm("SUB_ADD"), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 1 <= n"))]))
  let t102 = @drule.match_mp(@lib.last(@bool.conjuncts_rule(thm_store.get("sigmapi_RULES"))))
  let t104 = @tactics.disch_then(fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s100 = @tactics.mp_tac(x99)
      fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s100(x101)
      }
    })(t102(x103))
  })
  let t96 = @drule.match_mp(thm_store.get("SIGMAPI_REV_EXISTS"))
  let t98 = @tactics.first_x_assum(@tactics.choose_then(fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s94 = @tactics.mp_tac(x93)
      fn(x95 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s94(x95)
      }
    })(t96(x97))
  }))
  let t92 = @simp.asm_rewrite_tac(@list.List([]))
  let t164 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.disj_cases_then(fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s90 = @tactics.assume_tac(x89)
    fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s90(x91)
    }
  })), t92), t98), t104), t105), t163, t162, t161])
  let t88 = @simp.asm_rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM")]))
  let t83 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM2")]))
  let t82 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → (n == (m : Num) + 1) == (m == n - 1)"))]))
  let t80 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(0 == (n : Num) + 1)"))]))
  let t81 = @tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t80)
  let t78 = @simp.simp_tac(@list.List([]))
  let t77 = @simp.rewrite_tac(@list.List([thm_store.get("SIGMAPI_PROP")]))
  let t76 = @tactics.repeat_tac(@tactics.pop_assum(fn(x73 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s74 = @tactics.mp_tac(x73)
    fn(x75 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s74(x75)
    }
  }))
  let t72 = @tactics.first_x_assum(fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s70 = @tactics.subst_all_tac(x69)
    fn(x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s70(x71)
    }
  })
  let t68 = @tactics.repeat_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.abs_tac))
  let t79 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_AND_EXISTS_THM")])), t68), @tactics.eq_tac), @tactics.strip_tac), t72), t76), t77), t78), @tactics.all_tac]))
  let t67 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (a' : Bool) && (!a' → (b : Bool) == (b' : Bool)) → (a || b) == (a' || b')")))
  let t66 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(if (b : Bool) && (c : Bool) || (d : Bool) { (e : Bool) } else { c && (f : Bool) }) == (d && e || c && !d && (if b { e } else { f }))"))]))
  let t65 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC"), @theorems.thm("OR_EXISTS_THM"), @equal.gsym(@theorems.thm("RIGHT_OR_DISTRIB"))]))
  let t64 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) || (c : Bool) || (d : Bool)) == ((b || c) || a || d)"))]))
  let t63 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM1")]))
  let t62 = @simp.rewrite_tac(@list.List([@fol.thm("form_DISTINCT"), @fol.thm("form_INJ")]))
  let t61 = @simp.gen_rewrite_tac(fn(x58 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s59 = @equal.land_conv(x58)
    fn(x60 : @kernel.Term) -> @kernel.Thm raise {
      s59(x60)
    }
  }, @list.List([thm_store.get("sigmapi_CASES")]))
  let t57 = @tactics.repeat_tac(@tactics.gen_tac)
  let t165 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIGMAPI_PROP")])), @tactics.conj_tac), t57), t61), t62), t63), t64), t65), t66), t67), t79), t81), t82), t83), fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x84 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x84
      @class.asm_cases_tac(@basics.find_term(fn(x86 : @kernel.Term) -> Bool {
        @basics.is_exists(x86)
      }, w))
    })(x87)(x87)
  }), t88), t164)
  thm_store.set("SIGMAPI_CLAUSES_CODE", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, ∀ b : Bool, sigmapi(b, n, False) == true) && (∀ n : Num, ∀ b : Bool, sigmapi(b, n, True) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_eq_eq_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, sigmapi(b, n, Not(p)) == sigmapi(!b, n, p)) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_amp_amp(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_bar_bar(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_minus_minus_gt(p, q)) == (sigmapi(!b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_lt_minus_gt(p, q)) == ((sigmapi(b, n, p) && sigmapi(!b, n, p)) && sigmapi(b, n, q) && sigmapi(!b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_q_q(x, p)) == (if b && !(n == 0) || (∃ q : Form, ∃ t : Term, (p == op_amp_amp(op_lt_lt(V(x), t), q) || p == op_amp_amp(op_lt_lt_eq(V(x), t), q)) && !IN(x, FVT(t))) { sigmapi(b, n, p) } else { !(n == 0) && sigmapi(!b, n - 1, op_q_q(x, p)) })) && (∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_bang_bang(x, p)) == (if !b && !(n == 0) || (∃ q : Form, ∃ t : Term, (p == op_minus_minus_gt(op_lt_lt(V(x), t), q) || p == op_minus_minus_gt(op_lt_lt_eq(V(x), t), q)) && !IN(x, FVT(t))) { sigmapi(b, n, p) } else { !(n == 0) && sigmapi(!b, n - 1, op_bang_bang(x, p)) }))"), t165))
}

///|
/// SIGMAPI_CLAUSES
fn step_10() -> Unit raise {
  let t182 = @meson.meson_tac(@list.List([]))
  let t181 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) - 1 == 0) == (2 <= n)"))]))
  let t180 = @simp.gen_rewrite_tac(fn(x177 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s178 = @equal.land_conv(x177)
    fn(x179 : @kernel.Term) -> @kernel.Thm raise {
      s178(x179)
    }
  }, @list.List([thm_store.get("SIGMAPI_CLAUSES_CODE")]))
  let t176 = @simp.asm_rewrite_tac(@list.List([]))
  let t175 = @simp.asm_rewrite_tac(@list.List([]))
  let t174 = @class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)"))
  let t173 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t172 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t171 = @simp.rewrite_tac(@list.List([]))
  let t170 = @simp.gen_rewrite_tac(fn(x167 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s168 = @equal.land_conv(x167)
    fn(x169 : @kernel.Term) -> @kernel.Thm raise {
      s168(x169)
    }
  }, @list.List([thm_store.get("SIGMAPI_CLAUSES_CODE")]))
  let t166 = @tactics.repeat_tac(@tactics.gen_tac)
  let t183 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t166), t170), t171), t172), t173), t174), t175), @class.cond_cases_tac), t176), t180), t181), t182)
  thm_store.set("SIGMAPI_CLAUSES", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, ∀ b : Bool, sigmapi(b, n, False) == true) && (∀ n : Num, ∀ b : Bool, sigmapi(b, n, True) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_eq_eq_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, sigmapi(b, n, Not(p)) == sigmapi(!b, n, p)) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_amp_amp(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_bar_bar(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_minus_minus_gt(p, q)) == (sigmapi(!b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_lt_minus_gt(p, q)) == ((sigmapi(b, n, p) && sigmapi(!b, n, p)) && sigmapi(b, n, q) && sigmapi(!b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_q_q(x, p)) == (if b && !(n == 0) || (∃ q : Form, ∃ t : Term, (p == op_amp_amp(op_lt_lt(V(x), t), q) || p == op_amp_amp(op_lt_lt_eq(V(x), t), q)) && !IN(x, FVT(t))) { sigmapi(b, n, p) } else { 2 <= n && sigmapi(!b, n - 1, p) })) && (∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_bang_bang(x, p)) == (if !b && !(n == 0) || (∃ q : Form, ∃ t : Term, (p == op_minus_minus_gt(op_lt_lt(V(x), t), q) || p == op_minus_minus_gt(op_lt_lt_eq(V(x), t), q)) && !IN(x, FVT(t))) { sigmapi(b, n, p) } else { 2 <= n && sigmapi(!b, n - 1, p) }))"), t183))
}

///|
/// SIGMAPI_FORMSUBST
fn step_11() -> Unit raise {
  let t240 = @simp.asm_rewrite_tac(@list.List([@fol.thm("valmod"), @sets.thm("IN_UNION")]))
  let t239 = @tactics.exists_tac(@term_syntax.parse_term("(y : Num)"))
  let t238 = @simp.rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM"), @fol.thm("FORMSUBST_FV"), @sets.thm("IN_ELIM_THM"), @fol.thm("FV")]))
  let t233 = @tactics.thenl(@class.cond_cases_tac, @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))]))
  let t232 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool) || (c : Bool)) && !a) == (!a && b || !a && c)"))]))
  let t231 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DELETE"), @sets.thm("IN_UNION"), @sets.thm("IN_SING"), @equal.gsym(@theorems.thm("DISJ_ASSOC"))]))
  let t230 = @simp.rewrite_tac(@list.List([@fol.thm("FV"), @fol.thm("FVT")]))
  let t229 = @tactics.first_x_assum(fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s227 = @tactics.subst_all_tac(x226)
    fn(x228 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s227(x228)
    }
  })
  let t225 = @tactics.first_x_assum(fn(x219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x219
    @simp.gen_rewrite_tac((x224 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x221 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s222 = @equal.land_conv(x221)
      fn(x223 : @kernel.Term) -> @kernel.Thm raise {
        s222(x223)
      }
    }, x224), @list.List([@equal.sym(th)]))
  })
  let t218 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s213 = @tactics.assume_tac(x212)
    fn(x214 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s213(x214)
    }
  }, fn(x215 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s216 = @tactics.mp_tac(x215)
    fn(x217 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s216(x217)
    }
  }))
  let t211 = @tactics.thenl(@class.cond_cases_tac, @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac]))
  let t210 = @simp.rewrite_tac(@list.List([@fol.thm("valmod")]))
  let t209 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t208 = @simp.rewrite_tac(@list.List([@fol.thm("TERMSUBST_FVT"), @sets.thm("IN_ELIM_THM"), @class.thm("NOT_EXISTS_THM")]))
  let t207 = @simp.rewrite_tac(@list.List([@theorems.thm("UNWIND_THM1"), @fol.thm("termsubst"), @fol.thm("VALMOD_BASIC")]))
  let t206 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((((a : Bool) && (b : Bool)) && (c : Bool)) && (d : Bool)) == (b && c && a && d)"))]))
  let t205 = @simp.rewrite_tac(@list.List([@fol.thm("form_DISTINCT")]))
  let t204 = @simp.asm_rewrite_tac(@list.List([@fol.thm("formsubst"), @fol.thm("form_INJ"), @fol.thm("termsubst")]))
  let t203 = @simp.asm_simp_tac(@list.List([thm_store.get("SIGMAPI_MONO_LEMMA"), @int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → !(n == 0)"))]))
  let t202 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) → (p' : Bool)) && ((x : Bool) → (x' : Bool)) && ((y : Bool) → (y' : Bool)) && (y → x) → (if p { x } else { y }) → (if p' { x' } else { y' })")))
  let t201 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t199 = @simp.rewrite_tac(@list.List([@class.thm("DE_MORGAN_THM")]))
  let t198 = @simp.asm_simp_tac(@list.List([]))
  let t197 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((if (p : Bool) || (q : Bool) { (x : Bool) } else { (y : Bool) }) → (if p || (q' : Bool) { (x' : Bool) } else { (y' : Bool) })) == ((p && x → x') && (!p → (if q { x } else { y }) → (if q' { x' } else { y' })))"))]))
  let t196 = @simp.rewrite_tac(@list.List([thm_store.get("SIGMAPI_CLAUSES")]))
  let t195 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t194 = @simp.rewrite_tac(@list.List([@fol.thm("FV")]))
  let t191 = @term_syntax.parse_term("(b : Bool)")
  let t192 = @term_syntax.parse_term("(n : Num)")
  let t193 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : (Num) -> Term)"), t192, t191]))
  let t190 = @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")]))
  let t189 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) && (c : Bool)) → (a → b) && (a → c)")))
  let t187 = @term_syntax.parse_term("(p : Form)")
  let t188 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Num)"), t187]))
  let t186 = @simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")]))
  let t185 = @simp.simp_tac(@list.List([]))
  let t184 = @simp.rewrite_tac(@list.List([thm_store.get("SIGMAPI_CLAUSES"), @fol.thm("formsubst")]))
  let t241 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.thm("form_INDUCT")), t184), t185), t186), t188), t189), @tactics.disch_tac), t190), t193), t194), @pair.let_tac), t195), t196), t197), t198), t199), @tactics.conj_tac), t201), t202), t203), @tactics.strip_tac), t204), t205), t206), t207), t208), t209), t210), t211), t218), t225), t229), t230), t231), t232), t233), fn(x237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x234
      let t = @equal.lhand(@kernel.rand(w))
      let t236 = @tactics.spec_tac(t, @term_syntax.parse_term("(u : Num)"))
      @tactics.then_tac(@tactics.mp_tac(@bool.spec(@kernel.rand(@kernel.rand(t)), @fol.thm("VARIANT_THM"))), t236)
    })(x237)(x237)
  }), t238), @tactics.gen_tac), @tactics.disch_tac), t239), t240)
  thm_store.set("SIGMAPI_FORMSUBST", @tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ v : (Num) -> Term, ∀ n : Num, ∀ b : Bool, sigmapi(b, n, p) → sigmapi(b, n, formsubst(v, p))"), t241))
}

///|
/// `SIGMAPI_TAC`
pub fn sigmapi_tac(x242 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let ths = x242
  let t246 = @equal.gsym(@theorems.thm("EXISTS_REFL"))
  let ths_p = ths.concat(@list.List([thm_store.get("SIGMAPI_CLAUSES"), @fol.thm("form_DISTINCT"), @fol.thm("form_INJ"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("UNWIND_THM1"), t246, @fol.thm("FVT"), @sets.thm("IN_SING"), @calc_num.thm("ARITH_EQ")]))
  let t247 = @simp.asm_simp_tac(ths_p)
  let t248 = @tactics.then_tac(@simp.rewrite_tac(ths_p), t247)
  let t245 = @tactics.try_tac(@tactics.match_mp_tac(thm_store.get("SIGMAPI_FORMSUBST")))
  let t244 = @simp.rewrite_tac(ths)
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t244), t245), t248)
}

///|
/// SIGMAPI_DIVIDES
fn step_12() -> Unit raise {
  let t249 = sigmapi_tac(@list.List([@definability.thm("arith_divides")]))
  thm_store.set("SIGMAPI_DIVIDES", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi((b : Bool), n, arith_divides(s, t))"), t249))
}

///|
/// SIGMAPI_PRIME
fn step_13() -> Unit raise {
  let t250 = sigmapi_tac(@list.List([@definability.thm("arith_prime"), thm_store.get("SIGMAPI_DIVIDES")]))
  thm_store.set("SIGMAPI_PRIME", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ t : Term, sigmapi((b : Bool), n, arith_prime(t))"), t250))
}

///|
/// SIGMAPI_PRIMEPOW
fn step_14() -> Unit raise {
  let t251 = sigmapi_tac(@list.List([@definability.thm("arith_primepow"), thm_store.get("SIGMAPI_DIVIDES"), thm_store.get("SIGMAPI_PRIME")]))
  thm_store.set("SIGMAPI_PRIMEPOW", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi((b : Bool), n, arith_primepow(s, t))"), t251))
}

///|
/// SIGMAPI_RTC
fn step_15() -> Unit raise {
  let t256 = @simp.asm_rewrite_tac(@list.List([]))
  let t254 = @equal.gsym(@theorems.thm("EXISTS_REFL"))
  let t255 = @simp.rewrite_tac(@list.List([thm_store.get("SIGMAPI_CLAUSES"), @fol.thm("form_INJ"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("UNWIND_THM1"), t254, @fol.thm("FVT"), @sets.thm("IN_SING"), @calc_num.thm("ARITH_EQ"), thm_store.get("SIGMAPI_DIVIDES"), thm_store.get("SIGMAPI_PRIME"), thm_store.get("SIGMAPI_PRIMEPOW"), @fol.thm("form_DISTINCT")]))
  let t253 = @tactics.match_mp_tac(thm_store.get("SIGMAPI_FORMSUBST"))
  let t252 = @simp.rewrite_tac(@list.List([@definability.thm("arith_rtc")]))
  let t257 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t252), t253), t255), t256)
  thm_store.set("SIGMAPI_RTC", @tactics.prove(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, sigmapi(true, 1, (R : (Term, Term) -> Form)(s, t))) → (∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_rtc(R, s, t)))"), t257))
}

///|
/// SIGMAPI_RTCP
fn step_16() -> Unit raise {
  let t262 = @simp.asm_rewrite_tac(@list.List([]))
  let t260 = @equal.gsym(@theorems.thm("EXISTS_REFL"))
  let t261 = @simp.rewrite_tac(@list.List([thm_store.get("SIGMAPI_CLAUSES"), @fol.thm("form_INJ"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("UNWIND_THM1"), t260, @fol.thm("FVT"), @sets.thm("IN_SING"), @calc_num.thm("ARITH_EQ"), thm_store.get("SIGMAPI_DIVIDES"), thm_store.get("SIGMAPI_PRIME"), thm_store.get("SIGMAPI_PRIMEPOW"), @fol.thm("form_DISTINCT")]))
  let t259 = @tactics.match_mp_tac(thm_store.get("SIGMAPI_FORMSUBST"))
  let t258 = @simp.rewrite_tac(@list.List([@definability.thm("arith_rtcp")]))
  let t263 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t258), t259), t261), t262)
  thm_store.set("SIGMAPI_RTCP", @tactics.prove(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, (R : (Term, Term, Term) -> Form)(s, t, u))) → (∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, arith_rtcp(R, s, t, u)))"), t263))
}

///|
/// SIGMAPI_TERM1
fn step_17() -> Unit raise {
  let t264 = sigmapi_tac(@list.List([@arithprov.thm("arith_term1")]))
  thm_store.set("SIGMAPI_TERM1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_term1(s, t))"), t264))
}

///|
/// SIGMAPI_TERM
fn step_18() -> Unit raise {
  let t265 = sigmapi_tac(@list.List([@arithprov.thm("arith_term"), thm_store.get("SIGMAPI_RTC"), thm_store.get("SIGMAPI_TERM1")]))
  thm_store.set("SIGMAPI_TERM", @tactics.prove(@term_syntax.parse_term("∀ t : Term, sigmapi(true, 1, arith_term(t))"), t265))
}

///|
/// SIGMAPI_FORM1
fn step_19() -> Unit raise {
  let t266 = sigmapi_tac(@list.List([@arithprov.thm("arith_form1"), thm_store.get("SIGMAPI_TERM")]))
  thm_store.set("SIGMAPI_FORM1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_form1(s, t))"), t266))
}

///|
/// SIGMAPI_FORM
fn step_20() -> Unit raise {
  let t267 = sigmapi_tac(@list.List([@arithprov.thm("arith_form"), thm_store.get("SIGMAPI_RTC"), thm_store.get("SIGMAPI_FORM1")]))
  thm_store.set("SIGMAPI_FORM", @tactics.prove(@term_syntax.parse_term("∀ t : Term, sigmapi(true, 1, arith_form(t))"), t267))
}

///|
/// SIGMAPI_FREETERM1
fn step_21() -> Unit raise {
  let t268 = sigmapi_tac(@list.List([@arithprov.thm("arith_freeterm1")]))
  thm_store.set("SIGMAPI_FREETERM1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, arith_freeterm1(s, t, u))"), t268))
}

///|
/// SIGMAPI_FREETERM
fn step_22() -> Unit raise {
  let t269 = sigmapi_tac(@list.List([@arithprov.thm("arith_freeterm"), thm_store.get("SIGMAPI_FREETERM1"), thm_store.get("SIGMAPI_RTCP")]))
  thm_store.set("SIGMAPI_FREETERM", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_freeterm(s, t))"), t269))
}

///|
/// SIGMAPI_FREEFORM1
fn step_23() -> Unit raise {
  let t270 = sigmapi_tac(@list.List([@arithprov.thm("arith_freeform1"), thm_store.get("SIGMAPI_FREETERM"), thm_store.get("SIGMAPI_FORM")]))
  thm_store.set("SIGMAPI_FREEFORM1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, arith_freeform1(s, t, u))"), t270))
}

///|
/// SIGMAPI_FREEFORM
fn step_24() -> Unit raise {
  let t271 = sigmapi_tac(@list.List([@arithprov.thm("arith_freeform"), thm_store.get("SIGMAPI_FREEFORM1"), thm_store.get("SIGMAPI_RTCP")]))
  thm_store.set("SIGMAPI_FREEFORM", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_freeform(s, t))"), t271))
}

///|
/// SIGMAPI_AXIOM
fn step_25() -> Unit raise {
  let t272 = sigmapi_tac(@list.List([@arithprov.thm("arith_axiom"), thm_store.get("SIGMAPI_FREEFORM"), thm_store.get("SIGMAPI_FREETERM"), thm_store.get("SIGMAPI_FORM"), thm_store.get("SIGMAPI_TERM")]))
  thm_store.set("SIGMAPI_AXIOM", @tactics.prove(@term_syntax.parse_term("∀ t : Term, sigmapi(true, 1, arith_axiom(t))"), t272))
}

///|
/// SIGMAPI_PROV1
fn step_26() -> Unit raise {
  let t273 = sigmapi_tac(@list.List([@arithprov.thm("arith_prov1"), thm_store.get("SIGMAPI_AXIOM")]))
  thm_store.set("SIGMAPI_PROV1", @tactics.prove(@term_syntax.parse_term("∀ A : (Term) -> Form, (∀ t : Term, sigmapi(true, 1, A(t))) → (∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_prov1(A, s, t)))"), t273))
}

///|
/// SIGMAPI_PROV
fn step_27() -> Unit raise {
  let t274 = sigmapi_tac(@list.List([@arithprov.thm("arith_prov"), thm_store.get("SIGMAPI_PROV1"), thm_store.get("SIGMAPI_RTC")]))
  thm_store.set("SIGMAPI_PROV", @tactics.prove(@term_syntax.parse_term("(∀ t : Term, sigmapi(true, 1, (A : (Term) -> Form)(t))) → (∀ t : Term, sigmapi(true, 1, arith_prov(A, t)))"), t274))
}

///|
/// SIGMAPI_PRIMRECSTEP
fn step_28() -> Unit raise {
  let t275 = sigmapi_tac(@list.List([@definability.thm("arith_primrecstep")]))
  thm_store.set("SIGMAPI_PRIMRECSTEP", @tactics.prove(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, (R : (Term, Term, Term) -> Form)(s, t, u))) → (∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_primrecstep(R, s, t)))"), t275))
}

///|
/// SIGMAPI_PRIMREC
fn step_29() -> Unit raise {
  let t276 = sigmapi_tac(@list.List([@definability.thm("arith_primrec"), thm_store.get("SIGMAPI_PRIMRECSTEP"), thm_store.get("SIGMAPI_RTC")]))
  thm_store.set("SIGMAPI_PRIMREC", @tactics.prove(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, (R : (Term, Term, Term) -> Form)(s, t, u))) → (∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_primrec(R, (c : Term), s, t)))"), t276))
}

///|
/// SIGMAPI_GNUMERAL1
fn step_30() -> Unit raise {
  let t277 = sigmapi_tac(@list.List([@tarski.thm("arith_gnumeral1")]))
  thm_store.set("SIGMAPI_GNUMERAL1", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_gnumeral1(s, t))"), t277))
}

///|
/// SIGMAPI_GNUMERAL
fn step_31() -> Unit raise {
  let t278 = sigmapi_tac(@list.List([@tarski.thm("arith_gnumeral"), @tarski.thm("arith_gnumeral1'"), thm_store.get("SIGMAPI_GNUMERAL1"), thm_store.get("SIGMAPI_RTC")]))
  thm_store.set("SIGMAPI_GNUMERAL", @tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_gnumeral(s, t))"), t278))
}

///|
/// SIGMAPI_QSUBST
fn step_32() -> Unit raise {
  let t279 = sigmapi_tac(@list.List([@fol.thm("qsubst")]))
  thm_store.set("SIGMAPI_QSUBST", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ n : Term, ∀ p : Form, sigmapi(true, 1, p) → sigmapi(true, 1, qsubst((x, n), p))"), t279))
}

///|
/// SIGMAPI_QDIAG
fn step_33() -> Unit raise {
  let t280 = sigmapi_tac(@list.List([@tarski.thm("arith_qdiag"), thm_store.get("SIGMAPI_GNUMERAL")]))
  thm_store.set("SIGMAPI_QDIAG", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_qdiag(x, s, t))"), t280))
}

///|
/// SIGMAPI_DIAGONALIZE
fn step_34() -> Unit raise {
  let t281 = sigmapi_tac(@list.List([@tarski.thm("diagonalize"), thm_store.get("SIGMAPI_QDIAG"), thm_store.get("SIGMAPI_FORMSUBST"), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  thm_store.set("SIGMAPI_DIAGONALIZE", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ p : Form, sigmapi(true, 1, p) → sigmapi(true, 1, diagonalize(x, p))"), t281))
}

///|
/// SIGMAPI_FIXPOINT
fn step_35() -> Unit raise {
  let t282 = sigmapi_tac(@list.List([@tarski.thm("fixpoint"), @tarski.thm("qdiag"), thm_store.get("SIGMAPI_QSUBST"), thm_store.get("SIGMAPI_DIAGONALIZE")]))
  thm_store.set("SIGMAPI_FIXPOINT", @tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ p : Form, sigmapi(true, 1, p) → sigmapi(true, 1, fixpoint(x, p))"), t282))
}

///|
/// hsentence
fn step_36() -> Unit raise {
  thm_store.set("hsentence", @pair.new_definition(@term_syntax.parse_term("(hsentence : ((Term) -> Form) -> Form)((Arep : (Term) -> Form)) == fixpoint(0, arith_prov(Arep, arith_pair(numeral(4), V(0))))")))
}

///|
/// gsentence
fn step_37() -> Unit raise {
  thm_store.set("gsentence", @pair.new_definition(@term_syntax.parse_term("(gsentence : ((Term) -> Form) -> Form)((Arep : (Term) -> Form)) == Not(hsentence(Arep))")))
}

///|
/// FV_HSENTENCE
fn step_38() -> Unit raise {
  let t283 = @simp.rewrite_tac(@list.List([@definability.thm("FVT_PAIR"), @fol.thm("FVT_NUMERAL"), @fol.thm("FVT"), @sets.thm("UNION_EMPTY"), @sets.thm("DELETE_INSERT"), @sets.thm("EMPTY_DELETE")]))
  let t284 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("hsentence"), @tarski.thm("FV_FIXPOINT"), @arithprov.thm("FV_PROV")])), t283)
  thm_store.set("FV_HSENTENCE", @tactics.prove(@term_syntax.parse_term("∀ Arep : (Term) -> Form, (∀ t : Term, FV(Arep(t)) == FVT(t)) → FV(hsentence(Arep)) == {}"), t284))
}

///|
/// FV_GSENTENCE
fn step_39() -> Unit raise {
  let t285 = @simp.simp_tac(@list.List([thm_store.get("gsentence"), thm_store.get("FV_HSENTENCE"), @fol.thm("FV")]))
  thm_store.set("FV_GSENTENCE", @tactics.prove(@term_syntax.parse_term("∀ Arep : (Term) -> Form, (∀ t : Term, FV(Arep(t)) == FVT(t)) → FV(gsentence(Arep)) == {}"), t285))
}

///|
/// SIGMAPI_HSENTENCE
fn step_40() -> Unit raise {
  let t286 = sigmapi_tac(@list.List([thm_store.get("hsentence"), thm_store.get("SIGMAPI_FIXPOINT"), thm_store.get("SIGMAPI_PROV")]))
  thm_store.set("SIGMAPI_HSENTENCE", @tactics.prove(@term_syntax.parse_term("∀ Arep : (Term) -> Form, (∀ t : Term, sigmapi(true, 1, Arep(t))) → sigmapi(true, 1, hsentence(Arep))"), t286))
}

///|
/// SIGMAPI_GSENTENCE
fn step_41() -> Unit raise {
  let t287 = sigmapi_tac(@list.List([thm_store.get("gsentence"), thm_store.get("SIGMAPI_HSENTENCE")]))
  thm_store.set("SIGMAPI_GSENTENCE", @tactics.prove(@term_syntax.parse_term("∀ Arep : (Term) -> Form, (∀ t : Term, sigmapi(true, 1, Arep(t))) → sigmapi(false, 1, gsentence(Arep))"), t287))
}

///|
/// HSENTENCE_FIX_STRONG
fn step_42() -> Unit raise {
  let t299 = @simp.rewrite_tac(@list.List([@arithprov.thm("PROV_THM")]))
  let t298 = @simp.rewrite_tac(@list.List([@fol.thm("termval"), @fol.thm("valmod"), @equal.gsym(@tarski.thm("gform"))]))
  let t297 = @simp.asm_rewrite_tac(@list.List([@definability.thm("ARITH_PAIR"), @fol.thm("TERMVAL_NUMERAL")]))
  let t296 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t295 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t292 = @drule.match_mp(@arithprov.thm("ARITH_PROV"))
  let t294 = @tactics.first_assum(fn(x293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s290 = @tactics.mp_tac(x289)
      fn(x291 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s290(x291)
      }
    })(t292(x293))
  })
  let t288 = @tactics.repeat_tac(@tactics.strip_tac)
  let t300 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("hsentence"), @fol.thm("arithtrue"), @tarski.thm("HOLDS_FIXPOINT")])), t288), t294), t295), t296), @tactics.disch_tac), t297), t298), t299)
  thm_store.set("HSENTENCE_FIX_STRONG", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ Arep : (Term) -> Form, (∀ v : (Num) -> Num, ∀ t : Term, holds(v, Arep(t)) == IN(termval(v, t), IMAGE(gform, A))) → (∀ v : (Num) -> Num, holds(v, hsentence(Arep)) == op_bar_minus_minus(A, Not(hsentence(Arep))))"), t300))
}

///|
/// HSENTENCE_FIX
fn step_43() -> Unit raise {
  let t301 = @meson.meson_tac(@list.List([thm_store.get("HSENTENCE_FIX_STRONG")]))
  let t302 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("arithtrue")])), t301)
  thm_store.set("HSENTENCE_FIX", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ Arep : (Term) -> Form, (∀ v : (Num) -> Num, ∀ t : Term, holds(v, Arep(t)) == IN(termval(v, t), IMAGE(gform, A))) → arithtrue(hsentence(Arep)) == op_bar_minus_minus(A, Not(hsentence(Arep)))"), t302))
}

///|
/// GSENTENCE_FIX
fn step_44() -> Unit raise {
  let t303 = @meson.meson_tac(@list.List([thm_store.get("HSENTENCE_FIX_STRONG")]))
  let t304 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("arithtrue"), @fol.thm("holds"), thm_store.get("gsentence")])), t303)
  thm_store.set("GSENTENCE_FIX", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ Arep : (Term) -> Form, (∀ v : (Num) -> Num, ∀ t : Term, holds(v, Arep(t)) == IN(termval(v, t), IMAGE(gform, A))) → arithtrue(gsentence(Arep)) == !op_bar_minus_minus(A, gsentence(Arep))"), t304))
}

///|
/// ground
fn step_45() -> Unit raise {
  thm_store.set("ground", @pair.new_definition(@term_syntax.parse_term("(ground : (Term) -> Bool)((t : Term)) == (FVT(t) == {})")))
}

///|
/// complete_for
fn step_46() -> Unit raise {
  thm_store.set("complete_for", @pair.new_definition(@term_syntax.parse_term("(complete_for : ((Form) -> Bool, (Form) -> Bool) -> Bool)((P : (Form) -> Bool), (A : (Form) -> Bool)) == (∀ p : Form, P(p) && arithtrue(p) → op_bar_minus_minus(A, p))")))
}

///|
/// sound_for
fn step_47() -> Unit raise {
  thm_store.set("sound_for", @pair.new_definition(@term_syntax.parse_term("(sound_for : ((Form) -> Bool, (Form) -> Bool) -> Bool)((P : (Form) -> Bool), (A : (Form) -> Bool)) == (∀ p : Form, P(p) && op_bar_minus_minus(A, p) → arithtrue(p))")))
}

///|
/// consistent
fn step_48() -> Unit raise {
  thm_store.set("consistent", @pair.new_definition(@term_syntax.parse_term("(consistent : ((Form) -> Bool) -> Bool)((A : (Form) -> Bool)) == !(∃ p : Form, op_bar_minus_minus(A, p) && op_bar_minus_minus(A, Not(p)))")))
}

///|
/// CONSISTENT_ALT
fn step_49() -> Unit raise {
  let t305 = @meson.meson_tac(@list.List([@fol.thm("proves_RULES"), @fol.thm("axiom_RULES")]))
  thm_store.set("CONSISTENT_ALT", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, (op_bar_minus_minus(A, p) && op_bar_minus_minus(A, Not(p))) == op_bar_minus_minus(A, False)"), t305))
}

///|
/// DEFINABLE_BY_ONEVAR
fn step_50() -> Unit raise {
  let t315 = @meson.meson_tac(@list.List([]))
  let t314 = @simp.rewrite_tac(@list.List([@class.thm("COND_RAND"), @sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING"), @fol.thm("FVT"), @sets.thm("IN_UNION"), @class.thm("COND_EXPAND"), @sets.thm("NOT_IN_EMPTY"), @trivia.thm("o_THM"), @fol.thm("termval")]))
  let t313 = @simp.asm_rewrite_tac(@list.List([@fol.thm("HOLDS_FORMSUBST"), @fol.thm("FORMSUBST_FV"), @fol.thm("FV"), @fol.thm("holds")]))
  let t312 = @simp.asm_simp_tac(@list.List([thm_store.get("SIGMAPI_CLAUSES"), thm_store.get("SIGMAPI_FORMSUBST")]))
  let t311 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num)"))
  let t310 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_eq_eq_eq(V((x : Num)), V(x)), formsubst((y : Num) => if y == x { V(x) } else { Z }, (p : Form)))"))
  let t307 = @term_syntax.parse_term("(x : Num)")
  let t309 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Form)"))((x308 : @kernel.Thm) => @tactics.x_choose_tac(t307, x308)))
  let t306 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t316 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@tarski.thm("definable_by"), thm_store.get("SIGMA")])), @tactics.eq_tac), t306), t309), t310), t311), t312), t313), t314), t315)
  thm_store.set("DEFINABLE_BY_ONEVAR", @tactics.prove(@term_syntax.parse_term("definable_by(SIGMA(1), (s : (Num) -> Bool)) == (∃ p : Form, ∃ x : Num, SIGMA(1, p) && FV(p) == {x} && (∀ v : (Num) -> Num, holds(v, p) == IN(v(x), s)))"), t316))
}

///|
/// CLOSED_NOT_TRUE
fn step_51() -> Unit raise {
  let t317 = @meson.meson_tac(@list.List([@fol.thm("HOLDS_VALUATION"), @sets.thm("NOT_IN_EMPTY")]))
  let t318 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("closed"), @fol.thm("arithtrue"), @fol.thm("holds")])), t317)
  thm_store.set("CLOSED_NOT_TRUE", @tactics.prove(@term_syntax.parse_term("∀ p : Form, closed(p) → arithtrue(Not(p)) == !arithtrue(p)"), t318))
}

///|
/// G1
fn step_52() -> Unit raise {
  let t362 = @meson.asm_meson_tac(@list.List([thm_store.get("CONSISTENT_ALT")]))
  let t361 = @simp.rewrite_tac(@list.List([@fol.thm("closed"), @sets.thm("IN"), thm_store.get("SIGMA"), thm_store.get("SIGMAPI_CLAUSES"), @fol.thm("FV")]))
  let t360 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t359 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@fol.thm("arithtrue"), @fol.thm("holds")]))])
  let t358 = @tactics.subgoal_then(@term_syntax.parse_term("arithtrue(False)"), fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s356 = @tactics.mp_tac(x355)
    fn(x357 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s356(x357)
    }
  })
  let t354 = @simp.asm_rewrite_tac(@list.List([]))
  let t351 = @drule.match_mp(thm_store.get("CLOSED_NOT_TRUE"))
  let t353 = @tactics.first_assum(fn(x352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s349 = @tactics.subst1_tac(x348)
      fn(x350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s349(x350)
      }
    })(t351(x352))
  })
  let t346 = @meson.asm_meson_tac(@list.List([@fol.thm("closed"), @fol.thm("FV"), thm_store.get("PI")]))
  let t345 = @simp.rewrite_tac(@list.List([thm_store.get("SIGMA"), thm_store.get("SIGMAPI_CLAUSES")]))
  let t344 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t347 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t344), t345), t346), @tactics.all_tac])
  let t343 = @tactics.subgoal_then(@term_syntax.parse_term("arithtrue(Not((G : Form)))"), fn(x340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s341 = @tactics.mp_tac(x340)
    fn(x342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s341(x342)
    }
  })
  let t339 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IN")])), @tactics.all_tac])
  let t338 = @tactics.repeat_tac(@tactics.strip_tac)
  let t337 = @simp.abbrev_tac(@term_syntax.parse_term("(G : Form) == gsentence((t : Term) => formsubst(op_bar_minus_gt((a : Num), t, V), (Arep : Form)))"))
  let t334 = @simp.asm_rewrite_tac(@list.List([@fol.thm("FORMSUBST_FV"), @sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING"), @fol.thm("valmod"), @theorems.thm("UNWIND_THM2")]))
  let t333 = @tactics.match_mp_tac(thm_store.get("FV_GSENTENCE"))
  let t335 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("closed")])), t333), t334)
  let t332 = @simp.asm_simp_tac(@list.List([thm_store.get("SIGMAPI_FORMSUBST")]))
  let t331 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("SIGMA")])))
  let t330 = @tactics.match_mp_tac(thm_store.get("SIGMAPI_GSENTENCE"))
  let t336 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("PI")])), t330), t331), t332), t335, @tactics.all_tac])
  let t329 = @tactics.repeat_tac(@tactics.conj_tac)
  let t328 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) && (a && b → (c : Bool) && (d : Bool)) → a && b && c && d")))
  let t327 = @simp.asm_rewrite_tac(@list.List([]))
  let t326 = @tactics.exists_tac(@term_syntax.parse_term("gsentence((t : Term) => formsubst(op_bar_minus_gt((a : Num), t, V), (Arep : Form)))"))
  let t324 = @simp.rewrite_tac(@list.List([@fol.thm("termval"), @fol.thm("valmod"), @trivia.thm("o_THM")]))
  let t325 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@fol.thm("HOLDS_FORMSUBST")])), t324), @tactics.all_tac])
  let t323 = @simp.rewrite_tac(@list.List([]))
  let t321 = @term_syntax.parse_term("(t : Term) => formsubst(op_bar_minus_gt((a : Num), t, V), (Arep : Form))")
  let t322 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t321]), thm_store.get("GSENTENCE_FIX")))
  let t319 = @tactics.x_choose_then(@term_syntax.parse_term("(a : Num)"))(@tactics.strip_assume_tac)
  let t320 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(Arep : Form)"))(t319))
  let t363 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("sound_for"), @sets.thm("INTER"), @sets.thm("IN_ELIM_THM"), thm_store.get("DEFINABLE_BY_ONEVAR")]))), t320), t322), t323), @tactics.ants_tac), t325), @tactics.strip_tac), t326), t327), t328), t329), t336), t337), t338), t339), t343), t347), t353), t354), @tactics.disch_tac), t358), t359), t360), t361), t362)
  thm_store.set("G1", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, definable_by(SIGMA(1), IMAGE(gform, A)) → (∃ G : Form, PI(1, G) && closed(G) && (sound_for(INTER(PI(1), closed), A) → arithtrue(G) && !op_bar_minus_minus(A, G)) && (sound_for(INTER(SIGMA(1), closed), A) → !op_bar_minus_minus(A, Not(G))))"), t363))
}

///|
/// COMPLETE_SOUND_SENTENCE
fn step_53() -> Unit raise {
  let t378 = @meson.asm_meson_tac(@list.List([@fol.thm("HOLDS_VALUATION"), @sets.thm("NOT_IN_EMPTY")]))
  let t377 = @simp.rewrite_tac(@list.List([@fol.thm("closed"), @fol.thm("FV"), @fol.thm("arithtrue"), @fol.thm("holds")]))
  let t376 = @simp.rewrite_tac(@list.List([thm_store.get("SIGMAPI_CLAUSES")]))
  let t375 = @tactics.disch_then(fn(x372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x372
    let t374 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Not((p : Form))"), th))
    @tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(p : Form)")), t374)
  })
  let t371 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x365 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s366 = @tactics.assume_tac(x365)
    fn(x367 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s366(x367)
    }
  }, fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s369 = @tactics.mp_tac(x368)
    fn(x370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s369(x370)
    }
  }))
  let t364 = @simp.rewrite_tac(@list.List([@class.thm("NOT_EXISTS_THM")]))
  let t379 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("consistent"), thm_store.get("sound_for"), thm_store.get("complete_for"), @sets.thm("IN"), @sets.thm("INTER"), @sets.thm("IN_ELIM_THM")])), t364), t371), t375), t376), t377), t378)
  thm_store.set("COMPLETE_SOUND_SENTENCE", @tactics.prove(@term_syntax.parse_term("consistent((A : (Form) -> Bool)) && complete_for(INTER(sigmapi(!(b : Bool), (n : Num)), closed), A) → sound_for(INTER(sigmapi(b, n), closed), A)"), t379))
}

///|
/// G1_TRAD
fn step_54() -> Unit raise {
  let t384 = @simp.asm_simp_tac(@list.List([thm_store.get("COMPLETE_SOUND_SENTENCE")]))
  let t383 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t382 = @simp.asm_rewrite_tac(@list.List([thm_store.get("SIGMA"), thm_store.get("PI")]))
  let t381 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(A : (Form) -> Bool)"), thm_store.get("G1")))
  let t380 = @tactics.repeat_tac(@tactics.strip_tac)
  let t385 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("SIGMA")])), t380), t381), t382), t383), t384)
  thm_store.set("G1_TRAD", @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, consistent(A) && complete_for(INTER(SIGMA(1), closed), A) && definable_by(SIGMA(1), IMAGE(gform, A)) → (∃ G : Form, PI(1, G) && closed(G) && arithtrue(G) && !op_bar_minus_minus(A, G) && (sound_for(INTER(SIGMA(1), closed), A) → !op_bar_minus_minus(A, Not(G))))"), t385))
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
}
