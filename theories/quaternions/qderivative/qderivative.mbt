// Translated from upstream Quaternions/qderivative.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Quaternions/qderivative")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// QUAT_HAS_DERIVATIVE_CONST
fn step_1() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@derivatives.thm("HAS_DERIVATIVE_CONST"), @equal.gsym(@quaternion.thm("QUAT_VEC_0"))]))
  thm_store.set("QUAT_HAS_DERIVATIVE_CONST", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, N]], ∀ p : Cart[Real, 4], has_derivative((q : Cart[Real, N]) => p, (q : Cart[Real, N]) => Hx(real_of_num(0)), net)"), t1))
}

///|
/// QUAT_HAS_DERIVATIVE_RMUL
fn step_2() -> Unit raise {
  let t2 = @simp.simp_tac(@list.List([@derivatives.thm("HAS_DERIVATIVE_LINEAR"), @quaternion.thm("LINEAR_QUAT_RMUL")]))
  thm_store.set("QUAT_HAS_DERIVATIVE_RMUL", @tactics.prove(@term_syntax.parse_term("∀ net : Net[Cart[Real, 4]], ∀ p : Cart[Real, 4], has_derivative((q : Cart[Real, 4]) => q * p, (q : Cart[Real, 4]) => q * p, net)"), t2))
}

///|
/// QUAT_HAS_DERIVATIVE_MUL_AT
fn step_3() -> Unit raise {
  let t4 = @simp.asm_rewrite_tac(@list.List([@derivatives.thm("HAS_DERIVATIVE_BILINEAR_AT"), @quaternion.thm("BILINEAR_QUAT_MUL")]))
  let t3 = @tactics.match_mp_tac(@derivatives.thm("HAS_DERIVATIVE_BILINEAR_AT"))
  let t5 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3), t4)
  thm_store.set("QUAT_HAS_DERIVATIVE_MUL_AT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 4]) -> Cart[Real, 4], ∀ f' : (Cart[Real, 4]) -> Cart[Real, 4], ∀ g : (Cart[Real, 4]) -> Cart[Real, 4], ∀ g' : (Cart[Real, 4]) -> Cart[Real, 4], ∀ q : Cart[Real, 4], has_derivative(f, f', at(q)) && has_derivative(g, g', at(q)) → has_derivative((x : Cart[Real, 4]) => f(x) * g(x), (x : Cart[Real, 4]) => f(q) * g'(x) + f'(x) * g(q), at(q))"), t5))
}

///|
/// QUAT_HAS_DERIVATIVE_MUL_WITHIN
fn step_4() -> Unit raise {
  let t7 = @simp.asm_rewrite_tac(@list.List([@derivatives.thm("HAS_DERIVATIVE_BILINEAR_WITHIN"), @quaternion.thm("BILINEAR_QUAT_MUL")]))
  let t6 = @tactics.match_mp_tac(@derivatives.thm("HAS_DERIVATIVE_BILINEAR_WITHIN"))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t6), t7)
  thm_store.set("QUAT_HAS_DERIVATIVE_MUL_WITHIN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, 4]) -> Cart[Real, 4], ∀ f' : (Cart[Real, 4]) -> Cart[Real, 4], ∀ g : (Cart[Real, 4]) -> Cart[Real, 4], ∀ g' : (Cart[Real, 4]) -> Cart[Real, 4], ∀ q : Cart[Real, 4], ∀ s : (Cart[Real, 4]) -> Bool, has_derivative(f, f', within(at(q), s)) && has_derivative(g, g', within(at(q), s)) → has_derivative((x : Cart[Real, 4]) => f(x) * g(x), (x : Cart[Real, 4]) => f(q) * g'(x) + f'(x) * g(q), within(at(q), s))"), t8))
}

///|
/// QUAT_HAS_DERIVATIVE_SQUARE
fn step_5() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([]))
  let t13 = @list.List([@simp.simp_tac(@list.List([@derivatives.thm("HAS_DERIVATIVE_BILINEAR_AT"), @derivatives.thm("HAS_DERIVATIVE_ID"), @quaternion.thm("BILINEAR_QUAT_MUL")])), t12])
  let t14 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.subgoal_then(@term_syntax.parse_term("has_derivative((x : Cart[Real, 4]) => ((q : Cart[Real, 4]) => q)(x) * ((q : Cart[Real, 4]) => q)(x), (d : Cart[Real, 4]) => ((q : Cart[Real, 4]) => q)((q0 : Cart[Real, 4])) * ((q : Cart[Real, 4]) => q)(d) + ((q : Cart[Real, 4]) => q)(d) * ((q : Cart[Real, 4]) => q)(q0), at(q0))"), fn(x9 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s10 = @tactics.mp_tac(x9)
    fn(x11 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s10(x11)
    }
  })), t13)
  thm_store.set("QUAT_HAS_DERIVATIVE_SQUARE", @tactics.prove(@term_syntax.parse_term("∀ q0 : Cart[Real, 4], has_derivative((q : Cart[Real, 4]) => q * q, (q : Cart[Real, 4]) => q0 * q + q * q0, at(q0))"), t14))
}

///|
/// QUAT_HAS_DERIVATIVE_POW
fn step_6() -> Unit raise {
  let t34 = @simp.rewrite_tac(@list.List([]))
  let t31 = @drule.match_mp(@derivatives.thm("HAS_DERIVATIVE_BILINEAR_AT"))
  let t33 = @tactics.disch_then(fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s29 = @tactics.mp_tac(x28)
      fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s29(x30)
      }
    })(t31(x32))
  })
  let t27 = @tactics.hyp_tac(@quaternions_misc.mp_list_tac, "id ind_n")(@list.List([@quaternion.thm("BILINEAR_QUAT_MUL")]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.label_tac("id", @bool.ispec(@term_syntax.parse_term("at((q0 : Cart[Real, 4]))"), @derivatives.thm("HAS_DERIVATIVE_ID"))), t27), t33), t34)
  let t25 = @equal.gsym(@quaternion.thm("QUAT_MUL_ASSOC"))
  let t26 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) <= (n : Num) → SUC(n) - x == SUC(n - x)")), @quaternion.thm("quat_pow"), t25]))
  let t24 = @tactics.repeat_tac(@tactics.strip_tac)
  let t23 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @class.thm("FUN_EQ_THM")]))
  let t22 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t36 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.simp_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @equal.gsym(@quaternion.thm("VSUM_QUAT_LMUL"))]))), t22), t23), t24), t26), t35])
  let t21 = @tactics.subgoal_then(@term_syntax.parse_term("∀ q : Cart[Real, 4], vsum(op_dot_dot(1, (n : Num)), (i : Num) => pow((q0 : Cart[Real, 4]), SUC(n) - i) * (q * pow(q0, i - 1))) == q0 * vsum(op_dot_dot(1, n), (i : Num) => pow(q0, n - i) * (q * pow(q0, i - 1)))"), fn(x19 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x19
    @simp.rewrite_tac(@list.List([th]))
  })
  let t17 = @int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) - 1 == n"))
  let t18 = @simp.rewrite_tac(@list.List([@quaternion.thm("quat_pow"), @vectors.thm("VSUM_CLAUSES_NUMSEG"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))")), @arith.thm("SUB_REFL"), @quaternion.thm("QUAT_MUL_LID"), t17]))
  let t15 = @tactics.match_accept_tac(thm_store.get("QUAT_HAS_DERIVATIVE_CONST"))
  let t16 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@quaternion.thm("quat_pow"), @iterate.numseg_conv(@term_syntax.parse_term("op_dot_dot(1, 0)")), @vectors.thm("VSUM_CLAUSES"), @quaternion.thm("QUAT_VEC_0")])), t15), @tactics.all_tac])
  let t37 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @quaternions_misc.induct_tac), t16), t18), t21), t36)
  thm_store.set("QUAT_HAS_DERIVATIVE_POW", @tactics.prove(@term_syntax.parse_term("∀ q0 : Cart[Real, 4], ∀ n : Num, has_derivative((q : Cart[Real, 4]) => pow(q, n), (q : Cart[Real, 4]) => vsum(op_dot_dot(1, n), (i : Num) => pow(q0, n - i) * (q * pow(q0, i - 1))), at(q0))"), t37))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
}
