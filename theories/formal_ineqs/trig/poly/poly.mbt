// Translated from upstream Formal_ineqs/trig/poly.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Formal_ineqs/trig/poly")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Formal_ineqs/trig/poly.hl:21
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// real_zero
fn step_2() -> Unit raise {
  thm_store.set("real_zero", @pair.new_definition(@term_syntax.parse_term("(real_zero : Real) == real_of_num(0)")))
}

///|
/// poly_f
fn step_3() -> Unit raise {
  thm_store.set("poly_f", @pair.new_definition(@term_syntax.parse_term("(poly_f : (List[Real], Real) -> Real)((cs : List[Real]), (x : Real)) == ITLIST((c : Real) => (s : Real) => c + x * s, cs, real_of_num(0))")))
}

///|
/// poly_f_even
fn step_4() -> Unit raise {
  thm_store.set("poly_f_even", @pair.new_definition(@term_syntax.parse_term("(poly_f_even : (List[Real], Real) -> Real)((cs : List[Real]), (x : Real)) == poly_f(cs, x * x)")))
}

///|
/// poly_f_odd
fn step_5() -> Unit raise {
  thm_store.set("poly_f_odd", @pair.new_definition(@term_syntax.parse_term("(poly_f_odd : (List[Real], Real) -> Real)((cs : List[Real]), (x : Real)) == x * poly_f_even(cs, x)")))
}

///|
/// poly_f_empty
fn step_6() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f"), @lists.thm("ITLIST")]))
  thm_store.set("poly_f_empty", @tactics.prove(@term_syntax.parse_term("∀ x : Real, poly_f(NIL, x) == real_of_num(0)"), t1))
}

///|
/// poly_f_cons
fn step_7() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f"), @lists.thm("ITLIST")]))
  thm_store.set("poly_f_cons", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ h : Real, ∀ t : List[Real], poly_f(CONS(h, t), x) == h + x * poly_f(t, x)"), t2))
}

///|
/// poly_f_even_empty
fn step_8() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f_even"), thm_store.get("poly_f_empty")]))
  thm_store.set("poly_f_even_empty", @tactics.prove(@term_syntax.parse_term("∀ x : Real, poly_f_even(NIL, x) == real_of_num(0)"), t3))
}

///|
/// poly_f_even_cons
fn step_9() -> Unit raise {
  let t4 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f_even"), thm_store.get("poly_f_cons")]))
  thm_store.set("poly_f_even_cons", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ h : Real, ∀ t : List[Real], poly_f_even(CONS(h, t), x) == h + x * x * poly_f_even(t, x)"), t4))
}

///|
/// poly_f_odd_empty
fn step_10() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f_odd"), thm_store.get("poly_f_even_empty"), @calc_int.thm("REAL_MUL_RZERO")]))
  thm_store.set("poly_f_odd_empty", @tactics.prove(@term_syntax.parse_term("∀ x : Real, poly_f_odd(NIL, x) == real_of_num(0)"), t5))
}

///|
/// poly_f_append
fn step_11() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([@lists.thm("LENGTH"), @realax.thm("real_pow")]))
  let t11 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("poly_f"))]))
  let t10 = @simp.rewrite_tac(@list.List([@lists.thm("APPEND"), thm_store.get("poly_f"), @lists.thm("ITLIST")]))
  let t8 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID"), @realax.thm("REAL_ADD_LID")]))
  let t9 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@lists.thm("APPEND"), thm_store.get("poly_f"), @lists.thm("ITLIST"), @lists.thm("LENGTH")])), t8), @tactics.all_tac])
  let t7 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6 = @tactics.match_mp_tac(@ind_types.thm("list_INDUCT"))
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t6), t7), t9), t10), t11), t12), @calc_rat.real_arith_tac)
  thm_store.set("poly_f_append", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ b : List[Real], ∀ a : List[Real], poly_f(APPEND(a, b), x) == poly_f(a, x) + pow(x, LENGTH(a)) * poly_f(b, x)"), t13))
}

///|
/// poly_f_even_append
fn step_12() -> Unit raise {
  let t14 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), @real.thm("REAL_POW_POW")]))
  let t15 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("poly_f_even"), thm_store.get("poly_f_append")])), t14)
  thm_store.set("poly_f_even_append", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ b : List[Real], ∀ a : List[Real], poly_f_even(APPEND(a, b), x) == poly_f_even(a, x) + pow(x, 2 * LENGTH(a)) * poly_f_even(b, x)"), t15))
}

///|
/// poly_f_odd_append
fn step_13() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f_even_append")]))
  let t16 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f_odd")]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t16), t17), @calc_rat.real_arith_tac)
  thm_store.set("poly_f_odd_append", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ b : List[Real], ∀ a : List[Real], poly_f_odd(APPEND(a, b), x) == poly_f_odd(a, x) + pow(x, 2 * LENGTH(a)) * poly_f_odd(b, x)"), t18))
}

///|
/// poly_f_empty_interval
fn step_14() -> Unit raise {
  let t19 = @simp.rewrite_tac(@list.List([@interval_arith.thm("interval_arith"), thm_store.get("poly_f_empty"), @realax.thm("REAL_LE_REFL")]))
  thm_store.set("poly_f_empty_interval", @tactics.prove(@term_syntax.parse_term("∀ x : Real, interval_arith(poly_f(NIL, x), (real_of_num(0), real_of_num(0)))"), t19))
}

///|
/// poly_f_sing
fn step_15() -> Unit raise {
  let t20 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f"), @lists.thm("ITLIST"), @calc_int.thm("REAL_MUL_RZERO"), @calc_int.thm("REAL_ADD_RID")]))
  thm_store.set("poly_f_sing", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, poly_f([c], x) == c"), t20))
}

///|
/// poly_f_even_sing
fn step_16() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f_even"), thm_store.get("poly_f_sing")]))
  thm_store.set("poly_f_even_sing", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, poly_f_even([c], x) == c"), t21))
}

///|
/// poly_f_odd_sing
fn step_17() -> Unit raise {
  let t22 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f_odd"), thm_store.get("poly_f_even_sing"), @real.thm("REAL_MUL_AC")]))
  thm_store.set("poly_f_odd_sing", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, poly_f_odd([c], x) == c * x"), t22))
}

///|
/// poly_f_empty_high_pos
fn step_18() -> Unit raise {
  let t23 = @simp.rewrite_tac(@list.List([thm_store.get("real_zero"), @interval_arith.thm("interval_arith"), thm_store.get("poly_f_empty"), @realax.thm("REAL_LE_REFL")]))
  thm_store.set("poly_f_empty_high_pos", @tactics.prove(@term_syntax.parse_term("∀ x : Real, interval_arith(poly_f(NIL, x), (real_zero, real_of_num(0)))"), t23))
}

///|
/// poly_f_sing_high_pos
fn step_19() -> Unit raise {
  let t24 = @simp.simp_tac(@list.List([thm_store.get("poly_f_sing")]))
  thm_store.set("poly_f_sing_high_pos", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, ∀ bounds : (Real, Real), interval_arith(c, bounds) → interval_arith(poly_f([c], x), bounds)"), t24))
}

///|
/// poly_f_cons_high_pos_pos
fn step_20() -> Unit raise {
  let t39 = @simp.asm_rewrite_tac(@list.List([]))
  let t38 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t37 = @simp.asm_rewrite_tac(@list.List([]))
  let t36 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real) * (a : Real)"))
  let t35 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t34 = @simp.asm_rewrite_tac(@list.List([]))
  let t33 = @tactics.match_mp_tac(@real.thm("REAL_LE_ADD2"))
  let t32 = @simp.asm_rewrite_tac(@list.List([]))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) + (m : Real)"))
  let t30 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t28 = @simp.asm_rewrite_tac(@list.List([]))
  let t27 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t26 = @simp.asm_rewrite_tac(@list.List([]))
  let t29 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.thm("REAL_LE_ADD")), t26), t27), t28), @tactics.all_tac])
  let t25 = @tactics.repeat_tac(@tactics.strip_tac)
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("poly_f_cons"), @interval_arith.thm("interval_arith"), thm_store.get("real_zero")])), t25), t29), t30), t31), t32), t33), t34), t35), t36), t37), t38), t39)
  thm_store.set("poly_f_cons_high_pos_pos", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ h : Real, ∀ t : List[Real], ∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ m : Real, ∀ r : Real, interval_arith(poly_f(t, x), (real_zero, a)) && interval_arith(h, (real_zero, b)) && interval_arith(x, (real_zero, c)) && c * a <= m && b + m <= r → interval_arith(poly_f(CONS(h, t), x), (real_zero, r))"), t40))
}

///|
/// poly_f_empty_low_pos
fn step_21() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([thm_store.get("real_zero"), @interval_arith.thm("interval_arith"), thm_store.get("poly_f_empty"), @realax.thm("REAL_LE_REFL")]))
  thm_store.set("poly_f_empty_low_pos", @tactics.prove(@term_syntax.parse_term("∀ x : Real, interval_arith(real_of_num(0), (real_zero, poly_f(NIL, x)))"), t41))
}

///|
/// poly_f_sing_low_pos
fn step_22() -> Unit raise {
  let t42 = @simp.simp_tac(@list.List([thm_store.get("poly_f_sing")]))
  thm_store.set("poly_f_sing_low_pos", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ b : Real, ∀ x : Real, interval_arith(b, (real_zero, c)) → interval_arith(b, (real_zero, poly_f([c], x)))"), t42))
}

///|
/// poly_f_cons_low_pos_pos
fn step_23() -> Unit raise {
  let t54 = @simp.asm_rewrite_tac(@list.List([]))
  let t53 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t52 = @simp.asm_rewrite_tac(@list.List([]))
  let t51 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real) * (a : Real)"))
  let t50 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t49 = @simp.asm_rewrite_tac(@list.List([]))
  let t48 = @tactics.match_mp_tac(@real.thm("REAL_LE_ADD2"))
  let t47 = @simp.asm_rewrite_tac(@list.List([]))
  let t46 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) + (m : Real)"))
  let t45 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t44 = @simp.asm_rewrite_tac(@list.List([]))
  let t43 = @tactics.repeat_tac(@tactics.strip_tac)
  let t55 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("poly_f_cons"), @interval_arith.thm("interval_arith"), thm_store.get("real_zero")])), t43), t44), t45), t46), t47), t48), t49), t50), t51), t52), t53), t54)
  thm_store.set("poly_f_cons_low_pos_pos", @tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ h : Real, ∀ t : List[Real], ∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ m : Real, ∀ r : Real, interval_arith(a, (real_zero, poly_f(t, x))) && interval_arith(b, (real_zero, h)) && interval_arith(c, (real_zero, x)) && m <= c * a && r <= b + m && real_zero <= r → interval_arith(r, (real_zero, poly_f(CONS(h, t), x)))"), t55))
}

///|
/// sum_eq_poly_f
fn step_24() -> Unit raise {
  let t59 = @simp.asm_rewrite_tac(@list.List([thm_store.get("poly_f_append"), @more_list.thm("LENGTH_TABLE"), thm_store.get("poly_f_sing"), @real.thm("REAL_MUL_AC")]))
  let t58 = @simp.once_rewrite_tac(@list.List([@more_list.thm("TABLE_SUC")]))
  let t57 = @list.List([@simp.rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @more_list.thm("TABLE_SUC"), @more_list.thm("TABLE_0"), @lists.thm("APPEND"), thm_store.get("poly_f_sing"), @realax.thm("real_pow"), @realarith.thm("REAL_MUL_RID")])), @tactics.all_tac])
  let t56 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t56), t57), t58), t59)
  thm_store.set("sum_eq_poly_f", @tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)) == poly_f(TABLE(a, SUC(n)), x)"), t60))
}

///|
/// sum_eq_poly_f_even
fn step_25() -> Unit raise {
  let t61 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW")), thm_store.get("sum_eq_poly_f"), thm_store.get("poly_f_even"), @realarith.thm("REAL_POW_2")]))
  thm_store.set("sum_eq_poly_f_even", @tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, 2 * i)) == poly_f_even(TABLE(a, SUC(n)), x)"), t61))
}

///|
/// sum_eq_poly_f_odd
fn step_26() -> Unit raise {
  let t63 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @real.thm("REAL_MUL_AC")]))
  let t62 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW")), thm_store.get("sum_eq_poly_f"), thm_store.get("poly_f_odd"), thm_store.get("poly_f_even")]))
  let t64 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @realax.thm("REAL_MUL_ASSOC"), @iterate.thm("SUM_RMUL"), @real.thm("REAL_POW_1")])), t62), t63)
  thm_store.set("sum_eq_poly_f_odd", @tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, 2 * i + 1)) == poly_f_odd(TABLE(a, SUC(n)), x)"), t64))
}

///|
/// two_induct
fn step_27() -> Unit raise {
  let t70 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(k : Num) + 1 + 1 == k + 2"))]))
  let t69 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t68 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t67 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, (P : (Num) -> Bool)(k) && P(k + 1)"), fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x65
    @simp.rewrite_tac(@list.List([th]))
  })
  let t71 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t67), @nums.induct_tac), t68), t69), t70)
  thm_store.set("two_induct", @tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, P(0) && P(1) && (∀ k : Num, P(k) && P(k + 1) → P(k + 2)) → (∀ k : Num, P(k))"), t71))
}

///|
/// alt_sum_eq_poly_f
fn step_28() -> Unit raise {
  let t140 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_ADD"))]))
  let t139 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow((x : Real), 2 * ((m : Num) + 1)) * ((a : Real) * x) == pow(x, 2 * (m + 1)) * pow(x, 1) * a"))]))
  let t138 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ONE")]))
  let t136 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) + 1"))
  let t137 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("NOT_EVEN"), @arith.thm("ODD_EXISTS")])), t136), @int.arith_tac), @tactics.all_tac])
  let t135 = @tactics.subgoal_then(@term_syntax.parse_term("!EVEN(2 * ((m : Num) + 1) + 1)"), fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x133
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t132 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_POW_NEG"), @arith.thm("EVEN_DOUBLE")]))
  let t131 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD1"), @int.arith_rule(@term_syntax.parse_term("2 * (m : Num) + 1 + 1 == 2 * (m + 1)"))]))
  let t130 = @simp.asm_rewrite_tac(@list.List([]))
  let t129 = @simp.rewrite_tac(@list.List([@arith.thm("NOT_EVEN"), @arith.thm("ODD_EXISTS")]))
  let t128 = @tactics.pop_assum(fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s126 = @tactics.mp_tac(x125)
    fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s126(x127)
    }
  })
  let t123 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_ADD"))]))
  let t122 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow((x : Real), 2 * (m : Num)) * ((a : Real) * x) == pow(x, 2 * m) * pow(x, 1) * a"))]))
  let t121 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ONE"), @int.arith_rule(@term_syntax.parse_term("2 * (m : Num) + 1 + 1 == 2 * (m + 1)"))]))
  let t119 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t118 = @simp.rewrite_tac(@list.List([@arith.thm("NOT_EVEN"), @arith.thm("ODD_EXISTS")]))
  let t117 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) + 1"))
  let t120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EVEN_EXISTS")])), t117), @int.arith_tac), @tactics.all_tac])), t118), t119), @int.arith_tac), @tactics.all_tac])
  let t116 = @tactics.subgoal_then(@term_syntax.parse_term("EVEN(2 * (m : Num) + 1 + 1) && !EVEN(2 * m + 1)"), fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x114
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t113 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_POW_NEG")]))
  let t112 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t111 = @simp.asm_rewrite_tac(@list.List([]))
  let t110 = @simp.rewrite_tac(@list.List([@arith.thm("EVEN_EXISTS")]))
  let t124 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s108 = @tactics.mp_tac(x107)
    fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s108(x109)
    }
  }), t110), @tactics.strip_tac), t111), t112), t113), t116), t120), t121), t122), t123), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t106 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((n : Num))"))
  let t104 = @simp.asm_simp_tac(@list.List([@arith.thm("DIV_MULT"), @int.arith_rule(@term_syntax.parse_term("2 * (m : Num) == m * 2")), @arith.thm("DIV_MULT_ADD")]))
  let t105 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("!(2 == 0)"), fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s102 = @tactics.assume_tac(x101)
    fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s102(x103)
    }
  }), @list.List([@int.arith_tac, @tactics.all_tac])), t104), @int.arith_tac), @tactics.all_tac])
  let t100 = @tactics.subgoal_then(@term_syntax.parse_term("!(2 == 0) && (∀ m : Num, DIV(2 * m, 2) == m) && (∀ m : Num, DIV(2 * m + 1, 2) == m)"), fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s98 = @tactics.assume_tac(x97)
    fn(x99 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s98(x99)
    }
  })
  let t96 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f_even_sing"), thm_store.get("poly_f_odd_sing")]))
  let t95 = @simp.rewrite_tac(@list.List([@more_list.thm("TABLE_SUC"), thm_store.get("poly_f_even_append"), thm_store.get("poly_f_odd_append"), @more_list.thm("LENGTH_TABLE")]))
  let t93 = @simp.asm_simp_tac(@list.List([@arith.thm("DIV_MULT_ADD"), @int.arith_rule(@term_syntax.parse_term("!(2 == 0)"))]))
  let t94 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(SUC(SUC((n : Num)))) == 1 * 2 + SUC(n)"))])), t93), @int.arith_tac), @tactics.all_tac])
  let t92 = @tactics.subgoal_then(@term_syntax.parse_term("DIV(SUC(SUC(SUC((n : Num)))), 2) == SUC(DIV(SUC(n), 2))"), fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x90
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t88 = @simp.asm_simp_tac(@list.List([@arith.thm("DIV_MULT_ADD"), @int.arith_rule(@term_syntax.parse_term("!(2 == 0)"))]))
  let t89 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(SUC((n : Num))) == 1 * 2 + n"))])), t88), @int.arith_tac), @tactics.all_tac])
  let t87 = @tactics.subgoal_then(@term_syntax.parse_term("DIV(SUC(SUC((n : Num))), 2) + 1 == SUC(DIV(n, 2) + 1)"), fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x85
    @simp.rewrite_tac(@list.List([th]))
  })
  let t84 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")]))
  let t83 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 2 == SUC(SUC(n))"))]))
  let t80 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t79 = @simp.rewrite_tac(@list.List([thm_store.get("poly_f_even"), thm_store.get("poly_f_sing"), thm_store.get("poly_f_odd")]))
  let t78 = @simp.rewrite_tac(@list.List([@arith.thm("ONE"), @more_list.thm("TABLE_0"), @more_list.thm("TABLE_SUC"), @lists.thm("APPEND")]))
  let t77 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ONE"), @iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0")])), t77), t78), t79), t80), @calc_rat.real_arith_tac)
  let t76 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_0")]))
  let t75 = @simp.rewrite_tac(@list.List([@more_list.thm("TABLE_0"), @arith.thm("ONE"), @more_list.thm("TABLE_SUC"), @lists.thm("APPEND"), thm_store.get("poly_f_even"), thm_store.get("poly_f_odd_empty"), thm_store.get("poly_f_sing")]))
  let t74 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t82 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("SUM_SING_NUMSEG")])), t74), t75), t76), @calc_rat.real_arith_tac), t81, @tactics.all_tac])
  let t73 = @tactics.repeat_tac(@tactics.strip_tac)
  let t72 = @tactics.match_mp_tac(thm_store.get("two_induct"))
  let t141 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t72), t73), t82), t83), t84), t87), t89), t92), t94), t95), t96), t100), t105), t106), t124), t128), t129), @tactics.strip_tac), t130), t131), t132), t135), t137), t138), t139), t140), @calc_rat.real_arith_tac)
  thm_store.set("alt_sum_eq_poly_f", @tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) * a(i) * pow(x, i)) == poly_f_even(TABLE((i : Num) => a(2 * i), DIV(n, 2) + 1), x) - poly_f_odd(TABLE((i : Num) => a(2 * i + 1), DIV(SUC(n), 2)), x)"), t141))
}

///|
/// alt_sum_eq_poly_f_even
fn step_29() -> Unit raise {
  let t142 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW")), thm_store.get("alt_sum_eq_poly_f"), @realarith.thm("REAL_POW_2")]))
  thm_store.set("alt_sum_eq_poly_f_even", @tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) * a(i) * pow(x, 2 * i)) == poly_f_even(TABLE((i : Num) => a(2 * i), DIV(n, 2) + 1), x * x) - poly_f_odd(TABLE((i : Num) => a(2 * i + 1), DIV(SUC(n), 2)), x * x)"), t142))
}

///|
/// alt_sum_eq_poly_f_odd
fn step_30() -> Unit raise {
  let t143 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @realax.thm("REAL_MUL_ASSOC"), @iterate.thm("SUM_RMUL"), thm_store.get("alt_sum_eq_poly_f_even")])), @calc_rat.real_arith_tac)
  thm_store.set("alt_sum_eq_poly_f_odd", @tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) * a(i) * pow(x, 2 * i + 1)) == x * (poly_f_even(TABLE((i : Num) => a(2 * i), DIV(n, 2) + 1), x * x) - poly_f_odd(TABLE((i : Num) => a(2 * i + 1), DIV(SUC(n), 2)), x * x))"), t143))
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
