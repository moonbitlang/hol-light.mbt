// Translated from upstream 100/triangular.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/triangular")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// 100/triangular.ml:7
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// triangle
fn step_2() -> Unit raise {
  thm_store.set("triangle", @pair.new_definition(@term_syntax.parse_term("(triangle : (Num) -> Num)((n : Num)) == DIV(n * (n + 1), 2)")))
}

///|
/// REAL_TRIANGLE
fn step_3() -> Unit raise {
  let t9 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH")]))
  let t8 = @tactics.match_mp_tac(@arith.thm("DIV_MULT"))
  let t7 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EVEN_EXISTS")])), @tactics.strip_tac), t7), @tactics.ap_term_tac), t8), t9)
  let t6 = @tactics.conv_tac(@class.taut)
  let t11 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.thm("EVEN_MULT"), @arith.thm("EVEN_ADD"), @calc_num.thm("ARITH")])), t6), t10])
  let t5 = @tactics.subgoal_then(@term_syntax.parse_term("EVEN((n : Num) * (n + 1))"), fn(x2 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3 = @tactics.mp_tac(x2)
    fn(x4 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3(x4)
    }
  })
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("triangle"), @realax.thm("REAL_OF_NUM_MUL"), @realax.thm("REAL_OF_NUM_ADD"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t12 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (x : Real) == (y : Real) → x == y / real_of_num(2)"))), t1), t5), t11)
  thm_store.set("REAL_TRIANGLE", @tactics.prove(@term_syntax.parse_term("real_of_num(triangle((n : Num))) == real_of_num(n) * (real_of_num(n) + real_of_num(1)) / real_of_num(2)"), t12))
}

///|
/// TRIANGLE_FINITE_SUM
fn step_4() -> Unit raise {
  let t15 = @tactics.conv_tac(@calc_rat.real_field)
  let t14 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_TRIANGLE"), @equal.gsym(@real.thm("REAL_OF_NUM_SUC"))]))
  let t13 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t16 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@nums.induct_tac, @simp.asm_rewrite_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @calc_num.thm("ARITH_EQ"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))), t13), t14), t15)
  thm_store.set("TRIANGLE_FINITE_SUM", @tactics.prove(@term_syntax.parse_term("∀ n : Num, sum(op_dot_dot(1, n), (k : Num) => real_of_num(1) / real_of_num(triangle(k))) == real_of_num(2) - real_of_num(2) / (real_of_num(n) + real_of_num(1))"), t16))
}

///|
/// TRIANGLE_CONVERGES
fn step_5() -> Unit raise {
  let t38 = @tactics.pop_assum_list(fn(x37 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s34 = @tactics.mp_tac(x33)
      fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s34(x35)
      }
    })(((x36 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x36))(x37))
  })
  let t32 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @realax.thm("REAL_OF_NUM_MUL"), @realax.thm("REAL_OF_NUM_LE")]))
  let t31 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs(real_of_num((n : Num)) + real_of_num(1)) == real_of_num(n) + real_of_num(1)"))]))
  let t30 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_RDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t29 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t28 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_INV_DIV"))]))
  let t27 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_ABS_DIV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t26 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num((N : Num)))"))
  let t25 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t24 = @simp.rewrite_tac(@list.List([thm_store.get("TRIANGLE_FINITE_SUM"), @calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real) - (y : Real) - x) == abs(y)"))]))
  let t23 = @tactics.repeat_tac(@tactics.strip_tac)
  let t22 = @simp.rewrite_tac(@list.List([@arith.thm("GE")]))
  let t21 = @tactics.exists_tac(@term_syntax.parse_term("2 * (N : Num) + 1"))
  let t20 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(N : Num)"))(@tactics.strip_assume_tac))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.gen_rewrite_tac(fn(x17 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s18 = @equal.land_conv(x17)
    fn(x19 : @kernel.Term) -> @kernel.Thm raise {
      s18(x19)
    }
  }, @list.List([@real.thm("REAL_ARCH_INV")]))), t20), t21), t22), t23), t24), t25), t26), t27), t28), t29), t30), t31), t32), t38), @int.arith_tac)
  thm_store.set("TRIANGLE_CONVERGES", @tactics.prove(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, n >= N → abs(sum(op_dot_dot(1, n), (k : Num) => real_of_num(1) / real_of_num(triangle(k))) - real_of_num(2)) < e)"), t39))
}

///|
/// 100/triangular.ml:66
fn step_6() -> Unit raise {
  @preterm.override_interface("-->", @term_syntax.parse_term("tends_num_real"))
}

///|
/// TRIANGLE_CONVERGES'
fn step_7() -> Unit raise {
  let t40 = @simp.rewrite_tac(@list.List([@analysis.thm("SEQ"), thm_store.get("TRIANGLE_CONVERGES")]))
  thm_store.set("TRIANGLE_CONVERGES'", @tactics.prove(@term_syntax.parse_term("tends_num_real((n : Num) => sum(op_dot_dot(1, n), (k : Num) => real_of_num(1) / real_of_num(triangle(k))), real_of_num(2))"), t40))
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
}
