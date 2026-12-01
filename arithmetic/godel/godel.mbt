// Translated from upstream Arithmetic/godel.ml; edit this file directly.

///|
let sigmapi_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sigmapi_RULES")

///|
/// `sigmapi_RULES`
pub fn sigmapi_rules() -> @kernel.Thm {
  sigmapi_rules_c.get()
}

///|
let sigmapi_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sigmapi_INDUCT")

///|
/// `sigmapi_INDUCT`
pub fn sigmapi_induct() -> @kernel.Thm {
  sigmapi_induct_c.get()
}

///|
let sigmapi_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sigmapi_CASES")

///|
/// `sigmapi_CASES`
pub fn sigmapi_cases() -> @kernel.Thm {
  sigmapi_cases_c.get()
}

///|
/// sigmapi_RULES, sigmapi_INDUCT, sigmapi_CASES
fn step_1() -> Unit raise {
  let (sigmapi_rules, sigmapi_induct, sigmapi_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ b : Bool, ∀ n : Num, (sigmapi : (Bool, Num, Form) -> Bool)(b, n, False)) && (∀ b : Bool, ∀ n : Num, sigmapi(b, n, True)) && (∀ b : Bool, ∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_eq_eq_eq(s, t))) && (∀ b : Bool, ∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt(s, t))) && (∀ b : Bool, ∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt_eq(s, t))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, sigmapi(!b, n, p) → sigmapi(b, n, Not(p))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, ∀ q : Form, sigmapi(b, n, p) && sigmapi(b, n, q) → sigmapi(b, n, op_amp_amp(p, q))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, ∀ q : Form, sigmapi(b, n, p) && sigmapi(b, n, q) → sigmapi(b, n, op_bar_bar(p, q))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, ∀ q : Form, sigmapi(!b, n, p) && sigmapi(b, n, q) → sigmapi(b, n, op_minus_minus_gt(p, q))) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, ∀ q : Form, (∀ b : Bool, sigmapi(b, n, p)) && (∀ b : Bool, sigmapi(b, n, q)) → sigmapi(b, n, op_lt_minus_gt(p, q))) && (∀ n : Num, ∀ x : Num, ∀ p : Form, sigmapi(true, n, p) && !(n == 0) → sigmapi(true, n, op_q_q(x, p))) && (∀ n : Num, ∀ x : Num, ∀ p : Form, sigmapi(false, n, p) && !(n == 0) → sigmapi(false, n, op_bang_bang(x, p))) && (∀ b : Bool, ∀ n : Num, ∀ x : Num, ∀ p : Form, ∀ t : Term, sigmapi(b, n, p) && !IN(x, FVT(t)) → sigmapi(b, n, op_q_q(x, op_amp_amp(op_lt_lt(V(x), t), p)))) && (∀ b : Bool, ∀ n : Num, ∀ x : Num, ∀ p : Form, ∀ t : Term, sigmapi(b, n, p) && !IN(x, FVT(t)) → sigmapi(b, n, op_q_q(x, op_amp_amp(op_lt_lt_eq(V(x), t), p)))) && (∀ b : Bool, ∀ n : Num, ∀ x : Num, ∀ p : Form, ∀ t : Term, sigmapi(b, n, p) && !IN(x, FVT(t)) → sigmapi(b, n, op_bang_bang(x, op_minus_minus_gt(op_lt_lt(V(x), t), p)))) && (∀ b : Bool, ∀ n : Num, ∀ x : Num, ∀ p : Form, ∀ t : Term, sigmapi(b, n, p) && !IN(x, FVT(t)) → sigmapi(b, n, op_bang_bang(x, op_minus_minus_gt(op_lt_lt_eq(V(x), t), p)))) && (∀ b : Bool, ∀ c : Bool, ∀ n : Num, ∀ p : Form, sigmapi(b, n, p) → sigmapi(c, n + 1, p))"))
  sigmapi_rules_c.set(sigmapi_rules)
  sigmapi_induct_c.set(sigmapi_induct)
  sigmapi_cases_c.set(sigmapi_cases)
}

///|
/// SIGMA
fn step_2() -> Unit raise {
  sigma_c.set(@pair.new_definition(@term_syntax.parse_term("(SIGMA : (Num, Form) -> Bool) == sigmapi(true)")))
}

///|
let sigma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMA")

///|
/// `SIGMA`
pub fn sigma() -> @kernel.Thm {
  sigma_c.get()
}

///|
/// PI
fn step_3() -> Unit raise {
  pi_c.set(@pair.new_definition(@term_syntax.parse_term("(PI : (Num, Form) -> Bool) == sigmapi(false)")))
}

///|
let pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PI")

///|
/// `PI`
pub fn pi() -> @kernel.Thm {
  pi_c.get()
}

///|
/// DELTA
fn step_4() -> Unit raise {
  delta_c.set(@pair.new_definition(@term_syntax.parse_term("(DELTA : (Num, Form) -> Bool)((n : Num), (p : Form)) == (SIGMA(n, p) && PI(n, p))")))
}

///|
let delta_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DELTA")

///|
/// `DELTA`
pub fn delta() -> @kernel.Thm {
  delta_c.get()
}

///|
/// SIGMAPI_PROP
fn step_5() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([sigmapi_rules()]))
  let t19 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t18 = @simp.rewrite_tac(@list.List([@theorems.conj_aci()]))
  let t17 = @simp.asm_rewrite_tac(@list.List([@arith.add1()]))
  let t16 = @class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)"))
  let t15 = @simp.asm_rewrite_tac(@list.List([]))
  let t14 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(SUC((m : Num)) == (n : Num) + 1) == (n == m)")), @theorems.unwind_thm2()]))
  let t13 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(0 == (n : Num) + 1)"))]))
  let t12 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc()), @theorems.right_exists_and_thm(), @theorems.unwind_thm1(), @class.forall_bool_thm()]))
  let t11 = @simp.rewrite_tac(@list.List([@fol.form_distinct(), @fol.form_inj()]))
  let t10 = @simp.gen_rewrite_tac(fn(x7 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s8 = @equal.land_conv(x7)
    fn(x9 : @kernel.Term) -> @kernel.Thm raise {
      s8(x9)
    }
  }, @list.List([sigmapi_cases()]))
  let t6 = @tactics.repeat_tac(@tactics.strip_tac)
  let t5 = @simp.rewrite_tac(@list.List([@nums.not_suc(), @arith.suc_sub1()]))
  let t4 = @simp.gen_rewrite_tac(fn(x1 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s2 = @equal.depth_conv(x1)
    fn(x3 : @kernel.Term) -> @kernel.Thm raise {
      s2(x3)
    }
  }, @list.List([@theorems.and_forall_thm()]))
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([sigmapi_rules()])), t4), @nums.induct_tac), t5), t6), t10), t11), t12), t13), t14), t15), t16), t17), t18), t19), t20)
  sigmapi_prop_c.set(@tactics.prove(@term_syntax.parse_term("(∀ n : Num, ∀ b : Bool, sigmapi(b, n, False) == true) && (∀ n : Num, ∀ b : Bool, sigmapi(b, n, True) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_eq_eq_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, sigmapi(b, n, Not(p)) == sigmapi(!b, n, p)) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_amp_amp(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_bar_bar(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_minus_minus_gt(p, q)) == (sigmapi(!b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_lt_minus_gt(p, q)) == ((sigmapi(b, n, p) && sigmapi(!b, n, p)) && sigmapi(b, n, q) && sigmapi(!b, n, q)))"), t21))
}

///|
let sigmapi_prop_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_PROP")

///|
/// `SIGMAPI_PROP`
pub fn sigmapi_prop() -> @kernel.Thm {
  sigmapi_prop_c.get()
}

///|
/// SIGMAPI_MONO_LEMMA
fn step_6() -> Unit raise {
  let t33 = @meson.asm_meson_tac(@list.List([sigmapi_rules()]))
  let t32 = @tactics.pop_assum(fn(x29 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s30 = @tactics.mp_tac(x29)
    fn(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s30(x31)
    }
  })
  let t25 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → n == n - 1 + 1")))
  let t27 = @tactics.first_x_assum(fn(x26 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s23 = @tactics.subst1_tac(x22)
      fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s23(x24)
      }
    })(t25(x26))
  })
  let t28 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t27)
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.repeat_tac(@tactics.strip_tac), t28])), t32), t33)
  sigmapi_mono_lemma_c.set(@tactics.prove(@term_syntax.parse_term("(∀ b : Bool, ∀ n : Num, ∀ p : Form, sigmapi(b, n, p) → sigmapi(b, n + 1, p)) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, !(n == 0) && sigmapi(b, n - 1, p) → sigmapi(b, n, p)) && (∀ b : Bool, ∀ n : Num, ∀ p : Form, !(n == 0) && sigmapi(!b, n - 1, p) → sigmapi(b, n, p))"), t34))
}

///|
let sigmapi_mono_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_MONO_LEMMA")

///|
/// `SIGMAPI_MONO_LEMMA`
pub fn sigmapi_mono_lemma() -> @kernel.Thm {
  sigmapi_mono_lemma_c.get()
}

///|
/// SIGMAPI_REV_EXISTS
fn step_7() -> Unit raise {
  let t44 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) < n + 1")), sigmapi_rules()]))
  let t43 = @simp.asm_rewrite_tac(@list.List([sigmapi_prop()]))
  let t42 = @tactics.repeat_tac(@tactics.strip_tac)
  let t41 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc()), @theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t40 = @simp.rewrite_tac(@list.List([@fol.form_distinct(), @fol.form_inj()]))
  let t39 = @simp.gen_rewrite_tac(fn(x36 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s37 = @equal.land_conv(x36)
    fn(x38 : @kernel.Term) -> @kernel.Thm raise {
      s37(x38)
    }
  }, @list.List([sigmapi_cases()]))
  let t35 = @tactics.repeat_tac(@tactics.gen_tac)
  let t45 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.num_wf()), @tactics.gen_tac), @tactics.disch_tac), t35), t39), t40), t41), t42), t43), t44)
  sigmapi_rev_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_q_q(x, p)) → sigmapi(b, n, p)"), t45))
}

///|
let sigmapi_rev_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_REV_EXISTS")

///|
/// `SIGMAPI_REV_EXISTS`
pub fn sigmapi_rev_exists() -> @kernel.Thm {
  sigmapi_rev_exists_c.get()
}

///|
/// SIGMAPI_REV_FORALL
fn step_8() -> Unit raise {
  let t55 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) < n + 1")), sigmapi_rules()]))
  let t54 = @simp.asm_rewrite_tac(@list.List([sigmapi_prop()]))
  let t53 = @tactics.repeat_tac(@tactics.strip_tac)
  let t52 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc()), @theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t51 = @simp.rewrite_tac(@list.List([@fol.form_distinct(), @fol.form_inj()]))
  let t50 = @simp.gen_rewrite_tac(fn(x47 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s48 = @equal.land_conv(x47)
    fn(x49 : @kernel.Term) -> @kernel.Thm raise {
      s48(x49)
    }
  }, @list.List([sigmapi_cases()]))
  let t46 = @tactics.repeat_tac(@tactics.gen_tac)
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.num_wf()), @tactics.gen_tac), @tactics.disch_tac), t46), t50), t51), t52), t53), t54), t55)
  sigmapi_rev_forall_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_bang_bang(x, p)) → sigmapi(b, n, p)"), t56))
}

///|
let sigmapi_rev_forall_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_REV_FORALL")

///|
/// `SIGMAPI_REV_FORALL`
pub fn sigmapi_rev_forall() -> @kernel.Thm {
  sigmapi_rev_forall_c.get()
}

///|
/// SIGMAPI_CLAUSES_CODE
fn step_9() -> Unit raise {
  let t158 = @simp.asm_simp_tac(@list.List([@arith.sub_add(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 1 <= n"))]))
  let t155 = @drule.match_mp(@lib.last(@bool.conjuncts_rule(sigmapi_rules())))
  let t157 = @tactics.disch_then(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x152 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s153 = @tactics.mp_tac(x152)
      fn(x154 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s153(x154)
      }
    })(t155(x156))
  })
  let t150 = @drule.match_mp(sigmapi_rev_forall())
  let t159 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.choose_then(fn(x151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s148 = @tactics.mp_tac(x147)
      fn(x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s148(x149)
      }
    })(t150(x151))
  })), t157), t158)
  let t146 = @meson.asm_meson_tac(@list.List([]))
  let t145 = @simp.rewrite_tac(@list.List([@fol.form_distinct(), @fol.form_inj()]))
  let t144 = @simp.once_rewrite_tac(@list.List([sigmapi_cases()]))
  let t143 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t160 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.exists_bool_thm()])), t143), t144), t145), t146), t159])
  let t142 = @simp.asm_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t161 = @tactics.thenl(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(b : Bool)")), t142), t160)
  let t141 = @simp.asm_simp_tac(@list.List([@arith.sub_add(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 1 <= n"))]))
  let t138 = @drule.match_mp(@lib.last(@bool.conjuncts_rule(sigmapi_rules())))
  let t140 = @tactics.disch_then(fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x135 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s136 = @tactics.mp_tac(x135)
      fn(x137 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s136(x137)
      }
    })(t138(x139))
  })
  let t132 = @drule.match_mp(sigmapi_rev_forall())
  let t134 = @tactics.first_x_assum(@tactics.choose_then(fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x129 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s130 = @tactics.mp_tac(x129)
      fn(x131 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s130(x131)
      }
    })(t132(x133))
  }))
  let t128 = @simp.asm_rewrite_tac(@list.List([]))
  let t162 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.disj_cases_then(fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s126 = @tactics.assume_tac(x125)
    fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s126(x127)
    }
  })), t128), t134), t140), t141)
  let t122 = @meson.asm_meson_tac(@list.List([]))
  let t121 = @simp.rewrite_tac(@list.List([@fol.form_distinct(), @fol.form_inj()]))
  let t120 = @simp.once_rewrite_tac(@list.List([sigmapi_cases()]))
  let t119 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t123 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.exists_bool_thm()])), t119), t120), t121), t122)
  let t118 = @simp.asm_simp_tac(@list.List([@arith.sub_add(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 1 <= n"))]))
  let t115 = @drule.match_mp(@lib.last(@bool.conjuncts_rule(sigmapi_rules())))
  let t117 = @tactics.disch_then(fn(x116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s113 = @tactics.mp_tac(x112)
      fn(x114 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s113(x114)
      }
    })(t115(x116))
  })
  let t110 = @drule.match_mp(sigmapi_rev_exists())
  let t124 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.choose_then(fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s108 = @tactics.mp_tac(x107)
      fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s108(x109)
      }
    })(t110(x111))
  })), t117), t118), t123])
  let t106 = @simp.asm_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool)) == a) == (b → a)"))]))
  let t163 = @tactics.thenl(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(b : Bool)")), t106), t124)
  let t105 = @simp.asm_simp_tac(@list.List([@arith.sub_add(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → 1 <= n"))]))
  let t102 = @drule.match_mp(@lib.last(@bool.conjuncts_rule(sigmapi_rules())))
  let t104 = @tactics.disch_then(fn(x103 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x99 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s100 = @tactics.mp_tac(x99)
      fn(x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s100(x101)
      }
    })(t102(x103))
  })
  let t96 = @drule.match_mp(sigmapi_rev_exists())
  let t98 = @tactics.first_x_assum(@tactics.choose_then(fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s94 = @tactics.mp_tac(x93)
      fn(x95 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s94(x95)
      }
    })(t96(x97))
  }))
  let t92 = @simp.asm_rewrite_tac(@list.List([]))
  let t164 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.disj_cases_then(fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s90 = @tactics.assume_tac(x89)
    fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s90(x91)
    }
  })), t92), t98), t104), t105), t163, t162, t161])
  let t88 = @simp.asm_rewrite_tac(@list.List([@class.contrapos_thm()]))
  let t83 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm2()]))
  let t82 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → (n == (m : Num) + 1) == (m == n - 1)"))]))
  let t80 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(0 == (n : Num) + 1)"))]))
  let t81 = @tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t80)
  let t78 = @simp.simp_tac(@list.List([]))
  let t77 = @simp.rewrite_tac(@list.List([sigmapi_prop()]))
  let t76 = @tactics.repeat_tac(@tactics.pop_assum(fn(x73 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s74 = @tactics.mp_tac(x73)
    fn(x75 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s74(x75)
    }
  }))
  let t72 = @tactics.first_x_assum(fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s70 = @tactics.subst_all_tac(x69)
    fn(x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s70(x71)
    }
  })
  let t68 = @tactics.repeat_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.abs_tac))
  let t79 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()])), t68), @tactics.eq_tac), @tactics.strip_tac), t72), t76), t77), t78), @tactics.all_tac]))
  let t67 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (a' : Bool) && (!a' → (b : Bool) == (b' : Bool)) → (a || b) == (a' || b')")))
  let t66 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(if (b : Bool) && (c : Bool) || (d : Bool) { (e : Bool) } else { c && (f : Bool) }) == (d && e || c && !d && (if b { e } else { f }))"))]))
  let t65 = @simp.rewrite_tac(@list.List([@theorems.conj_assoc(), @theorems.or_exists_thm(), @equal.gsym(@theorems.right_or_distrib())]))
  let t64 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) || (b : Bool) || (c : Bool) || (d : Bool)) == ((b || c) || a || d)"))]))
  let t63 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.conj_assoc()), @theorems.right_exists_and_thm(), @theorems.unwind_thm1()]))
  let t62 = @simp.rewrite_tac(@list.List([@fol.form_distinct(), @fol.form_inj()]))
  let t61 = @simp.gen_rewrite_tac(fn(x58 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s59 = @equal.land_conv(x58)
    fn(x60 : @kernel.Term) -> @kernel.Thm raise {
      s59(x60)
    }
  }, @list.List([sigmapi_cases()]))
  let t57 = @tactics.repeat_tac(@tactics.gen_tac)
  let t165 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([sigmapi_prop()])), @tactics.conj_tac), t57), t61), t62), t63), t64), t65), t66), t67), t79), t81), t82), t83), fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x84 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x84
      @class.asm_cases_tac(@basics.find_term(fn(x86 : @kernel.Term) -> Bool raise {
        @basics.is_exists(x86)
      }, w))
    })(x87)(x87)
  }), t88), t164)
  sigmapi_clauses_code_c.set(@tactics.prove(@term_syntax.parse_term("(∀ n : Num, ∀ b : Bool, sigmapi(b, n, False) == true) && (∀ n : Num, ∀ b : Bool, sigmapi(b, n, True) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_eq_eq_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, sigmapi(b, n, Not(p)) == sigmapi(!b, n, p)) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_amp_amp(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_bar_bar(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_minus_minus_gt(p, q)) == (sigmapi(!b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_lt_minus_gt(p, q)) == ((sigmapi(b, n, p) && sigmapi(!b, n, p)) && sigmapi(b, n, q) && sigmapi(!b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_q_q(x, p)) == (if b && !(n == 0) || (∃ q : Form, ∃ t : Term, (p == op_amp_amp(op_lt_lt(V(x), t), q) || p == op_amp_amp(op_lt_lt_eq(V(x), t), q)) && !IN(x, FVT(t))) { sigmapi(b, n, p) } else { !(n == 0) && sigmapi(!b, n - 1, op_q_q(x, p)) })) && (∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_bang_bang(x, p)) == (if !b && !(n == 0) || (∃ q : Form, ∃ t : Term, (p == op_minus_minus_gt(op_lt_lt(V(x), t), q) || p == op_minus_minus_gt(op_lt_lt_eq(V(x), t), q)) && !IN(x, FVT(t))) { sigmapi(b, n, p) } else { !(n == 0) && sigmapi(!b, n - 1, op_bang_bang(x, p)) }))"), t165))
}

///|
let sigmapi_clauses_code_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_CLAUSES_CODE")

///|
/// `SIGMAPI_CLAUSES_CODE`
pub fn sigmapi_clauses_code() -> @kernel.Thm {
  sigmapi_clauses_code_c.get()
}

///|
/// SIGMAPI_CLAUSES
fn step_10() -> Unit raise {
  let t182 = @meson.meson_tac(@list.List([]))
  let t181 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) - 1 == 0) == (2 <= n)"))]))
  let t180 = @simp.gen_rewrite_tac(fn(x177 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s178 = @equal.land_conv(x177)
    fn(x179 : @kernel.Term) -> @kernel.Thm raise {
      s178(x179)
    }
  }, @list.List([sigmapi_clauses_code()]))
  let t176 = @simp.asm_rewrite_tac(@list.List([]))
  let t175 = @simp.asm_rewrite_tac(@list.List([]))
  let t174 = @class.bool_cases_tac(@term_syntax.parse_term("(b : Bool)"))
  let t173 = @simp.asm_rewrite_tac(@list.List([@calc_num.arith()]))
  let t172 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t171 = @simp.rewrite_tac(@list.List([]))
  let t170 = @simp.gen_rewrite_tac(fn(x167 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s168 = @equal.land_conv(x167)
    fn(x169 : @kernel.Term) -> @kernel.Thm raise {
      s168(x169)
    }
  }, @list.List([sigmapi_clauses_code()]))
  let t166 = @tactics.repeat_tac(@tactics.gen_tac)
  let t183 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.conj_tac), t166), t170), t171), t172), t173), t174), t175), @class.cond_cases_tac), t176), t180), t181), t182)
  sigmapi_clauses_c.set(@tactics.prove(@term_syntax.parse_term("(∀ n : Num, ∀ b : Bool, sigmapi(b, n, False) == true) && (∀ n : Num, ∀ b : Bool, sigmapi(b, n, True) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_eq_eq_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ s : Term, ∀ t : Term, sigmapi(b, n, op_lt_lt_eq(s, t)) == true) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, sigmapi(b, n, Not(p)) == sigmapi(!b, n, p)) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_amp_amp(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_bar_bar(p, q)) == (sigmapi(b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_minus_minus_gt(p, q)) == (sigmapi(!b, n, p) && sigmapi(b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ p : Form, ∀ q : Form, sigmapi(b, n, op_lt_minus_gt(p, q)) == ((sigmapi(b, n, p) && sigmapi(!b, n, p)) && sigmapi(b, n, q) && sigmapi(!b, n, q))) && (∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_q_q(x, p)) == (if b && !(n == 0) || (∃ q : Form, ∃ t : Term, (p == op_amp_amp(op_lt_lt(V(x), t), q) || p == op_amp_amp(op_lt_lt_eq(V(x), t), q)) && !IN(x, FVT(t))) { sigmapi(b, n, p) } else { 2 <= n && sigmapi(!b, n - 1, p) })) && (∀ n : Num, ∀ b : Bool, ∀ x : Num, ∀ p : Form, sigmapi(b, n, op_bang_bang(x, p)) == (if !b && !(n == 0) || (∃ q : Form, ∃ t : Term, (p == op_minus_minus_gt(op_lt_lt(V(x), t), q) || p == op_minus_minus_gt(op_lt_lt_eq(V(x), t), q)) && !IN(x, FVT(t))) { sigmapi(b, n, p) } else { 2 <= n && sigmapi(!b, n - 1, p) }))"), t183))
}

///|
let sigmapi_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_CLAUSES")

///|
/// `SIGMAPI_CLAUSES`
pub fn sigmapi_clauses() -> @kernel.Thm {
  sigmapi_clauses_c.get()
}

///|
/// SIGMAPI_FORMSUBST
fn step_11() -> Unit raise {
  let t240 = @simp.asm_rewrite_tac(@list.List([@fol.valmod(), @sets.in_union()]))
  let t239 = @tactics.exists_tac(@term_syntax.parse_term("(y : Num)"))
  let t238 = @simp.rewrite_tac(@list.List([@class.contrapos_thm(), @fol.formsubst_fv(), @sets.in_elim_thm(), @fol.fv()]))
  let t233 = @tactics.thenl(@class.cond_cases_tac, @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))]))
  let t232 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) || (b : Bool) || (c : Bool)) && !a) == (!a && b || !a && c)"))]))
  let t231 = @simp.rewrite_tac(@list.List([@sets.in_delete(), @sets.in_union(), @sets.in_sing(), @equal.gsym(@theorems.disj_assoc())]))
  let t230 = @simp.rewrite_tac(@list.List([@fol.fv(), @fol.fvt()]))
  let t229 = @tactics.first_x_assum(fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s227 = @tactics.subst_all_tac(x226)
    fn(x228 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s227(x228)
    }
  })
  let t225 = @tactics.first_x_assum(fn(x219 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x219
    @simp.gen_rewrite_tac((x224 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x221 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s222 = @equal.land_conv(x221)
      fn(x223 : @kernel.Term) -> @kernel.Thm raise {
        s222(x223)
      }
    }, x224), @list.List([@equal.sym(th)]))
  })
  let t218 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s213 = @tactics.assume_tac(x212)
    fn(x214 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s213(x214)
    }
  }, fn(x215 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s216 = @tactics.mp_tac(x215)
    fn(x217 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s216(x217)
    }
  }))
  let t211 = @tactics.thenl(@class.cond_cases_tac, @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac]))
  let t210 = @simp.rewrite_tac(@list.List([@fol.valmod()]))
  let t209 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t208 = @simp.rewrite_tac(@list.List([@fol.termsubst_fvt(), @sets.in_elim_thm(), @class.not_exists_thm()]))
  let t207 = @simp.rewrite_tac(@list.List([@theorems.unwind_thm1(), @fol.termsubst(), @fol.valmod_basic()]))
  let t206 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((((a : Bool) && (b : Bool)) && (c : Bool)) && (d : Bool)) == (b && c && a && d)"))]))
  let t205 = @simp.rewrite_tac(@list.List([@fol.form_distinct()]))
  let t204 = @simp.asm_rewrite_tac(@list.List([@fol.formsubst(), @fol.form_inj(), @fol.termsubst()]))
  let t203 = @simp.asm_simp_tac(@list.List([sigmapi_mono_lemma(), @int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → !(n == 0)"))]))
  let t202 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) → (p' : Bool)) && ((x : Bool) → (x' : Bool)) && ((y : Bool) → (y' : Bool)) && (y → x) → (if p { x } else { y }) → (if p' { x' } else { y' })")))
  let t201 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t199 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm()]))
  let t198 = @simp.asm_simp_tac(@list.List([]))
  let t197 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((if (p : Bool) || (q : Bool) { (x : Bool) } else { (y : Bool) }) → (if p || (q' : Bool) { (x' : Bool) } else { (y' : Bool) })) == ((p && x → x') && (!p → (if q { x } else { y }) → (if q' { x' } else { y' })))"))]))
  let t196 = @simp.rewrite_tac(@list.List([sigmapi_clauses()]))
  let t195 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t194 = @simp.rewrite_tac(@list.List([@fol.fv()]))
  let t191 = @term_syntax.parse_term("(b : Bool)")
  let t192 = @term_syntax.parse_term("(n : Num)")
  let t193 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : (Num) -> Term)"), t192, t191]))
  let t190 = @simp.rewrite_tac(@list.List([@theorems.and_forall_thm()]))
  let t189 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) && (c : Bool)) → (a → b) && (a → c)")))
  let t187 = @term_syntax.parse_term("(p : Form)")
  let t188 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Num)"), t187]))
  let t186 = @simp.rewrite_tac(@list.List([@theorems.and_forall_thm()]))
  let t185 = @simp.simp_tac(@list.List([]))
  let t184 = @simp.rewrite_tac(@list.List([sigmapi_clauses(), @fol.formsubst()]))
  let t241 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induct()), t184), t185), t186), t188), t189), @tactics.disch_tac), t190), t193), t194), @pair.let_tac), t195), t196), t197), t198), t199), @tactics.conj_tac), t201), t202), t203), @tactics.strip_tac), t204), t205), t206), t207), t208), t209), t210), t211), t218), t225), t229), t230), t231), t232), t233), fn(x237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x234
      let t = @equal.lhand(@kernel.rand(w))
      let t236 = @tactics.spec_tac(t, @term_syntax.parse_term("(u : Num)"))
      @tactics.then_tac(@tactics.mp_tac(@bool.spec(@kernel.rand(@kernel.rand(t)), @fol.variant_thm())), t236)
    })(x237)(x237)
  }), t238), @tactics.gen_tac), @tactics.disch_tac), t239), t240)
  sigmapi_formsubst_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ v : (Num) -> Term, ∀ n : Num, ∀ b : Bool, sigmapi(b, n, p) → sigmapi(b, n, formsubst(v, p))"), t241))
}

///|
let sigmapi_formsubst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_FORMSUBST")

///|
/// `SIGMAPI_FORMSUBST`
pub fn sigmapi_formsubst() -> @kernel.Thm {
  sigmapi_formsubst_c.get()
}

///|
/// `SIGMAPI_TAC`
pub fn sigmapi_tac(x242 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let ths = x242
  let t246 = @equal.gsym(@theorems.exists_refl())
  let ths_p = ths.concat(@list.List([sigmapi_clauses(), @fol.form_distinct(), @fol.form_inj(), @equal.gsym(@theorems.conj_assoc()), @theorems.unwind_thm1(), t246, @fol.fvt(), @sets.in_sing(), @calc_num.arith_eq()]))
  let t247 = @simp.asm_simp_tac(ths_p)
  let t248 = @tactics.then_tac(@simp.rewrite_tac(ths_p), t247)
  let t245 = @tactics.try_tac(@tactics.match_mp_tac(sigmapi_formsubst()))
  let t244 = @simp.rewrite_tac(ths)
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t244), t245), t248)
}

///|
/// SIGMAPI_DIVIDES
fn step_12() -> Unit raise {
  let t249 = sigmapi_tac(@list.List([@definability.arith_divides()]))
  sigmapi_divides_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi((b : Bool), n, arith_divides(s, t))"), t249))
}

///|
let sigmapi_divides_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_DIVIDES")

///|
/// `SIGMAPI_DIVIDES`
pub fn sigmapi_divides() -> @kernel.Thm {
  sigmapi_divides_c.get()
}

///|
/// SIGMAPI_PRIME
fn step_13() -> Unit raise {
  let t250 = sigmapi_tac(@list.List([@definability.arith_prime(), sigmapi_divides()]))
  sigmapi_prime_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ t : Term, sigmapi((b : Bool), n, arith_prime(t))"), t250))
}

///|
let sigmapi_prime_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_PRIME")

///|
/// `SIGMAPI_PRIME`
pub fn sigmapi_prime() -> @kernel.Thm {
  sigmapi_prime_c.get()
}

///|
/// SIGMAPI_PRIMEPOW
fn step_14() -> Unit raise {
  let t251 = sigmapi_tac(@list.List([@definability.arith_primepow(), sigmapi_divides(), sigmapi_prime()]))
  sigmapi_primepow_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ s : Term, ∀ t : Term, sigmapi((b : Bool), n, arith_primepow(s, t))"), t251))
}

///|
let sigmapi_primepow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_PRIMEPOW")

///|
/// `SIGMAPI_PRIMEPOW`
pub fn sigmapi_primepow() -> @kernel.Thm {
  sigmapi_primepow_c.get()
}

///|
/// SIGMAPI_RTC
fn step_15() -> Unit raise {
  let t256 = @simp.asm_rewrite_tac(@list.List([]))
  let t254 = @equal.gsym(@theorems.exists_refl())
  let t255 = @simp.rewrite_tac(@list.List([sigmapi_clauses(), @fol.form_inj(), @equal.gsym(@theorems.conj_assoc()), @theorems.unwind_thm1(), t254, @fol.fvt(), @sets.in_sing(), @calc_num.arith_eq(), sigmapi_divides(), sigmapi_prime(), sigmapi_primepow(), @fol.form_distinct()]))
  let t253 = @tactics.match_mp_tac(sigmapi_formsubst())
  let t252 = @simp.rewrite_tac(@list.List([@definability.arith_rtc()]))
  let t257 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t252), t253), t255), t256)
  sigmapi_rtc_c.set(@tactics.prove(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, sigmapi(true, 1, (R : (Term, Term) -> Form)(s, t))) → (∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_rtc(R, s, t)))"), t257))
}

///|
let sigmapi_rtc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_RTC")

///|
/// `SIGMAPI_RTC`
pub fn sigmapi_rtc() -> @kernel.Thm {
  sigmapi_rtc_c.get()
}

///|
/// SIGMAPI_RTCP
fn step_16() -> Unit raise {
  let t262 = @simp.asm_rewrite_tac(@list.List([]))
  let t260 = @equal.gsym(@theorems.exists_refl())
  let t261 = @simp.rewrite_tac(@list.List([sigmapi_clauses(), @fol.form_inj(), @equal.gsym(@theorems.conj_assoc()), @theorems.unwind_thm1(), t260, @fol.fvt(), @sets.in_sing(), @calc_num.arith_eq(), sigmapi_divides(), sigmapi_prime(), sigmapi_primepow(), @fol.form_distinct()]))
  let t259 = @tactics.match_mp_tac(sigmapi_formsubst())
  let t258 = @simp.rewrite_tac(@list.List([@definability.arith_rtcp()]))
  let t263 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t258), t259), t261), t262)
  sigmapi_rtcp_c.set(@tactics.prove(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, (R : (Term, Term, Term) -> Form)(s, t, u))) → (∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, arith_rtcp(R, s, t, u)))"), t263))
}

///|
let sigmapi_rtcp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_RTCP")

///|
/// `SIGMAPI_RTCP`
pub fn sigmapi_rtcp() -> @kernel.Thm {
  sigmapi_rtcp_c.get()
}

///|
/// SIGMAPI_TERM1
fn step_17() -> Unit raise {
  let t264 = sigmapi_tac(@list.List([@arithprov.arith_term1()]))
  sigmapi_term1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_term1(s, t))"), t264))
}

///|
let sigmapi_term1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_TERM1")

///|
/// `SIGMAPI_TERM1`
pub fn sigmapi_term1() -> @kernel.Thm {
  sigmapi_term1_c.get()
}

///|
/// SIGMAPI_TERM
fn step_18() -> Unit raise {
  let t265 = sigmapi_tac(@list.List([@arithprov.arith_term(), sigmapi_rtc(), sigmapi_term1()]))
  sigmapi_term_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, sigmapi(true, 1, arith_term(t))"), t265))
}

///|
let sigmapi_term_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_TERM")

///|
/// `SIGMAPI_TERM`
pub fn sigmapi_term() -> @kernel.Thm {
  sigmapi_term_c.get()
}

///|
/// SIGMAPI_FORM1
fn step_19() -> Unit raise {
  let t266 = sigmapi_tac(@list.List([@arithprov.arith_form1(), sigmapi_term()]))
  sigmapi_form1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_form1(s, t))"), t266))
}

///|
let sigmapi_form1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_FORM1")

///|
/// `SIGMAPI_FORM1`
pub fn sigmapi_form1() -> @kernel.Thm {
  sigmapi_form1_c.get()
}

///|
/// SIGMAPI_FORM
fn step_20() -> Unit raise {
  let t267 = sigmapi_tac(@list.List([@arithprov.arith_form(), sigmapi_rtc(), sigmapi_form1()]))
  sigmapi_form_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, sigmapi(true, 1, arith_form(t))"), t267))
}

///|
let sigmapi_form_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_FORM")

///|
/// `SIGMAPI_FORM`
pub fn sigmapi_form() -> @kernel.Thm {
  sigmapi_form_c.get()
}

///|
/// SIGMAPI_FREETERM1
fn step_21() -> Unit raise {
  let t268 = sigmapi_tac(@list.List([@arithprov.arith_freeterm1()]))
  sigmapi_freeterm1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, arith_freeterm1(s, t, u))"), t268))
}

///|
let sigmapi_freeterm1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_FREETERM1")

///|
/// `SIGMAPI_FREETERM1`
pub fn sigmapi_freeterm1() -> @kernel.Thm {
  sigmapi_freeterm1_c.get()
}

///|
/// SIGMAPI_FREETERM
fn step_22() -> Unit raise {
  let t269 = sigmapi_tac(@list.List([@arithprov.arith_freeterm(), sigmapi_freeterm1(), sigmapi_rtcp()]))
  sigmapi_freeterm_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_freeterm(s, t))"), t269))
}

///|
let sigmapi_freeterm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_FREETERM")

///|
/// `SIGMAPI_FREETERM`
pub fn sigmapi_freeterm() -> @kernel.Thm {
  sigmapi_freeterm_c.get()
}

///|
/// SIGMAPI_FREEFORM1
fn step_23() -> Unit raise {
  let t270 = sigmapi_tac(@list.List([@arithprov.arith_freeform1(), sigmapi_freeterm(), sigmapi_form()]))
  sigmapi_freeform1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, arith_freeform1(s, t, u))"), t270))
}

///|
let sigmapi_freeform1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_FREEFORM1")

///|
/// `SIGMAPI_FREEFORM1`
pub fn sigmapi_freeform1() -> @kernel.Thm {
  sigmapi_freeform1_c.get()
}

///|
/// SIGMAPI_FREEFORM
fn step_24() -> Unit raise {
  let t271 = sigmapi_tac(@list.List([@arithprov.arith_freeform(), sigmapi_freeform1(), sigmapi_rtcp()]))
  sigmapi_freeform_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_freeform(s, t))"), t271))
}

///|
let sigmapi_freeform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_FREEFORM")

///|
/// `SIGMAPI_FREEFORM`
pub fn sigmapi_freeform() -> @kernel.Thm {
  sigmapi_freeform_c.get()
}

///|
/// SIGMAPI_AXIOM
fn step_25() -> Unit raise {
  let t272 = sigmapi_tac(@list.List([@arithprov.arith_axiom(), sigmapi_freeform(), sigmapi_freeterm(), sigmapi_form(), sigmapi_term()]))
  sigmapi_axiom_c.set(@tactics.prove(@term_syntax.parse_term("∀ t : Term, sigmapi(true, 1, arith_axiom(t))"), t272))
}

///|
let sigmapi_axiom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_AXIOM")

///|
/// `SIGMAPI_AXIOM`
pub fn sigmapi_axiom() -> @kernel.Thm {
  sigmapi_axiom_c.get()
}

///|
/// SIGMAPI_PROV1
fn step_26() -> Unit raise {
  let t273 = sigmapi_tac(@list.List([@arithprov.arith_prov1(), sigmapi_axiom()]))
  sigmapi_prov1_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Term) -> Form, (∀ t : Term, sigmapi(true, 1, A(t))) → (∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_prov1(A, s, t)))"), t273))
}

///|
let sigmapi_prov1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_PROV1")

///|
/// `SIGMAPI_PROV1`
pub fn sigmapi_prov1() -> @kernel.Thm {
  sigmapi_prov1_c.get()
}

///|
/// SIGMAPI_PROV
fn step_27() -> Unit raise {
  let t274 = sigmapi_tac(@list.List([@arithprov.arith_prov(), sigmapi_prov1(), sigmapi_rtc()]))
  sigmapi_prov_c.set(@tactics.prove(@term_syntax.parse_term("(∀ t : Term, sigmapi(true, 1, (A : (Term) -> Form)(t))) → (∀ t : Term, sigmapi(true, 1, arith_prov(A, t)))"), t274))
}

///|
let sigmapi_prov_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_PROV")

///|
/// `SIGMAPI_PROV`
pub fn sigmapi_prov() -> @kernel.Thm {
  sigmapi_prov_c.get()
}

///|
/// SIGMAPI_PRIMRECSTEP
fn step_28() -> Unit raise {
  let t275 = sigmapi_tac(@list.List([@definability.arith_primrecstep()]))
  sigmapi_primrecstep_c.set(@tactics.prove(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, (R : (Term, Term, Term) -> Form)(s, t, u))) → (∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_primrecstep(R, s, t)))"), t275))
}

///|
let sigmapi_primrecstep_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_PRIMRECSTEP")

///|
/// `SIGMAPI_PRIMRECSTEP`
pub fn sigmapi_primrecstep() -> @kernel.Thm {
  sigmapi_primrecstep_c.get()
}

///|
/// SIGMAPI_PRIMREC
fn step_29() -> Unit raise {
  let t276 = sigmapi_tac(@list.List([@definability.arith_primrec(), sigmapi_primrecstep(), sigmapi_rtc()]))
  sigmapi_primrec_c.set(@tactics.prove(@term_syntax.parse_term("(∀ s : Term, ∀ t : Term, ∀ u : Term, sigmapi(true, 1, (R : (Term, Term, Term) -> Form)(s, t, u))) → (∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_primrec(R, (c : Term), s, t)))"), t276))
}

///|
let sigmapi_primrec_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_PRIMREC")

///|
/// `SIGMAPI_PRIMREC`
pub fn sigmapi_primrec() -> @kernel.Thm {
  sigmapi_primrec_c.get()
}

///|
/// SIGMAPI_GNUMERAL1
fn step_30() -> Unit raise {
  let t277 = sigmapi_tac(@list.List([@tarski.arith_gnumeral1()]))
  sigmapi_gnumeral1_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_gnumeral1(s, t))"), t277))
}

///|
let sigmapi_gnumeral1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_GNUMERAL1")

///|
/// `SIGMAPI_GNUMERAL1`
pub fn sigmapi_gnumeral1() -> @kernel.Thm {
  sigmapi_gnumeral1_c.get()
}

///|
/// SIGMAPI_GNUMERAL
fn step_31() -> Unit raise {
  let t278 = sigmapi_tac(@list.List([@tarski.arith_gnumeral(), @tarski.arith_gnumeral1_p(), sigmapi_gnumeral1(), sigmapi_rtc()]))
  sigmapi_gnumeral_c.set(@tactics.prove(@term_syntax.parse_term("∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_gnumeral(s, t))"), t278))
}

///|
let sigmapi_gnumeral_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_GNUMERAL")

///|
/// `SIGMAPI_GNUMERAL`
pub fn sigmapi_gnumeral() -> @kernel.Thm {
  sigmapi_gnumeral_c.get()
}

///|
/// SIGMAPI_QSUBST
fn step_32() -> Unit raise {
  let t279 = sigmapi_tac(@list.List([@fol.qsubst()]))
  sigmapi_qsubst_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ n : Term, ∀ p : Form, sigmapi(true, 1, p) → sigmapi(true, 1, qsubst((x, n), p))"), t279))
}

///|
let sigmapi_qsubst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_QSUBST")

///|
/// `SIGMAPI_QSUBST`
pub fn sigmapi_qsubst() -> @kernel.Thm {
  sigmapi_qsubst_c.get()
}

///|
/// SIGMAPI_QDIAG
fn step_33() -> Unit raise {
  let t280 = sigmapi_tac(@list.List([@tarski.arith_qdiag(), sigmapi_gnumeral()]))
  sigmapi_qdiag_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ s : Term, ∀ t : Term, sigmapi(true, 1, arith_qdiag(x, s, t))"), t280))
}

///|
let sigmapi_qdiag_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_QDIAG")

///|
/// `SIGMAPI_QDIAG`
pub fn sigmapi_qdiag() -> @kernel.Thm {
  sigmapi_qdiag_c.get()
}

///|
/// SIGMAPI_DIAGONALIZE
fn step_34() -> Unit raise {
  let t281 = sigmapi_tac(@list.List([@tarski.diagonalize(), sigmapi_qdiag(), sigmapi_formsubst(), @pair.let_def(), @pair.let_end_def()]))
  sigmapi_diagonalize_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ p : Form, sigmapi(true, 1, p) → sigmapi(true, 1, diagonalize(x, p))"), t281))
}

///|
let sigmapi_diagonalize_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_DIAGONALIZE")

///|
/// `SIGMAPI_DIAGONALIZE`
pub fn sigmapi_diagonalize() -> @kernel.Thm {
  sigmapi_diagonalize_c.get()
}

///|
/// SIGMAPI_FIXPOINT
fn step_35() -> Unit raise {
  let t282 = sigmapi_tac(@list.List([@tarski.fixpoint(), @tarski.qdiag(), sigmapi_qsubst(), sigmapi_diagonalize()]))
  sigmapi_fixpoint_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ p : Form, sigmapi(true, 1, p) → sigmapi(true, 1, fixpoint(x, p))"), t282))
}

///|
let sigmapi_fixpoint_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_FIXPOINT")

///|
/// `SIGMAPI_FIXPOINT`
pub fn sigmapi_fixpoint() -> @kernel.Thm {
  sigmapi_fixpoint_c.get()
}

///|
/// hsentence
fn step_36() -> Unit raise {
  hsentence_c.set(@pair.new_definition(@term_syntax.parse_term("(hsentence : ((Term) -> Form) -> Form)((Arep : (Term) -> Form)) == fixpoint(0, arith_prov(Arep, arith_pair(numeral(4), V(0))))")))
}

///|
let hsentence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("hsentence")

///|
/// `hsentence`
pub fn hsentence() -> @kernel.Thm {
  hsentence_c.get()
}

///|
/// gsentence
fn step_37() -> Unit raise {
  gsentence_c.set(@pair.new_definition(@term_syntax.parse_term("(gsentence : ((Term) -> Form) -> Form)((Arep : (Term) -> Form)) == Not(hsentence(Arep))")))
}

///|
let gsentence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("gsentence")

///|
/// `gsentence`
pub fn gsentence() -> @kernel.Thm {
  gsentence_c.get()
}

///|
/// FV_HSENTENCE
fn step_38() -> Unit raise {
  let t283 = @simp.rewrite_tac(@list.List([@definability.fvt_pair(), @fol.fvt_numeral(), @fol.fvt(), @sets.union_empty(), @sets.delete_insert(), @sets.empty_delete()]))
  let t284 = @tactics.then_tac(@simp.simp_tac(@list.List([hsentence(), @tarski.fv_fixpoint(), @arithprov.fv_prov()])), t283)
  fv_hsentence_c.set(@tactics.prove(@term_syntax.parse_term("∀ Arep : (Term) -> Form, (∀ t : Term, FV(Arep(t)) == FVT(t)) → FV(hsentence(Arep)) == {}"), t284))
}

///|
let fv_hsentence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_HSENTENCE")

///|
/// `FV_HSENTENCE`
pub fn fv_hsentence() -> @kernel.Thm {
  fv_hsentence_c.get()
}

///|
/// FV_GSENTENCE
fn step_39() -> Unit raise {
  let t285 = @simp.simp_tac(@list.List([gsentence(), fv_hsentence(), @fol.fv()]))
  fv_gsentence_c.set(@tactics.prove(@term_syntax.parse_term("∀ Arep : (Term) -> Form, (∀ t : Term, FV(Arep(t)) == FVT(t)) → FV(gsentence(Arep)) == {}"), t285))
}

///|
let fv_gsentence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_GSENTENCE")

///|
/// `FV_GSENTENCE`
pub fn fv_gsentence() -> @kernel.Thm {
  fv_gsentence_c.get()
}

///|
/// SIGMAPI_HSENTENCE
fn step_40() -> Unit raise {
  let t286 = sigmapi_tac(@list.List([hsentence(), sigmapi_fixpoint(), sigmapi_prov()]))
  sigmapi_hsentence_c.set(@tactics.prove(@term_syntax.parse_term("∀ Arep : (Term) -> Form, (∀ t : Term, sigmapi(true, 1, Arep(t))) → sigmapi(true, 1, hsentence(Arep))"), t286))
}

///|
let sigmapi_hsentence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_HSENTENCE")

///|
/// `SIGMAPI_HSENTENCE`
pub fn sigmapi_hsentence() -> @kernel.Thm {
  sigmapi_hsentence_c.get()
}

///|
/// SIGMAPI_GSENTENCE
fn step_41() -> Unit raise {
  let t287 = sigmapi_tac(@list.List([gsentence(), sigmapi_hsentence()]))
  sigmapi_gsentence_c.set(@tactics.prove(@term_syntax.parse_term("∀ Arep : (Term) -> Form, (∀ t : Term, sigmapi(true, 1, Arep(t))) → sigmapi(false, 1, gsentence(Arep))"), t287))
}

///|
let sigmapi_gsentence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SIGMAPI_GSENTENCE")

///|
/// `SIGMAPI_GSENTENCE`
pub fn sigmapi_gsentence() -> @kernel.Thm {
  sigmapi_gsentence_c.get()
}

///|
/// HSENTENCE_FIX_STRONG
fn step_42() -> Unit raise {
  let t299 = @simp.rewrite_tac(@list.List([@arithprov.prov_thm()]))
  let t298 = @simp.rewrite_tac(@list.List([@fol.termval(), @fol.valmod(), @equal.gsym(@tarski.gform())]))
  let t297 = @simp.asm_rewrite_tac(@list.List([@definability.arith_pair_v1(), @fol.termval_numeral()]))
  let t296 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t295 = @simp.rewrite_tac(@list.List([@sets.in_()]))
  let t292 = @drule.match_mp(@arithprov.arith_prov_v1())
  let t294 = @tactics.first_assum(fn(x293 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s290 = @tactics.mp_tac(x289)
      fn(x291 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s290(x291)
      }
    })(t292(x293))
  })
  let t288 = @tactics.repeat_tac(@tactics.strip_tac)
  let t300 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([hsentence(), @fol.arithtrue(), @tarski.holds_fixpoint()])), t288), t294), t295), t296), @tactics.disch_tac), t297), t298), t299)
  hsentence_fix_strong_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ Arep : (Term) -> Form, (∀ v : (Num) -> Num, ∀ t : Term, holds(v, Arep(t)) == IN(termval(v, t), IMAGE(gform, A))) → (∀ v : (Num) -> Num, holds(v, hsentence(Arep)) == op_bar_minus_minus(A, Not(hsentence(Arep))))"), t300))
}

///|
let hsentence_fix_strong_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HSENTENCE_FIX_STRONG")

///|
/// `HSENTENCE_FIX_STRONG`
pub fn hsentence_fix_strong() -> @kernel.Thm {
  hsentence_fix_strong_c.get()
}

///|
/// HSENTENCE_FIX
fn step_43() -> Unit raise {
  let t301 = @meson.meson_tac(@list.List([hsentence_fix_strong()]))
  let t302 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.arithtrue()])), t301)
  hsentence_fix_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ Arep : (Term) -> Form, (∀ v : (Num) -> Num, ∀ t : Term, holds(v, Arep(t)) == IN(termval(v, t), IMAGE(gform, A))) → arithtrue(hsentence(Arep)) == op_bar_minus_minus(A, Not(hsentence(Arep)))"), t302))
}

///|
let hsentence_fix_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HSENTENCE_FIX")

///|
/// `HSENTENCE_FIX`
pub fn hsentence_fix() -> @kernel.Thm {
  hsentence_fix_c.get()
}

///|
/// GSENTENCE_FIX
fn step_44() -> Unit raise {
  let t303 = @meson.meson_tac(@list.List([hsentence_fix_strong()]))
  let t304 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.arithtrue(), @fol.holds(), gsentence()])), t303)
  gsentence_fix_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ Arep : (Term) -> Form, (∀ v : (Num) -> Num, ∀ t : Term, holds(v, Arep(t)) == IN(termval(v, t), IMAGE(gform, A))) → arithtrue(gsentence(Arep)) == !op_bar_minus_minus(A, gsentence(Arep))"), t304))
}

///|
let gsentence_fix_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GSENTENCE_FIX")

///|
/// `GSENTENCE_FIX`
pub fn gsentence_fix() -> @kernel.Thm {
  gsentence_fix_c.get()
}

///|
/// ground
fn step_45() -> Unit raise {
  ground_c.set(@pair.new_definition(@term_syntax.parse_term("(ground : (Term) -> Bool)((t : Term)) == (FVT(t) == {})")))
}

///|
let ground_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ground")

///|
/// `ground`
pub fn ground() -> @kernel.Thm {
  ground_c.get()
}

///|
/// complete_for
fn step_46() -> Unit raise {
  complete_for_c.set(@pair.new_definition(@term_syntax.parse_term("(complete_for : ((Form) -> Bool, (Form) -> Bool) -> Bool)((P : (Form) -> Bool), (A : (Form) -> Bool)) == (∀ p : Form, P(p) && arithtrue(p) → op_bar_minus_minus(A, p))")))
}

///|
let complete_for_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("complete_for")

///|
/// `complete_for`
pub fn complete_for() -> @kernel.Thm {
  complete_for_c.get()
}

///|
/// sound_for
fn step_47() -> Unit raise {
  sound_for_c.set(@pair.new_definition(@term_syntax.parse_term("(sound_for : ((Form) -> Bool, (Form) -> Bool) -> Bool)((P : (Form) -> Bool), (A : (Form) -> Bool)) == (∀ p : Form, P(p) && op_bar_minus_minus(A, p) → arithtrue(p))")))
}

///|
let sound_for_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sound_for")

///|
/// `sound_for`
pub fn sound_for() -> @kernel.Thm {
  sound_for_c.get()
}

///|
/// consistent
fn step_48() -> Unit raise {
  consistent_c.set(@pair.new_definition(@term_syntax.parse_term("(consistent : ((Form) -> Bool) -> Bool)((A : (Form) -> Bool)) == !(∃ p : Form, op_bar_minus_minus(A, p) && op_bar_minus_minus(A, Not(p)))")))
}

///|
let consistent_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("consistent")

///|
/// `consistent`
pub fn consistent() -> @kernel.Thm {
  consistent_c.get()
}

///|
/// CONSISTENT_ALT
fn step_49() -> Unit raise {
  let t305 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  consistent_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, (op_bar_minus_minus(A, p) && op_bar_minus_minus(A, Not(p))) == op_bar_minus_minus(A, False)"), t305))
}

///|
let consistent_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONSISTENT_ALT")

///|
/// `CONSISTENT_ALT`
pub fn consistent_alt() -> @kernel.Thm {
  consistent_alt_c.get()
}

///|
/// DEFINABLE_BY_ONEVAR
fn step_50() -> Unit raise {
  let t315 = @meson.meson_tac(@list.List([]))
  let t314 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @sets.extension(), @sets.in_elim_thm(), @sets.in_sing(), @fol.fvt(), @sets.in_union(), @class.cond_expand(), @sets.not_in_empty(), @trivia.o_thm(), @fol.termval()]))
  let t313 = @simp.asm_rewrite_tac(@list.List([@fol.holds_formsubst(), @fol.formsubst_fv(), @fol.fv(), @fol.holds()]))
  let t312 = @simp.asm_simp_tac(@list.List([sigmapi_clauses(), sigmapi_formsubst()]))
  let t311 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num)"))
  let t310 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_eq_eq_eq(V((x : Num)), V(x)), formsubst((y : Num) => if y == x { V(x) } else { Z }, (p : Form)))"))
  let t307 = @term_syntax.parse_term("(x : Num)")
  let t309 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : Form)"))((x308 : @kernel.Thm) => @tactics.x_choose_tac(t307, x308)))
  let t306 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t316 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([@tarski.definable_by(), sigma()])), @tactics.eq_tac), t306), t309), t310), t311), t312), t313), t314), t315)
  definable_by_onevar_c.set(@tactics.prove(@term_syntax.parse_term("definable_by(SIGMA(1), (s : (Num) -> Bool)) == (∃ p : Form, ∃ x : Num, SIGMA(1, p) && FV(p) == {x} && (∀ v : (Num) -> Num, holds(v, p) == IN(v(x), s)))"), t316))
}

///|
let definable_by_onevar_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEFINABLE_BY_ONEVAR")

///|
/// `DEFINABLE_BY_ONEVAR`
pub fn definable_by_onevar() -> @kernel.Thm {
  definable_by_onevar_c.get()
}

///|
/// CLOSED_NOT_TRUE
fn step_51() -> Unit raise {
  let t317 = @meson.meson_tac(@list.List([@fol.holds_valuation(), @sets.not_in_empty()]))
  let t318 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.closed(), @fol.arithtrue(), @fol.holds()])), t317)
  closed_not_true_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, closed(p) → arithtrue(Not(p)) == !arithtrue(p)"), t318))
}

///|
let closed_not_true_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CLOSED_NOT_TRUE")

///|
/// `CLOSED_NOT_TRUE`
pub fn closed_not_true() -> @kernel.Thm {
  closed_not_true_c.get()
}

///|
/// G1
fn step_52() -> Unit raise {
  let t362 = @meson.asm_meson_tac(@list.List([consistent_alt()]))
  let t361 = @simp.rewrite_tac(@list.List([@fol.closed(), @sets.in_(), sigma(), sigmapi_clauses(), @fol.fv()]))
  let t360 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t359 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@fol.arithtrue(), @fol.holds()]))])
  let t358 = @tactics.subgoal_then(@term_syntax.parse_term("arithtrue(False)"), fn(x355 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s356 = @tactics.mp_tac(x355)
    fn(x357 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s356(x357)
    }
  })
  let t354 = @simp.asm_rewrite_tac(@list.List([]))
  let t351 = @drule.match_mp(closed_not_true())
  let t353 = @tactics.first_assum(fn(x352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x348 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s349 = @tactics.subst1_tac(x348)
      fn(x350 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s349(x350)
      }
    })(t351(x352))
  })
  let t346 = @meson.asm_meson_tac(@list.List([@fol.closed(), @fol.fv(), pi()]))
  let t345 = @simp.rewrite_tac(@list.List([sigma(), sigmapi_clauses()]))
  let t344 = @simp.asm_rewrite_tac(@list.List([@sets.in_()]))
  let t347 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t344), t345), t346), @tactics.all_tac])
  let t343 = @tactics.subgoal_then(@term_syntax.parse_term("arithtrue(Not((G : Form)))"), fn(x340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s341 = @tactics.mp_tac(x340)
    fn(x342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s341(x342)
    }
  })
  let t339 = @list.List([@meson.asm_meson_tac(@list.List([@sets.in_()])), @tactics.all_tac])
  let t338 = @tactics.repeat_tac(@tactics.strip_tac)
  let t337 = @simp.abbrev_tac(@term_syntax.parse_term("(G : Form) == gsentence((t : Term) => formsubst(op_bar_minus_gt((a : Num), t, V), (Arep : Form)))"))
  let t334 = @simp.asm_rewrite_tac(@list.List([@fol.formsubst_fv(), @sets.extension(), @sets.in_elim_thm(), @sets.in_sing(), @fol.valmod(), @theorems.unwind_thm2()]))
  let t333 = @tactics.match_mp_tac(fv_gsentence())
  let t335 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.closed()])), t333), t334)
  let t332 = @simp.asm_simp_tac(@list.List([sigmapi_formsubst()]))
  let t331 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([sigma()])))
  let t330 = @tactics.match_mp_tac(sigmapi_gsentence())
  let t336 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([pi()])), t330), t331), t332), t335, @tactics.all_tac])
  let t329 = @tactics.repeat_tac(@tactics.conj_tac)
  let t328 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) && (a && b → (c : Bool) && (d : Bool)) → a && b && c && d")))
  let t327 = @simp.asm_rewrite_tac(@list.List([]))
  let t326 = @tactics.exists_tac(@term_syntax.parse_term("gsentence((t : Term) => formsubst(op_bar_minus_gt((a : Num), t, V), (Arep : Form)))"))
  let t324 = @simp.rewrite_tac(@list.List([@fol.termval(), @fol.valmod(), @trivia.o_thm()]))
  let t325 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@fol.holds_formsubst()])), t324), @tactics.all_tac])
  let t323 = @simp.rewrite_tac(@list.List([]))
  let t321 = @term_syntax.parse_term("(t : Term) => formsubst(op_bar_minus_gt((a : Num), t, V), (Arep : Form))")
  let t322 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : (Form) -> Bool)"), t321]), gsentence_fix()))
  let t319 = @tactics.x_choose_then(@term_syntax.parse_term("(a : Num)"))(@tactics.strip_assume_tac)
  let t320 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(Arep : Form)"))(t319))
  let t363 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([sound_for(), @sets.inter(), @sets.in_elim_thm(), definable_by_onevar()]))), t320), t322), t323), @tactics.ants_tac), t325), @tactics.strip_tac), t326), t327), t328), t329), t336), t337), t338), t339), t343), t347), t353), t354), @tactics.disch_tac), t358), t359), t360), t361), t362)
  g1_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, definable_by(SIGMA(1), IMAGE(gform, A)) → (∃ G : Form, PI(1, G) && closed(G) && (sound_for(INTER(PI(1), closed), A) → arithtrue(G) && !op_bar_minus_minus(A, G)) && (sound_for(INTER(SIGMA(1), closed), A) → !op_bar_minus_minus(A, Not(G))))"), t363))
}

///|
let g1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("G1")

///|
/// `G1`
pub fn g1() -> @kernel.Thm {
  g1_c.get()
}

///|
/// COMPLETE_SOUND_SENTENCE
fn step_53() -> Unit raise {
  let t378 = @meson.asm_meson_tac(@list.List([@fol.holds_valuation(), @sets.not_in_empty()]))
  let t377 = @simp.rewrite_tac(@list.List([@fol.closed(), @fol.fv(), @fol.arithtrue(), @fol.holds()]))
  let t376 = @simp.rewrite_tac(@list.List([sigmapi_clauses()]))
  let t375 = @tactics.disch_then(fn(x372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x372
    let t374 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("Not((p : Form))"), th))
    @tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(p : Form)")), t374)
  })
  let t371 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x365 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s366 = @tactics.assume_tac(x365)
    fn(x367 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s366(x367)
    }
  }, fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s369 = @tactics.mp_tac(x368)
    fn(x370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s369(x370)
    }
  }))
  let t364 = @simp.rewrite_tac(@list.List([@class.not_exists_thm()]))
  let t379 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([consistent(), sound_for(), complete_for(), @sets.in_(), @sets.inter(), @sets.in_elim_thm()])), t364), t371), t375), t376), t377), t378)
  complete_sound_sentence_c.set(@tactics.prove(@term_syntax.parse_term("consistent((A : (Form) -> Bool)) && complete_for(INTER(sigmapi(!(b : Bool), (n : Num)), closed), A) → sound_for(INTER(sigmapi(b, n), closed), A)"), t379))
}

///|
let complete_sound_sentence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPLETE_SOUND_SENTENCE")

///|
/// `COMPLETE_SOUND_SENTENCE`
pub fn complete_sound_sentence() -> @kernel.Thm {
  complete_sound_sentence_c.get()
}

///|
/// G1_TRAD
fn step_54() -> Unit raise {
  let t384 = @simp.asm_simp_tac(@list.List([complete_sound_sentence()]))
  let t383 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t382 = @simp.asm_rewrite_tac(@list.List([sigma(), pi()]))
  let t381 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(A : (Form) -> Bool)"), g1()))
  let t380 = @tactics.repeat_tac(@tactics.strip_tac)
  let t385 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([sigma()])), t380), t381), t382), t383), t384)
  g1_trad_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, consistent(A) && complete_for(INTER(SIGMA(1), closed), A) && definable_by(SIGMA(1), IMAGE(gform, A)) → (∃ G : Form, PI(1, G) && closed(G) && arithtrue(G) && !op_bar_minus_minus(A, G) && (sound_for(INTER(SIGMA(1), closed), A) → !op_bar_minus_minus(A, Not(G))))"), t385))
}

///|
let g1_trad_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("G1_TRAD")

///|
/// `G1_TRAD`
pub fn g1_trad() -> @kernel.Thm {
  g1_trad_c.get()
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
