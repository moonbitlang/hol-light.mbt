// Translated from upstream 100/euler.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/euler")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// NSUM_BOUND_LEMMA
fn step_1() -> Unit raise {
  let t3 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL"), @iterate.thm("FINITE_NUMSEG")]))
  let t2 = @tactics.match_mp_tac(@iterate.thm("NSUM_POS_BOUND"))
  let t1 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("IN_NUMSEG"))]))
  let t4 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t1), t2), t3)
  thm_store.set("NSUM_BOUND_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Num, ∀ a : Num, ∀ b : Num, ∀ n : Num, nsum(op_dot_dot(a, b), f) == n → (∀ i : Num, a <= i && i <= b → f(i) <= n)"), t4))
}

///|
/// CARD_EQ_LEMMA
fn step_2() -> Unit raise {
  let t8 = @meson.asm_meson_tac(@list.List([]))
  let t7 = @tactics.exists_tac(@term_syntax.parse_term("(g : (B) -> A)"))
  let t6 = @tactics.match_mp_tac(@sets.thm("CARD_IMAGE_INJ_EQ"))
  let t5 = @simp.asm_rewrite_tac(@list.List([]))
  let t9 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t5), t6), t7), t8)
  thm_store.set("CARD_EQ_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (B) -> A, ∀ s : (A) -> Bool, ∀ t : (B) -> Bool, FINITE(s) && FINITE(t) && (∀ x : A, IN(x, s) → IN(f(x), t)) && (∀ y : B, IN(y, t) → IN(g(y), s)) && (∀ x : A, IN(x, s) → g(f(x)) == x) && (∀ y : B, IN(y, t) → f(g(y)) == y) → FINITE(s) && FINITE(t) && CARD(s) == CARD(t)"), t9))
}

///|
/// index
fn step_3() -> Unit raise {
  thm_store.set("index", @define.define_(@term_syntax.parse_term("(index : (Num) -> Num)((n : Num)) == (if n == 0 { 0 } else { if ODD(n) { 0 } else { SUC(index(DIV(n, 2))) } })")))
}

///|
/// oddpart
fn step_4() -> Unit raise {
  thm_store.set("oddpart", @define.define_(@term_syntax.parse_term("(oddpart : (Num) -> Num)((n : Num)) == (if n == 0 { 0 } else { if ODD(n) { n } else { oddpart(DIV(n, 2)) } })")))
}

///|
/// INDEX_ODDPART_WORK
fn step_5() -> Unit raise {
  let t23 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) && n == 2 * (m : Num) → m < n && !(m == 0)"))]))
  let t21 = @int.arith_rule(@term_syntax.parse_term("DIV(2 * (x : Num), 2) == x"))
  let t22 = @simp.simp_tac(@list.List([@arith.thm("EVEN_EXISTS"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @arith.thm("EXP"), @equal.gsym(@arith.thm("MULT_ASSOC")), @calc_num.thm("ARITH"), t21, @arith.thm("EQ_MULT_LCANCEL")]))
  let t18 = @simp.gen_rewrite_rule(fn(x17 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x17
  }, @list.List([@arith.thm("NOT_ODD")]))
  let t20 = @tactics.first_x_assum(fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x14 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s15 = @tactics.mp_tac(x14)
      fn(x16 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s15(x16)
      }
    })(t18(x19))
  })
  let t13 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH"), @arith.thm("MULT_CLAUSES")]))
  let t12 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t11 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t10 = @simp.once_rewrite_tac(@list.List([thm_store.get("index"), thm_store.get("oddpart")]))
  let t24 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("num_WF")), @tactics.gen_tac), @tactics.disch_tac), t10), t11), t12), @class.cond_cases_tac), t13), t20), t22), t23)
  thm_store.set("INDEX_ODDPART_WORK", @tactics.prove(@term_syntax.parse_term("∀ n : Num, n == EXP(2, index(n)) * oddpart(n) && ODD(oddpart(n)) == !(n == 0)"), t24))
}

///|
/// INDEX_ODDPART_DECOMPOSITION
fn step_6() -> Unit raise {
  let t25 = @meson.meson_tac(@list.List([thm_store.get("INDEX_ODDPART_WORK")]))
  thm_store.set("INDEX_ODDPART_DECOMPOSITION", @tactics.prove(@term_syntax.parse_term("∀ n : Num, n == EXP(2, index(n)) * oddpart(n)"), t25))
}

///|
/// ODD_ODDPART
fn step_7() -> Unit raise {
  let t26 = @meson.meson_tac(@list.List([thm_store.get("INDEX_ODDPART_WORK")]))
  thm_store.set("ODD_ODDPART", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ODD(oddpart(n)) == !(n == 0)"), t26))
}

///|
/// ODDPART_LE
fn step_8() -> Unit raise {
  let t32 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0"), @calc_num.thm("ARITH")]))
  let t31 = @simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_RCANCEL"), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t30 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 * (x : Num) <= (y : Num) * x → x <= y * x")))
  let t33 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x27 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s28 = @equal.rand_conv(x27)
    fn(x29 : @kernel.Term) -> @kernel.Thm raise {
      s28(x29)
    }
  }, @list.List([thm_store.get("INDEX_ODDPART_DECOMPOSITION")]))), t30), t31), t32)
  thm_store.set("ODDPART_LE", @tactics.prove(@term_syntax.parse_term("∀ n : Num, oddpart(n) <= n"), t33))
}

///|
/// INDEX_ODDPART_UNIQUE
fn step_9() -> Unit raise {
  let t35 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@ind_types.thm("NUMPAIR")), @ind_types.thm("NUMPAIR_INJ")]))
  let t34 = @tactics.repeat_tac(@tactics.strip_tac)
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("ODD_EXISTS"), @arith.thm("ADD1")])), t34), t35), @int.arith_tac)
  thm_store.set("INDEX_ODDPART_UNIQUE", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ m : Num, ∀ i' : Num, ∀ m' : Num, ODD(m) && ODD(m') → (EXP(2, i) * m == EXP(2, i') * m') == (i == i' && m == m')"), t36))
}

///|
/// INDEX_ODDPART
fn step_10() -> Unit raise {
  let t43 = @meson.asm_meson_tac(@list.List([@arith.thm("ODD")]))
  let t42 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_EQ_0"), @arith.thm("EXP_EQ_0"), @calc_num.thm("ARITH")]))
  let t41 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INDEX_ODDPART_DECOMPOSITION")), thm_store.get("ODD_ODDPART")]))
  let t37 = @term_syntax.parse_term("oddpart(EXP(2, (i : Num)) * (m : Num))")
  let t38 = @term_syntax.parse_term("index(EXP(2, (i : Num)) * (m : Num))")
  let t39 = @term_syntax.parse_term("(m : Num)")
  let t40 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num)"), t39, t38, t37]), thm_store.get("INDEX_ODDPART_UNIQUE")))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t40), t41), t42), t43)
  thm_store.set("INDEX_ODDPART", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ m : Num, ODD(m) → index(EXP(2, i) * m) == i && oddpart(EXP(2, i) * m) == m"), t44))
}

///|
/// 100/euler.ml:83
fn step_11() -> Unit {
  @printer.parse_as_infix("partitions", (12L, "right"))
}

///|
/// partitions
fn step_12() -> Unit raise {
  thm_store.set("partitions", @pair.new_definition(@term_syntax.parse_term("(partitions : ((Num) -> Num, Num) -> Bool)((p : (Num) -> Num), (n : Num)) == ((∀ i : Num, !(p(i) == 0) → 1 <= i && i <= n) && nsum(op_dot_dot(1, n), (i : Num) => p(i) * i) == n)")))
}

///|
/// PARTITIONS_BOUND
fn step_13() -> Unit raise {
  let t63 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_MULT_LCANCEL")]))
  let t62 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) < (p : Num) && p * 1 <= p * (k : Num) → n < p * k")))
  let t59 = @simp.asm_rewrite_tac(@list.List([]))
  let t60 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num)")), t59)
  let t58 = @tactics.match_mp_tac(@arith.thm("LT_IMP_LE"))
  let t57 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_0")]))
  let t61 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac), t57), t58), t60])
  let t56 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t55 = @tactics.match_mp_tac(@iterate.thm("NSUM_LT"))
  let t54 = @list.List([@simp.asm_rewrite_tac(@list.List([@iterate.thm("NSUM_DELTA"), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_REFL")])), @tactics.all_tac])
  let t53 = @tactics.exists_tac(@term_syntax.parse_term("nsum(op_dot_dot(1, (n : Num)), (j : Num) => if j == (i : Num) { n } else { 0 })"))
  let t52 = @tactics.match_mp_tac(@arith.thm("LET_TRANS"))
  let t49 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(m : Num) == (n : Num) → n < m → false")))
  let t51 = @tactics.first_x_assum(fn(x50 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t49(x50))
  })
  let t48 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) < (n : Num) → !(n == 0)"))])), @tactics.all_tac])
  let t47 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= (i : Num) && i <= (n : Num)"), @tactics.strip_assume_tac)
  let t46 = @tactics.repeat_tac(@tactics.strip_tac)
  let t45 = @simp.simp_tac(@list.List([thm_store.get("partitions")]))
  let t64 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@arith.thm("NOT_LT"))])), t45), t46), t47), t48), t51), t52), t53), @tactics.conj_tac), t54), t55), t56), @tactics.conj_tac), t61), t62), t63)
  thm_store.set("PARTITIONS_BOUND", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, partitions(p, n) → (∀ i : Num, p(i) <= n)"), t64))
}

///|
/// FINITE_PARTITIONS_LEMMA
fn step_14() -> Unit raise {
  let t111 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((m : Num)) <= (i : Num) → m <= i && !(i == m)"))]))
  let t110 = @tactics.disch_then(@tactics.conjuncts_then(fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s108 = @tactics.subst_all_tac(x107)
    fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s108(x109)
    }
  }))
  let t106 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t105 = @tactics.first_x_assum(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x101 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s102 = @tactics.mp_tac(x101)
      fn(x103 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s102(x103)
      }
    })(@equal.sym(x104))
  })
  let t100 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t99 = @tactics.pop_assum(fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s97 = @tactics.subst_all_tac(x96)
    fn(x98 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s97(x98)
    }
  })
  let t95 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s90 = @tactics.assume_tac(x89)
    fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s90(x91)
    }
  }, fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s93 = @tactics.mp_tac(x92)
    fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s93(x94)
    }
  }))
  let t87 = @term_syntax.parse_term("(q : (Num) -> Num)")
  let t88 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(a : Num)"), t87]))
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")])), t88), t95), t99), t100), @tactics.strip_tac), t105), t106), t110), t111)
  let t86 = @meson.asm_meson_tac(@list.List([@arith.thm("LE"), @int.arith_rule(@term_syntax.parse_term("(m : Num) <= (i : Num) && !(i == m) → SUC(m) <= i"))]))
  let t85 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @theorems.thm("UNWIND_THM1"), @equal.gsym(@theorems.thm("CONJ_ASSOC")), @iterate.thm("IN_NUMSEG"), @arith.thm("LE_0")]))
  let t84 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_EXISTS_THM")]))
  let t83 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t82 = @list.List([@meson.meson_tac(@list.List([])), @tactics.all_tac])
  let t81 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t80 = @term_syntax.parse_term("(i : Num) => if i == (m : Num) { 0 } else { (p : (Num) -> Num)(i) }")
  let t113 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.map_every(fn(x77 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s78 = @tactics.exists_tac(x77)
    fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s78(x79)
    }
  }, @list.List([@term_syntax.parse_term("(p : (Num) -> Num)((m : Num))"), t80]))), t81), @tactics.conj_tac), t82), t83), t84), t85), t86), t112])
  let t76 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t75 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t74 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @pair.thm("EXISTS_PAIR_THM")]))
  let t73 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : (Num) -> Num) | (∀ i : Num, p(i) <= (n : Num)) && (∀ i : Num, SUC((m : Num)) <= i → p(i) == 0)} == IMAGE(GABS((f : ((Num, (Num) -> Num), Num) -> Num) => ∀ a : Num, ∀ p : (Num) -> Num, GEQ(f((a, p)), (j : Num) => if j == m { a } else { p(j) })), {((a : Num), (p : (Num) -> Num)) | IN(a, op_dot_dot(0, n)) && IN(p, {(p : (Num) -> Num) | (∀ i : Num, p(i) <= n) && (∀ i : Num, m <= i → p(i) == 0)})})"), fn(x71 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x71
    @simp.asm_simp_tac(@list.List([t, @sets.thm("FINITE_IMAGE"), @sets.thm("FINITE_PRODUCT"), @iterate.thm("FINITE_NUMSEG")]))
  })
  let t69 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t68 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_SING")]))
  let t67 = @tactics.subgoal_then(@term_syntax.parse_term("{(p : (Num) -> Num) | ∀ i : Num, p(i) == 0} == {(n : Num) => 0}"), fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x65
    @simp.simp_tac(@list.List([th, @sets.thm("FINITE_RULES")]))
  })
  let t70 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@arith.thm("LE_0"), @class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == !(b → !a)"))])), t67), t68), t69), @tactics.all_tac])
  let t114 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@nums.induct_tac, @tactics.gen_tac), t70), t73), t74), t75), t76), @tactics.eq_tac), t113)
  thm_store.set("FINITE_PARTITIONS_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, FINITE({(p : (Num) -> Num) | (∀ i : Num, p(i) <= n) && (∀ i : Num, m <= i → p(i) == 0)})"), t114))
}

///|
/// FINITE_PARTITIONS
fn step_15() -> Unit raise {
  let t118 = @meson.meson_tac(@list.List([@arith.thm("NOT_LE")]))
  let t117 = @simp.rewrite_tac(@list.List([thm_store.get("partitions"), @arith.thm("LE_SUC_LT")]))
  let t116 = @simp.simp_tac(@list.List([thm_store.get("FINITE_PARTITIONS_LEMMA"), @sets.thm("IN_ELIM_THM"), @sets.thm("SUBSET"), thm_store.get("PARTITIONS_BOUND")]))
  let t115 = @tactics.exists_tac(@term_syntax.parse_term("{(p : (Num) -> Num) | (∀ i : Num, p(i) <= (n : Num)) && (∀ i : Num, SUC(n) <= i → p(i) == 0)}"))
  let t119 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))), t115), t116), t117), t118)
  thm_store.set("FINITE_PARTITIONS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, FINITE({(p : (Num) -> Num) | partitions(p, n)})"), t119))
}

///|
/// FINITE_SUBSET_PARTITIONS
fn step_16() -> Unit raise {
  let t122 = @simp.simp_tac(@list.List([thm_store.get("FINITE_PARTITIONS"), @sets.thm("IN_ELIM_THM"), @sets.thm("SUBSET")]))
  let t121 = @tactics.exists_tac(@term_syntax.parse_term("{(p : (Num) -> Num) | partitions(p, (n : Num))}"))
  let t120 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t123 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t120), t121), t122)
  thm_store.set("FINITE_SUBSET_PARTITIONS", @tactics.prove(@term_syntax.parse_term("∀ P : ((Num) -> Num) -> Bool, ∀ n : Num, FINITE({(p : (Num) -> Num) | partitions(p, n) && P(p)})"), t123))
}

///|
/// odd_of_distinct
fn step_17() -> Unit raise {
  thm_store.set("odd_of_distinct", @pair.new_definition(@term_syntax.parse_term("(odd_of_distinct : ((Num) -> Num, Num) -> Num)((p : (Num) -> Num)) == ((i : Num) => if ODD(i) { nsum({(j : Num) | p(EXP(2, j) * i) == 1}, (j : Num) => EXP(2, j)) } else { 0 })")))
}

///|
/// distinct_of_odd
fn step_18() -> Unit raise {
  thm_store.set("distinct_of_odd", @pair.new_definition(@term_syntax.parse_term("(distinct_of_odd : ((Num) -> Num, Num) -> Num)((p : (Num) -> Num)) == ((i : Num) => if IN(index(i), bitset(p(oddpart(i)))) { 1 } else { 0 })")))
}

///|
/// ODD_ODD_OF_DISTINCT
fn step_19() -> Unit raise {
  let t124 = @meson.meson_tac(@list.List([]))
  let t125 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("odd_of_distinct")])), t124)
  thm_store.set("ODD_ODD_OF_DISTINCT", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ i : Num, !(odd_of_distinct(p, i) == 0) → ODD(i)"), t125))
}

///|
/// DISTINCT_DISTINCT_OF_ODD
fn step_20() -> Unit raise {
  let t126 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("distinct_of_odd")])), @int.arith_tac)
  thm_store.set("DISTINCT_DISTINCT_OF_ODD", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ i : Num, distinct_of_odd(p, i) <= 1"), t126))
}

///|
/// SUPPORT_ODD_OF_DISTINCT
fn step_21() -> Unit raise {
  let t166 = @simp.rewrite_tac(@list.List([@arith.thm("EXP_EQ_0"), @calc_num.thm("ARITH")]))
  let t165 = @simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_RCANCEL"), @int.arith_rule(@term_syntax.parse_term("(1 <= (i : Num)) == !(i == 0)"))]))
  let t164 = @simp.asm_simp_tac(@list.List([@calc_num.thm("ARITH"), @int.arith_rule(@term_syntax.parse_term("((i : Num) <= (j : Num) * i) == (1 * i <= j * i)"))]))
  let t163 = @tactics.exists_tac(@term_syntax.parse_term("EXP(2, (j : Num)) * (i : Num)"))
  let t162 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t159 = @term_syntax.parse_term("(j : Num)")
  let t161 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x156 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s157 = @tactics.assume_tac(x156)
    fn(x158 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s157(x158)
    }
  }, (x160 : @kernel.Thm) => @tactics.x_choose_tac(t159, x160)))
  let t155 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @sets.thm("IN_ELIM_THM")]))
  let t154 = @simp.asm_simp_tac(@list.List([@iterate.thm("NSUM_EQ_0_IFF"), @arith.thm("EXP_EQ_0"), @calc_num.thm("ARITH")]))
  let t167 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((if (p : Bool) { (x : Num) } else { 0 }) == 0) == (p && !(x == 0))"))])), t154), t155), t161), t162), t163), t164), t165), t166)
  let t153 = @tactics.undisch_tac(@term_syntax.parse_term("!((i : Num) == 0)"))
  let t152 = @simp.rewrite_tac(@list.List([@arith.thm("LT_POW2_REFL"), @arith.thm("LE_MULT_LCANCEL"), @arith.thm("EXP_EQ_0"), @calc_num.thm("ARITH")]))
  let t151 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(j : Num) < (ej : Num) && ej * 1 <= ej * (i : Num) → j <= ej * i")))
  let t150 = @simp.asm_simp_tac(@list.List([@calc_num.thm("ARITH_EQ")]))
  let t149 = @tactics.exists_tac(@term_syntax.parse_term("EXP(2, (j : Num)) * (i : Num)"))
  let t148 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t147 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @arith.thm("LE_0")]))
  let t146 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t145 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG"), @sets.thm("SUBSET")]))
  let t144 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(0, (n : Num))"))
  let t168 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_SUBSET")), t144), t145), t146), t147), @tactics.disch_tac), t148), t149), t150), t151), t152), t153), @int.arith_tac), t167])
  let t143 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(j : Num) | (p : (Num) -> Num)(EXP(2, j) * (i : Num)) == 1})"), fn(x140 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s141 = @tactics.assume_tac(x140)
    fn(x142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s141(x142)
    }
  })
  let t139 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_0")]))
  let t138 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 0"))
  let t137 = @simp.rewrite_tac(@list.List([thm_store.get("odd_of_distinct")]))
  let t135 = @tactics.first_x_assum(fn(x134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s128 = @tactics.mp_tac(x127)
      fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s128(x129)
      }
    })(((x133 : @kernel.Thm) => @lib.check(fn(x132 : @kernel.Thm) -> Bool {
      (fn(x130 : @kernel.Term) -> Bool {
        @basics.is_neg(x130)
      })((fn(x131 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x131)
      })(x132))
    }, x133))(x134))
  })
  let t136 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("ODD"), @int.arith_rule(@term_syntax.parse_term("(1 <= (i : Num)) == !(i == 0)")), thm_store.get("ODD_ODD_OF_DISTINCT")])), t135])
  let t169 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t136), t137), t138), t139), t143), t168)
  thm_store.set("SUPPORT_ODD_OF_DISTINCT", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, (∀ i : Num, !(p(i) == 0) → i <= (n : Num)) → (∀ i : Num, !(odd_of_distinct(p, i) == 0) → 1 <= i && i <= n)"), t169))
}

///|
/// SUPPORT_DISTINCT_OF_ODD
fn step_22() -> Unit raise {
  let t201 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_MULT_RCANCEL")]))
  let t200 = @simp.gen_rewrite_tac(fn(x197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s198 = @equal.land_conv(x197)
    fn(x199 : @kernel.Term) -> @kernel.Thm raise {
      s198(x199)
    }
  }, @list.List([thm_store.get("INDEX_ODDPART_DECOMPOSITION")]))
  let t196 = @simp.asm_rewrite_tac(@list.List([]))
  let t195 = @tactics.exists_tac(@term_syntax.parse_term("(p : (Num) -> Num)(oddpart((i : Num))) * oddpart(i)"))
  let t194 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t191 = @drule.match_mp(@binary.thm("BITSET_BOUND_LEMMA"))
  let t193 = @tactics.first_x_assum(fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s189 = @tactics.assume_tac(x188)
      fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s189(x190)
      }
    })(t191(x192))
  })
  let t186 = @simp.simp_tac(@list.List([@calc_num.thm("ARITH"), @binary.thm("BITSET_0"), @sets.thm("NOT_IN_EMPTY")]))
  let t182 = @term_syntax.parse_term("0")
  let t185 = @tactics.undisch_then(@term_syntax.parse_term("∀ i : Num, !((p : (Num) -> Num)(i) == 0) → ODD(i)"), fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s180 = @tactics.mp_tac(x179)
      fn(x181 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s180(x181)
      }
    })(((x183 : @kernel.Thm) => @bool.spec(t182, x183))(x184))
  })
  let t178 = @simp.rewrite_tac(@list.List([thm_store.get("index"), thm_store.get("oddpart"), @calc_num.thm("ARITH")]))
  let t177 = @tactics.undisch_tac(@term_syntax.parse_term("IN(index(0), bitset((p : (Num) -> Num)(oddpart(0))))"))
  let t176 = @tactics.disch_then(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s174 = @tactics.subst_all_tac(x173)
    fn(x175 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s174(x175)
    }
  })
  let t187 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (i : Num)) == !(i == 0)"))])), t176), t177), t178), t185), t186), @tactics.all_tac])
  let t172 = @tactics.repeat_tac(@tactics.strip_tac)
  let t171 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t170 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((if (a : Bool) { 1 } else { 0 }) == 0) == !a"))]))
  let t202 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("distinct_of_odd")])), t170), @tactics.gen_tac), @tactics.strip_tac), t171), t172), t187), t193), t194), t195), t196), t200), t201)
  thm_store.set("SUPPORT_DISTINCT_OF_ODD", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, (∀ i : Num, p(i) * i <= (n : Num)) && (∀ i : Num, !(p(i) == 0) → ODD(i)) → (∀ i : Num, !(distinct_of_odd(p, i) == 0) → 1 <= i && i <= n)"), t202))
}

///|
/// ODD_OF_DISTINCT_OF_ODD
fn step_23() -> Unit raise {
  let t214 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH_EQ")]))
  let t213 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t212 = @simp.rewrite_tac(@list.List([@binary.thm("binarysum")]))
  let t211 = @simp.gen_rewrite_tac(fn(x208 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s209 = @equal.rand_conv(x208)
    fn(x210 : @kernel.Term) -> @kernel.Thm raise {
      s209(x210)
    }
  }, @list.List([@equal.gsym(@binary.thm("BINARYSUM_BITSET"))]))
  let t207 = @simp.asm_simp_tac(@list.List([thm_store.get("INDEX_ODDPART")]))
  let t206 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([]))])
  let t205 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t204 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t203 = @tactics.repeat_tac(@tactics.strip_tac)
  let t215 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("odd_of_distinct"), thm_store.get("distinct_of_odd")])), t203), t204), t205), @class.cond_cases_tac), t206), t207), t211), t212), @tactics.ap_thm_tac), @tactics.ap_term_tac), t213), @tactics.gen_tac), @class.cond_cases_tac), t214)
  thm_store.set("ODD_OF_DISTINCT_OF_ODD", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, (∀ i : Num, !(p(i) == 0) → ODD(i)) → odd_of_distinct(distinct_of_odd(p)) == p"), t215))
}

///|
/// DISTINCT_OF_ODD_OF_DISTINCT
fn step_24() -> Unit raise {
  let t239 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= 1 → i == 0 || i == 1"))]))
  let t238 = @simp.asm_rewrite_tac(@list.List([@calc_num.thm("ARITH_EQ")]))
  let t237 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("INDEX_ODDPART_DECOMPOSITION"))]))
  let t240 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@binary.thm("BITSET_BINARYSUM"), @equal.gsym(@binary.thm("binarysum")), @sets.thm("IN_ELIM_THM")])), t237), @class.cond_cases_tac), t238), t239)
  let t236 = @meson.asm_meson_tac(@list.List([thm_store.get("ODD_ODDPART"), @arith.thm("ODD"), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t235 = @simp.rewrite_tac(@list.List([@arith.thm("LT_POW2_REFL"), @arith.thm("LE_MULT_RCANCEL")]))
  let t234 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(j : Num) < (ej : Num) && 1 * ej <= (i : Num) * ej → j <= ej * i")))
  let t233 = @simp.asm_simp_tac(@list.List([@calc_num.thm("ARITH")]))
  let t232 = @tactics.exists_tac(@term_syntax.parse_term("EXP(2, (j : Num)) * oddpart((i : Num))"))
  let t231 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("∀ x : Num, (y : Num) <= x && 1 <= x && x <= (n : Num) → y <= n")))
  let t230 = @simp.rewrite_tac(@list.List([@arith.thm("LE_0")]))
  let t229 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t228 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t227 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(0, (n : Num))"))
  let t241 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_SUBSET")), t227), t228), t229), @tactics.disch_tac), t230), t231), t232), t233), t234), t235), t236), t240])
  let t226 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(j : Num) | (p : (Num) -> Num)(EXP(2, j) * oddpart((i : Num))) == 1})"), fn(x223 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s224 = @tactics.assume_tac(x223)
    fn(x225 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s224(x225)
    }
  })
  let t222 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(1 <= 0)"))])), @tactics.all_tac])
  let t221 = @simp.asm_rewrite_tac(@list.List([@binary.thm("BITSET_0"), @sets.thm("NOT_IN_EMPTY")]))
  let t220 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == 0"))
  let t219 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t218 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t217 = @tactics.repeat_tac(@tactics.strip_tac)
  let t216 = @simp.rewrite_tac(@list.List([thm_store.get("partitions"), thm_store.get("ODD_ODDPART")]))
  let t242 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("distinct_of_odd"), thm_store.get("odd_of_distinct"), @sets.thm("IN_ELIM_THM")])), t216), t217), t218), t219), t220), t221), t222), t226), t241)
  thm_store.set("DISTINCT_OF_ODD_OF_DISTINCT", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, (∀ i : Num, !(p(i) == 0) → 1 <= i && i <= (n : Num)) && (∀ i : Num, p(i) <= 1) → distinct_of_odd(odd_of_distinct(p)) == p"), t242))
}

///|
/// NSUM_DISTINCT_OF_ODD
fn step_25() -> Unit raise {
  let t313 = @meson.asm_meson_tac(@list.List([@binary.thm("BITSET_BOUND_LEMMA"), @arith.thm("LE_MULT_RCANCEL"), @arith.thm("LE_TRANS")]))
  let t312 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (x : Num)) == !(x == 0)"))]))
  let t311 = @simp.rewrite_tac(@list.List([@arith.thm("MULT_EQ_0"), @arith.thm("EXP_EQ_0"), @calc_num.thm("ARITH")]))
  let t314 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (x : Num)) == !(x == 0)"))])), t311), t312), t313])
  let t310 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("INDEX_ODDPART")]))])
  let t309 = @term_syntax.parse_term("(i : Num)")
  let t315 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(m : Num)"), t309])), @tactics.strip_tac), @tactics.conj_tac), t310), @tactics.conj_tac), t314)
  let t307 = @meson.asm_meson_tac(@list.List([thm_store.get("INDEX_ODDPART_UNIQUE")]))
  let t306 = @meson.asm_meson_tac(@list.List([thm_store.get("ODDPART_LE"), @arith.thm("LE_TRANS"), @int.arith_rule(@term_syntax.parse_term("(1 <= (x : Num)) == !(x == 0)")), thm_store.get("ODD_ODDPART"), @arith.thm("ODD")]))
  let t305 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("INDEX_ODDPART_DECOMPOSITION"))]))
  let t304 = @term_syntax.parse_term("index((m : Num))")
  let t308 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x301 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s302 = @tactics.exists_tac(x301)
    fn(x303 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s302(x303)
    }
  }, @list.List([@term_syntax.parse_term("oddpart((m : Num))"), t304])), t305), t306), t307])
  let t316 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), @tactics.strip_tac), @tactics.conj_tac), t308), t315])
  let t300 = @list.List([@meson.asm_meson_tac(@list.List([@binary.thm("BITSET_0"), @sets.thm("NOT_IN_EMPTY")])), @tactics.all_tac])
  let t299 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, IN(j, bitset((p : (Num) -> Num)(i))) → ODD(i)"), fn(x296 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s297 = @tactics.assume_tac(x296)
    fn(x298 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s297(x298)
    }
  })
  let t295 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG")]))
  let t294 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t293 = @simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @pair.thm("EXISTS_PAIR_THM"), @sets.thm("IN_ELIM_PAIR_THM")]))
  let t292 = @simp.rewrite_tac(@list.List([@theorems.thm("EXISTS_UNIQUE_THM")]))
  let t291 = @simp.simp_tac(@list.List([]))
  let t290 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && (c : Bool)) == (a && b && (b → c))"))]))
  let t289 = @simp.gen_rewrite_tac(fn(x288 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x282 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s283 = @equal.rand_conv(x282)
      fn(x284 : @kernel.Term) -> @kernel.Thm raise {
        s283(x284)
      }
    })((fn(x285 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s286 = @equal.top_depth_conv(x285)
      fn(x287 : @kernel.Term) -> @kernel.Thm raise {
        s286(x287)
      }
    })(x288))
  }, @list.List([@sets.thm("IN_ELIM_THM")]))
  let t281 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(if (p : Bool) { 1 } else { 0 }) * ((x : Num) * (y : Num)) == (if p { x * y } else { 0 })"))]))
  let t280 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t279 = @simp.simp_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_PAIR_THM")]))
  let t278 = @tactics.exists_tac(@term_syntax.parse_term("GABS((f : ((Num, Num)) -> Num) => ∀ i : Num, ∀ b : Num, GEQ(f((i, b)), EXP(2, b) * i))"))
  let t277 = @tactics.match_mp_tac(@iterate.thm("NSUM_EQ_GENERAL"))
  let t275 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(1 <= 0)"))]))
  let t274 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @int.arith_rule(@term_syntax.parse_term("((if (p : Bool) { 1 } else { 0 }) == 0) == !p"))]))
  let t276 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @arith.thm("MULT_EQ_0")])), t274), t275), @tactics.all_tac])
  let t273 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : Num) | IN(x, op_dot_dot(1, (n : Num))) && !((if IN(index(x), bitset((p : (Num) -> Num)(oddpart(x)))) { 1 } else { 0 }) * x == 0)} == {(i : Num) | IN(i, op_dot_dot(1, n)) && IN(index(i), bitset(p(oddpart(i))))}"), fn(x270 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s271 = @tactics.subst1_tac(x270)
    fn(x272 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s271(x272)
    }
  })
  let t268 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(1 <= 0)"))]))
  let t267 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("EXP_EQ_0"), @arith.thm("MULT_EQ_0"), @calc_num.thm("ARITH")]))
  let t266 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t269 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_PAIR_THM"), @sets.thm("IN_ELIM_THM")])), t266), t267), t268), @tactics.all_tac])
  let t265 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : (Num, Num)) | IN(x, {((i : Num), (j : Num)) | IN(i, op_dot_dot(1, (n : Num))) && IN(j, bitset((p : (Num) -> Num)(i)))}) && !(GABS((f : ((Num, Num)) -> Num) => ∀ i : Num, ∀ j : Num, GEQ(f((i, j)), EXP(2, j) * i), x) == 0)} == {((i : Num), (j : Num)) | IN(i, op_dot_dot(1, n)) && IN(j, bitset(p(i)))}"), fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s263 = @tactics.subst1_tac(x262)
    fn(x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s263(x264)
    }
  })
  let t261 = @simp.rewrite_tac(@list.List([@iterate.thm("support"), @iterate.thm("NEUTRAL_ADD")]))
  let t260 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@iterate.thm("NSUM_SUPPORT"))]))
  let t259 = @tactics.conv_tac(@equal.sym_conv)
  let t258 = @simp.simp_tac(@list.List([@iterate.thm("NSUM_NSUM_PRODUCT"), @binary.thm("FINITE_BITSET"), @iterate.thm("FINITE_NUMSEG")]))
  let t257 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("NSUM_RMUL"))]))
  let t256 = @simp.rewrite_tac(@list.List([@binary.thm("binarysum")]))
  let t255 = @simp.gen_rewrite_tac(fn(x254 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x250 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x244 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s245 = @equal.rand_conv(x244)
        fn(x246 : @kernel.Term) -> @kernel.Thm raise {
          s245(x246)
        }
      })((fn(x247 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s248 = @equal.binder_conv(x247)
        fn(x249 : @kernel.Term) -> @kernel.Thm raise {
          s248(x249)
        }
      })(x250))
    })((fn(x251 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s252 = @equal.land_conv(x251)
      fn(x253 : @kernel.Term) -> @kernel.Thm raise {
        s252(x253)
      }
    })(x254))
  }, @list.List([@equal.gsym(@binary.thm("BINARYSUM_BITSET"))]))
  let t243 = @simp.rewrite_tac(@list.List([thm_store.get("distinct_of_odd")]))
  let t317 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t243), t255), t256), t257), t258), t259), t260), t261), t265), t269), t273), t276), t277), t278), t279), t280), t281), t289), t290), t291), t292), t293), t294), t295), t299), t300), @tactics.conj_tac), t316)
  thm_store.set("NSUM_DISTINCT_OF_ODD", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, (∀ i : Num, !(p(i) == 0) → 1 <= i && i <= (n : Num)) && (∀ i : Num, p(i) * i <= n) && (∀ i : Num, !(p(i) == 0) → ODD(i)) → nsum(op_dot_dot(1, n), (i : Num) => distinct_of_odd(p, i) * i) == nsum(op_dot_dot(1, n), (i : Num) => p(i) * i)"), t317))
}

///|
/// DISTINCT_OF_ODD
fn step_26() -> Unit raise {
  let t331 = @meson.asm_meson_tac(@list.List([thm_store.get("NSUM_BOUND_LEMMA")]))
  let t330 = @simp.asm_rewrite_tac(@list.List([@arith.thm("MULT_CLAUSES"), @arith.thm("LE_0")]))
  let t329 = @class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num)) == 0"))
  let t328 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t327 = @simp.asm_rewrite_tac(@list.List([]))
  let t324 = @tactics.match_mp_tac(thm_store.get("NSUM_DISTINCT_OF_ODD"))
  let t325 = @tactics.then_tac(@tactics.first_assum(fn(x319 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x319
    @simp.gen_rewrite_tac(fn(x321 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s322 = @equal.rand_conv(x321)
      fn(x323 : @kernel.Term) -> @kernel.Thm raise {
        s322(x323)
      }
    }, @list.List([@equal.sym(th)]))
  }), t324)
  let t326 = @list.List([@tactics.match_mp_tac(thm_store.get("SUPPORT_DISTINCT_OF_ODD")), t325])
  let t318 = @simp.rewrite_tac(@list.List([thm_store.get("DISTINCT_DISTINCT_OF_ODD")]))
  let t332 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("partitions")]))), @tactics.strip_tac), t318), @tactics.conj_tac), t326), t327), t328), t329), t330), t331)
  thm_store.set("DISTINCT_OF_ODD", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, IN(p, {(p : (Num) -> Num) | partitions(p, (n : Num)) && (∀ i : Num, !(p(i) == 0) → ODD(i))}) → IN(distinct_of_odd(p), {(p : (Num) -> Num) | partitions(p, n) && (∀ i : Num, p(i) <= 1)})"), t332))
}

///|
/// ODD_OF_DISTINCT
fn step_27() -> Unit raise {
  let t379 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(1 == 0)"))]))
  let t378 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @sets.thm("SUBSET"), @iterate.thm("IN_NUMSEG"), @sets.thm("IN_ELIM_THM")]))
  let t377 = @tactics.match_mp_tac(@iterate.thm("NSUM_SUBSET_SIMPLE"))
  let t380 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x372
    @simp.gen_rewrite_tac(fn(x374 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s375 = @equal.rand_conv(x374)
      fn(x376 : @kernel.Term) -> @kernel.Thm raise {
        s375(x376)
      }
    }, @list.List([@equal.sym(th_1)]))
  }), t377), t378), t379)
  let t371 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @arith.thm("MULT_CLAUSES")]))
  let t370 = @tactics.match_mp_tac(@iterate.thm("NSUM_EQ"))
  let t381 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("EQ_IMP_LE")), t370), t371), t380])
  let t369 = @tactics.exists_tac(@term_syntax.parse_term("nsum({(i : Num) | (p : (Num) -> Num)(i) == 1}, (j : Num) => p(j) * j)"))
  let t368 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t366 = @sets.set_tac(@list.List([]))
  let t365 = @simp.asm_rewrite_tac(@list.List([]))
  let t367 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("NSUM_SUBSET_SIMPLE")), t365), t366), @tactics.all_tac])
  let t364 = @tactics.exists_tac(@term_syntax.parse_term("nsum({(i : Num) | (p : (Num) -> Num)(i) == 1}, (j : Num) => j)"))
  let t363 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t362 = @simp.asm_simp_tac(@list.List([@equal.gsym(@iterate.thm("NSUM_IMAGE")), thm_store.get("INDEX_ODDPART_UNIQUE")]))
  let t360 = @term_syntax.parse_term("o((j : Num) => j, (j : Num) => EXP(2, j) * (i : Num))")
  let t361 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.rewrite_conv(@list.List([@trivia.thm("o_DEF")]))(t360))]))
  let t358 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(1 == 0)"))]))
  let t357 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @sets.thm("SUBSET"), @iterate.thm("IN_NUMSEG"), @sets.thm("IN_ELIM_THM")]))
  let t356 = @tactics.exists_tac(@term_syntax.parse_term("op_dot_dot(1, (n : Num))"))
  let t359 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("FINITE_SUBSET")), t356), t357), t358), @tactics.all_tac])
  let t355 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE({(i : Num) | (p : (Num) -> Num)(i) == 1})"), fn(x352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s353 = @tactics.assume_tac(x352)
    fn(x354 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s353(x354)
    }
  })
  let t351 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("NSUM_RMUL"))]))
  let t350 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_0"), @arith.thm("MULT_CLAUSES")]))
  let t349 = @simp.rewrite_tac(@list.List([thm_store.get("odd_of_distinct")]))
  let t348 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t347 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SUPPORT_ODD_OF_DISTINCT")])), @tactics.all_tac])
  let t346 = @simp.rewrite_tac(@list.List([thm_store.get("ODD_ODD_OF_DISTINCT")]))
  let t345 = @tactics.match_mp_tac(thm_store.get("NSUM_DISTINCT_OF_ODD"))
  let t344 = @tactics.conv_tac(@equal.sym_conv)
  let t342 = @meson.asm_meson_tac(@list.List([thm_store.get("DISTINCT_OF_ODD_OF_DISTINCT")]))
  let t343 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x337
    @simp.gen_rewrite_tac(fn(x339 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s340 = @equal.rand_conv(x339)
      fn(x341 : @kernel.Term) -> @kernel.Thm raise {
        s340(x341)
      }
    }, @list.List([@equal.sym(th)]))
  }), @tactics.ap_term_tac), @tactics.abs_tac), @tactics.ap_thm_tac), t342)])
  let t336 = @tactics.exists_tac(@term_syntax.parse_term("nsum(op_dot_dot(1, (n : Num)), (i : Num) => distinct_of_odd(odd_of_distinct((p : (Num) -> Num)), i) * i)"))
  let t335 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t334 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("SUPPORT_ODD_OF_DISTINCT")])), @tactics.all_tac])
  let t333 = @simp.rewrite_tac(@list.List([thm_store.get("ODD_ODD_OF_DISTINCT")]))
  let t382 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("partitions"), @sets.thm("IN_ELIM_THM")]))), @tactics.strip_tac), t333), @tactics.conj_tac), t334), t335), t336), @tactics.conj_tac), t343), t344), t345), t346), @tactics.conj_tac), t347), t348), t349), @class.cond_cases_tac), t350), t351), t355), t359), t361), t362), t363), t364), @tactics.conj_tac), t367), t368), t369), @tactics.conj_tac), t381)
  thm_store.set("ODD_OF_DISTINCT", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, IN(p, {(p : (Num) -> Num) | partitions(p, (n : Num)) && (∀ i : Num, p(i) <= 1)}) → IN(odd_of_distinct(p), {(p : (Num) -> Num) | partitions(p, n) && (∀ i : Num, !(p(i) == 0) → ODD(i))})"), t382))
}

///|
/// EULER_PARTITION_THEOREM
fn step_28() -> Unit raise {
  let t394 = @simp.asm_rewrite_tac(@list.List([]))
  let t392 = @tactics.match_mp_tac(thm_store.get("ODD_OF_DISTINCT_OF_ODD"))
  let t393 = @list.List([@tactics.match_mp_tac(thm_store.get("DISTINCT_OF_ODD_OF_DISTINCT")), t392])
  let t391 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("partitions")]))
  let t390 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t389 = @simp.rewrite_tac(@list.List([thm_store.get("ODD_OF_DISTINCT"), thm_store.get("DISTINCT_OF_ODD")]))
  let t387 = @term_syntax.parse_term("distinct_of_odd")
  let t388 = @tactics.map_every(fn(x384 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s385 = @tactics.exists_tac(x384)
    fn(x386 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s385(x386)
    }
  }, @list.List([@term_syntax.parse_term("odd_of_distinct"), t387]))
  let t383 = @simp.rewrite_tac(@list.List([thm_store.get("FINITE_SUBSET_PARTITIONS")]))
  let t395 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("CARD_EQ_LEMMA")), t383), t388), t389), @tactics.conj_tac), t390), t391), @tactics.strip_tac), t393), t394)
  thm_store.set("EULER_PARTITION_THEOREM", @tactics.prove(@term_syntax.parse_term("FINITE({(p : (Num) -> Num) | partitions(p, (n : Num)) && (∀ i : Num, p(i) <= 1)}) && FINITE({(p : (Num) -> Num) | partitions(p, n) && (∀ i : Num, !(p(i) == 0) → ODD(i))}) && CARD({(p : (Num) -> Num) | partitions(p, n) && (∀ i : Num, p(i) <= 1)}) == CARD({(p : (Num) -> Num) | partitions(p, n) && (∀ i : Num, !(p(i) == 0) → ODD(i))})"), t395))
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
}
