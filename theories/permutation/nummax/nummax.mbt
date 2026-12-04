// Translated from upstream Permutation/nummax.ml; edit this file directly.

///|
/// MAX_LT
fn step_1() -> Unit raise {
  let t1 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.max()])), @int.arith_tac)
  max_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (MAX(m, n) < p) == (m < p && n < p)"), t1))
}

///|
let max_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAX_LT")

///|
/// `MAX_LT`
pub fn max_lt() -> @kernel.Thm {
  max_lt_c.get()
}

///|
/// MAX_LE
fn step_2() -> Unit raise {
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.max()])), @int.arith_tac)
  max_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (MAX(m, n) <= p) == (m <= p && n <= p)"), t2))
}

///|
let max_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAX_LE")

///|
/// `MAX_LE`
pub fn max_le() -> @kernel.Thm {
  max_le_c.get()
}

///|
/// LT_MAX
fn step_3() -> Unit raise {
  let t3 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.max()])), @int.arith_tac)
  lt_max_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (p < MAX(m, n)) == (p < m || p < n)"), t3))
}

///|
let lt_max_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LT_MAX")

///|
/// `LT_MAX`
pub fn lt_max() -> @kernel.Thm {
  lt_max_c.get()
}

///|
/// LE_MAX
fn step_4() -> Unit raise {
  let t4 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.max()])), @int.arith_tac)
  le_max_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, (p <= MAX(m, n)) == (p <= m || p <= n)"), t4))
}

///|
let le_max_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LE_MAX")

///|
/// `LE_MAX`
pub fn le_max() -> @kernel.Thm {
  le_max_c.get()
}

///|
/// MAX_SYM
fn step_5() -> Unit raise {
  let t6 = @tactics.then_tac(@simp.simp_tac(@list.List([@arith.max()])), @int.arith_tac)
  let t7 = @list.List([@tactics.then_tac(@tactics.eq_tac, @simp.simp_tac(@list.List([]))), t6])
  let t5 = @tactics.repeat_tac(@tactics.gen_tac)
  let t8 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.wlog_le()), @tactics.conj_tac), t5), t7)
  max_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, MAX(n, m) == MAX(m, n)"), t8))
}

///|
let max_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAX_SYM")

///|
/// `MAX_SYM`
pub fn max_sym() -> @kernel.Thm {
  max_sym_c.get()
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
  let t16 = @tactics.match_mp_tac(@arith.le_trans())
  let t29 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= (p : Num)"), fn(x14 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x14
    @simp.rewrite_tac(@list.List([th]))
  }), t16), t17), t28])
  let t13 = @simp.asm_rewrite_tac(@list.List([]))
  let t12 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) <= (p : Num)"))
  let t11 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) <= (n : Num)"))
  let t9 = @simp.rewrite_tac(@list.List([@arith.max()]))
  let t30 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t9), t10), t11), t12), t13), t29)
  max_assoc_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, MAX(MAX(m, n), p) == MAX(m, MAX(n, p))"), t30))
}

///|
let max_assoc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAX_ASSOC")

///|
/// `MAX_ASSOC`
pub fn max_assoc() -> @kernel.Thm {
  max_assoc_c.get()
}

///|
/// MAX_ACI
fn step_7() -> Unit raise {
  let t34 = @meson.asm_meson_tac(@list.List([max_sym(), max_assoc()]))
  let t35 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.max()])), @int.arith_tac), t34])
  let t36 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, MAX(n, n) == n"), fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s32 = @tactics.assume_tac(x31)
    fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s32(x33)
    }
  }), t35)
  max_aci_c.set(@tactics.prove(@term_syntax.parse_term("(∀ m : Num, ∀ n : Num, MAX(n, m) == MAX(m, n)) && (∀ m : Num, ∀ n : Num, ∀ p : Num, MAX(MAX(m, n), p) == MAX(m, MAX(n, p))) && (∀ m : Num, ∀ n : Num, ∀ p : Num, MAX(m, MAX(n, p)) == MAX(n, MAX(m, p))) && (∀ m : Num, MAX(m, m) == m) && (∀ m : Num, ∀ n : Num, MAX(m, MAX(m, n)) == MAX(m, n))"), t36))
}

///|
let max_aci_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAX_ACI")

///|
/// `MAX_ACI`
pub fn max_aci() -> @kernel.Thm {
  max_aci_c.get()
}

///|
/// MAX_0
fn step_8() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([@arith.max()]))
  let t38 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([max_sym()])), t37), @int.arith_tac)
  max_0_c.set(@tactics.prove(@term_syntax.parse_term("(∀ n : Num, MAX(n, 0) == n) && (∀ n : Num, MAX(0, n) == n)"), t38))
}

///|
let max_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAX_0")

///|
/// `MAX_0`
pub fn max_0() -> @kernel.Thm {
  max_0_c.get()
}

///|
/// MAXL
fn step_9() -> Unit raise {
  maxl_c.set(@define.define_(@term_syntax.parse_term("(MAXL : (List[Num]) -> Num)(NIL) == 0 && (∀ h : Num, ∀ t : List[Num], MAXL(CONS(h, t)) == MAX(h, MAXL(t)))")))
}

///|
let maxl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAXL")

///|
/// `MAXL`
pub fn maxl() -> @kernel.Thm {
  maxl_c.get()
}

///|
/// MAXL_LE
fn step_10() -> Unit raise {
  let t39 = @simp.asm_simp_tac(@list.List([max_le()]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.all(), maxl(), @arith.le_0()]))), t39)
  maxl_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], ∀ n : Num, (MAXL(l) <= n) == ALL((m : Num) => m <= n, l)"), t40))
}

///|
let maxl_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAXL_LE")

///|
/// `MAXL_LE`
pub fn maxl_le() -> @kernel.Thm {
  maxl_le_c.get()
}

///|
/// LT_MAXL
fn step_11() -> Unit raise {
  let t41 = @tactics.then_tac(@lists.list_induct_tac, @simp.asm_simp_tac(@list.List([@lists.ex(), maxl(), @arith.not_lt(), @arith.le_0(), lt_max()])))
  lt_maxl_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], ∀ n : Num, (n < MAXL(l)) == EX((m : Num) => n < m, l)"), t41))
}

///|
let lt_maxl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LT_MAXL")

///|
/// `LT_MAXL`
pub fn lt_maxl() -> @kernel.Thm {
  lt_maxl_c.get()
}

///|
/// LE_MAXL
fn step_12() -> Unit raise {
  let t43 = @simp.asm_simp_tac(@list.List([@arith.le_refl(), le_max()]))
  let t42 = @simp.rewrite_tac(@list.List([@lists.mem(), maxl()]))
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t42), @tactics.strip_tac), t43)
  le_maxl_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ l : List[Num], MEM(n, l) → n <= MAXL(l)"), t44))
}

///|
let le_maxl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LE_MAXL")

///|
/// `LE_MAXL`
pub fn le_maxl() -> @kernel.Thm {
  le_maxl_c.get()
}

///|
/// MEM_MAXL
fn step_13() -> Unit raise {
  let t48 = @meson.asm_meson_tac(@list.List([@arith.max()]))
  let t47 = @simp.asm_rewrite_tac(@list.List([maxl(), max_0()]))
  let t46 = @class.asm_cases_tac(@term_syntax.parse_term("(t : List[Num]) == NIL"))
  let t45 = @simp.rewrite_tac(@list.List([@lists.mem(), maxl(), @lists.not_cons_nil()]))
  let t49 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@morelist.null_eq_nil()])), @lists.list_induct_tac), t45), t46), t47), t48)
  mem_maxl_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Num], !NULL(l) → MEM(MAXL(l), l)"), t49))
}

///|
let mem_maxl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MEM_MAXL")

///|
/// `MEM_MAXL`
pub fn mem_maxl() -> @kernel.Thm {
  mem_maxl_c.get()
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
