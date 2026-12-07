// Translated from upstream Divstep/idivstep.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Divstep/idivstep")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// FORALL_2
fn step_1() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (i : Num) && i <= 2) == (i == 1 || i == 2)"))]))
  thm_store.set("FORALL_2", @tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, (∀ i : Num, 1 <= i && i <= 2 → P(i)) == (P(1) && P(2))"), t1))
}

///|
/// VECTOR_2
fn step_2() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @lists.thm("HD"), @lists.thm("TL"), @lists.thm("EL")]))
  let t3 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("vector"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), @lists.thm("LENGTH"), @lists.thm("EL")])), t2)
  thm_store.set("VECTOR_2", @tactics.prove(@term_syntax.parse_term("(op_dollar : (Cart[A, 2], Num) -> A)((vector : (List[A]) -> Cart[A, 2])([(x : A), (y : A)]), 1) == x && (op_dollar : (Cart[A, 2], Num) -> A)((vector : (List[A]) -> Cart[A, 2])([x, y]), 2) == y"), t3))
}

///|
/// ISUM_2
fn step_3() -> Unit raise {
  let t6 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t5 = @simp.simp_tac(@list.List([@iterate.thm("ISUM_CLAUSES"), @sets.thm("FINITE_RULES"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_SING")]))
  let t4 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t7 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), @iterate.thm("NUMSEG_CLAUSES"), @iterate.thm("NUMSEG_SING")])), t4), t5), t6), @int.int_arith_tac)
  thm_store.set("ISUM_2", @tactics.prove(@term_syntax.parse_term("∀ t : (Num) -> Int, isum(op_dot_dot(1, 2), t) == t(1) + t(2)"), t7))
}

///|
/// imat_I
fn step_4() -> Unit raise {
  thm_store.set("imat_I", @define.define_(@term_syntax.parse_term("(imat_I : Cart[Cart[Int, 2], 2]) == lambda((i : Num) => lambda((j : Num) => if i == j { int_of_num(1) } else { int_of_num(0) }))")))
}

///|
/// imat_mul
fn step_5() -> Unit raise {
  thm_store.set("imat_mul", @define.define_(@term_syntax.parse_term("(imat_mul : (Cart[Cart[Int, 2], 2], Cart[Cart[Int, 2], 2]) -> Cart[Cart[Int, 2], 2])((m : Cart[Cart[Int, 2], 2]), (n : Cart[Cart[Int, 2], 2])) == lambda((i : Num) => lambda((j : Num) => isum(op_dot_dot(1, 2), (k : Num) => op_dollar(op_dollar(m, i), k) * op_dollar(op_dollar(n, k), j))))")))
}

///|
/// imat_vmul
fn step_6() -> Unit raise {
  thm_store.set("imat_vmul", @define.define_(@term_syntax.parse_term("(imat_vmul : (Cart[Cart[Int, 2], 2], Cart[Int, 2]) -> Cart[Int, 2])((m : Cart[Cart[Int, 2], 2]), (v : Cart[Int, 2])) == lambda((i : Num) => isum(op_dot_dot(1, 2), (j : Num) => op_dollar(op_dollar(m, i), j) * op_dollar(v, j)))")))
}

///|
/// IMAT_I
fn step_7() -> Unit raise {
  let t8 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), thm_store.get("FORALL_2"), thm_store.get("ISUM_2")]))
  let t9 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("I_THM"), thm_store.get("imat_vmul"), thm_store.get("imat_I")])), t8), @int.int_arith_tac)
  thm_store.set("IMAT_I", @tactics.prove(@term_syntax.parse_term("imat_vmul(imat_I) == I"), t9))
}

///|
/// IMAT_MUL
fn step_8() -> Unit raise {
  let t10 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), thm_store.get("FORALL_2"), thm_store.get("ISUM_2")]))
  let t11 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), thm_store.get("imat_vmul"), thm_store.get("imat_mul")])), t10), @int.int_arith_tac)
  thm_store.set("IMAT_MUL", @tactics.prove(@term_syntax.parse_term("∀ m1 : Cart[Cart[Int, 2], 2], ∀ m2 : Cart[Cart[Int, 2], 2], imat_vmul(imat_mul(m1, m2)) == o(imat_vmul(m1), imat_vmul(m2))"), t11))
}

///|
/// IMAT_MUL_LID
fn step_9() -> Unit raise {
  let t12 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), thm_store.get("FORALL_2"), thm_store.get("imat_I"), @cart.thm("LAMBDA_BETA"), thm_store.get("imat_mul"), @calc_num.thm("ARITH"), thm_store.get("ISUM_2")])), @int.int_arith_tac)
  thm_store.set("IMAT_MUL_LID", @tactics.prove(@term_syntax.parse_term("∀ m : Cart[Cart[Int, 2], 2], imat_mul(imat_I, m) == m"), t12))
}

///|
/// IMAT_MUL_ASSOC
fn step_10() -> Unit raise {
  let t13 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), thm_store.get("FORALL_2"), thm_store.get("imat_I"), @cart.thm("LAMBDA_BETA"), thm_store.get("imat_mul"), @calc_num.thm("ARITH"), thm_store.get("ISUM_2")])), @int.int_arith_tac)
  thm_store.set("IMAT_MUL_ASSOC", @tactics.prove(@term_syntax.parse_term("∀ m1 : Cart[Cart[Int, 2], 2], ∀ m2 : Cart[Cart[Int, 2], 2], ∀ m3 : Cart[Cart[Int, 2], 2], imat_mul(m1, imat_mul(m2, m3)) == imat_mul(imat_mul(m1, m2), m3)"), t13))
}

///|
/// idivstep
fn step_11() -> Unit raise {
  thm_store.set("idivstep", @pair.new_definition(@term_syntax.parse_term("(idivstep : ((Int, Int, Int)) -> (Int, Int, Int))(((d : Int), (f : Int), (g : Int))) == (if d >= int_of_num(0) && rem(g, int_of_num(2)) == int_of_num(1) { (int_of_num(2) - d, g, div(g - f, int_of_num(2))) } else { (int_of_num(2) + d, f, div(g + rem(g, int_of_num(2)) * f, int_of_num(2))) })")))
}

///|
/// IDIVSTEP_STAYS_ODD
fn step_12() -> Unit raise {
  let t29 = @tactics.conv_tac(@int.int_reduce_conv)
  let t28 = @simp.asm_rewrite_tac(@list.List([]))
  let t26 = @equal.gsym(@int.thm("INT_SUB_REM"))
  let t27 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_ADD_REM")), t26]))
  let t25 = @tactics.disch_then(fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x23
    @simp.rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t22 = @simp.asm_rewrite_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t21 = @simp.rewrite_tac(@list.List([thm_store.get("idivstep")]))
  let t20 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x14 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s15 = @tactics.assume_tac(x14)
    fn(x16 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s15(x16)
    }
  }, fn(x17 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s18 = @tactics.mp_tac(x17)
    fn(x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s18(x19)
    }
  }))
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t20), t21), @class.cond_cases_tac), t22), t25), t27), t28), t29)
  thm_store.set("IDIVSTEP_STAYS_ODD", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ d' : Int, ∀ f' : Int, ∀ g' : Int, rem(d, int_of_num(2)) == int_of_num(1) && idivstep((d, f, g)) == (d', f', g') → rem(d', int_of_num(2)) == int_of_num(1)"), t30))
}

///|
/// IDIVSTEP_STAYS_ZERO
fn step_13() -> Unit raise {
  let t40 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @int.thm("INT_MUL_LZERO")]))
  let t39 = @tactics.conv_tac(@int.int_reduce_conv)
  let t38 = @simp.asm_rewrite_tac(@list.List([thm_store.get("idivstep")]))
  let t37 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x31 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s32 = @tactics.assume_tac(x31)
    fn(x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s32(x33)
    }
  }, fn(x34 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s35 = @tactics.mp_tac(x34)
    fn(x36 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s35(x36)
    }
  }))
  let t41 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t37), t38), t39), t40), @int.int_arith_tac)
  thm_store.set("IDIVSTEP_STAYS_ZERO", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ d' : Int, ∀ f' : Int, ∀ g' : Int, g == int_of_num(0) && idivstep((d, f, g)) == (d', f', g') → g' == int_of_num(0)"), t41))
}

///|
/// divstep_d
fn step_14() -> Unit raise {
  thm_store.set("divstep_d", @define.define_(@term_syntax.parse_term("(divstep_d : (Num, (Int, Int, Int)) -> Int)((n : Num), (t : (Int, Int, Int))) == FST(ITER(n, idivstep, t))")))
}

///|
/// divstep_f
fn step_15() -> Unit raise {
  thm_store.set("divstep_f", @define.define_(@term_syntax.parse_term("(divstep_f : (Num, (Int, Int, Int)) -> Int)((n : Num), (t : (Int, Int, Int))) == FST(SND(ITER(n, idivstep, t)))")))
}

///|
/// divstep_g
fn step_16() -> Unit raise {
  thm_store.set("divstep_g", @define.define_(@term_syntax.parse_term("(divstep_g : (Num, (Int, Int, Int)) -> Int)((n : Num), (t : (Int, Int, Int))) == SND(SND(ITER(n, idivstep, t)))")))
}

///|
/// DIVSTEP_DFG
fn step_17() -> Unit raise {
  let t42 = @simp.rewrite_tac(@list.List([thm_store.get("divstep_d"), thm_store.get("divstep_f"), thm_store.get("divstep_g")]))
  thm_store.set("DIVSTEP_DFG", @tactics.prove(@term_syntax.parse_term("(divstep_d((n : Num), (t : (Int, Int, Int))), divstep_f(n, t), divstep_g(n, t)) == ITER(n, idivstep, t)"), t42))
}

///|
/// DIVSTEP_D
fn step_18() -> Unit raise {
  let t47 = @simp.asm_rewrite_tac(@list.List([]))
  let t46 = @tactics.repeat_tac(@tactics.gen_tac)
  let t45 = @simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("idivstep")]))
  let t43 = @term_syntax.parse_term("(p : (Int, Int, Int))")
  let t44 = @tactics.spec_tac(@term_syntax.parse_term("ITER((n : Num), idivstep, (t : (Int, Int, Int)))"), t43)
  let t48 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER"), thm_store.get("divstep_d"), thm_store.get("divstep_g")])), t44), t45), t46), @class.cond_cases_tac), t47)
  thm_store.set("DIVSTEP_D", @tactics.prove(@term_syntax.parse_term("divstep_d(0, ((d : Int), (f : Int), (g : Int))) == d && divstep_d(SUC((n : Num)), (t : (Int, Int, Int))) == (if divstep_d(n, t) >= int_of_num(0) && rem(divstep_g(n, t), int_of_num(2)) == int_of_num(1) { int_of_num(2) - divstep_d(n, t) } else { int_of_num(2) + divstep_d(n, t) })"), t48))
}

///|
/// DIVSTEP_F
fn step_19() -> Unit raise {
  let t53 = @simp.asm_rewrite_tac(@list.List([]))
  let t52 = @tactics.repeat_tac(@tactics.gen_tac)
  let t51 = @simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("idivstep")]))
  let t49 = @term_syntax.parse_term("(p : (Int, Int, Int))")
  let t50 = @tactics.spec_tac(@term_syntax.parse_term("ITER((n : Num), idivstep, (t : (Int, Int, Int)))"), t49)
  let t54 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER"), thm_store.get("divstep_d"), thm_store.get("divstep_f"), thm_store.get("divstep_g")])), t50), t51), t52), @class.cond_cases_tac), t53)
  thm_store.set("DIVSTEP_F", @tactics.prove(@term_syntax.parse_term("divstep_f(0, ((d : Int), (f : Int), (g : Int))) == f && divstep_f(SUC((n : Num)), (t : (Int, Int, Int))) == (if divstep_d(n, t) >= int_of_num(0) && rem(divstep_g(n, t), int_of_num(2)) == int_of_num(1) { divstep_g(n, t) } else { divstep_f(n, t) })"), t54))
}

///|
/// DIVSTEP_G
fn step_20() -> Unit raise {
  let t59 = @simp.asm_rewrite_tac(@list.List([]))
  let t58 = @tactics.repeat_tac(@tactics.gen_tac)
  let t57 = @simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), thm_store.get("idivstep")]))
  let t55 = @term_syntax.parse_term("(p : (Int, Int, Int))")
  let t56 = @tactics.spec_tac(@term_syntax.parse_term("ITER((n : Num), idivstep, (t : (Int, Int, Int)))"), t55)
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iter.thm("ITER"), thm_store.get("divstep_d"), thm_store.get("divstep_f"), thm_store.get("divstep_g")])), t56), t57), t58), @class.cond_cases_tac), t59)
  thm_store.set("DIVSTEP_G", @tactics.prove(@term_syntax.parse_term("divstep_g(0, ((d : Int), (f : Int), (g : Int))) == g && divstep_g(SUC((n : Num)), (t : (Int, Int, Int))) == (if divstep_d(n, t) >= int_of_num(0) && rem(divstep_g(n, t), int_of_num(2)) == int_of_num(1) { div(divstep_g(n, t) - divstep_f(n, t), int_of_num(2)) } else { div(divstep_g(n, t) + rem(divstep_g(n, t), int_of_num(2)) * divstep_f(n, t), int_of_num(2)) })"), t60))
}

///|
/// DIVSTEP_DFG_ADD
fn step_21() -> Unit raise {
  let t61 = @simp.rewrite_tac(@list.List([@equal.gsym(@pair.thm("PAIR_EQ")), @iter.thm("ITER_ADD")]))
  let t62 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("divstep_d"), thm_store.get("divstep_f"), thm_store.get("divstep_g")])), t61)
  thm_store.set("DIVSTEP_DFG_ADD", @tactics.prove(@term_syntax.parse_term("divstep_d((m : Num) + (n : Num), (t : (Int, Int, Int))) == divstep_d(m, (divstep_d(n, t), divstep_f(n, t), divstep_g(n, t))) && divstep_f(m + n, t) == divstep_f(m, (divstep_d(n, t), divstep_f(n, t), divstep_g(n, t))) && divstep_g(m + n, t) == divstep_g(m, (divstep_d(n, t), divstep_f(n, t), divstep_g(n, t)))"), t62))
}

///|
/// DIVSTEP_D_PARITY
fn step_22() -> Unit raise {
  let t68 = @simp.asm_rewrite_tac(@list.List([]))
  let t67 = @simp.rewrite_tac(@list.List([@int.integer_rule(@term_syntax.parse_term("divides((p : Int), p - (x : Int)) == divides(p, x)"))]))
  let t66 = @simp.rewrite_tac(@list.List([@int.integer_rule(@term_syntax.parse_term("divides((p : Int), p + (x : Int)) == divides(p, x)"))]))
  let t65 = @tactics.repeat_tac(@tactics.gen_tac)
  let t64 = @simp.rewrite_tac(@list.List([thm_store.get("DIVSTEP_D")]))
  let t63 = @term_syntax.parse_term("(rem((x : Int), int_of_num(2)) == rem((y : Int), int_of_num(2))) == (divides(int_of_num(2), x) == divides(int_of_num(2), y))")
  let t69 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@meson.meson(@list.List([@int.thm("INT_REM_2_DIVIDES"), @int.int_reduce_conv(@term_syntax.parse_term("int_of_num(1) == int_of_num(0)"))]), t63)])), @nums.induct_tac), t64), t65), @class.cond_cases_tac), t66), t67), t68)
  thm_store.set("DIVSTEP_D_PARITY", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, rem(divstep_d(n, (d, f, g)), int_of_num(2)) == rem(d, int_of_num(2))"), t69))
}

///|
/// DIVSTEP_D_BOUND
fn step_23() -> Unit raise {
  let t71 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIVSTEP_D"), @equal.gsym(@int.thm("INT_OF_NUM_SUC"))]))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.replicate_tac(3, @tactics.then_tac(@simp.gen_rewrite_tac(fn(x70 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x70
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")])), @tactics.gen_tac)), @nums.induct_tac), t71), @int.asm_int_arith_tac)
  thm_store.set("DIVSTEP_D_BOUND", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, abs(abs(divstep_d(n, (d, f, g))) - abs(d)) <= int_of_num(2) * int_of_num(n)"), t72))
}

///|
/// DIVSTEP_F_ODD
fn step_24() -> Unit raise {
  let t74 = @simp.asm_simp_tac(@list.List([]))
  let t73 = @tactics.repeat_tac(@tactics.strip_tac)
  let t75 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([thm_store.get("DIVSTEP_F")]))), t73), @class.cond_cases_tac), t74)
  thm_store.set("DIVSTEP_F_ODD", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, rem(f, int_of_num(2)) == int_of_num(1) → rem(divstep_f(n, (d, f, g)), int_of_num(2)) == int_of_num(1)"), t75))
}

///|
/// DIVSTEP_G_ZERO
fn step_25() -> Unit raise {
  let t80 = @tactics.conv_tac(@int.int_reduce_conv)
  let t79 = @simp.asm_simp_tac(@list.List([@int.thm("INT_MUL_LZERO"), @int.thm("INT_ADD_RID")]))
  let t78 = @tactics.conv_tac(@int.int_reduce_conv)
  let t77 = @simp.asm_simp_tac(@list.List([]))
  let t76 = @tactics.repeat_tac(@tactics.strip_tac)
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([thm_store.get("DIVSTEP_G")]))), t76), t77), t78), t79), t80)
  thm_store.set("DIVSTEP_G_ZERO", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, g == int_of_num(0) → divstep_g(n, (d, f, g)) == int_of_num(0)"), t81))
}

///|
/// DIVSTEP_FG_GCD
fn step_26() -> Unit raise {
  let t104 = @tactics.conv_tac(@int.integer_rule)
  let t102 = @term_syntax.parse_term("(p : Int)")
  let t103 = @tactics.spec_tac(@term_syntax.parse_term("int_of_num(2)"), t102)
  let t101 = @simp.asm_rewrite_tac(@list.List([]))
  let t99 = @term_syntax.parse_term("int_of_num(2)")
  let t100 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Int)"), t99]), @int.thm("INT_DIVISION_SIMP")))
  let t98 = @tactics.match_mp_tac(@int.integer_rule(@term_syntax.parse_term("coprime(((k : Int), (m : Int))) → (divides((d : Int), m) && divides(d, (p : Int))) == (divides(d, m) && divides(d, k * p))")))
  let t97 = @tactics.match_mp_tac(@integer.thm("INT_GCD_EQ"))
  let t96 = @tactics.disch_then(fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x90
    @simp.gen_rewrite_tac((x95 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x92 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s93 = @equal.rand_conv(x92)
      fn(x94 : @kernel.Term) -> @kernel.Thm raise {
        s93(x94)
      }
    }, x95), @list.List([@equal.sym(th)]))
  })
  let t89 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct1(@int.thm("INT_MUL_DIV_EQ")))]))
  let t86 = @simp.gen_rewrite_rule(fn(x85 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x85
  }, @list.List([@int.thm("INT_REM_EQ_0")]))
  let t88 = @tactics.first_x_assum(fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x82 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s83 = @tactics.mp_tac(x82)
      fn(x84 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s83(x84)
      }
    })(t86(x87))
  })
  let t105 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t88), t89), t96), t97), @tactics.gen_tac), t98), t100), t101), t103), t104)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ m : Int, ∀ n : Int, rem(m, int_of_num(2)) == int_of_num(1) && rem(n, int_of_num(2)) == int_of_num(0) → gcd((m, div(n, int_of_num(2)))) == gcd((m, n))"), t105)
  let t138 = @tactics.conv_tac(@int.integer_rule)
  let t137 = @tactics.match_mp_tac(@integer.thm("INT_GCD_EQ"))
  let t136 = @tactics.first_x_assum(fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x131
    @simp.gen_rewrite_tac(fn(x133 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s134 = @equal.rand_conv(x133)
      fn(x135 : @kernel.Term) -> @kernel.Thm raise {
        s134(x135)
      }
    }, @list.List([@equal.sym(th_1)]))
  })
  let t130 = @tactics.disch_then(fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s128 = @tactics.subst1_tac(x127)
    fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s128(x129)
    }
  })
  let t126 = @tactics.conv_tac(@int.int_reduce_conv)
  let t125 = @simp.asm_simp_tac(@list.List([thm_store.get("DIVSTEP_F_ODD"), @int.thm("INT_MUL_LID"), @int.thm("INT_MUL_LZERO")]))
  let t123 = @equal.gsym(@int.thm("INT_ADD_REM"))
  let t124 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_SUB_REM")), t123]))
  let t117 = @drule.part_match(fn(x116 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x116))
  }, lemma)
  let t112 = @tactics.try_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t111 = @tactics.conv_tac(@int.int_reduce_conv)
  let t110 = @simp.asm_rewrite_tac(@list.List([]))
  let t109 = @tactics.disj_cases_tac(@bool.spec(@term_syntax.parse_term("divstep_g((n : Num), ((d : Int), (f : Int), (g : Int)))"), @int.thm("INT_REM_2_CASES")))
  let t108 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIVSTEP_F"), thm_store.get("DIVSTEP_G")]))
  let t107 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t139 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.replicate_tac(3, @tactics.then_tac(@simp.gen_rewrite_tac(fn(x106 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x106
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")])), @tactics.gen_tac)), t107), @tactics.disch_tac), @nums.induct_tac), t108), t109), t110), t111), t112), fn(x122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x121 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x119 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x118 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x113 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s114 = @tactics.mp_tac(x113)
            fn(x115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s114(x115)
            }
          })(t117(x118))
        })(@equal.lhand(x119))
      })((fn(x120 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x120.1
      })(x121))
    })(x122)(x122)
  }), t124), t125), t126), t130), t136), t137), t138)
  thm_store.set("DIVSTEP_FG_GCD", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, rem(f, int_of_num(2)) == int_of_num(1) → gcd((divstep_f(n, (d, f, g)), divstep_g(n, (d, f, g)))) == gcd((f, g))"), t139))
}

///|
/// DIVSTEP_F_BOUNDS, DIVSTEP_G_BOUNDS
fn step_27() -> Unit raise {
  let t149 = @bool.spec(@term_syntax.parse_term("divstep_g((n : Num), ((d : Int), (f : Int), (g : Int)))"), @int.thm("INT_REM_2_CASES"))
  let t150 = @tactics.disj_cases_then(fn(x146 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s147 = @tactics.subst1_tac(x146)
    fn(x148 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s147(x148)
    }
  })(t149)
  let t145 = @simp.asm_simp_tac(@list.List([@int.thm("INT_DIV_LT_EQ"), @int.thm("INT_LE_DIV_EQ"), @int.int_arith(@term_syntax.parse_term("int_of_num(0) < int_of_num(2)"))]))
  let t144 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIVSTEP_F"), thm_store.get("DIVSTEP_G")]))
  let t143 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t142 = @tactics.replicate_tac(3, @tactics.then_tac(@simp.gen_rewrite_tac(fn(x141 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x141
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")])), @tactics.gen_tac))
  let t151 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM"), @class.taut(@term_syntax.parse_term("(((p : Bool) → (q : Bool)) && (p → (r : Bool))) == (p → q && r)"))])), @tactics.gen_tac), t142), t143), @tactics.disch_tac), @nums.induct_tac), t144), @class.cond_cases_tac), t145), t150), @int.asm_int_arith_tac)
  let t152 = (@term_syntax.parse_term("(∀ B : Int, ∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, -B <= f && f < B && -B <= g && g < B → -B <= divstep_f(n, (d, f, g)) && divstep_f(n, (d, f, g)) < B) && (∀ B : Int, ∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, -B <= f && f < B && -B <= g && g < B → -B <= divstep_g(n, (d, f, g)) && divstep_g(n, (d, f, g)) < B)"), t151)
  let (divstep_f_bounds, divstep_g_bounds) = @bool.conj_pair((fn(x140 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x140.0, x140.1)
  })(t152))
  thm_store.set("DIVSTEP_F_BOUNDS", divstep_f_bounds)
  thm_store.set("DIVSTEP_G_BOUNDS", divstep_g_bounds)
}

///|
/// DIVSTEP_F_BOUNDS_LT, DIVSTEP_G_BOUNDS_LT
fn step_28() -> Unit raise {
  let t162 = @bool.spec(@term_syntax.parse_term("divstep_g((n : Num), ((d : Int), (f : Int), (g : Int)))"), @int.thm("INT_REM_2_CASES"))
  let t163 = @tactics.disj_cases_then(fn(x159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s160 = @tactics.subst1_tac(x159)
    fn(x161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s160(x161)
    }
  })(t162)
  let t158 = @simp.asm_simp_tac(@list.List([@int.thm("INT_DIV_LT_EQ"), @int.thm("INT_LT_DIV_EQ"), @int.int_arith(@term_syntax.parse_term("int_of_num(0) < int_of_num(2)"))]))
  let t157 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIVSTEP_F"), thm_store.get("DIVSTEP_G")]))
  let t156 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t155 = @tactics.replicate_tac(3, @tactics.then_tac(@simp.gen_rewrite_tac(fn(x154 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x154
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")])), @tactics.gen_tac))
  let t164 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM"), @class.taut(@term_syntax.parse_term("(((p : Bool) → (q : Bool)) && (p → (r : Bool))) == (p → q && r)"))])), @tactics.gen_tac), t155), t156), @tactics.disch_tac), @nums.induct_tac), t157), @class.cond_cases_tac), t158), t163), @int.asm_int_arith_tac)
  let t165 = (@term_syntax.parse_term("(∀ B : Int, ∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, -B < f && f < B && -B < g && g < B → -B < divstep_f(n, (d, f, g)) && divstep_f(n, (d, f, g)) < B) && (∀ B : Int, ∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, -B < f && f < B && -B < g && g < B → -B < divstep_g(n, (d, f, g)) && divstep_g(n, (d, f, g)) < B)"), t164)
  let (divstep_f_bounds_lt, divstep_g_bounds_lt) = @bool.conj_pair((fn(x153 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x153.0, x153.1)
  })(t165))
  thm_store.set("DIVSTEP_F_BOUNDS_LT", divstep_f_bounds_lt)
  thm_store.set("DIVSTEP_G_BOUNDS_LT", divstep_g_bounds_lt)
}

///|
/// ITER_DIVSTEP_INTEGER
fn step_29() -> Unit raise {
  let t182 = @simp.asm_rewrite_tac(@list.List([]))
  let t181 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t179 = @tactics.conv_tac(@int.int_reduce_conv)
  let t178 = @simp.asm_rewrite_tac(@list.List([]))
  let t177 = @class.asm_cases_tac(@term_syntax.parse_term("divstep_d((n : Num), (int_of_num(1), (f : Int), (g : Int))) == int_of_num(0)"))
  let t173 = @term_syntax.parse_term("(g : Int)")
  let t174 = @term_syntax.parse_term("(f : Int)")
  let t175 = @term_syntax.parse_term("int_of_num(1)")
  let t176 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t175, t174, t173]), thm_store.get("DIVSTEP_D_PARITY")))
  let t172 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("((x : Int) > int_of_num(0)) == (!(x == int_of_num(0)) && x >= int_of_num(0))"))]))
  let t171 = @simp.rewrite_tac(@list.List([@int.thm("REAL_OF_INT_CLAUSES")]))
  let t170 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + (x : Real) / real_of_num(2) == (real_of_num(2) + x) / real_of_num(2)"))]))
  let t169 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) - (x : Real) / real_of_num(2) == (real_of_num(2) - x) / real_of_num(2)"))]))
  let t168 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / real_of_num(2) > real_of_num(0)) == (x > real_of_num(0))"))]))
  let t167 = @simp.asm_rewrite_tac(@list.List([@int.thm("int_of_num_th"), @divstep.thm("divstep")]))
  let t166 = @simp.rewrite_tac(@list.List([@divstep.thm("divstep"), @iter.thm("ITER"), thm_store.get("DIVSTEP_D"), thm_store.get("DIVSTEP_F"), thm_store.get("DIVSTEP_G")]))
  let t183 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t166), t167), t168), t169), t170), t171), t172), t176), t177), t178), t179), t181), @class.cond_cases_tac), t182)
  thm_store.set("ITER_DIVSTEP_INTEGER", @tactics.prove(@term_syntax.parse_term("∀ f : Int, ∀ g : Int, ∀ n : Num, ITER(n, divstep, (real_of_num(1) / real_of_num(2), f, g)) == (real_of_int(divstep_d(n, (int_of_num(1), f, g))) / real_of_num(2), divstep_f(n, (int_of_num(1), f, g)), divstep_g(n, (int_of_num(1), f, g)))"), t183))
}

///|
/// divstep_mat
fn step_30() -> Unit raise {
  thm_store.set("divstep_mat", @define.define_(@term_syntax.parse_term("(divstep_mat : (Num, (Int, Int, Int)) -> Cart[Cart[Int, 2], 2])(0, (t : (Int, Int, Int))) == imat_I && divstep_mat(SUC((n : Num)), t) == imat_mul(if divstep_d(n, t) >= int_of_num(0) && rem(divstep_g(n, t), int_of_num(2)) == int_of_num(1) { vector([vector([int_of_num(0), int_of_num(2)]), vector([-int_of_num(1), int_of_num(1)])]) } else { vector([vector([int_of_num(2), int_of_num(0)]), vector([rem(divstep_g(n, t), int_of_num(2)), int_of_num(1)])]) }, divstep_mat(n, t))")))
}

///|
/// DIVSTEP_MAT
fn step_31() -> Unit raise {
  let t201 = @simp.asm_simp_tac(@list.List([thm_store.get("DIVSTEP_F_ODD"), @int.thm("INT_REM_REM")]))
  let t200 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct1(@int.thm("INT_REM_2_DIVIDES")))]))
  let t199 = @simp.rewrite_tac(@list.List([@int.thm("INT_2_DIVIDES_ADD"), @int.thm("INT_2_DIVIDES_SUB"), @int.thm("INT_2_DIVIDES_MUL")]))
  let t198 = @simp.rewrite_tac(@list.List([@int.thm("INT_MUL_DIV_EQ")]))
  let t197 = @tactics.conv_tac(@equal.sym_conv)
  let t196 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(x : Int) + int_of_num(1) * (y : Int) == y + x"))]))
  let t195 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("-int_of_num(1) * (x : Int) + int_of_num(1) * (y : Int) == y - x"))]))
  let t193 = @equal.gsym(@int.thm("INT_SUB_LDISTRIB"))
  let t194 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_ADD_LDISTRIB")), t193]))
  let t192 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(a : Int) * (pow((x : Int), (n : Num)) * (b : Int)) == pow(x, n) * (a * b)"))]))
  let t191 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("(a : Int) * pow((x : Int), (n : Num)) == pow(x, n) * a"))]))
  let t190 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_MUL_ASSOC"))]))
  let t189 = @tactics.thenl(@tactics.conj_tac, @list.List([@int.int_arith_tac, @tactics.all_tac]))
  let t188 = @simp.simp_tac(@list.List([thm_store.get("imat_vmul"), thm_store.get("ISUM_2"), thm_store.get("FORALL_2"), thm_store.get("VECTOR_2"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @cart.thm("CART_EQ")]))
  let t187 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IMAT_MUL"), @trivia.thm("o_THM")]))
  let t186 = @tactics.repeat_tac(@tactics.gen_tac)
  let t185 = @simp.asm_rewrite_tac(@list.List([thm_store.get("divstep_mat"), thm_store.get("DIVSTEP_F"), thm_store.get("DIVSTEP_G"), thm_store.get("IMAT_I"), @trivia.thm("I_THM"), @int.thm("INT_POW"), @int.thm("INT_MUL_LID")]))
  let t184 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t202 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.replicate_tac(3, @tactics.gen_tac), t184), @tactics.disch_tac), @nums.induct_tac), t185), t186), @class.cond_cases_tac), t187), t188), t189), t190), t191), t192), t194), @tactics.ap_term_tac), t195), t196), t197), t198), t199), t200), t201), @int.int_arith_tac)
  thm_store.set("DIVSTEP_MAT", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ n : Num, rem(f, int_of_num(2)) == int_of_num(1) → imat_vmul(divstep_mat(n, (d, f, g)), vector([f, g])) == vector([pow(int_of_num(2), n) * divstep_f(n, (d, f, g)), pow(int_of_num(2), n) * divstep_g(n, (d, f, g))])"), t202))
}

///|
/// DIVSTEP_MAT_BOUNDS
fn step_32() -> Unit raise {
  let t213 = @simp.rewrite_tac(@list.List([@int.thm("INT_POW")]))
  let t211 = @bool.spec(@term_syntax.parse_term("divstep_g((n : Num), (t : (Int, Int, Int)))"), @int.thm("INT_REM_2_CASES"))
  let t212 = @tactics.disj_cases_then(fn(x208 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s209 = @tactics.subst1_tac(x208)
    fn(x210 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s209(x210)
    }
  })(t211)
  let t207 = @simp.asm_simp_tac(@list.List([thm_store.get("imat_mul"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), thm_store.get("ISUM_2"), thm_store.get("VECTOR_2")]))
  let t206 = @tactics.conv_tac(@int.int_reduce_conv)
  let t205 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t204 = @simp.asm_rewrite_tac(@list.List([thm_store.get("divstep_mat"), thm_store.get("imat_I")]))
  let t214 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x203 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x203
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")])), @tactics.gen_tac), @nums.induct_tac), t204), t205), t206), @class.cond_cases_tac), t207), t212), t213), @int.asm_int_arith_tac)
  thm_store.set("DIVSTEP_MAT_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ t : (Int, Int, Int), -pow(int_of_num(2), n) < op_dollar(op_dollar(divstep_mat(n, t), 1), 1) && op_dollar(op_dollar(divstep_mat(n, t), 1), 1) <= pow(int_of_num(2), n) && -pow(int_of_num(2), n) < op_dollar(op_dollar(divstep_mat(n, t), 1), 2) && op_dollar(op_dollar(divstep_mat(n, t), 1), 2) <= pow(int_of_num(2), n) && -pow(int_of_num(2), n) < op_dollar(op_dollar(divstep_mat(n, t), 2), 1) && op_dollar(op_dollar(divstep_mat(n, t), 2), 1) <= pow(int_of_num(2), n) && -pow(int_of_num(2), n) < op_dollar(op_dollar(divstep_mat(n, t), 2), 2) && op_dollar(op_dollar(divstep_mat(n, t), 2), 2) <= pow(int_of_num(2), n)"), t214))
}

///|
/// DIVSTEP_MAT_ABS_BOUNDS
fn step_33() -> Unit raise {
  let t225 = @simp.rewrite_tac(@list.List([@int.thm("INT_POW")]))
  let t223 = @bool.spec(@term_syntax.parse_term("divstep_g((n : Num), (t : (Int, Int, Int)))"), @int.thm("INT_REM_2_CASES"))
  let t224 = @tactics.disj_cases_then(fn(x220 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s221 = @tactics.subst1_tac(x220)
    fn(x222 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s221(x222)
    }
  })(t223)
  let t219 = @simp.asm_simp_tac(@list.List([thm_store.get("imat_mul"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH"), thm_store.get("ISUM_2"), thm_store.get("VECTOR_2")]))
  let t218 = @tactics.conv_tac(@int.int_reduce_conv)
  let t217 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t216 = @simp.asm_rewrite_tac(@list.List([thm_store.get("divstep_mat"), thm_store.get("imat_I")]))
  let t226 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x215 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x215
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")])), @tactics.gen_tac), @nums.induct_tac), t216), t217), t218), @class.cond_cases_tac), t219), t224), t225), @int.asm_int_arith_tac)
  thm_store.set("DIVSTEP_MAT_ABS_BOUNDS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ t : (Int, Int, Int), -pow(int_of_num(2), n) < op_dollar(op_dollar(divstep_mat(n, t), 1), 1) && op_dollar(op_dollar(divstep_mat(n, t), 1), 1) <= pow(int_of_num(2), n) && -pow(int_of_num(2), n) < op_dollar(op_dollar(divstep_mat(n, t), 1), 2) && op_dollar(op_dollar(divstep_mat(n, t), 1), 2) <= pow(int_of_num(2), n) && -pow(int_of_num(2), n) < op_dollar(op_dollar(divstep_mat(n, t), 2), 1) && op_dollar(op_dollar(divstep_mat(n, t), 2), 1) <= pow(int_of_num(2), n) && -pow(int_of_num(2), n) < op_dollar(op_dollar(divstep_mat(n, t), 2), 2) && op_dollar(op_dollar(divstep_mat(n, t), 2), 2) <= pow(int_of_num(2), n) && abs(op_dollar(op_dollar(divstep_mat(n, t), 1), 1)) + abs(op_dollar(op_dollar(divstep_mat(n, t), 1), 2)) <= pow(int_of_num(2), n) && abs(op_dollar(op_dollar(divstep_mat(n, t), 2), 1)) + abs(op_dollar(op_dollar(divstep_mat(n, t), 2), 2)) <= pow(int_of_num(2), n)"), t226))
}

///|
/// DIVSTEP_MAT_ADD
fn step_34() -> Unit raise {
  let t229 = @simp.asm_rewrite_tac(@list.List([thm_store.get("IMAT_MUL_LID"), thm_store.get("IMAT_MUL_ASSOC")]))
  let t228 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_CLAUSES"), thm_store.get("divstep_mat"), thm_store.get("DIVSTEP_DFG_ADD"), thm_store.get("IMAT_MUL_LID")]))
  let t227 = @term_syntax.parse_term("(m : Num)")
  let t230 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.spec_tac(@term_syntax.parse_term("(m : Num)"), t227), @nums.induct_tac), t228), @class.cond_cases_tac), t229)
  thm_store.set("DIVSTEP_MAT_ADD", @tactics.prove(@term_syntax.parse_term("divstep_mat((m : Num) + (n : Num), (t : (Int, Int, Int))) == imat_mul(divstep_mat(m, (divstep_d(n, t), divstep_f(n, t), divstep_g(n, t))), divstep_mat(n, t))"), t230))
}

///|
/// DIVSTEP_MAT_DIAGONAL
fn step_35() -> Unit raise {
  let t234 = @simp.asm_simp_tac(@list.List([thm_store.get("imat_mul"), thm_store.get("VECTOR_2"), thm_store.get("ISUM_2"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t233 = @tactics.conv_tac(@int.int_reduce_conv)
  let t232 = @simp.simp_tac(@list.List([thm_store.get("DIVSTEP_G_ZERO")]))
  let t231 = @simp.asm_simp_tac(@list.List([thm_store.get("divstep_mat"), thm_store.get("imat_I"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @calc_num.thm("ARITH")]))
  let t235 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t231), t232), t233), t234), @int.int_arith_tac)
  thm_store.set("DIVSTEP_MAT_DIAGONAL", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ n : Num, op_dollar(op_dollar(divstep_mat(n, (d, f, int_of_num(0))), 1), 2) == int_of_num(0) && op_dollar(op_dollar(divstep_mat(n, (d, f, int_of_num(0))), 2), 1) == int_of_num(0)"), t235))
}

///|
/// DIVSTEP_MAT_DIAGONAL_1
fn step_36() -> Unit raise {
  let t236 = @meson.meson_tac(@list.List([thm_store.get("DIVSTEP_MAT_DIAGONAL")]))
  thm_store.set("DIVSTEP_MAT_DIAGONAL_1", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ n : Num, g == int_of_num(0) → op_dollar(op_dollar(divstep_mat(n, (d, f, g)), 1), 2) == int_of_num(0)"), t236))
}

///|
/// DIVSTEP_MAT_DIAGONAL_2
fn step_37() -> Unit raise {
  let t237 = @meson.meson_tac(@list.List([thm_store.get("DIVSTEP_MAT_DIAGONAL")]))
  thm_store.set("DIVSTEP_MAT_DIAGONAL_2", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ n : Num, g == int_of_num(0) → op_dollar(op_dollar(divstep_mat(n, (d, f, g)), 2), 1) == int_of_num(0)"), t237))
}

///|
/// DIVSTEP_CONGRUENCE
fn step_38() -> Unit raise {
  let t289 = @tactics.conv_tac(@int.integer_rule)
  let t288 = @tactics.pop_assum_list(fn(x287 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x285 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s282 = @tactics.mp_tac(x281)
        fn(x283 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s282(x283)
        }
      })(((x284 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x284))(x285))
    })((fn(x286 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] {
      @lib.rev(x286)
    })(x287))
  })
  let t280 = @tactics.try_tac(@tactics.match_mp_tac(@int.thm("INT_CONG_DIV2")))
  let t279 = @tactics.repeat_tac(@tactics.conj_tac)
  let t278 = @simp.asm_rewrite_tac(@list.List([]))
  let t277 = @simp.asm_rewrite_tac(@list.List([]))
  let t274 = @drule.match_mp(@int.integer_rule(@term_syntax.parse_term("op_eq_eq((a : Int), (b : Int), mod((c : Int) * (d : Int))) → op_eq_eq(a, b, mod(c))")))
  let t272 = @simp.rewrite_rule(@list.List([@equal.gsym(@int.thm("INT_REM_EQ"))]))
  let t276 = @tactics.first_assum(@tactics.conjuncts_then(fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x273 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x269 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s270 = @tactics.subst1_tac(x269)
        fn(x271 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s270(x271)
        }
      })(t272(x273))
    })(t274(x275))
  }))
  let t268 = @tactics.replicate_tac(2, @tactics.disch_then(@tactics.conjuncts_then2(fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s263 = @tactics.assume_tac(x262)
    fn(x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s263(x264)
    }
  }, fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s266 = @tactics.mp_tac(x265)
    fn(x267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s266(x267)
    }
  })))
  let t261 = @list.List([@int.asm_arith_tac, @simp.rewrite_tac(@list.List([@int.thm("INT_POW")]))])
  let t260 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) - (n : Num) == SUC(m - SUC(n))"), fn(x257 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s258 = @tactics.subst1_tac(x257)
    fn(x259 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s258(x259)
    }
  })
  let t256 = @simp.asm_rewrite_tac(@list.List([]))
  let t253 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) <= (m : Num) → n <= m")))
  let t255 = @tactics.first_assum(fn(x254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x250 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s251 = @tactics.assume_tac(x250)
      fn(x252 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s251(x252)
      }
    })(t253(x254))
  })
  let t249 = @tactics.first_x_assum(fn(x248 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s242 = @tactics.mp_tac(x241)
      fn(x243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s242(x243)
      }
    })(((x247 : @kernel.Thm) => @lib.check(fn(x246 : @kernel.Thm) -> Bool {
      (fn(x244 : @kernel.Term) -> Bool {
        @basics.is_imp(x244)
      })((fn(x245 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x245)
      })(x246))
    }, x247))(x248))
  })
  let t240 = @simp.asm_rewrite_tac(@list.List([thm_store.get("divstep_mat"), thm_store.get("DIVSTEP_D"), thm_store.get("DIVSTEP_F"), thm_store.get("DIVSTEP_G"), @arith.thm("SUB_0")]))
  let t239 = @tactics.repeat_tac(@tactics.disch_tac)
  let t238 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t290 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.replicate_tac(6, @tactics.gen_tac), t238), t239), @nums.induct_tac), t240), @tactics.disch_tac), t249), t255), t256), t260), t261), t268), @tactics.disch_tac), t276), t277), @class.cond_cases_tac), t278), t279), t280), t288), t289)
  thm_store.set("DIVSTEP_CONGRUENCE", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ f' : Int, ∀ g' : Int, ∀ n : Num, op_eq_eq(f, f', mod(pow(int_of_num(2), m))) && op_eq_eq(g, g', mod(pow(int_of_num(2), m))) && n <= m → divstep_d(n, (d, f, g)) == divstep_d(n, (d, f', g')) && divstep_mat(n, (d, f, g)) == divstep_mat(n, (d, f', g')) && op_eq_eq(divstep_f(n, (d, f, g)), divstep_f(n, (d, f', g')), mod(pow(int_of_num(2), m - n))) && op_eq_eq(divstep_g(n, (d, f, g)), divstep_g(n, (d, f', g')), mod(pow(int_of_num(2), m - n)))"), t290))
}

///|
/// DIVSTEP_D_CONGRUENCE
fn step_39() -> Unit raise {
  let t291 = @meson.meson_tac(@list.List([thm_store.get("DIVSTEP_CONGRUENCE"), @arith.thm("LE_REFL")]))
  thm_store.set("DIVSTEP_D_CONGRUENCE", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ f' : Int, ∀ g' : Int, ∀ n : Num, op_eq_eq(f, f', mod(pow(int_of_num(2), n))) && op_eq_eq(g, g', mod(pow(int_of_num(2), n))) → divstep_d(n, (d, f, g)) == divstep_d(n, (d, f', g'))"), t291))
}

///|
/// DIVSTEP_D_CONGRUENCE_GEN
fn step_40() -> Unit raise {
  let t292 = @meson.meson_tac(@list.List([thm_store.get("DIVSTEP_CONGRUENCE"), @arith.thm("LE_REFL")]))
  thm_store.set("DIVSTEP_D_CONGRUENCE_GEN", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ d' : Int, ∀ f' : Int, ∀ g' : Int, ∀ n : Num, d == d' && op_eq_eq(f, f', mod(pow(int_of_num(2), n))) && op_eq_eq(g, g', mod(pow(int_of_num(2), n))) → divstep_d(n, (d, f, g)) == divstep_d(n, (d', f', g'))"), t292))
}

///|
/// DIVSTEP_MAT_CONGRUENCE
fn step_41() -> Unit raise {
  let t293 = @meson.meson_tac(@list.List([thm_store.get("DIVSTEP_CONGRUENCE"), @arith.thm("LE_REFL")]))
  thm_store.set("DIVSTEP_MAT_CONGRUENCE", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ f' : Int, ∀ g' : Int, ∀ n : Num, op_eq_eq(f, f', mod(pow(int_of_num(2), n))) && op_eq_eq(g, g', mod(pow(int_of_num(2), n))) → divstep_mat(n, (d, f, g)) == divstep_mat(n, (d, f', g'))"), t293))
}

///|
/// DIVSTEP_MAT_CONGRUENCE_GEN
fn step_42() -> Unit raise {
  let t294 = @meson.meson_tac(@list.List([thm_store.get("DIVSTEP_CONGRUENCE"), @arith.thm("LE_REFL")]))
  thm_store.set("DIVSTEP_MAT_CONGRUENCE_GEN", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ d' : Int, ∀ f' : Int, ∀ g' : Int, ∀ n : Num, d == d' && op_eq_eq(f, f', mod(pow(int_of_num(2), n))) && op_eq_eq(g, g', mod(pow(int_of_num(2), n))) → divstep_mat(n, (d, f, g)) == divstep_mat(n, (d', f', g'))"), t294))
}

///|
/// DIVSTEP_D_MOD
fn step_43() -> Unit raise {
  let t299 = @simp.asm_simp_tac(@list.List([@integer.thm("INT_DIVIDES_POW_LE_IMP")]))
  let t298 = @simp.asm_rewrite_tac(@list.List([@int.thm("INT_CONG_LREM"), @integer.thm("INT_CONG_REFL")]))
  let t297 = @tactics.exists_tac(@term_syntax.parse_term("pow(int_of_num(2), (n : Num))"))
  let t296 = @tactics.match_mp_tac(@int.integer_rule(@term_syntax.parse_term("∀ m : Int, op_eq_eq((x : Int), (y : Int), mod(m)) && divides((n : Int), m) → op_eq_eq(x, y, mod(n))")))
  let t295 = @tactics.match_mp_tac(thm_store.get("DIVSTEP_D_CONGRUENCE"))
  let t300 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t295), @tactics.conj_tac), t296), t297), t298), t299)
  thm_store.set("DIVSTEP_D_MOD", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, m <= n → divstep_d(m, (d, rem(f, pow(int_of_num(2), n)), rem(g, pow(int_of_num(2), n)))) == divstep_d(m, (d, f, g))"), t300))
}

///|
/// DIVSTEP_MAT_MOD
fn step_44() -> Unit raise {
  let t305 = @simp.asm_simp_tac(@list.List([@integer.thm("INT_DIVIDES_POW_LE_IMP")]))
  let t304 = @simp.asm_rewrite_tac(@list.List([@int.thm("INT_CONG_LREM"), @integer.thm("INT_CONG_REFL")]))
  let t303 = @tactics.exists_tac(@term_syntax.parse_term("pow(int_of_num(2), (n : Num))"))
  let t302 = @tactics.match_mp_tac(@int.integer_rule(@term_syntax.parse_term("∀ m : Int, op_eq_eq((x : Int), (y : Int), mod(m)) && divides((n : Int), m) → op_eq_eq(x, y, mod(n))")))
  let t301 = @tactics.match_mp_tac(thm_store.get("DIVSTEP_MAT_CONGRUENCE"))
  let t306 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t301), @tactics.conj_tac), t302), t303), t304), t305)
  thm_store.set("DIVSTEP_MAT_MOD", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, m <= n → divstep_mat(m, (d, rem(f, pow(int_of_num(2), n)), rem(g, pow(int_of_num(2), n)))) == divstep_mat(m, (d, f, g))"), t306))
}

///|
/// DIVSTEP_D_NEG, DIVSTEP_MAT_NEG, DIVSTEP_F_NEG, DIVSTEP_G_NEG
fn step_45() -> Unit raise {
  let t322 = @tactics.conv_tac(@int.int_reduce_conv)
  let t321 = @simp.asm_simp_tac(@list.List([@int.thm("INT_REM_REM"), thm_store.get("DIVSTEP_F_ODD")]))
  let t320 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct1(@int.thm("INT_REM_2_DIVIDES")))]))
  let t319 = @simp.rewrite_tac(@list.List([@int.thm("INT_2_DIVIDES_ADD"), @int.thm("INT_2_DIVIDES_SUB"), @int.thm("INT_2_DIVIDES_MUL")]))
  let t318 = @simp.rewrite_tac(@list.List([@int.thm("INT_REM_2_DIVIDES")]))
  let t317 = @simp.asm_rewrite_tac(@list.List([@int.thm("INT_DIV_LNEG")]))
  let t316 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("-(x : Int) + (y : Int) * -(z : Int) == -(x + y * z)"))]))
  let t315 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("-(x : Int) - -(y : Int) == -(x - y)"))]))
  let t314 = @simp.asm_rewrite_tac(@list.List([]))
  let t313 = @simp.rewrite_tac(@list.List([@int.thm("INT_REM_2_NEG")]))
  let t312 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIVSTEP_D"), thm_store.get("DIVSTEP_F"), thm_store.get("DIVSTEP_G"), thm_store.get("divstep_mat")]))
  let t311 = @simp.asm_rewrite_tac(@list.List([]))
  let t310 = @class.asm_cases_tac(@term_syntax.parse_term("rem((f : Int), int_of_num(2)) == int_of_num(1)"))
  let t309 = @tactics.replicate_tac(3, @tactics.then_tac(@simp.gen_rewrite_tac(fn(x308 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x308
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")])), @tactics.gen_tac))
  let t323 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])), t309), t310), t311), @nums.induct_tac), t312), t313), @class.cond_cases_tac), t314), t315), t316), t317), t318), t319), t320), t321), t322)
  let t324 = (@term_syntax.parse_term("(∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, rem(f, int_of_num(2)) == int_of_num(1) → divstep_d(n, (d, -f, -g)) == divstep_d(n, (d, f, g))) && (∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, rem(f, int_of_num(2)) == int_of_num(1) → divstep_mat(n, (d, -f, -g)) == divstep_mat(n, (d, f, g))) && (∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, rem(f, int_of_num(2)) == int_of_num(1) → divstep_f(n, (d, -f, -g)) == -divstep_f(n, (d, f, g))) && (∀ n : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, rem(f, int_of_num(2)) == int_of_num(1) → divstep_g(n, (d, -f, -g)) == -divstep_g(n, (d, f, g)))"), t323)
  match @bool.conjuncts_rule((fn(x307 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x307.0, x307.1)
  })(t324)) {
    More(divstep_d_neg, tail=More(divstep_mat_neg, tail=More(divstep_f_neg, tail=More(divstep_g_neg, tail=Empty)))) => {
      thm_store.set("DIVSTEP_D_NEG", divstep_d_neg)
      thm_store.set("DIVSTEP_MAT_NEG", divstep_mat_neg)
      thm_store.set("DIVSTEP_F_NEG", divstep_f_neg)
      thm_store.set("DIVSTEP_G_NEG", divstep_g_neg)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:455:4")
  }
}

///|
/// DIVSTEP_CONGRUENCE_NEG
fn step_46() -> Unit raise {
  let t333 = @simp.asm_rewrite_tac(@list.List([@int.integer_rule(@term_syntax.parse_term("op_eq_eq(-(x : Int), (y : Int), mod((p : Int))) == op_eq_eq(x, -y, mod(p))"))]))
  let t332 = @simp.asm_simp_tac(@list.List([thm_store.get("DIVSTEP_D_NEG"), thm_store.get("DIVSTEP_MAT_NEG"), thm_store.get("DIVSTEP_F_NEG"), thm_store.get("DIVSTEP_G_NEG")]))
  let t325 = @term_syntax.parse_term("(n : Num)")
  let t326 = @term_syntax.parse_term("(g' : Int)")
  let t327 = @term_syntax.parse_term("(f' : Int)")
  let t328 = @term_syntax.parse_term("-(g : Int)")
  let t329 = @term_syntax.parse_term("-(f : Int)")
  let t330 = @term_syntax.parse_term("(d : Int)")
  let t331 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(m : Num)"), t330, t329, t328, t327, t326, t325]), thm_store.get("DIVSTEP_CONGRUENCE")))
  let t334 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t331), t332), t333)
  thm_store.set("DIVSTEP_CONGRUENCE_NEG", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ d : Int, ∀ f : Int, ∀ g : Int, ∀ f' : Int, ∀ g' : Int, ∀ n : Num, op_eq_eq(f, -f', mod(pow(int_of_num(2), m))) && op_eq_eq(g, -g', mod(pow(int_of_num(2), m))) && rem(f, int_of_num(2)) == int_of_num(1) && n <= m → divstep_d(n, (d, f, g)) == divstep_d(n, (d, f', g')) && divstep_mat(n, (d, f, g)) == divstep_mat(n, (d, f', g')) && op_eq_eq(divstep_f(n, (d, f, g)), -divstep_f(n, (d, f', g')), mod(pow(int_of_num(2), m - n))) && op_eq_eq(divstep_g(n, (d, f, g)), -divstep_g(n, (d, f', g')), mod(pow(int_of_num(2), m - n)))"), t334))
}

///|
/// hdivstep
fn step_47() -> Unit raise {
  thm_store.set("hdivstep", @pair.new_definition(@term_syntax.parse_term("(hdivstep : ((Int, Int, Int)) -> (Int, Int, Int))(((d : Int), (f : Int), (g : Int))) == (if d > int_of_num(0) && rem(g, int_of_num(2)) == int_of_num(1) { (int_of_num(2) - d, g, div(g - f, int_of_num(2))) } else { (int_of_num(2) + d, f, div(g + rem(g, int_of_num(2)) * f, int_of_num(2))) })")))
}

///|
/// HDIVSTEP_DIVSTEP
fn step_48() -> Unit raise {
  let t340 = @simp.rewrite_tac(@list.List([@equal.gsym(@int.thm("REAL_OF_INT_CLAUSES"))]))
  let t338 = @calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) + (x : Real) / real_of_num(2) == (y : Real) / real_of_num(2)) == (real_of_num(2) + x == y)"))
  let t339 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(1) - (x : Real) / real_of_num(2) == (y : Real) / real_of_num(2)) == (real_of_num(2) - x == y)")), t338]))
  let t337 = @simp.asm_rewrite_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t336 = @simp.rewrite_tac(@list.List([@int.thm("int_gt"), @int.thm("int_of_num_th")]))
  let t335 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) / real_of_num(2) > real_of_num(0)) == (x > real_of_num(0))"))]))
  let t341 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("hdivstep"), @divstep.thm("divstep")])), t335), t336), @class.cond_cases_tac), t337), @tactics.ap_thm_tac), @tactics.ap_term_tac), t339), t340)
  thm_store.set("HDIVSTEP_DIVSTEP", @tactics.prove(@term_syntax.parse_term("(hdivstep(((d : Int), (f : Int), (g : Int))) == ((d' : Int), (f' : Int), (g' : Int))) == (divstep((real_of_int(d) / real_of_num(2), f, g)) == (real_of_int(d') / real_of_num(2), f', g'))"), t341))
}

///|
/// HDIVSTEP_IDIVSTEP
fn step_49() -> Unit raise {
  let t346 = @tactics.conv_tac(@int.int_reduce_conv)
  let t345 = @simp.asm_rewrite_tac(@list.List([]))
  let t344 = @class.asm_cases_tac(@term_syntax.parse_term("(d : Int) == int_of_num(0)"))
  let t343 = @simp.rewrite_tac(@list.List([@int.int_arith(@term_syntax.parse_term("((d : Int) >= int_of_num(0)) == (d == int_of_num(0) || d > int_of_num(0))"))]))
  let t342 = @simp.rewrite_tac(@list.List([thm_store.get("idivstep"), thm_store.get("hdivstep")]))
  let t347 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t342), t343), t344), t345), t346)
  thm_store.set("HDIVSTEP_IDIVSTEP", @tactics.prove(@term_syntax.parse_term("∀ d : Int, ∀ f : Int, ∀ g : Int, rem(d, int_of_num(2)) == int_of_num(1) → hdivstep((d, f, g)) == idivstep((d, f, g))"), t347))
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
}
