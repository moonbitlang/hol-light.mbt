// Translated from upstream 100/ballot.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/ballot")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// 100/ballot.ml:7
fn step_1() -> Unit raise {
  @realax.prioritize_num(())
}

///|
/// 100/ballot.ml:13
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
  thm_store.set("FUNSPACE_EMPTY", @tactics.prove(@term_syntax.parse_term("op_minus_minus_gt({}, (t : (_) -> Bool)) == {(x : _) => select((y : _) => true)}"), t2))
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
/// FINITE_FUNSPACE
fn step_6() -> Unit raise {
  let t59 = @meson.meson_tac(@list.List([thm_store.get("HAS_SIZE_FUNSPACE"), @sets.thm("HAS_SIZE")]))
  thm_store.set("FINITE_FUNSPACE", @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, ∀ t : (_) -> Bool, FINITE(s) && FINITE(t) → FINITE(op_minus_minus_gt(s, t))"), t59))
}

///|
/// vote_INDUCT, vote_RECURSION
fn step_7() -> Unit raise {
  let (vote_induct, vote_recursion) = @ind_types.define_type("enum Vote { A; B }")
  thm_store.set("vote_INDUCT", vote_induct)
  thm_store.set("vote_RECURSION", vote_recursion)
}

///|
/// all_countings
fn step_8() -> Unit raise {
  thm_store.set("all_countings", @pair.new_definition(@term_syntax.parse_term("(all_countings : (Num, Num) -> Num)((a : Num), (b : Num)) == LET((n : Num) => LET_END(CARD({(f : (Num) -> Vote) | IN(f, op_minus_minus_gt(op_dot_dot(1, n), {A, B})) && CARD({(i : Num) | IN(i, op_dot_dot(1, n)) && f(i) == A}) == a && CARD({(i : Num) | IN(i, op_dot_dot(1, n)) && f(i) == B}) == b})), a + b)")))
}

///|
/// valid_countings
fn step_9() -> Unit raise {
  thm_store.set("valid_countings", @pair.new_definition(@term_syntax.parse_term("(valid_countings : (Num, Num) -> Num)((a : Num), (b : Num)) == LET((n : Num) => LET_END(CARD({(f : (Num) -> Vote) | IN(f, op_minus_minus_gt(op_dot_dot(1, n), {A, B})) && CARD({(i : Num) | IN(i, op_dot_dot(1, n)) && f(i) == A}) == a && CARD({(i : Num) | IN(i, op_dot_dot(1, n)) && f(i) == B}) == b && (∀ m : Num, 1 <= m && m <= n → CARD({(i : Num) | IN(i, op_dot_dot(1, m)) && f(i) == A}) > CARD({(i : Num) | IN(i, op_dot_dot(1, m)) && f(i) == B}))})), a + b)")))
}

///|
/// vote_CASES
fn step_10() -> Unit raise {
  thm_store.set("vote_CASES", @ind_types.cases("vote"))
}

///|
/// vote_DISTINCT
fn step_11() -> Unit raise {
  thm_store.set("vote_DISTINCT", @ind_types.distinctness("vote"))
}

///|
/// FINITE_COUNTINGS
fn step_12() -> Unit raise {
  let t61 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_RULES")]))
  let t60 = @tactics.match_mp_tac(thm_store.get("FINITE_FUNSPACE"))
  let t62 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_RESTRICT")), t60), t61)
  thm_store.set("FINITE_COUNTINGS", @tactics.prove(@term_syntax.parse_term("FINITE({(f : (Num) -> Vote) | IN(f, op_minus_minus_gt(op_dot_dot(1, (n : Num)), {A, B})) && (P : ((Num) -> Vote) -> Bool)(f)})"), t62))
}

///|
/// UNIV_VOTE
fn step_13() -> Unit raise {
  let t63 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNIV"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY"), thm_store.get("vote_CASES")]))
  thm_store.set("UNIV_VOTE", @tactics.prove(@term_syntax.parse_term("UNIV == {A, B}"), t63))
}

///|
/// ADD1_NOT_IN_NUMSEG
fn step_14() -> Unit raise {
  let t64 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")])), @int.arith_tac)
  thm_store.set("ADD1_NOT_IN_NUMSEG", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, !IN(n + 1, op_dot_dot(m, n))"), t64))
}

///|
/// NUMSEG_1_CLAUSES
fn step_15() -> Unit raise {
  let t65 = @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))
  let t66 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1")), @iterate.thm("NUMSEG_CLAUSES"), t65]))
  thm_store.set("NUMSEG_1_CLAUSES", @tactics.prove(@term_syntax.parse_term("∀ n : Num, op_dot_dot(1, n + 1) == INSERT(n + 1, op_dot_dot(1, n))"), t66))
}

///|
/// NUMSEG_RESTRICT_SUC
fn step_16() -> Unit raise {
  let t68 = @meson.asm_meson_tac(@list.List([thm_store.get("ADD1_NOT_IN_NUMSEG")]))
  let t67 = @simp.asm_rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), thm_store.get("NUMSEG_1_CLAUSES"), @sets.thm("IN_INSERT")]))
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @class.cond_cases_tac), t67), t68)
  thm_store.set("NUMSEG_RESTRICT_SUC", @tactics.prove(@term_syntax.parse_term("{(i : Num) | IN(i, op_dot_dot(1, (n : Num) + 1)) && (P : (Num) -> Bool)(i)} == (if P(n + 1) { INSERT(n + 1, {(i : Num) | IN(i, op_dot_dot(1, n)) && P(i)}) } else { {(i : Num) | IN(i, op_dot_dot(1, n)) && P(i)} })"), t69))
}

///|
/// CARD_NUMSEG_RESTRICT_SUC
fn step_17() -> Unit raise {
  let t72 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("ADD1_NOT_IN_NUMSEG"), @arith.thm("ADD1")]))
  let t71 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RESTRICT"), @iterate.thm("FINITE_NUMSEG")]))
  let t70 = @simp.rewrite_tac(@list.List([thm_store.get("NUMSEG_RESTRICT_SUC")]))
  let t73 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t70), @class.cond_cases_tac), t71), t72)
  thm_store.set("CARD_NUMSEG_RESTRICT_SUC", @tactics.prove(@term_syntax.parse_term("CARD({(i : Num) | IN(i, op_dot_dot(1, (n : Num) + 1)) && (P : (Num) -> Bool)(i)}) == (if P(n + 1) { CARD({(i : Num) | IN(i, op_dot_dot(1, n)) && P(i)}) + 1 } else { CARD({(i : Num) | IN(i, op_dot_dot(1, n)) && P(i)}) })"), t73))
}

///|
/// FORALL_RANGE_SUC
fn step_18() -> Unit raise {
  let t74 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) + 1"))]))
  let t75 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((i : Num) <= (n : Num) + 1) == (i <= n || i == n + 1)"))])), t74)
  thm_store.set("FORALL_RANGE_SUC", @tactics.prove(@term_syntax.parse_term("(∀ i : Num, 1 <= i && i <= (n : Num) + 1 → (P : (Num) -> Bool)(i)) == (P(n + 1) && (∀ i : Num, 1 <= i && i <= n → P(i)))"), t75))
}

///|
/// IN_NUMSEG_RESTRICT_FALSE
fn step_19() -> Unit raise {
  let t76 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= (m : Num) && m <= (n : Num) → !(i == n + 1)"))]))
  let t77 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")])), t76)
  thm_store.set("IN_NUMSEG_RESTRICT_FALSE", @tactics.prove(@term_syntax.parse_term("(m : Num) <= (n : Num) → (IN((i : Num), op_dot_dot(1, m)) && (if i == n + 1 { (p : (Num) -> Bool)(i) } else { (q : (Num) -> Bool)(i) })) == (IN(i, op_dot_dot(1, m)) && q(i))"), t77))
}

///|
/// CARD_NUMSEG_RESTRICT_EXTREMA
fn step_20() -> Unit raise {
  let t84 = @meson.meson_tac(@list.List([]))
  let t83 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY"), @iterate.thm("IN_NUMSEG"), @sets.thm("IN_ELIM_THM")]))
  let t82 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t80 = @simp.simp_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @iterate.thm("CARD_NUMSEG_1")]))
  let t78 = @term_syntax.parse_term("op_dot_dot(1, (n : Num))")
  let t79 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("{(i : Num) | IN(i, op_dot_dot(1, (n : Num))) && (P : (Num) -> Bool)(i)}"), t78]), @sets.thm("SUBSET_CARD_EQ")))
  let t85 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@sets.thm("CARD_EQ_0"), @sets.thm("FINITE_RESTRICT"), @iterate.thm("FINITE_NUMSEG")])), t79), t80), t82), t83), t84)
  thm_store.set("CARD_NUMSEG_RESTRICT_EXTREMA", @tactics.prove(@term_syntax.parse_term("(CARD({(i : Num) | IN(i, op_dot_dot(1, (n : Num))) && (P : (Num) -> Bool)(i)}) == n) == (∀ i : Num, 1 <= i && i <= n → P(i)) && (CARD({(i : Num) | IN(i, op_dot_dot(1, n)) && P(i)}) == 0) == (∀ i : Num, 1 <= i && i <= n → !P(i))"), t85))
}

///|
/// VOTE_NOT_EQ
fn step_21() -> Unit raise {
  let t86 = @meson.meson_tac(@list.List([thm_store.get("vote_CASES"), thm_store.get("vote_DISTINCT")]))
  thm_store.set("VOTE_NOT_EQ", @tactics.prove(@term_syntax.parse_term("(∀ x : Vote, !(x == A) == (x == B)) && (∀ x : Vote, !(x == B) == (x == A))"), t86))
}

///|
/// FUNSPACE_FIXED
fn step_22() -> Unit raise {
  let t89 = @meson.asm_meson_tac(@list.List([]))
  let t88 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t87 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("funspace"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_SING")]))
  let t90 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY")])), @tactics.gen_tac), @class.cond_cases_tac), t87), t88), t89)
  thm_store.set("FUNSPACE_FIXED", @tactics.prove(@term_syntax.parse_term("{(f : (_) -> _) | IN(f, op_minus_minus_gt((s : (_) -> Bool), (t : (_) -> Bool))) && (∀ i : _, IN(i, s) → f(i) == (a : _))} == (if s == {} || IN(a, t) { {(i : _) => if IN(i, s) { a } else { select((x : _) => true) }} } else { {} })"), t90))
}

///|
/// COUNTING_LEMMA
fn step_23() -> Unit raise {
  let t110 = @meson.asm_meson_tac(@list.List([thm_store.get("ADD1_NOT_IN_NUMSEG")]))
  let t109 = @tactics.try_tac(@simp.gen_rewrite_tac(fn(x108 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x108
  }, @list.List([@class.thm("FUN_EQ_THM")])))
  let t105 = @drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("(P : (_) -> Bool)((x : _)) → x == (y : _) → P(y)")))
  let t107 = @tactics.try_tac(@tactics.first_x_assum(fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t105(x106))
  }))
  let t104 = @tactics.repeat_tac(@tactics.strip_tac)
  let t103 = @simp.rewrite_tac(@list.List([thm_store.get("NUMSEG_1_CLAUSES"), @sets.thm("IN_INSERT")]))
  let t102 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("funspace"), @equal.gsym(thm_store.get("UNIV_VOTE")), @sets.thm("IN_UNIV")]))
  let t101 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_COUNTINGS")]))
  let t99 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Num) -> Vote) => (i : Num) => if i == (n : Num) + 1 { B } else { f(i) }"))
  let t100 = @list.List([@tactics.exists_tac(@term_syntax.parse_term("(f : (Num) -> Vote) => (i : Num) => if i == (n : Num) + 1 { A } else { f(i) }")), t99])
  let t98 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Num) -> Vote) => (i : Num) => if i == (n : Num) + 1 { select((x : Vote) => true) } else { f(i) }"))
  let t97 = @tactics.match_mp_tac(@sets.thm("BIJECTIONS_CARD_EQ"))
  let t95 = @meson.meson_tac(@list.List([thm_store.get("vote_CASES"), thm_store.get("vote_DISTINCT")]))
  let t94 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY")]))
  let t93 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_COUNTINGS"), @sets.thm("EXTENSION"), @sets.thm("IN_INTER"), @sets.thm("IN_UNION")]))
  let t92 = @tactics.match_mp_tac(@sets.thm("CARD_UNION_EQ"))
  let t96 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t92), t93), t94), t95), @tactics.all_tac])
  let t91 = @tactics.exists_tac(@term_syntax.parse_term("CARD({(f : (Num) -> Vote) | IN(f, op_minus_minus_gt(op_dot_dot(1, (n : Num) + 1), {A, B})) && f(n + 1) == A && (P : ((Num) -> Vote) -> Bool)(f)}) + CARD({(f : (Num) -> Vote) | IN(f, op_minus_minus_gt(op_dot_dot(1, n + 1), {A, B})) && f(n + 1) == B && P(f)})"))
  let t111 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_TRANS")), t91), @tactics.conj_tac), t96), @tactics.binop_tac), t97), t98), t100), t101), t102), t103), t104), t107), t109), t110)
  thm_store.set("COUNTING_LEMMA", @tactics.prove(@term_syntax.parse_term("CARD({(f : (Num) -> Vote) | IN(f, op_minus_minus_gt(op_dot_dot(1, (n : Num) + 1), {A, B})) && (P : ((Num) -> Vote) -> Bool)(f)}) == CARD({(f : (Num) -> Vote) | IN(f, op_minus_minus_gt(op_dot_dot(1, n), {A, B})) && P((i : Num) => if i == n + 1 { A } else { f(i) })}) + CARD({(f : (Num) -> Vote) | IN(f, op_minus_minus_gt(op_dot_dot(1, n), {A, B})) && P((i : Num) => if i == n + 1 { B } else { f(i) })})"), t111))
}

///|
/// ALL_COUNTINGS_0
fn step_24() -> Unit raise {
  let t113 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES"), @sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH_SUC")]))
  let t112 = @simp.rewrite_tac(@list.List([thm_store.get("FUNSPACE_FIXED"), @sets.thm("IN_INSERT")]))
  let t114 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("all_countings"), thm_store.get("CARD_NUMSEG_RESTRICT_EXTREMA"), @equal.gsym(@iterate.thm("IN_NUMSEG")), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF"), @arith.thm("ADD_CLAUSES"), thm_store.get("VOTE_NOT_EQ")])), t112), t113)
  thm_store.set("ALL_COUNTINGS_0", @tactics.prove(@term_syntax.parse_term("∀ a : Num, all_countings(a, 0) == 1 && all_countings(0, a) == 1"), t114))
}

///|
/// VALID_COUNTINGS_0
fn step_25() -> Unit raise {
  let t115 = @tactics.then_tac(@class.cond_cases_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([])))
  let lemma = @tactics.prove(@term_syntax.parse_term("INTER({(x : _)}, (s : (_) -> Bool)) == (if IN(x, s) { {x} } else { {} })"), t115)
  let t162 = @simp.simp_tac(@list.List([thm_store.get("vote_DISTINCT"), @sets.set_rule(@term_syntax.parse_term("{(x : _) | false} == {} && {(x : _) | x == (a : _)} == {a}")), @sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES"), @sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH")]))
  let t161 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_REFL"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t160 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (a : _) && (P : (_) -> Bool)(x)} == {(x : _) | x == a && P(a)}"))]))
  let t159 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(b : Num) == 0 && !((a : Num) == 0) → !(b > a)")))
  let t158 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_REFL"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t157 = @simp.rewrite_tac(@list.List([@iterate.thm("NUMSEG_SING"), @sets.thm("IN_SING")]))
  let t163 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("1")), t157), t158), t159), t160), t161), t162)
  let t156 = @tactics.pop_assum(fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s154 = @tactics.mp_tac(x153)
    fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s154(x155)
    }
  })
  let t149 = @term_syntax.parse_term("1")
  let t152 = @tactics.disch_then(fn(x151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s147 = @tactics.mp_tac(x146)
      fn(x148 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s147(x148)
      }
    })(((x150 : @kernel.Thm) => @bool.spec(t149, x150))(x151))
  })
  let t145 = @simp.asm_simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), thm_store.get("vote_DISTINCT")]))
  let t142 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) && k <= (a : Num) → 1 <= k && (∀ i : Num, i <= k → i <= a)")))
  let t144 = @tactics.disch_then(fn(x143 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s140 = @tactics.assume_tac(x139)
      fn(x141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s140(x141)
      }
    })(t142(x143))
  })
  let t136 = @simp.gen_rewrite_rule(fn(x135 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x135
  }, @list.List([@iterate.thm("IN_NUMSEG")]))
  let t138 = @tactics.first_x_assum(fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s133 = @tactics.mp_tac(x132)
      fn(x134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s133(x134)
      }
    })(t136(x137))
  })
  let t131 = @simp.asm_simp_tac(@list.List([thm_store.get("CARD_NUMSEG_RESTRICT_EXTREMA")]))
  let t130 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(b : Num) == 0 && !((a : Num) == 0) → a > b")))
  let t164 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.disch_tac), t130), t131), t138), t144), t145), t152), t156), @int.arith_tac), t163])
  let t129 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM")]))
  let t128 = @tactics.pop_assum(fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s126 = @tactics.mp_tac(x125)
    fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s126(x127)
    }
  })
  let t124 = @simp.asm_simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES"), @sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH")]))
  let t123 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t122 = @simp.rewrite_tac(@list.List([thm_store.get("FUNSPACE_FIXED"), @sets.thm("IN_INSERT"), lemma]))
  let t121 = @simp.once_rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x) && (R : (_) -> Bool)(x)} == INTER({(x : _) | P(x) && Q(x)}, {(x : _) | R(x)})"))]))
  let t119 = @simp.simp_tac(@list.List([@sets.thm("CARD_CLAUSES"), @sets.thm("FINITE_RULES"), @sets.thm("NOT_IN_EMPTY"), @calc_num.thm("ARITH")]))
  let t118 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (a : _)} == {a}"))]))
  let t120 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("funspace"), @sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY"), @equal.gsym(@class.thm("FUN_EQ_THM"))])), t118), t119), @tactics.all_tac])
  let t117 = @simp.rewrite_tac(@list.List([@bool.conjunct1(@iterate.thm("NUMSEG_CLAUSES")), @calc_num.thm("ARITH_EQ"), @sets.thm("NOT_IN_EMPTY")]))
  let t116 = @class.taut(@term_syntax.parse_term("((a : Bool) && a && (b : Bool)) == (a && b)"))
  let t165 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("valid_countings"), thm_store.get("CARD_NUMSEG_RESTRICT_EXTREMA"), @equal.gsym(@iterate.thm("IN_NUMSEG")), @pair.thm("LET_DEF"), @pair.thm("LET_END_DEF"), @arith.thm("ADD_CLAUSES"), thm_store.get("VOTE_NOT_EQ"), t116])), t117), @tactics.conj_tac), t120), t121), t122), t123), @tactics.gen_tac), @tactics.conj_tac), @class.cond_cases_tac), t124), t128), t129), t164)
  thm_store.set("VALID_COUNTINGS_0", @tactics.prove(@term_syntax.parse_term("valid_countings(0, 0) == 1 && (∀ a : Num, valid_countings(SUC(a), 0) == 1 && valid_countings(0, SUC(a)) == 0)"), t165))
}

///|
/// ALL_COUNTINGS_SUC
fn step_26() -> Unit raise {
  let t180 = @simp.simp_tac(@list.List([thm_store.get("IN_NUMSEG_RESTRICT_FALSE"), @arith.thm("LE_REFL"), @arith.thm("EQ_ADD_RCANCEL")]))
  let t179 = @simp.rewrite_tac(@list.List([thm_store.get("CARD_NUMSEG_RESTRICT_SUC")]))
  let t178 = @simp.rewrite_tac(@list.List([thm_store.get("vote_DISTINCT")]))
  let t177 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RATOR")]))
  let t176 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t175 = @simp.rewrite_tac(@list.List([]))
  let t174 = @simp.gen_rewrite_tac(fn(x171 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s172 = @equal.land_conv(x171)
    fn(x173 : @kernel.Term) -> @kernel.Thm raise {
      s172(x173)
    }
  }, @list.List([thm_store.get("COUNTING_LEMMA")]))
  let t170 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t169 = @simp.abbrev_tac(@term_syntax.parse_term("(n : Num) == (a : Num) + ((b : Num) + 1)"))
  let t168 = @tactics.subst1_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + 1 + (b : Num) == a + (b + 1)")))
  let t167 = @tactics.subst1_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + 1 + ((b : Num) + 1) == a + (b + 1) + 1")))
  let t166 = @simp.rewrite_tac(@list.List([thm_store.get("all_countings")]))
  let t181 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t166), t167), t168), t169), t170), t174), t175), @tactics.binop_tac), t176), t177), t178), t179), t180)
  thm_store.set("ALL_COUNTINGS_SUC", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, all_countings(a + 1, b + 1) == all_countings(a, b + 1) + all_countings(a + 1, b)"), t181))
}

///|
/// VALID_COUNTINGS_SUC
fn step_27() -> Unit raise {
  let t202 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | false} == {}")), @sets.thm("CARD_CLAUSES"), @arith.thm("ADD_CLAUSES")]))
  let t201 = @simp.asm_rewrite_tac(@list.List([@arith.thm("GT"), @arith.thm("LT_ADD_RCANCEL")]))
  let t200 = @simp.simp_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("((x : _) == (a : _) && (y : _) == (b : _) && (P : (_, _) -> Bool)(x, y)) == (x == a && y == b && P(a, b))"))]))
  let t199 = @simp.simp_tac(@list.List([thm_store.get("IN_NUMSEG_RESTRICT_FALSE"), @arith.thm("LE_REFL"), @arith.thm("EQ_ADD_RCANCEL")]))
  let t198 = @simp.rewrite_tac(@list.List([thm_store.get("CARD_NUMSEG_RESTRICT_SUC")]))
  let t197 = @simp.rewrite_tac(@list.List([thm_store.get("FORALL_RANGE_SUC")]))
  let t196 = @simp.rewrite_tac(@list.List([thm_store.get("vote_DISTINCT")]))
  let t195 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RATOR")]))
  let t194 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t193 = @simp.rewrite_tac(@list.List([]))
  let t192 = @simp.gen_rewrite_tac(fn(x189 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s190 = @equal.land_conv(x189)
    fn(x191 : @kernel.Term) -> @kernel.Thm raise {
      s190(x191)
    }
  }, @list.List([thm_store.get("COUNTING_LEMMA")]))
  let t188 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t187 = @simp.abbrev_tac(@term_syntax.parse_term("(n : Num) == (a : Num) + ((b : Num) + 1)"))
  let t186 = @tactics.subst1_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + 1 + (b : Num) == a + (b + 1)")))
  let t185 = @tactics.subst1_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + 1 + ((b : Num) + 1) == a + (b + 1) + 1")))
  let t184 = @simp.rewrite_tac(@list.List([thm_store.get("valid_countings")]))
  let t183 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LT"))]))
  let t182 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Num) < (a : Num)"))
  let t203 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t182), t183), t184), t185), t186), t187), t188), t192), t193), t194), t195), t196), t197), t198), t199), t200), t201), t202)
  thm_store.set("VALID_COUNTINGS_SUC", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, valid_countings(a + 1, b + 1) == (if a <= b { 0 } else { valid_countings(a, b + 1) + valid_countings(a + 1, b) })"), t203))
}

///|
/// ALL_COUNTINGS
fn step_28() -> Unit raise {
  let t209 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("ADD_AC")]))
  let t208 = @simp.asm_rewrite_tac(@list.List([@binomial.thm("binom"), @equal.gsym(@arith.thm("ADD1"))]))
  let t207 = @simp.rewrite_tac(@list.List([thm_store.get("ALL_COUNTINGS_SUC"), @arith.thm("ADD1")]))
  let t205 = @int.arith_rule(@term_syntax.parse_term("(a : Num) < SUC(a)"))
  let t206 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 == (a : Num) + 1) == (a == 0)")), @binomial.thm("BINOM_EQ_0"), t205]))
  let t204 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @binomial.thm("BINOM_REFL"), @binomial.thm("binom"), thm_store.get("ALL_COUNTINGS_0")]))
  let t210 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @binomial.thm("BINOM_REFL"), @binomial.thm("binom"), thm_store.get("ALL_COUNTINGS_0")]))), @nums.induct_tac), t204), t206), t207), t208), t209)
  thm_store.set("ALL_COUNTINGS", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, all_countings(a, b) == binom((a + b, a))"), t210))
}

///|
/// VALID_COUNTINGS
fn step_29() -> Unit raise {
  let t237 = @tactics.conv_tac(@calc_rat.real_ring)
  let t231 = @int.arith_rule(@term_syntax.parse_term("!((a : Num) <= (b : Num)) → b <= SUC(a) && SUC(b) <= a && SUC(b) <= SUC(a)"))
  let t232 = @equal.gsym(@real.thm("REAL_OF_NUM_SUB"))
  let t233 = @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))
  let t234 = @equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))
  let t235 = @equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))
  let t236 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ")), t235, t234, t233, t232, @realax.thm("REAL_OF_NUM_LE"), @arith.thm("LT_NZ"), t231]))
  let t228 = @term_syntax.parse_term("(a : Num) + (b : Num)")
  let t229 = @term_syntax.parse_term("(b : Num)")
  let t230 = @tactics.map_every(fn(x226 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x226
    @tactics.mp_tac(@bool.spec(t, @arith.thm("FACT_LT")))
  }, @list.List([@term_syntax.parse_term("(a : Num)"), t229, t228]))
  let t225 = @tactics.subst1_tac(@int.arith_rule(@term_syntax.parse_term("(b : Num) + (a : Num) == a + b")))
  let t224 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), @arith.thm("FACT")]))
  let t222 = @term_syntax.parse_term("SUC((a : Num))")
  let t223 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("SUC((b : Num))"), t222]), @binomial.thm("BINOM_FACT")))
  let t220 = @term_syntax.parse_term("SUC((a : Num))")
  let t221 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(b : Num)"), t220]), @binomial.thm("BINOM_FACT")))
  let t218 = @term_syntax.parse_term("(a : Num)")
  let t219 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("SUC((b : Num))"), t218]), @binomial.thm("BINOM_FACT")))
  let t217 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD_EQ_0"), @calc_num.thm("ARITH")]))
  let t216 = @tactics.match_mp_tac(@grobner.num_ring(@term_syntax.parse_term("!((a : Num) + ((b : Num) + 1) == 0) && (SUC(a) + SUC(b)) * ((SUC(a) + b) * ((a + SUC(b)) * (y : Num)) + (a + SUC(b)) * ((SUC(a) + b) * (z : Num))) == (SUC(a) + b) * ((a + SUC(b)) * (w : Num)) → (SUC(a) + SUC(b)) * (y + z) == w")))
  let t215 = @simp.asm_simp_tac(@list.List([@arith.thm("MULT_CLAUSES"), @int.arith_rule(@term_syntax.parse_term("(a : Num) <= (b : Num) → SUC(a) - SUC(b) == 0"))]))
  let t214 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("ADD1"))]))
  let t213 = @simp.rewrite_tac(@list.List([@arith.thm("ADD1"), thm_store.get("VALID_COUNTINGS_SUC")]))
  let t212 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("VALID_COUNTINGS_0"), @arith.thm("ADD_CLAUSES"), @binomial.thm("BINOM_REFL"), @arith.thm("SUB_0")])), @tactics.all_tac])
  let t211 = @simp.asm_rewrite_tac(@list.List([thm_store.get("VALID_COUNTINGS_0"), @arith.thm("MULT_CLAUSES"), @arith.thm("ADD_CLAUSES")]))
  let t238 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@nums.induct_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("VALID_COUNTINGS_0"), @arith.thm("SUB_0"), @arith.thm("MULT_CLAUSES")])), @nums.induct_tac), t211), @tactics.all_tac])), @nums.induct_tac), t212), t213), t214), @class.cond_cases_tac), t215), t216), t217), t219), t221), t223), t224), t225), t230), t236), t237)
  thm_store.set("VALID_COUNTINGS", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, (a + b) * valid_countings(a, b) == (a - b) * binom((a + b, a))"), t238))
}

///|
/// BALLOT
fn step_30() -> Unit raise {
  let t253 = @tactics.conv_tac(@calc_rat.real_field)
  let t247 = @int.arith_rule(@term_syntax.parse_term("!((a : Num) <= (b : Num)) → SUC(b) <= SUC(a)"))
  let t248 = @equal.gsym(@real.thm("REAL_OF_NUM_SUB"))
  let t249 = @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))
  let t250 = @equal.gsym(@realax.thm("REAL_OF_NUM_ADD"))
  let t251 = @equal.gsym(@realax.thm("REAL_OF_NUM_MUL"))
  let t252 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_EQ")), t251, t250, t249, t248, t247]))
  let t246 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_EQ_0"), @arith.thm("MULT_CLAUSES"), @arith.thm("ADD_EQ_0"), @nums.thm("NOT_SUC"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t245 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(a : Num) <= (b : Num) → SUC(a) - SUC(b) == 0"))]))
  let t244 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("ALL_COUNTINGS")), @arith.thm("LE_SUC")]))
  let t242 = @term_syntax.parse_term("SUC((b : Num))")
  let t243 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("SUC((a : Num))"), t242]), thm_store.get("VALID_COUNTINGS")))
  let t241 = @simp.simp_tac(@list.List([@calc_int.thm("REAL_ADD_RID"), @real.thm("REAL_SUB_RZERO"), @real.thm("REAL_DIV_REFL"), @realax.thm("REAL_OF_NUM_EQ"), @nums.thm("NOT_SUC"), @realax.thm("REAL_MUL_LID")]))
  let t240 = @simp.rewrite_tac(@list.List([@arith.thm("LE_REFL"), @realax.thm("REAL_MUL_LID"), @arith.thm("LE_0"), @nums.thm("NOT_SUC"), @bool.conjunct1(@arith.thm("LE"))]))
  let t239 = @simp.rewrite_tac(@list.List([thm_store.get("ALL_COUNTINGS_0"), thm_store.get("VALID_COUNTINGS_0")]))
  let t254 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@nums.induct_tac), t239), t240), t241), t243), t244), @class.cond_cases_tac), t245), t246), t252), t253)
  thm_store.set("BALLOT", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, real_of_num(valid_countings(a, b)) == (if a <= b { if b == 0 { real_of_num(1) } else { real_of_num(0) } } else { (real_of_num(a) - real_of_num(b)) / (real_of_num(a) + real_of_num(b)) * real_of_num(all_countings(a, b)) })"), t254))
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
}
