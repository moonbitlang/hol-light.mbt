// Translated from upstream 100/div3.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/div3")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// EXP_10_CONG_3
fn step_1() -> Unit raise {
  let t5 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t4 = @simp.simp_tac(@list.List([@int.thm("CONG"), @calc_num.thm("ARITH")]))
  let t3 = @simp.asm_simp_tac(@list.List([@pocklington.thm("CONG_MULT"), @pocklington.thm("CONG_REFL")]))
  let t2 = @tactics.exists_tac(@term_syntax.parse_term("10 * 1"))
  let t1 = @tactics.match_mp_tac(@pocklington.thm("CONG_TRANS"))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.rewrite_tac(@list.List([@arith.thm("EXP"), @pocklington.thm("CONG_REFL")]))), t1), t2), @tactics.conj_tac), t3), t4), t5)
  thm_store.set("EXP_10_CONG_3", @tactics.prove(@term_syntax.parse_term("∀ n : Num, op_eq_eq(EXP(10, n), 1, mod(3))"), t6))
}

///|
/// SUM_CONG_3
fn step_2() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([@pocklington.thm("CONG_REFL"), thm_store.get("EXP_10_CONG_3")]))
  let t16 = @tactics.match_mp_tac(@pocklington.thm("CONG_MULT"))
  let t15 = @simp.gen_rewrite_tac(fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s13 = @equal.land_conv(x12)
    fn(x14 : @kernel.Term) -> @kernel.Thm raise {
      s13(x14)
    }
  }, @list.List([@int.arith_rule(@term_syntax.parse_term("(d : Num) == 1 * d"))]))
  let t11 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @tactics.match_mp_tac(@pocklington.thm("CONG_ADD"))
  let t9 = @simp.rewrite_tac(@list.List([@arith.thm("LE_0")]))
  let t8 = @list.List([@simp.rewrite_tac(@list.List([@arith.thm("EXP"), @arith.thm("MULT_CLAUSES"), @pocklington.thm("CONG_REFL")])), @tactics.all_tac])
  let t7 = @simp.rewrite_tac(@list.List([@iterate.thm("NSUM_CLAUSES_NUMSEG")]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t7), t8), t9), t10), t11), t15), t16), t17)
  thm_store.set("SUM_CONG_3", @tactics.prove(@term_syntax.parse_term("∀ d : (Num) -> Num, ∀ n : Num, op_eq_eq(nsum(op_dot_dot(0, n), (i : Num) => EXP(10, i) * d(i)), nsum(op_dot_dot(0, n), (i : Num) => d(i)), mod(3))"), t18))
}

///|
/// DIVISIBILITY_BY_3
fn step_3() -> Unit raise {
  let t19 = @simp.rewrite_tac(@list.List([thm_store.get("SUM_CONG_3")]))
  let t20 = @tactics.then_tac(@tactics.match_mp_tac(@pocklington.thm("CONG_DIVIDES")), t19)
  thm_store.set("DIVISIBILITY_BY_3", @tactics.prove(@term_syntax.parse_term("divides(3, nsum(op_dot_dot(0, (n : Num)), (i : Num) => EXP(10, i) * (d : (Num) -> Num)(i))) == divides(3, nsum(op_dot_dot(0, n), (i : Num) => d(i)))"), t20))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
}
