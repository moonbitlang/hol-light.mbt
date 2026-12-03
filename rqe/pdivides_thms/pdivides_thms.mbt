// Translated from upstream Rqe/pdivides_thms.ml; edit this file directly.

///|
/// neg_odd_lem
fn step_1() -> Unit raise {
  let t6 = @tactics.first_assum(fn(x3 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4 = @tactics.match_accept_tac(x3)
    fn(x5 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4(x5)
    }
  })
  let t7 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(-(x : Real) == -(y : Real)) == (x == y)"))]))
  let t8 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("-(x : Real) * (y : Real) == -(x * y)"))]))
  let t9 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.not_odd())]))
  let t2 = @term_syntax.parse_term("(n : Num)")
  let t11 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Real)"), t2]), @calc_int.real_pow_neg()))
  let t12 = @simp.asm_rewrite_tac(@list.List([@realax.real_pow()]))
  let t13 = @meson.asm_meson_tac(@list.List([@nums.num_cases()]))
  let t14 = @rqe_tactics_ext.claim(@term_syntax.parse_term("∃ n' : Num, (n : Num) == SUC(n')"))
  let t15 = @meson.asm_meson_tac(@list.List([@arith.odd()]))
  let t16 = @rqe_tactics_ext.claim(@term_syntax.parse_term("!((n : Num) == 0)"))
  let t17 = @simp.asm_rewrite_tac(@list.List([@realax.real_pow()]))
  let t18 = @tactics.pop_assum(@tactics.disj_cases_tac)
  let t19 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.not_odd())]))
  let t1 = @term_syntax.parse_term("(n : Num)")
  let t20 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Real)"), t1]), @calc_int.real_pow_neg()))
  let t21 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(a : Real) < real_of_num(0) || a == real_of_num(0) || a > real_of_num(0)")))
  let t22 = @rqe_tactics_ext.claim(@term_syntax.parse_term("pow(-(a : Real), (n : Num)) == -pow(a, n)"))
  let t23 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) + -(y : Real) == -(x + y)"))]))
  let t24 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) * (y : Real) == -(x * y)"))]))
  let t25 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t24, t23, t22, t21, t20, t19, t18, t17, t16, t15, @tactics.strip_tac, t14, t13, @tactics.strip_tac, t12, @calc_rat.real_arith_tac, t11, t10, @tactics.strip_tac, t9, t8, t7, t6])
  neg_odd_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ n : Num, ∀ p : (_) -> Real, ∀ c : (_) -> Real, ∀ q : (_) -> Real, ∀ d : (_) -> Real, pow(a, n) * p((x : _)) == c(x) * q(x) + d(x) → ODD(n) → pow(-a, n) * p(x) == -c(x) * q(x) + -d(x)"), t25))
}

///|
let neg_odd_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("neg_odd_lem")

///|
/// `neg_odd_lem`
pub fn neg_odd_lem() -> @kernel.Thm {
  neg_odd_lem_c.get()
}

///|
/// mul_odd_lem
fn step_2() -> Unit raise {
  let t29 = @tactics.first_assum(fn(x26 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s27 = @tactics.match_accept_tac(x26)
    fn(x28 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s27(x28)
    }
  })
  let t30 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (x : Real) + a * (y : Real) == a * (x + y)"))]))
  let t31 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (x : Real) * (y : Real) == a * (x * y)"))]))
  let t32 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t31, t30, @tactics.ap_term_tac, t29])
  mul_odd_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ n : Num, ∀ p : (_) -> Real, ∀ c : (_) -> Real, ∀ q : (_) -> Real, ∀ d : (_) -> Real, pow(a, n) * p((x : _)) == c(x) * q(x) + d(x) → ODD(n) → a * pow(a, n) * p(x) == a * c(x) * q(x) + a * d(x)"), t32))
}

///|
let mul_odd_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mul_odd_lem")

///|
/// `mul_odd_lem`
pub fn mul_odd_lem() -> @kernel.Thm {
  mul_odd_lem_c.get()
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
