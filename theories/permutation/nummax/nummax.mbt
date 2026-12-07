// Translated from upstream Permutation/nummax.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Permutation/nummax")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// MAX_LT
fn step_1() -> Unit raise {
  let t1 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MAX")])), @int.arith_tac)
  thm_store.set("MAX_LT", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (MAX(m, n) < p) == (m < p && n < p)"), t1))
}

///|
/// MAX_LE
fn step_2() -> Unit raise {
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MAX")])), @int.arith_tac)
  thm_store.set("MAX_LE", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (MAX(m, n) <= p) == (m <= p && n <= p)"), t2))
}

///|
/// LT_MAX
fn step_3() -> Unit raise {
  let t3 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MAX")])), @int.arith_tac)
  thm_store.set("LT_MAX", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (p < MAX(m, n)) == (p < m || p < n)"), t3))
}

///|
/// LE_MAX
fn step_4() -> Unit raise {
  let t4 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MAX")])), @int.arith_tac)
  thm_store.set("LE_MAX", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (p <= MAX(m, n)) == (p <= m || p <= n)"), t4))
}

///|
/// MAX_SYM
fn step_5() -> Unit raise {
  let t6 = @tactics.then_tac(@simp.simp_tac(@list.List([@arith.thm("MAX")])), @int.arith_tac)
  let t7 = @list.List([@tactics.then_tac(@tactics.eq_tac, @simp.simp_tac(@list.List([]))), t6])
  let t5 = @tactics.repeat_tac(@tactics.gen_tac)
  let t8 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("WLOG_LE")), @tactics.conj_tac), t5), t7)
  thm_store.set("MAX_SYM", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, MAX(n, m) == MAX(m, n)"), t8))
}

///|
/// MAX_ASSOC
fn step_6() -> Unit raise {
  let t27 = @tactics.first_x_assum(fn(x24 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s25 = @tactics.mp_tac(x24)
    fn(x26 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s25(x26)
    }
  })
  let t23 = @tactics.first_x_assum(fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s21 = @tactics.mp_tac(x20)
    fn(x22 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s21(x22)
    }
  })
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("!((m : Num) <= (p : Num))"), fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x18
    @simp.rewrite_tac(@list.List([th_1]))
  }), t23), t27), @int.arith_tac)
  let t17 = @meson.asm_meson_tac(@list.List([]))
  let t16 = @tactics.match_mp_tac(@arith.thm("LE_TRANS"))
  let t29 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= (p : Num)"), fn(x14 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x14
    @simp.rewrite_tac(@list.List([th]))
  }), t16), t17), t28])
  let t13 = @simp.asm_rewrite_tac(@list.List([]))
  let t12 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) <= (p : Num)"))
  let t11 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) <= (n : Num)"))
  let t9 = @simp.rewrite_tac(@list.List([@arith.thm("MAX")]))
  let t30 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t9), t10), t11), t12), t13), t29)
  thm_store.set("MAX_ASSOC", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MAX(MAX(m, n), p) == MAX(m, MAX(n, p))"), t30))
}

///|
/// MAX_ACI
fn step_7() -> Unit raise {
  let t34 = @meson.asm_meson_tac(@list.List([thm_store.get("MAX_SYM"), thm_store.get("MAX_ASSOC")]))
  let t35 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("MAX")])), @int.arith_tac), t34])
  let t36 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, MAX(n, n) == n"), fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s32 = @tactics.assume_tac(x31)
    fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s32(x33)
    }
  }), t35)
  thm_store.set("MAX_ACI", @tactics.prove(@term_syntax.parse_term("(∀ m : Num, ∀ n : Num, MAX(n, m) == MAX(m, n)) && (∀ m : Num, ∀ n : Num, ∀ p : Num, MAX(MAX(m, n), p) == MAX(m, MAX(n, p))) && (∀ m : Num, ∀ n : Num, ∀ p : Num, MAX(m, MAX(n, p)) == MAX(n, MAX(m, p))) && (∀ m : Num, MAX(m, m) == m) && (∀ m : Num, ∀ n : Num, MAX(m, MAX(m, n)) == MAX(m, n))"), t36))
}

///|
/// MAX_0
fn step_8() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([@arith.thm("MAX")]))
  let t38 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("MAX_SYM")])), t37), @int.arith_tac)
  thm_store.set("MAX_0", @tactics.prove(@term_syntax.parse_term("(∀ n : Num, MAX(n, 0) == n) && (∀ n : Num, MAX(0, n) == n)"), t38))
}

///|
/// MAXL
fn step_9() -> Unit raise {
  thm_store.set("MAXL", @define.define_(@term_syntax.parse_term("(MAXL : (List[Num]) -> Num)(NIL) == 0 && (∀ h : Num, ∀ t : List[Num], MAXL(CONS(h, t)) == MAX(h, MAXL(t)))")))
}

///|
/// MAXL_LE
fn step_10() -> Unit raise {
  let t39 = @simp.asm_simp_tac(@list.List([thm_store.get("MAX_LE")]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.thm("ALL"), thm_store.get("MAXL"), @arith.thm("LE_0")]))), t39)
  thm_store.set("MAXL_LE", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], ∀ n : Num, (MAXL(l) <= n) == ALL((m : Num) => m <= n, l)"), t40))
}

///|
/// LT_MAXL
fn step_11() -> Unit raise {
  let t41 = @tactics.then_tac(@lists.list_induct_tac, @simp.asm_simp_tac(@list.List([@lists.thm("EX"), thm_store.get("MAXL"), @arith.thm("NOT_LT"), @arith.thm("LE_0"), thm_store.get("LT_MAX")])))
  thm_store.set("LT_MAXL", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], ∀ n : Num, (n < MAXL(l)) == EX((m : Num) => n < m, l)"), t41))
}

///|
/// LE_MAXL
fn step_12() -> Unit raise {
  let t43 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_REFL"), thm_store.get("LE_MAX")]))
  let t42 = @simp.rewrite_tac(@list.List([@lists.thm("MEM"), thm_store.get("MAXL")]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t42), @tactics.strip_tac), t43)
  thm_store.set("LE_MAXL", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ l : List[Num], MEM(n, l) → n <= MAXL(l)"), t44))
}

///|
/// MEM_MAXL
fn step_13() -> Unit raise {
  let t48 = @meson.asm_meson_tac(@list.List([@arith.thm("MAX")]))
  let t47 = @simp.asm_rewrite_tac(@list.List([thm_store.get("MAXL"), thm_store.get("MAX_0")]))
  let t46 = @class.asm_cases_tac(@term_syntax.parse_term("(t : List[Num]) == NIL"))
  let t45 = @simp.rewrite_tac(@list.List([@lists.thm("MEM"), thm_store.get("MAXL"), @lists.thm("NOT_CONS_NIL")]))
  let t49 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@morelist.thm("NULL_EQ_NIL")])), @lists.list_induct_tac), t45), t46), t47), t48)
  thm_store.set("MEM_MAXL", @tactics.prove(@term_syntax.parse_term("∀ l : List[Num], !NULL(l) → MEM(MAXL(l), l)"), t49))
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
}
