// Translated from upstream 100/birthday.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/birthday")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// 100/birthday.ml:5
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// 100/birthday.ml:11
fn step_2() -> Unit {
  @printer.parse_as_infix("-->", (13L, "right"))
}

///|
/// funspace
fn step_3() -> Unit raise {
  thm_store.set("funspace", @pair.new_definition(@term_syntax.parse_term("(op_minus_minus_gt : ((A) -> Bool, (B) -> Bool, (A) -> B) -> Bool)((s : (A) -> Bool), (t : (B) -> Bool)) == {(f : (A) -> B) | (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ x : A, !IN(x, s) → f(x) == select((y : B) => true))}")))
}

///|
/// FUNSPACE_EMPTY
fn step_4() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_SING"), thm_store.get("funspace"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")])), t1)
  thm_store.set("FUNSPACE_EMPTY", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt(EMPTY, (t : (_) -> Bool)) == INSERT((x : _) => select((y : _) => true), EMPTY)"), t2))
}

///|
/// HAS_SIZE_FUNSPACE
fn step_5() -> Unit raise {
  let t57 = @meson.asm_meson_tac(@list.List([]))
  let t56 = @tactics.match_mp_tac(@sets.thm("HAS_SIZE_PRODUCT"))
  let t55 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @arith.thm("EXP")]))
  let t54 = @tactics.first_x_assum(fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x50 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s51 = @tactics.subst_all_tac(x50)
      fn(x52 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s51(x52)
      }
    })(@equal.sym(x53))
  })
  let t48 = @meson.asm_meson_tac(@list.List([]))
  let t47 = @class.asm_cases_tac(@term_syntax.parse_term("(u : A) == (x : A)"))
  let t46 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : A)"))
  let t45 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IN_INSERT")])), @tactics.all_tac])
  let t44 = @tactics.repeat_tac(@tactics.gen_tac)
  let t43 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("funspace"), @sets.thm("IN_ELIM_THM")]))
  let t42 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM1")]))
  let t41 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @pair.thm("EXISTS_PAIR_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t40 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (d : Bool)) == (d && a && b)"))]))
  let t39 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t49 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_THM")])), t39), t40), t41), t42), t43), t44), @tactics.strip_tac), @tactics.conj_tac), t45), t46), t47), t48), @tactics.all_tac])
  let t38 = @tactics.match_mp_tac(@sets.thm("HAS_SIZE_IMAGE_INJ"))
  let t34 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t33 = @tactics.first_x_assum(fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s31 = @tactics.subst_all_tac(x30)
    fn(x32 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s31(x32)
    }
  })
  let t28 = @term_syntax.parse_term("(g : (A) -> B)")
  let t29 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : B)"), t28]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])), t29), @tactics.strip_tac), t33), t34)
  let t27 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_INSERT")]))
  let t26 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t25 = @term_syntax.parse_term("(u : A) => if u == (x : A) { select((y : B) => true) } else { (f : (A) -> B)(u) }")
  let t36 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.map_every(fn(x22 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s23 = @tactics.exists_tac(x22)
    fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s23(x24)
    }
  }, @list.List([@term_syntax.parse_term("(f : (A) -> B)((x : A))"), t25]))), t26), t27), t35])
  let t21 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (A) -> B)"))
  let t20 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t19 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM1")]))
  let t18 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @pair.thm("EXISTS_PAIR_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t17 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool) && (c : Bool)) && (d : Bool)) == (d && a && b && c)"))]))
  let t37 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), thm_store.get("funspace"), @sets.thm("IN_ELIM_THM")])), t17), t18), t19), t20), t21), @tactics.eq_tac), t36), @tactics.all_tac])
  let t16 = @tactics.subgoal_then(@term_syntax.parse_term("op_minus_minus_gt(INSERT((x : A), (s : (A) -> Bool)), (t : (B) -> Bool)) == IMAGE(GABS((f : ((B, (A) -> B), A) -> B) => ∀ y : B, ∀ g : (A) -> B, GEQ(f((y, g)), (u : A) => if u == x { y } else { g(u) })), {((y : B), (g : (A) -> B)) | IN(y, t) && IN(g, op_minus_minus_gt(s, t))})"), fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s14 = @tactics.subst1_tac(x13)
    fn(x15 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s14(x15)
    }
  })
  let t12 = @tactics.repeat_tac(@tactics.strip_tac)
  let t11 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("HAS_SIZE"))]))
  let t9 = @simp.asm_rewrite_tac(@list.List([@arith.thm("EXP"), @calc_num.thm("ARITH")]))
  let t8 = @tactics.disch_then(fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x7))
  })
  let t6 = @tactics.repeat_tac(@tactics.gen_tac)
  let t10 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES"), thm_store.get("FUNSPACE_EMPTY"), @sets.thm("NOT_IN_EMPTY")])), t6), t8), t9), @tactics.all_tac])
  let t5 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t4 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t3 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t58 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))])), t3), t4), t5), @tactics.conj_tac), t10), t11), t12), t16), t37), t38), @tactics.conj_tac), t49), t54), t55), t56), t57)
  thm_store.set("HAS_SIZE_FUNSPACE", @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE(op_minus_minus_gt(s, t), EXP(n, m))"), t58))
}

///|
/// FACT_DIVIDES
fn step_6() -> Unit raise {
  let t63 = @meson.asm_meson_tac(@list.List([@arith.thm("MULT_AC"), @arith.thm("MULT_CLAUSES")]))
  let t62 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("FACT")]))
  let t61 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("EXISTS_REFL")]))
  let t60 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t59 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("LE_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM")])), t59), t60), t61), @nums.induct_tac), t62), t63)
  thm_store.set("FACT_DIVIDES", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → (∃ d : Num, FACT(n) == d * FACT(m))"), t64))
}

///|
/// FACT_DIV_MULT
fn step_7() -> Unit raise {
  let t81 = @simp.asm_simp_tac(@list.List([@arith.thm("DIV_MULT"), @equal.gsym(@arith.thm("LT_NZ")), @arith.thm("FACT_LT")]))
  let t80 = @simp.gen_rewrite_tac(fn(x79 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x75 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x69 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s70 = @equal.rand_conv(x69)
        fn(x71 : @kernel.Term) -> @kernel.Thm raise {
          s70(x71)
        }
      })((fn(x72 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s73 = @equal.land_conv(x72)
        fn(x74 : @kernel.Term) -> @kernel.Thm raise {
          s73(x74)
        }
      })(x75))
    })((fn(x76 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s77 = @equal.once_depth_conv(x76)
      fn(x78 : @kernel.Term) -> @kernel.Thm raise {
        s77(x78)
      }
    })(x79))
  }, @list.List([@arith.thm("MULT_SYM")]))
  let t68 = @simp.asm_rewrite_tac(@list.List([]))
  let t65 = @drule.match_mp(thm_store.get("FACT_DIVIDES"))
  let t67 = @tactics.disch_then(fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t65(x66))
  })
  let t82 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t67), t68), t80), t81)
  thm_store.set("FACT_DIV_MULT", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m <= n → FACT(n) == DIV(FACT(n), FACT(m)) * FACT(m)"), t82))
}

///|
/// HAS_SIZE_FUNSPACE_INJECTIVE
fn step_8() -> Unit raise {
  let t160 = @simp.asm_simp_tac(@list.List([@sets.thm("HAS_SIZE"), @sets.thm("FINITE_DELETE"), @sets.thm("CARD_DELETE")]))
  let t159 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")])))
  let t158 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t157 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : B)"))
  let t156 = @simp.asm_rewrite_tac(@list.List([]))
  let t161 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("HAS_SIZE_PRODUCT_DEPENDENT")), t156), t157), @tactics.disch_tac), t158), t159), t160)
  let t155 = @tactics.match_mp_tac(thm_store.get("FACT_DIV_MULT"))
  let t154 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("FACT_LT"), @equal.gsym(@arith.thm("MULT_ASSOC"))]))
  let t153 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t152 = @tactics.match_mp_tac(@arith.thm("DIV_UNIQ"))
  let t151 = @simp.rewrite_tac(@list.List([@arith.thm("FACT"), @arith.thm("SUC_SUB1")]))
  let t149 = @term_syntax.parse_term("(n : Num)")
  let t150 = @tactics.spec_tac(@term_syntax.parse_term("(n : Num)"), t149)
  let t148 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) == 0)"))
  let t147 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) - SUC((m : Num)) == n - 1 - m"))]))
  let t146 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES")]))
  let t145 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → (n - 1 < (m : Num)) == (n < SUC(m))"))]))
  let t144 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("LT_0")]))
  let t162 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0")), t144), t145), @class.cond_cases_tac), t146), t147), t148), t150), @nums.induct_tac), t151), @tactics.disch_tac), t152), t153), t154), @tactics.ap_term_tac), t155), @int.arith_tac), t161])
  let t143 = @tactics.subgoal_then(@term_syntax.parse_term("(if (n : Num) < SUC(CARD((s : (A) -> Bool))) { 0 } else { DIV(FACT(n), FACT(n - SUC(CARD(s)))) }) == n * (if n - 1 < CARD(s) { 0 } else { DIV(FACT(n - 1), FACT(n - 1 - CARD(s))) })"), fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s141 = @tactics.subst1_tac(x140)
    fn(x142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s141(x142)
    }
  })
  let t139 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @arith.thm("EXP")]))
  let t138 = @tactics.first_x_assum(fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s135 = @tactics.subst_all_tac(x134)
      fn(x136 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s135(x136)
      }
    })(@equal.sym(x137))
  })
  let t132 = @meson.asm_meson_tac(@list.List([]))
  let t131 = @class.asm_cases_tac(@term_syntax.parse_term("(u : A) == (x : A)"))
  let t130 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : A)"))
  let t129 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("IN_INSERT")])), @tactics.all_tac])
  let t128 = @tactics.repeat_tac(@tactics.gen_tac)
  let t127 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), thm_store.get("funspace"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_INSERT"), @sets.thm("IN_DELETE")]))
  let t126 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM1")]))
  let t125 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @pair.thm("EXISTS_PAIR_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t124 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (d : Bool)) == (d && a && b)"))]))
  let t123 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t133 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_THM")])), t123), t124), t125), t126), t127), t128), @tactics.strip_tac), @tactics.conj_tac), t129), t130), t131), t132), @tactics.all_tac])
  let t122 = @tactics.match_mp_tac(@sets.thm("HAS_SIZE_IMAGE_INJ"))
  let t118 = @meson.asm_meson_tac(@list.List([]))
  let t117 = @tactics.first_x_assum(fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s115 = @tactics.subst_all_tac(x114)
    fn(x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s115(x116)
    }
  })
  let t112 = @term_syntax.parse_term("(g : (A) -> B)")
  let t113 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : B)"), t112]))
  let t119 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("IN_DELETE"), @theorems.thm("LEFT_IMP_EXISTS_THM")])), t113), @tactics.strip_tac), t117), t118)
  let t111 = @meson.asm_meson_tac(@list.List([]))
  let t110 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t108 = @term_syntax.parse_term("(u : A) => if u == (x : A) { select((y : B) => true) } else { (f : (A) -> B)(u) }")
  let t109 = @tactics.map_every(fn(x105 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s106 = @tactics.exists_tac(x105)
    fn(x107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s106(x107)
    }
  }, @list.List([@term_syntax.parse_term("(f : (A) -> B)((x : A))"), t108]))
  let t120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_INSERT"), @sets.thm("IN_DELETE")])), @tactics.strip_tac), t109), t110), t111), t119])
  let t104 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (A) -> B)"))
  let t103 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t102 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM"), @theorems.thm("UNWIND_THM1")]))
  let t101 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @pair.thm("EXISTS_PAIR_THM"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t100 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool) && (c : Bool)) && (d : Bool)) == (d && a && b && c)"))]))
  let t121 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), thm_store.get("funspace"), @sets.thm("IN_ELIM_THM")])), t100), t101), t102), t103), t104), @tactics.eq_tac), t120), @tactics.all_tac])
  let t99 = @tactics.subgoal_then(@term_syntax.parse_term("{(f : (A) -> B) | IN(f, op_minus_minus_gt(INSERT((x : A), (s : (A) -> Bool)), (t : (B) -> Bool))) && (∀ u : A, ∀ v : A, IN(u, INSERT(x, s)) && IN(v, INSERT(x, s)) && f(u) == f(v) → u == v)} == IMAGE(GABS((f : ((B, (A) -> B), A) -> B) => ∀ y : B, ∀ g : (A) -> B, GEQ(f((y, g)), (u : A) => if u == x { y } else { g(u) })), {((y : B), (g : (A) -> B)) | IN(y, t) && IN(g, {(f : (A) -> B) | IN(f, op_minus_minus_gt(s, DELETE(t, y))) && (∀ u : A, ∀ v : A, IN(u, s) && IN(v, s) && f(u) == f(v) → u == v)})})"), fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s97 = @tactics.subst1_tac(x96)
    fn(x98 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s97(x98)
    }
  })
  let t95 = @tactics.repeat_tac(@tactics.strip_tac)
  let t94 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("HAS_SIZE"))]))
  let t92 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t91 = @simp.simp_tac(@list.List([@sets.thm("NOT_IN_EMPTY"), @arith.thm("LT"), @arith.thm("SUB_0"), @arith.thm("DIV_REFL"), @equal.gsym(@arith.thm("LT_NZ")), @arith.thm("FACT_LT")]))
  let t90 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_RULES"), @sets.thm("CARD_CLAUSES"), @arith.thm("FACT")]))
  let t89 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | IN(x, (s : (_) -> Bool))} == s"))]))
  let t88 = @tactics.disch_then(fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x87))
  })
  let t86 = @tactics.repeat_tac(@tactics.gen_tac)
  let t93 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES"), thm_store.get("FUNSPACE_EMPTY"), @sets.thm("NOT_IN_EMPTY")])), t86), t88), t89), t90), t91), t92), @tactics.all_tac])
  let t85 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t84 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t83 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t163 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))])), t83), t84), t85), @tactics.conj_tac), t93), t94), t95), t99), t121), t122), @tactics.conj_tac), t133), t138), t139), t143), t162)
  thm_store.set("HAS_SIZE_FUNSPACE_INJECTIVE", @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE({(f : (A) -> B) | IN(f, op_minus_minus_gt(s, t)) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y)}, if n < m { 0 } else { DIV(FACT(n), FACT(n - m)) })"), t163))
}

///|
/// HAS_SIZE_DIFF
fn step_9() -> Unit raise {
  let t202 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_UNION"), @sets.thm("FINITE_DIFF"), @arith.thm("ADD_SUB2"), @sets.set_rule(@term_syntax.parse_term("INTER((s : (_) -> Bool), DIFF((t : (_) -> Bool), s)) == EMPTY"))]))
  let t201 = @tactics.disch_then(fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x192
    @simp.gen_rewrite_tac(fn(x200 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x194 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s195 = @equal.rand_conv(x194)
        fn(x196 : @kernel.Term) -> @kernel.Thm raise {
          s195(x196)
        }
      })((fn(x197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s198 = @equal.once_depth_conv(x197)
        fn(x199 : @kernel.Term) -> @kernel.Thm raise {
          s198(x199)
        }
      })(x200))
    }, @list.List([th]))
  })
  let t189 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), (t : (_) -> Bool)) → t == UNION(s, DIFF(t, s))")))
  let t191 = @tactics.first_assum(fn(x190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x186 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s187 = @tactics.mp_tac(x186)
      fn(x188 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s187(x188)
      }
    })(t189(x190))
  })
  let t185 = @tactics.first_x_assum(fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s182 = @tactics.subst_all_tac(x181)
      fn(x183 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s182(x183)
      }
    })(@equal.sym(x184))
  })
  let t180 = @tactics.disch_then(fn(x179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x176 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s177 = @tactics.subst_all_tac(x176)
      fn(x178 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s177(x178)
      }
    })(@equal.sym(x179))
  })
  let t175 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x172 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s173 = @tactics.mp_tac(x172)
    fn(x174 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s173(x174)
    }
  })))
  let t171 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s166 = @tactics.assume_tac(x165)
    fn(x167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s166(x167)
    }
  }, fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s169 = @tactics.mp_tac(x168)
    fn(x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s169(x170)
    }
  }))
  let t164 = @tactics.repeat_tac(@tactics.gen_tac)
  let t203 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("HAS_SIZE"), @sets.thm("FINITE_DIFF")])), t164), t171), t175), t180), t185), t191), t201), t202)
  thm_store.set("HAS_SIZE_DIFF", @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (A) -> Bool, ∀ m : Num, ∀ n : Num, SUBSET(s, t) && HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE(DIFF(t, s), n - m)"), t203))
}

///|
/// BIRTHDAY_THM
fn step_10() -> Unit raise {
  let t208 = @simp.simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t207 = @simp.asm_simp_tac(@list.List([thm_store.get("HAS_SIZE_FUNSPACE_INJECTIVE"), thm_store.get("HAS_SIZE_FUNSPACE")]))
  let t206 = @tactics.match_mp_tac(thm_store.get("HAS_SIZE_DIFF"))
  let t205 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(if (a : Num) <= (b : Num) { (x : Num) - (y : Num) } else { x }) == x - (if b < a { 0 } else { y })"))]))
  let t204 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(f : (A) -> B) | IN(f, op_minus_minus_gt((s : (A) -> Bool), (t : (B) -> Bool))) && (∃ x : A, ∃ y : A, IN(x, s) && IN(y, s) && !(x == y) && f(x) == f(y))} == DIFF(op_minus_minus_gt(s, t), {(f : (A) -> B) | IN(f, op_minus_minus_gt(s, t)) && (∀ x : A, ∀ y : A, IN(x, s) && IN(y, s) && f(x) == f(y) → x == y)})"))]))
  let t209 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t204), t205), t206), t207), t208)
  thm_store.set("BIRTHDAY_THM", @tactics.prove(@term_syntax.parse_term("∀ s : (A) -> Bool, ∀ t : (B) -> Bool, ∀ m : Num, ∀ n : Num, HAS_SIZE(s, m) && HAS_SIZE(t, n) → HAS_SIZE({(f : (A) -> B) | IN(f, op_minus_minus_gt(s, t)) && (∃ x : A, ∃ y : A, IN(x, s) && IN(y, s) && !(x == y) && f(x) == f(y))}, if m <= n { EXP(n, m) - DIV(FACT(n), FACT(n - m)) } else { EXP(n, m) })"), t209))
}

///|
/// FACT_DIV_SIMP
fn step_11() -> Unit raise {
  let t220 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("FACT")]))
  let t218 = @equal.gsym(thm_store.get("FACT_DIV_MULT"))
  let t219 = @simp.simp_tac(@list.List([@equal.gsym(@arith.thm("MULT_ASSOC")), t218, @arith.thm("LE_ADD")]))
  let t217 = @simp.rewrite_tac(@list.List([@arith.thm("FACT")]))
  let t216 = @simp.rewrite_tac(@list.List([@arith.thm("FACT_LT"), @int.arith_rule(@term_syntax.parse_term("(x : Num) + 0 == x"))]))
  let t215 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t214 = @tactics.match_mp_tac(@arith.thm("DIV_UNIQ"))
  let t213 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) + SUC((d : Num)) - 1 == m + d")), @arith.thm("ADD_SUB2")]))
  let t212 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) + SUC((d : Num)) - 1 - m == d"))]))
  let t211 = @simp.simp_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM"), @theorems.thm("EXISTS_REFL")]))
  let t210 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t221 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@arith.thm("LT_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))), t210), t211), t212), t213), @tactics.gen_tac), t214), t215), t216), t217), t219), t220)
  thm_store.set("FACT_DIV_SIMP", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, m < n → DIV(FACT(n), FACT(m)) == n * DIV(FACT(n - 1), FACT(m))"), t221))
}

///|
/// BIRTHDAY_THM_EXPLICIT
fn step_12() -> Unit raise {
  let t241 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t240 = @simp.asm_rewrite_tac(@list.List([]))
  let t239 = @tactics.repeat_tac(@tactics.strip_tac)
  let t238 = @simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE")]))
  let t237 = @simp.simp_tac(@list.List([@arith.thm("DIV_REFL"), @equal.gsym(@arith.thm("LT_NZ")), @arith.thm("FACT_LT")]))
  let t235 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.num_sub_conv))
  let t236 = @tactics.repeat_tac(@tactics.changed_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("FACT_DIV_SIMP"), @calc_num.thm("ARITH_LE"), @calc_num.thm("ARITH_LT")])), t235)))
  let t234 = @tactics.conv_tac(@equal.once_depth_conv(@calc_num.num_sub_conv))
  let t231 = @drule.match_mp(thm_store.get("HAS_SIZE_FUNSPACE"))
  let t233 = @tactics.first_assum(fn(x232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s229 = @tactics.mp_tac(x228)
      fn(x230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s229(x230)
      }
    })(t231(x232))
  })
  let t225 = @drule.match_mp(thm_store.get("BIRTHDAY_THM"))
  let t227 = @tactics.first_assum(fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x222 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s223 = @tactics.mp_tac(x222)
      fn(x224 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s223(x224)
      }
    })(t225(x226))
  })
  let t242 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t227), t233), t234), t236), t237), t238), t239), t240), t241)
  thm_store.set("BIRTHDAY_THM_EXPLICIT", @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, ∀ t : (_) -> Bool, HAS_SIZE(s, 23) && HAS_SIZE(t, 365) → 2 * CARD({(f : (_) -> _) | IN(f, op_minus_minus_gt(s, t)) && (∃ x : _, ∃ y : _, IN(x, s) && IN(y, s) && !(x == y) && f(x) == f(y))}) >= CARD(op_minus_minus_gt(s, t))"), t242))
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
