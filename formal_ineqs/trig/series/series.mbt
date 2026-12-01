// Translated from upstream Formal_ineqs/trig/series.hl; edit this file directly.

///|
/// Formal_ineqs/trig/series.hl:17
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// abs_neg_pow
fn step_2() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([@real.real_abs_pow(), @calc_int.real_abs_neg()]))
  abs_neg_pow_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, abs(pow(-x, n)) == pow(abs(x), n)"), t1))
}

///|
let abs_neg_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("abs_neg_pow")

///|
/// `Series.abs_neg_pow`
pub fn abs_neg_pow() -> @kernel.Thm {
  abs_neg_pow_c.get()
}

///|
/// abs_neg_one_pow
fn step_3() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([abs_neg_pow(), @calc_rat.real_arith(@term_syntax.parse_term("abs(real_of_num(1)) == real_of_num(1)")), @real.real_pow_one()]))
  abs_neg_one_pow_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, abs(pow(-real_of_num(1), n)) == real_of_num(1)"), t2))
}

///|
let abs_neg_one_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("abs_neg_one_pow")

///|
/// `Series.abs_neg_one_pow`
pub fn abs_neg_one_pow() -> @kernel.Thm {
  abs_neg_one_pow_c.get()
}

///|
/// real_infsum_offset
fn step_4() -> Unit raise {
  let t25 = @drule.match_mp(@realanalysis.real_infsum_unique())
  let t27 = @tactics.disch_then(fn(x26 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x22 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s23 = @tactics.mp_tac(x22)
      fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s23(x24)
      }
    })(t25(x26))
  })
  let t20 = @int.arith_rule(@term_syntax.parse_term("(k : Num) + 1 - 1 == k"))
  let t21 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((m : Num) < (k : Num) + 1) == (m <= k)")), t20]))
  let t16 = @term_syntax.parse_term("(k : Num) + 1")
  let t17 = @term_syntax.parse_term("(m : Num)")
  let t18 = @term_syntax.parse_term("(l : Real)")
  let t19 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t18, t17, t16]), @realanalysis.real_sums_offset()))
  let t15 = @simp.asm_simp_tac(@list.List([@realanalysis.real_infsum_unique()]))
  let t14 = @tactics.repeat_tac(@tactics.strip_tac)
  let t13 = @simp.rewrite_tac(@list.List([@realanalysis.real_summable()]))
  let t12 = @tactics.undisch_tac(@term_syntax.parse_term("real_summable(from((m : Num)), (f : (Num) -> Real))"))
  let t9 = @drule.match_mp(@realanalysis.real_summable_from_elsewhere())
  let t6 = @term_syntax.parse_term("(k : Num) + 1")
  let t11 = @tactics.first_assum(fn(x10 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s4 = @tactics.mp_tac(x3)
        fn(x5 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s4(x5)
        }
      })(((x7 : @kernel.Thm) => @bool.spec(t6, x7))(x8))
    })(t9(x10))
  })
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t11), t12), t13), t14), t15), t19), t21), t27), @calc_rat.real_arith_tac)
  real_infsum_offset_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ k : Num, ∀ f : (Num) -> Real, real_summable(from(m), f) && m <= k → real_infsum(from(m), f) == sum(op_dot_dot(m, k), f) + real_infsum(from(k + 1), f)"), t28))
}

///|
let real_infsum_offset_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_infsum_offset")

///|
/// `Series.real_infsum_offset`
pub fn real_infsum_offset() -> @kernel.Thm {
  real_infsum_offset_c.get()
}

///|
/// real_infsum_offset_alt
fn step_5() -> Unit raise {
  let t33 = @simp.asm_rewrite_tac(@list.List([]))
  let t32 = @tactics.match_mp_tac(real_infsum_offset())
  let t31 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(t : Num) + 1 - 1 == t"))]))
  let t30 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(k : Num) - 1")), @int.asm_arith_tac), @tactics.all_tac])
  let t29 = @tactics.subgoal_then(@term_syntax.parse_term("∃ t : Num, (k : Num) == t + 1 && (m : Num) <= t"), @tactics.strip_assume_tac)
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t29), t30), t31), t32), t33)
  real_infsum_offset_alt_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ k : Num, ∀ f : (Num) -> Real, real_summable(from(m), f) && m < k → real_infsum(from(m), f) == sum(op_dot_dot(m, k - 1), f) + real_infsum(from(k), f)"), t34))
}

///|
let real_infsum_offset_alt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_infsum_offset_alt")

///|
/// `Series.real_infsum_offset_alt`
pub fn real_infsum_offset_alt() -> @kernel.Thm {
  real_infsum_offset_alt_c.get()
}

///|
/// power_series_simple_bound
fn step_6() -> Unit raise {
  let t58 = @simp.asm_rewrite_tac(@list.List([]))
  let t57 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t56 = @simp.rewrite_tac(@list.List([@misc.in_from()]))
  let t55 = @tactics.pop_assum(fn(x52 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s53 = @tactics.mp_tac(x52)
    fn(x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s53(x54)
    }
  })
  let t51 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.match_mp_tac(@real.real_pow_le()), @calc_rat.real_arith_tac)])
  let t50 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t49 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_pow()]))
  let t46 = @simp.asm_rewrite_tac(@list.List([@real.real_abs_abs()]))
  let t45 = @tactics.match_mp_tac(@realanalysis.real_sums_gp())
  let t44 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_div())]))
  let t43 = @tactics.match_mp_tac(@realanalysis.real_series_lmul())
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_div()])), t43), t44), t45), t46)
  let t48 = @list.List([@simp.asm_simp_tac(@list.List([@realanalysis.real_sums_infsum()])), t47, @tactics.all_tac])
  let t42 = @tactics.repeat_tac(@tactics.strip_tac)
  let t39 = @term_syntax.parse_term("from((m : Num))")
  let t40 = @term_syntax.parse_term("(i : Num) => (u : Real) * pow(abs((x : Real)), i)")
  let t41 = @tactics.map_every(fn(x36 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s37 = @tactics.exists_tac(x36)
    fn(x38 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s37(x38)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num) => (a : (Num) -> Real)(i) * pow((x : Real), i)"), t40, t39]))
  let t35 = @tactics.match_mp_tac(@realanalysis.real_series_bound())
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t35), t41), t42), t48), t49), t50), @tactics.conj_tac), t51), t55), t56), @tactics.disch_tac), t57), t58)
  power_series_simple_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ u : Real, ∀ x : Real, ∀ m : Num, real_summable(from(m), (i : Num) => a(i) * pow(x, i)) && (∀ i : Num, m <= i → abs(a(i)) <= u) && abs(x) < real_of_num(1) → abs(real_infsum(from(m), (i : Num) => a(i) * pow(x, i))) <= u * (pow(abs(x), m) / (real_of_num(1) - abs(x)))"), t59))
}

///|
let power_series_simple_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_series_simple_bound")

///|
/// `Series.power_series_simple_bound`
pub fn power_series_simple_bound() -> @kernel.Thm {
  power_series_simple_bound_c.get()
}

///|
/// power_series_simple_bound2
fn step_7() -> Unit raise {
  let t67 = @simp.asm_simp_tac(@list.List([]))
  let t66 = @tactics.exists_tac(@term_syntax.parse_term("abs((a : (Num) -> Real)((i : Num)))"))
  let t65 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t64 = @simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()]))
  let t63 = @tactics.repeat_tac(@tactics.strip_tac)
  let t62 = @simp.rewrite_tac(@list.List([@arith.le()]))
  let t61 = @simp.asm_rewrite_tac(@list.List([]))
  let t60 = @tactics.match_mp_tac(power_series_simple_bound())
  let t68 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t60), t61), @nums.induct_tac), t62), t63), t64), t65), t66), t67)
  power_series_simple_bound2_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ m : Num, real_summable(from(m), (i : Num) => a(i) * pow(x, i)) && (∀ i : Num, m <= i → abs(a(SUC(i))) <= abs(a(i))) && abs(x) < real_of_num(1) → abs(real_infsum(from(m), (i : Num) => a(i) * pow(x, i))) <= abs(a(m)) * (pow(abs(x), m) / (real_of_num(1) - abs(x)))"), t68))
}

///|
let power_series_simple_bound2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_series_simple_bound2")

///|
/// `Series.power_series_simple_bound2`
pub fn power_series_simple_bound2() -> @kernel.Thm {
  power_series_simple_bound2_c.get()
}

///|
/// real_sums_simple_bound
fn step_8() -> Unit raise {
  let t92 = @simp.asm_rewrite_tac(@list.List([]))
  let t91 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t90 = @tactics.match_mp_tac(@realanalysis.real_summable_from_elsewhere())
  let t89 = @simp.asm_rewrite_tac(@list.List([]))
  let t88 = @tactics.match_mp_tac(power_series_simple_bound())
  let t87 = @tactics.disch_then(fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x85
    @simp.rewrite_tac(@list.List([th]))
  })
  let t84 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (s : Real) + (r : Real)) == (a - s == r)"))]))
  let t81 = @term_syntax.parse_term("(i : Num) => (a : (Num) -> Real)(i) * pow((x : Real), i)")
  let t82 = @term_syntax.parse_term("(m : Num)")
  let t83 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t82, t81]), real_infsum_offset_alt()))
  let t78 = @drule.match_mp(@realanalysis.real_infsum_unique())
  let t80 = @tactics.first_assum(fn(x79 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s76 = @tactics.assume_tac(x75)
      fn(x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s76(x77)
      }
    })(t78(x79))
  })
  let t72 = @drule.match_mp(@realanalysis.real_sums_summable())
  let t74 = @tactics.first_assum(fn(x73 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s70 = @tactics.assume_tac(x69)
      fn(x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s70(x71)
      }
    })(t72(x73))
  })
  let t93 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t74), t80), t83), t84), t87), t88), t89), t90), t91), t92)
  real_sums_simple_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ u : Real, ∀ t : Real, ∀ x : Real, ∀ n : Num, ∀ m : Num, real_sums((i : Num) => a(i) * pow(x, i), t, from(n)) && n < m && (∀ i : Num, m <= i → abs(a(i)) <= u) && abs(x) < real_of_num(1) → abs(t - sum(op_dot_dot(n, m - 1), (i : Num) => a(i) * pow(x, i))) <= u * (pow(abs(x), m) / (real_of_num(1) - abs(x)))"), t93))
}

///|
let real_sums_simple_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sums_simple_bound")

///|
/// `Series.real_sums_simple_bound`
pub fn real_sums_simple_bound() -> @kernel.Thm {
  real_sums_simple_bound_c.get()
}

///|
/// real_sums_simple_bound2
fn step_9() -> Unit raise {
  let t117 = @simp.asm_rewrite_tac(@list.List([]))
  let t116 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t115 = @tactics.match_mp_tac(@realanalysis.real_summable_from_elsewhere())
  let t114 = @simp.asm_rewrite_tac(@list.List([]))
  let t113 = @tactics.match_mp_tac(power_series_simple_bound2())
  let t112 = @tactics.disch_then(fn(x110 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x110
    @simp.rewrite_tac(@list.List([th]))
  })
  let t109 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (s : Real) + (r : Real)) == (a - s == r)"))]))
  let t106 = @term_syntax.parse_term("(i : Num) => (a : (Num) -> Real)(i) * pow((x : Real), i)")
  let t107 = @term_syntax.parse_term("(m : Num)")
  let t108 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t107, t106]), real_infsum_offset_alt()))
  let t103 = @drule.match_mp(@realanalysis.real_infsum_unique())
  let t105 = @tactics.first_assum(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s101 = @tactics.assume_tac(x100)
      fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s101(x102)
      }
    })(t103(x104))
  })
  let t97 = @drule.match_mp(@realanalysis.real_sums_summable())
  let t99 = @tactics.first_assum(fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x94 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s95 = @tactics.assume_tac(x94)
      fn(x96 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s95(x96)
      }
    })(t97(x98))
  })
  let t118 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t99), t105), t108), t109), t112), t113), t114), t115), t116), t117)
  real_sums_simple_bound2_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ t : Real, ∀ x : Real, ∀ n : Num, ∀ m : Num, real_sums((i : Num) => a(i) * pow(x, i), t, from(n)) && n < m && (∀ i : Num, m <= i → abs(a(SUC(i))) <= abs(a(i))) && abs(x) < real_of_num(1) → abs(t - sum(op_dot_dot(n, m - 1), (i : Num) => a(i) * pow(x, i))) <= abs(a(m)) * (pow(abs(x), m) / (real_of_num(1) - abs(x)))"), t118))
}

///|
let real_sums_simple_bound2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sums_simple_bound2")

///|
/// `Series.real_sums_simple_bound2`
pub fn real_sums_simple_bound2() -> @kernel.Thm {
  real_sums_simple_bound2_c.get()
}

///|
/// abs_sum_lemma_pos
fn step_10() -> Unit raise {
  let t119 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_mul_pos_le()])), @calc_rat.real_arith_tac)
  abs_sum_lemma_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, real_of_num(0) <= a * b → abs(a + b) == abs(a) + abs(b)"), t119))
}

///|
let abs_sum_lemma_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("abs_sum_lemma_pos")

///|
/// `Series.abs_sum_lemma_pos`
pub fn abs_sum_lemma_pos() -> @kernel.Thm {
  abs_sum_lemma_pos_c.get()
}

///|
/// abs_sum_lemma_neg
fn step_11() -> Unit raise {
  let t120 = @simp.rewrite_tac(@list.List([@real.real_mul_pos_le()]))
  let t121 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) * (b : Real) <= real_of_num(0)) == (real_of_num(0) <= -a * b)"))])), t120), @calc_rat.real_arith_tac)
  abs_sum_lemma_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, a * b <= real_of_num(0) → abs(a + b) == abs(abs(a) - abs(b))"), t121))
}

///|
let abs_sum_lemma_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("abs_sum_lemma_neg")

///|
/// `Series.abs_sum_lemma_neg`
pub fn abs_sum_lemma_neg() -> @kernel.Thm {
  abs_sum_lemma_neg_c.get()
}

///|
/// sign_mul_lemma
fn step_12() -> Unit raise {
  let t134 = @simp.rewrite_tac(@list.List([@real.real_mul_pos_le()]))
  let t133 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) * b * (x : Real) <= real_of_num(0)) == (real_of_num(0) <= -(b * b) * x)"))]))
  let t130 = @simp.rewrite_rule(@list.List([@equal.gsym(@real.real_lt_square())]))
  let t132 = @tactics.pop_assum(fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s128 = @tactics.mp_tac(x127)
      fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s128(x129)
      }
    })(t130(x131))
  })
  let t126 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) * (c : Real) * ((a : Real) * b) == b * b * (a * c)"))]))
  let t125 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_rzero()]))
  let t122 = @term_syntax.parse_term("real_of_num(0)")
  let t123 = @term_syntax.parse_term("(a : Real) * (b : Real)")
  let t124 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(b : Real) * (c : Real)"), t123, t122]), @real.real_le_lmul()))
  let t135 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t124), t125), t126), t132), t133), t134), @calc_rat.real_arith_tac)
  sign_mul_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, a * b <= real_of_num(0) && real_of_num(0) <= b * c && !(b == real_of_num(0)) → a * c <= real_of_num(0)"), t135))
}

///|
let sign_mul_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sign_mul_lemma")

///|
/// `Series.sign_mul_lemma`
pub fn sign_mul_lemma() -> @kernel.Thm {
  sign_mul_lemma_c.get()
}

///|
/// sum_bound_lemma
fn step_13() -> Unit raise {
  let t221 = @list.List([@simp.rewrite_tac(@list.List([@real.real_abs_refl(), @realarith.real_le_square()])), @tactics.all_tac])
  let t220 = @tactics.subgoal_then(@term_syntax.parse_term("abs((a : Real) * a) == a * a"), fn(x218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x218
    @simp.rewrite_tac(@list.List([th]))
  })
  let t217 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + (c : Real)) * a == a * a + c * a"))]))
  let t214 = @term_syntax.parse_term("abs((b : Real)) <= abs((a : Real))")
  let t215 = @tactics.map_every(fn(x211 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s212 = @tactics.undisch_tac(x211)
    fn(x213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s212(x213)
    }
  }, @list.List([@term_syntax.parse_term("abs((c : Real)) <= abs((b : Real))"), t214]))
  let t210 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t216 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul()])), t210), t215), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t209 = @tactics.subgoal_then(@term_syntax.parse_term("abs((a : Real) * (c : Real)) <= abs(a * a)"), fn(x206 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s207 = @tactics.mp_tac(x206)
    fn(x208 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s207(x208)
    }
  })
  let t203 = @term_syntax.parse_term("abs((b : Real)) <= abs((a : Real))")
  let t204 = @tactics.map_every(fn(x200 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s201 = @tactics.undisch_tac(x200)
    fn(x202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s201(x202)
    }
  }, @list.List([@term_syntax.parse_term("abs((c : Real)) <= abs((b : Real))"), t203]))
  let t199 = @simp.asm_simp_tac(@list.List([abs_sum_lemma_neg()]))
  let t197 = @simp.asm_rewrite_tac(@list.List([]))
  let t196 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a"))]))
  let t195 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real)"))
  let t198 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(sign_mul_lemma()), t195), t196), t197), @tactics.all_tac])
  let t205 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(a : Real) * (c : Real) <= real_of_num(0)"), fn(x192 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s193 = @tactics.assume_tac(x192)
    fn(x194 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s193(x194)
    }
  }), t198), t199), t204), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t191 = @simp.abbrev_tac(@term_syntax.parse_term("(c : Real) == sum(op_dot_dot((m : Num) + 1, (n : Num)), (f : (Num) -> Real))"))
  let t190 = @simp.abbrev_tac(@term_syntax.parse_term("(b : Real) == (f : (Num) -> Real)((m : Num) + 1)"))
  let t189 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == (f : (Num) -> Real)((m : Num))"))
  let t187 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_add_rid(), @realarith.real_le_square(), @realax.real_le_refl()]))
  let t185 = @simp.asm_rewrite_tac(@list.List([]))
  let t186 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs(sum(op_dot_dot((m : Num) + 1, (n : Num)), (f : (Num) -> Real))) <= abs(f(m + 1))")), t185), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t188 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("sum(op_dot_dot((m : Num) + 1, (n : Num)), (f : (Num) -> Real)) == real_of_num(0)"), fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s183 = @tactics.assume_tac(x182)
    fn(x184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s183(x184)
    }
  }), t186), t187), @tactics.all_tac])
  let t181 = @class.asm_cases_tac(@term_syntax.parse_term("(f : (Num) -> Real)((m : Num) + 1) == real_of_num(0)"))
  let t177 = @term_syntax.parse_term("(m : Num)")
  let t180 = @tactics.first_x_assum(fn(x179 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x174 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s175 = @tactics.mp_tac(x174)
      fn(x176 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s175(x176)
      }
    })(((x178 : @kernel.Thm) => @bool.spec(t177, x178))(x179))
  })
  let t173 = @simp.asm_rewrite_tac(@list.List([]))
  let t169 = @term_syntax.parse_term("(f : (Num) -> Real)")
  let t172 = @tactics.disch_then(fn(x171 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x166 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s167 = @tactics.mp_tac(x166)
      fn(x168 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s167(x168)
      }
    })(((x170 : @kernel.Thm) => @bool.spec(t169, x170))(x171))
  })
  let t165 = @simp.asm_rewrite_tac(@list.List([]))
  let t160 = @term_syntax.parse_term("(m : Num) + 1")
  let t161 = @list.List([@term_syntax.parse_term("(n : Num)"), t160])
  let t164 = @tactics.first_x_assum(fn(x163 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s158 = @tactics.mp_tac(x157)
      fn(x159 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s158(x159)
      }
    })(((x162 : @kernel.Thm) => @bool.specl(t161, x162))(x163))
  })
  let t156 = @simp.asm_simp_tac(@list.List([@iterate.sum_clauses_left()]))
  let t155 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(n : Num) - (m : Num) == SUC((t : Num))")), @int.arith_tac), @tactics.all_tac])
  let t154 = @tactics.subgoal_then(@term_syntax.parse_term("(m : Num) <= (n : Num) && n - (m + 1) == (t : Num)"), fn(x151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s152 = @tactics.assume_tac(x151)
    fn(x153 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s152(x153)
    }
  })
  let t149 = @simp.asm_rewrite_tac(@list.List([@iterate.sum_sing_numseg(), @realax.real_le_refl(), @realarith.real_le_square()]))
  let t147 = @simp.asm_simp_tac(@list.List([@iterate.sum_triv_numseg(), @real.real_abs_0(), @real.real_abs_pos(), @calc_int.real_mul_lzero(), @realax.real_le_refl()]))
  let t148 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(n : Num) - (m : Num) == 0")), @int.arith_tac), t147, @tactics.all_tac])
  let t150 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(n : Num) < (m : Num) || n == m"), @tactics.disj_cases_tac), t148), t149), @tactics.all_tac])
  let t146 = @tactics.repeat_tac(@tactics.first(@list.List([@tactics.gen_tac, @tactics.disch_tac])))
  let t143 = @term_syntax.parse_term("(t : Num)")
  let t144 = @term_syntax.parse_term("(n : Num)")
  let t145 = @tactics.map_every(fn(x141 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let tm = x141
    @tactics.spec_tac(tm, tm)
  }, @list.List([@term_syntax.parse_term("(m : Num)"), t144, t143]))
  let t140 = @tactics.pop_assum(fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s138 = @tactics.mp_tac(x137)
    fn(x139 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s138(x139)
    }
  })
  let t136 = @simp.abbrev_tac(@term_syntax.parse_term("(t : Num) == (n : Num) - (m : Num)"))
  let t222 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t136), t140), t145), @nums.induct_tac), t146), t150), t154), t155), t156), t164), t165), t172), t173), @tactics.strip_tac), t180), @tactics.strip_tac), t181), t188), t189), t190), t191), @tactics.conj_tac), t205), t209), t216), t217), t220), t221), @calc_rat.real_arith_tac)
  sum_bound_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ f : (Num) -> Real, (∀ k : Num, abs(f(k + 1)) <= abs(f(k)) && f(k + 1) * f(k) <= real_of_num(0)) → abs(sum(op_dot_dot(m, n), f)) <= abs(f(m)) && real_of_num(0) <= sum(op_dot_dot(m, n), f) * f(m)"), t222))
}

///|
let sum_bound_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sum_bound_lemma")

///|
/// `Series.sum_bound_lemma`
pub fn sum_bound_lemma() -> @kernel.Thm {
  sum_bound_lemma_c.get()
}

///|
/// alt_sign_converges
fn step_14() -> Unit raise {
  let t273 = @term_syntax.parse_term("(m : Num)")
  let t276 = @tactics.first_x_assum(fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x270 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s271 = @tactics.mp_tac(x270)
      fn(x272 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s271(x272)
      }
    })(((x274 : @kernel.Thm) => @bool.spec(t273, x274))(x275))
  })
  let t265 = @term_syntax.parse_term("(n : Num)")
  let t266 = @list.List([@term_syntax.parse_term("(m : Num)"), t265])
  let t269 = @tactics.disch_then(fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s263 = @tactics.mp_tac(x262)
      fn(x264 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s263(x264)
      }
    })(((x267 : @kernel.Thm) => @bool.specl(t266, x267))(x268))
  })
  let t257 = @term_syntax.parse_term("(k : Num)")
  let t260 = @tactics.first_x_assum(fn(x259 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x254 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s255 = @tactics.mp_tac(x254)
      fn(x256 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s255(x256)
      }
    })(((x258 : @kernel.Thm) => @bool.spec(t257, x258))(x259))
  })
  let t250 = @term_syntax.parse_term("(n : Num)")
  let t251 = @list.List([@term_syntax.parse_term("(k : Num)"), t250])
  let t261 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x253 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x247 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s248 = @tactics.mp_tac(x247)
      fn(x249 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s248(x249)
      }
    })(((x252 : @kernel.Thm) => @bool.specl(t251, x252))(x253))
  }), t260), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t244 = @drule.match_mp(sum_bound_lemma())
  let t246 = @tactics.remove_then("h1", fn(x245 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s242 = @tactics.mp_tac(x241)
      fn(x243 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s242(x243)
      }
    })(t244(x245))
  })
  let t240 = @tactics.repeat_tac(@tactics.strip_tac)
  let t239 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t238 = @simp.asm_rewrite_tac(@list.List([]))
  let t234 = @term_syntax.parse_term("(e : Real)")
  let t237 = @tactics.first_x_assum(fn(x236 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x231 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s232 = @tactics.mp_tac(x231)
      fn(x233 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s232(x233)
      }
    })(((x235 : @kernel.Thm) => @bool.spec(t234, x235))(x236))
  })
  let t230 = @simp.rewrite_tac(@list.List([@misc.from_inter_numseg_gen()]))
  let t229 = @tactics.repeat_tac(@tactics.strip_tac)
  let t228 = @tactics.disch_then(fn(x225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s226 = ((x224 : @kernel.Thm) => @tactics.label_tac("h1", x224))(x225)
    fn(x227 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s226(x227)
    }
  })
  let t223 = @tactics.repeat_tac(@tactics.gen_tac)
  let t277 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.real_series_cauchy(), @realanalysis.reallim_sequentially(), @equal.gsym(@theorems.imp_imp()), @real.real_sub_rzero()])), t223), t228), t229), t230), t237), t238), @tactics.strip_tac), t239), t240), t246), @class.cond_cases_tac), t261), t269), t276), @tactics.ants_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), @calc_rat.real_arith_tac)
  alt_sign_converges_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ k : Num, (∀ n : Num, abs(f(n + 1)) <= abs(f(n)) && f(n + 1) * f(n) <= real_of_num(0)) && op_minus_minus_minus_gt(f, real_of_num(0), sequentially) → (∃ l : Real, real_sums(f, l, from(k)))"), t277))
}

///|
let alt_sign_converges_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sign_converges")

///|
/// `Series.alt_sign_converges`
pub fn alt_sign_converges() -> @kernel.Thm {
  alt_sign_converges_c.get()
}

///|
/// alt_sign_summable
fn step_15() -> Unit raise {
  let t278 = @simp.asm_simp_tac(@list.List([@realanalysis.real_summable(), alt_sign_converges()]))
  alt_sign_summable_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ k : Num, (∀ n : Num, abs(f(n + 1)) <= abs(f(n)) && f(n + 1) * f(n) <= real_of_num(0)) && op_minus_minus_minus_gt(f, real_of_num(0), sequentially) → real_summable(from(k), f)"), t278))
}

///|
let alt_sign_summable_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sign_summable")

///|
/// `Series.alt_sign_summable`
pub fn alt_sign_summable() -> @kernel.Thm {
  alt_sign_summable_c.get()
}

///|
/// alt_sign_converges2
fn step_16() -> Unit raise {
  let t381 = @tactics.pop_assum(fn(x378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s379 = @tactics.mp_tac(x378)
    fn(x380 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s379(x380)
    }
  })
  let t377 = @simp.asm_rewrite_tac(@list.List([]))
  let t371 = @term_syntax.parse_term("(n : Num)")
  let t372 = @list.List([@term_syntax.parse_term("(k : Num)"), t371])
  let t375 = @tactics.first_x_assum(fn(x374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s369 = @tactics.mp_tac(x368)
      fn(x370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s369(x370)
      }
    })(((x373 : @kernel.Thm) => @bool.specl(t372, x373))(x374))
  })
  let t367 = @simp.rewrite_tac(@list.List([@arith.le_0()]))
  let t376 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t367), @tactics.gen_tac), t375), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t361 = @term_syntax.parse_term("(n : Num)")
  let t362 = @list.List([@term_syntax.parse_term("(k : Num)"), t361])
  let t365 = @tactics.first_x_assum(fn(x364 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x358 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s359 = @tactics.mp_tac(x358)
      fn(x360 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s359(x360)
      }
    })(((x363 : @kernel.Thm) => @bool.specl(t362, x363))(x364))
  })
  let t357 = @simp.rewrite_tac(@list.List([@arith.le_0()]))
  let t366 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t357), @tactics.gen_tac), t365), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t355 = @simp.asm_rewrite_tac(@list.List([@arith.le_0()]))
  let t356 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t355), @tactics.all_tac])
  let t352 = @drule.match_mp(sum_bound_lemma())
  let t354 = @tactics.first_x_assum(fn(x353 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s350 = @tactics.assume_tac(x349)
      fn(x351 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s350(x351)
      }
    })(t352(x353))
  })
  let t348 = @tactics.pop_assum(fn(x345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s346 = @tactics.mp_tac(x345)
    fn(x347 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s346(x347)
    }
  })
  let t344 = @tactics.pop_assum(fn(x341 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s342 = @tactics.mp_tac(x341)
    fn(x343 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s342(x343)
    }
  })
  let t340 = @tactics.pop_assum(fn(x337 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s338 = @tactics.mp_tac(x337)
    fn(x339 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s338(x339)
    }
  })
  let t333 = @term_syntax.parse_term("abs((f : (Num) -> Real)((k : Num)))")
  let t336 = @tactics.disch_then(fn(x335 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s331 = @tactics.assume_tac(x330)
      fn(x332 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s331(x332)
      }
    })(((x334 : @kernel.Thm) => @bool.spec(t333, x334))(x335))
  })
  let t326 = @term_syntax.parse_term("-abs((f : (Num) -> Real)((k : Num)))")
  let t329 = @tactics.disch_then(fn(x328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s324 = @tactics.assume_tac(x323)
      fn(x325 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s324(x325)
      }
    })(((x327 : @kernel.Thm) => @bool.spec(t326, x327))(x328))
  })
  let t319 = @term_syntax.parse_term("real_of_num(0)")
  let t322 = @tactics.disch_then(fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s317 = @tactics.assume_tac(x316)
      fn(x318 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s317(x318)
      }
    })(((x320 : @kernel.Thm) => @bool.spec(t319, x320))(x321))
  })
  let t315 = @simp.rewrite_tac(@list.List([@metric.trivial_limit_sequentially(), @metric.eventually_sequentially()]))
  let t312 = @drule.match_mp(@simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))(@realanalysis.reallim_lbound()))
  let t314 = @tactics.first_assum(fn(x313 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x309 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s310 = @tactics.mp_tac(x309)
      fn(x311 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s310(x311)
      }
    })(t312(x313))
  })
  let t306 = @drule.match_mp(@realanalysis.reallim_rmul())
  let t303 = @term_syntax.parse_term("(f : (Num) -> Real)((k : Num))")
  let t308 = @tactics.first_assum(fn(x307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x305 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x300 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s301 = @tactics.assume_tac(x300)
        fn(x302 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s301(x302)
        }
      })(((x304 : @kernel.Thm) => @bool.spec(t303, x304))(x305))
    })(t306(x307))
  })
  let t297 = @drule.match_mp(@simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))(@realanalysis.reallim_lbound()))
  let t299 = @tactics.first_assum(fn(x298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s295 = @tactics.mp_tac(x294)
      fn(x296 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s295(x296)
      }
    })(t297(x298))
  })
  let t291 = @drule.match_mp(@simp.rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))(@realanalysis.reallim_ubound()))
  let t293 = @tactics.first_assum(fn(x292 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x288 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s289 = @tactics.mp_tac(x288)
      fn(x290 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s289(x290)
      }
    })(t291(x292))
  })
  let t287 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums(), @misc.from_inter_numseg()]))
  let t286 = @tactics.pop_assum(fn(x283 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s284 = @tactics.mp_tac(x283)
    fn(x285 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s284(x285)
    }
  })
  let t282 = @simp.asm_rewrite_tac(@list.List([]))
  let t281 = @tactics.exists_tac(@term_syntax.parse_term("(l : Real)"))
  let t280 = @simp.asm_rewrite_tac(@list.List([]))
  let t279 = @tactics.mp_tac(@bool.spec_all(alt_sign_converges()))
  let t382 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t279), t280), @tactics.strip_tac), t281), t282), t286), t287), @tactics.disch_tac), t293), t299), t308), t314), t315), t322), t329), t336), t340), t344), t348), t354), @tactics.ants_tac), t356), @tactics.disch_tac), @tactics.ants_tac), t366), @tactics.disch_tac), @tactics.ants_tac), t376), t377), t381), @calc_rat.real_arith_tac)
  alt_sign_converges2_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ k : Num, (∀ n : Num, abs(f(n + 1)) <= abs(f(n)) && f(n + 1) * f(n) <= real_of_num(0)) && op_minus_minus_minus_gt(f, real_of_num(0), sequentially) → (∃ l : Real, real_sums(f, l, from(k)) && abs(l) <= abs(f(k)) && real_of_num(0) <= l * f(k))"), t382))
}

///|
let alt_sign_converges2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sign_converges2")

///|
/// `Series.alt_sign_converges2`
pub fn alt_sign_converges2() -> @kernel.Thm {
  alt_sign_converges2_c.get()
}

///|
/// alt_sign_bound
fn step_17() -> Unit raise {
  let t385 = @simp.asm_simp_tac(@list.List([@realanalysis.real_infsum_unique()]))
  let t384 = @simp.asm_rewrite_tac(@list.List([]))
  let t383 = @tactics.mp_tac(@bool.spec_all(alt_sign_converges2()))
  let t386 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t383), t384), @tactics.strip_tac), t385)
  alt_sign_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ k : Num, (∀ n : Num, abs(f(n + 1)) <= abs(f(n)) && f(n + 1) * f(n) <= real_of_num(0)) && op_minus_minus_minus_gt(f, real_of_num(0), sequentially) → abs(real_infsum(from(k), f)) <= abs(f(k))"), t386))
}

///|
let alt_sign_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sign_bound")

///|
/// `Series.alt_sign_bound`
pub fn alt_sign_bound() -> @kernel.Thm {
  alt_sign_bound_c.get()
}

///|
/// alt_sign_abs_bound
fn step_18() -> Unit raise {
  let t389 = @simp.asm_simp_tac(@list.List([alt_sign_summable()]))
  let t388 = @tactics.mp_tac(@bool.spec_all(alt_sign_bound()))
  let t387 = @tactics.mp_tac(@bool.spec_all(real_infsum_offset_alt()))
  let t390 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t387), t388), t389), @calc_rat.real_arith_tac)
  alt_sign_abs_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ k : Num, (∀ n : Num, abs(f(n + 1)) <= abs(f(n)) && f(n + 1) * f(n) <= real_of_num(0)) && op_minus_minus_minus_gt(f, real_of_num(0), sequentially) && m < k → abs(real_infsum(from(m), f) - sum(op_dot_dot(m, k - 1), f)) <= abs(f(k))"), t390))
}

///|
let alt_sign_abs_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sign_abs_bound")

///|
/// `Series.alt_sign_abs_bound`
pub fn alt_sign_abs_bound() -> @kernel.Thm {
  alt_sign_abs_bound_c.get()
}

///|
/// alt_sign_upper_bound
fn step_19() -> Unit raise {
  let t394 = @drule.match_mp(alt_sign_abs_bound())
  let t396 = @tactics.disch_then(fn(x395 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s392 = @tactics.mp_tac(x391)
      fn(x393 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s392(x393)
      }
    })(t394(x395))
  })
  let t397 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t396), @calc_rat.real_arith_tac)
  alt_sign_upper_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ k : Num, (∀ n : Num, abs(f(n + 1)) <= abs(f(n)) && f(n + 1) * f(n) <= real_of_num(0)) && op_minus_minus_minus_gt(f, real_of_num(0), sequentially) && m < k → real_infsum(from(m), f) <= sum(op_dot_dot(m, k - 1), f) + abs(f(k))"), t397))
}

///|
let alt_sign_upper_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sign_upper_bound")

///|
/// `Series.alt_sign_upper_bound`
pub fn alt_sign_upper_bound() -> @kernel.Thm {
  alt_sign_upper_bound_c.get()
}

///|
/// alt_sign_lower_bound
fn step_20() -> Unit raise {
  let t401 = @drule.match_mp(alt_sign_abs_bound())
  let t403 = @tactics.disch_then(fn(x402 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x398 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s399 = @tactics.mp_tac(x398)
      fn(x400 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s399(x400)
      }
    })(t401(x402))
  })
  let t404 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t403), @calc_rat.real_arith_tac)
  alt_sign_lower_bound_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ k : Num, (∀ n : Num, abs(f(n + 1)) <= abs(f(n)) && f(n + 1) * f(n) <= real_of_num(0)) && op_minus_minus_minus_gt(f, real_of_num(0), sequentially) && m < k → sum(op_dot_dot(m, k - 1), f) - abs(f(k)) <= real_infsum(from(m), f)"), t404))
}

///|
let alt_sign_lower_bound_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sign_lower_bound")

///|
/// `Series.alt_sign_lower_bound`
pub fn alt_sign_lower_bound() -> @kernel.Thm {
  alt_sign_lower_bound_c.get()
}

///|
/// abs_neg_pow
fn step_21() -> Unit raise {
  let t405 = @simp.rewrite_tac(@list.List([@real.real_abs_pow(), @calc_int.real_abs_neg()]))
  abs_neg_pow_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, abs(pow(-x, n)) == pow(abs(x), n)"), t405))
}

///|
let abs_neg_pow_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("abs_neg_pow")

///|
/// `Series.abs_neg_pow`
pub fn abs_neg_pow_v1() -> @kernel.Thm {
  abs_neg_pow_v1_c.get()
}

///|
/// abs_neg_one_pow
fn step_22() -> Unit raise {
  let t406 = @simp.rewrite_tac(@list.List([abs_neg_pow_v1(), @real.real_abs_1(), @real.real_pow_one()]))
  abs_neg_one_pow_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, abs(pow(-real_of_num(1), n)) == real_of_num(1)"), t406))
}

///|
let abs_neg_one_pow_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("abs_neg_one_pow")

///|
/// `Series.abs_neg_one_pow`
pub fn abs_neg_one_pow_v1() -> @kernel.Thm {
  abs_neg_one_pow_v1_c.get()
}

///|
/// integral_uniform_limit
fn step_23() -> Unit raise {
  let t489 = @simp.asm_rewrite_tac(@list.List([]))
  let t488 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t487 = @simp.rewrite_tac(@list.List([]))
  let t486 = @tactics.match_mp_tac(@realarith.real_lt_imp_le())
  let t485 = @tactics.repeat_tac(@tactics.strip_tac)
  let t481 = @simp.asm_rewrite_tac(@list.List([@class.eta_ax()]))
  let t482 = @tactics.then_tac(@tactics.match_mp_tac(@realanalysis.has_real_integral_sub()), t481)
  let t483 = @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((b : Real) <= (a : Real))")), @calc_rat.real_arith_tac)
  let t480 = @tactics.undisch_tac(@term_syntax.parse_term("!((b : Real) <= (a : Real))"))
  let t479 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t484 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_div()), t479), t480), @calc_rat.real_arith_tac), t483, t482, @tactics.all_tac])
  let t478 = @tactics.repeat_tac(@tactics.conj_tac)
  let t477 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (f : (Num, Real) -> Real)((n : Num), x) - (g : (Real) -> Real)(x)"))
  let t476 = @tactics.match_mp_tac(@realanalysis.has_real_integral_bound())
  let t474 = @tactics.conv_tac(@calc_rat.real_field)
  let t475 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("!((b : Real) <= (a : Real))")), t474), @tactics.all_tac])
  let t473 = @tactics.subgoal_then(@term_syntax.parse_term("(e : Real) / real_of_num(2) == e / real_of_num(2) / ((b : Real) - (a : Real)) * (b - a)"), fn(x471 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x471
    @simp.once_rewrite_tac(@list.List([th_1]))
  })
  let t470 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)")), @calc_rat.real_arith_tac)])
  let t469 = @tactics.exists_tac(@term_syntax.parse_term("(e : Real) / real_of_num(2)"))
  let t468 = @tactics.match_mp_tac(@realarith.real_let_trans())
  let t467 = @tactics.repeat_tac(@tactics.strip_tac)
  let t466 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t464 = @tactics.pop_assum(fn(x461 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s462 = @tactics.mp_tac(x461)
    fn(x463 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s462(x463)
    }
  })
  let t460 = @tactics.pop_assum(fn(x457 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s458 = @tactics.mp_tac(x457)
    fn(x459 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s458(x459)
    }
  })
  let t465 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_div()), t460), t464), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t453 = @term_syntax.parse_term("(e : Real) / real_of_num(2) / ((b : Real) - (a : Real))")
  let t456 = @tactics.first_x_assum(fn(x455 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x450 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s451 = @tactics.mp_tac(x450)
      fn(x452 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s451(x452)
      }
    })(((x454 : @kernel.Thm) => @bool.spec(t453, x454))(x455))
  })
  let t448 = @simp.asm_simp_tac(@list.List([@realanalysis.has_real_integral_null_eq()]))
  let t447 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < (e : Real)"))
  let t446 = @tactics.undisch_tac(@term_syntax.parse_term("has_real_integral((g : (Real) -> Real), (y : Real), real_interval([((a : Real), (b : Real))]))"))
  let t442 = @term_syntax.parse_term("(n : Num)")
  let t445 = @tactics.first_x_assum(fn(x444 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s440 = @tactics.mp_tac(x439)
      fn(x441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s440(x441)
      }
    })(((x443 : @kernel.Thm) => @bool.spec(t442, x443))(x444))
  })
  let t438 = @tactics.repeat_tac(@tactics.strip_tac)
  let t449 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t438), t445), t446), t447), t448), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t437 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) <= (a : Real)"))
  let t436 = @tactics.repeat_tac(@tactics.strip_tac)
  let t435 = @simp.asm_rewrite_tac(@list.List([@realanalysis.reallim_sequentially()]))
  let t434 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t433 = @simp.rewrite_tac(@list.List([@realanalysis.real_integrable_on()]))
  let t431 = @simp.asm_rewrite_tac(@list.List([]))
  let t430 = @tactics.exists_tac(@term_syntax.parse_term("(s : (Num) -> Real)((N : Num))"))
  let t429 = @simp.rewrite_tac(@list.List([@realanalysis.real_integrable_on()]))
  let t428 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t426 = @simp.simp_tac(@list.List([@arith.le_refl(), @realarith.real_lt_imp_le()]))
  let t425 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((a : Real) - (b : Real)) == abs(b - a)"))]))
  let t421 = @term_syntax.parse_term("(N : Num)")
  let t424 = @tactics.pop_assum(fn(x423 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s419 = @tactics.mp_tac(x418)
      fn(x420 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s419(x420)
      }
    })(((x422 : @kernel.Thm) => @bool.spec(t421, x422))(x423))
  })
  let t417 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Num, Real) -> Real)((N : Num))"))
  let t432 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x410 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x410
    @tactics.first_assum(fn(x416 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x412 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s413 = @tactics.mp_tac(x412)
        fn(x414 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s413(x414)
        }
      })((fn(x415 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x415)(th)
      })(x416))
    })
  })), @tactics.strip_tac), t417), t424), t425), t426), t428), t429), t430), t431), @tactics.all_tac])
  let t407 = @term_syntax.parse_term("(b : Real)")
  let t408 = @term_syntax.parse_term("(a : Real)")
  let t409 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(g : (Real) -> Real)"), t408, t407]), @realanalysis.real_integrable_uniform_limit()))
  let t490 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t409), @tactics.ants_tac), t432), t433), @tactics.strip_tac), t434), t435), t436), t437), t449), t456), @tactics.ants_tac), t465), @tactics.strip_tac), t466), t467), t468), t469), @tactics.conj_tac), t470), t473), t475), t476), t477), t478), t484), t485), t486), t487), t488), t489)
  integral_uniform_limit_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num, Real) -> Real, ∀ g : (Real) -> Real, ∀ s : (Num) -> Real, ∀ a : Real, ∀ b : Real, (∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ x : Real, N <= n && IN(x, real_interval([(a, b)])) → abs(f(n, x) - g(x)) < e)) && (∀ n : Num, has_real_integral(f(n), s(n), real_interval([(a, b)]))) → (∃ r : Real, has_real_integral(g, r, real_interval([(a, b)])) && op_minus_minus_minus_gt(s, r, sequentially))"), t490))
}

///|
let integral_uniform_limit_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("integral_uniform_limit")

///|
/// `Series.integral_uniform_limit`
pub fn integral_uniform_limit() -> @kernel.Thm {
  integral_uniform_limit_c.get()
}

///|
/// integral_series
fn step_24() -> Unit raise {
  let t496 = @simp.asm_simp_tac(@list.List([@iterate.finite_numseg(), @sets.finite_inter()]))
  let t495 = @tactics.match_mp_tac(@realanalysis.has_real_integral_sum())
  let t494 = @simp.asm_rewrite_tac(@list.List([]))
  let t493 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => (x : Real) => sum(INTER((s : (Num) -> Bool), op_dot_dot(0, n)), (i : Num) => (f : (Num, Real) -> Real)(i, x))"))
  let t492 = @tactics.match_mp_tac(integral_uniform_limit())
  let t491 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums()]))
  let t497 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t491), t492), t493), t494), @tactics.gen_tac), t495), t496)
  integral_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num, Real) -> Real, ∀ g : (Real) -> Real, ∀ s : (Num) -> Bool, ∀ r : (Num) -> Real, ∀ a : Real, ∀ b : Real, (∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ x : Real, N <= n && IN(x, real_interval([(a, b)])) → abs(sum(INTER(s, op_dot_dot(0, n)), (i : Num) => f(i, x)) - g(x)) < e)) && (∀ n : Num, has_real_integral(f(n), r(n), real_interval([(a, b)]))) → (∃ v : Real, has_real_integral(g, v, real_interval([(a, b)])) && real_sums(r, v, s))"), t497))
}

///|
let integral_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("integral_series")

///|
/// `Series.integral_series`
pub fn integral_series() -> @kernel.Thm {
  integral_series_c.get()
}

///|
/// power_series_uniform
fn step_25() -> Unit raise {
  let t598 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@complexes.cx_sub()), @complexes.complex_norm_cx()]))
  let t596 = @simp.asm_rewrite_tac(@list.List([]))
  let t595 = @list.List([@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), @complexes.cx_mul(), @complexes.cx_pow()])), @tactics.all_tac])
  let t594 = @tactics.subgoal_then(@term_syntax.parse_term("((i : Num) => Cx((a : (Num) -> Real)(i) * pow((x : Real), i))) == o(Cx, (i : Num) => a(i) * pow(x, i))"), fn(x591 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s592 = @tactics.assume_tac(x591)
    fn(x593 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s592(x593)
    }
  })
  let t590 = @tactics.match_mp_tac(@topology.infsum_unique())
  let t589 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums_complex()]))
  let t588 = @tactics.pop_assum(fn(x585 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s586 = @tactics.mp_tac(x585)
    fn(x587 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s586(x587)
    }
  })
  let t584 = @simp.asm_simp_tac(@list.List([@realanalysis.real_infsum_unique()]))
  let t583 = @simp.rewrite_tac(@list.List([@realanalysis.real_summable()]))
  let t579 = @term_syntax.parse_term("(x : Real) <= abs((t : Real))")
  let t580 = @term_syntax.parse_term("-abs((t : Real)) <= (x : Real)")
  let t581 = @tactics.map_every(fn(x576 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s577 = @tactics.undisch_tac(x576)
    fn(x578 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s577(x578)
    }
  }, @list.List([@term_syntax.parse_term("abs((t : Real)) < abs((y : Real))"), t580, t579]))
  let t575 = @simp.asm_rewrite_tac(@list.List([]))
  let t574 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t573 = @tactics.match_mp_tac(@realanalysis.real_power_series_conv_imp_absconv())
  let t572 = @simp.rewrite_tac(@list.List([]))
  let t582 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_series_absconv_imp_conv()), t572), t573), t574), t575), t581), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t597 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_summable((s : (Num) -> Bool), (i : Num) => (a : (Num) -> Real)(i) * pow((x : Real), i))"), fn(x569 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s570 = @tactics.mp_tac(x569)
    fn(x571 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s570(x571)
    }
  }), t582), t583), @tactics.strip_tac), t584), t588), t589), @tactics.disch_tac), t590), t594), t595), t596), @tactics.all_tac])
  let t568 = @tactics.subgoal_then(@term_syntax.parse_term("infsum((s : (Num) -> Bool), (i : Num) => Cx((a : (Num) -> Real)(i) * pow((x : Real), i))) == Cx(real_infsum(s, (i : Num) => a(i) * pow(x, i)))"), fn(x565 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s566 = @tactics.assume_tac(x565)
    fn(x567 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s566(x567)
    }
  })
  let t564 = @simp.asm_rewrite_tac(@list.List([@complexes.vsum_cx()]))
  let t563 = @list.List([@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), @complexes.cx_mul(), @complexes.cx_pow()])), @tactics.all_tac])
  let t562 = @tactics.subgoal_then(@term_syntax.parse_term("((i : Num) => o(Cx, (a : (Num) -> Real), i) * pow(Cx((x : Real)), i)) == ((i : Num) => Cx(a(i) * pow(x, i)))"), fn(x559 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s560 = @tactics.assume_tac(x559)
    fn(x561 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s560(x561)
    }
  })
  let t557 = @tactics.pop_assum(fn(x554 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s555 = @tactics.mp_tac(x554)
    fn(x556 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s555(x556)
    }
  })
  let t553 = @tactics.pop_assum(fn(x550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s551 = @tactics.mp_tac(x550)
    fn(x552 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s551(x552)
    }
  })
  let t549 = @simp.asm_simp_tac(@list.List([@real.real_le_lmul_eq()]))
  let t547 = @tactics.pop_assum(fn(x544 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s545 = @tactics.mp_tac(x544)
    fn(x546 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s545(x546)
    }
  })
  let t543 = @tactics.pop_assum(fn(x540 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s541 = @tactics.mp_tac(x540)
    fn(x542 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s541(x542)
    }
  })
  let t548 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t543), t547), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t539 = @tactics.exists_tac(@term_syntax.parse_term("(M : Real) * (abs((y : Real)) - abs((t : Real)))"))
  let t558 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t539), @tactics.conj_tac), t548), t549), t553), t557), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t538 = @simp.rewrite_tac(@list.List([@equal.gsym(@complexes.cx_sub()), @complexes.complex_norm_cx()]))
  let t534 = @term_syntax.parse_term("Cx((x : Real))")
  let t537 = @tactics.disch_then(fn(x536 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x531 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s532 = @tactics.mp_tac(x531)
      fn(x533 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s532(x533)
      }
    })(((x535 : @kernel.Thm) => @bool.spec(t534, x535))(x536))
  })
  let t530 = @simp.asm_rewrite_tac(@list.List([]))
  let t526 = @term_syntax.parse_term("(n : Num)")
  let t529 = @tactics.first_x_assum(fn(x528 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x523 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s524 = @tactics.mp_tac(x523)
      fn(x525 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s524(x525)
      }
    })(((x527 : @kernel.Thm) => @bool.spec(t526, x527))(x528))
  })
  let t522 = @tactics.repeat_tac(@tactics.strip_tac)
  let t521 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t520 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t518 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), @complexes.cx_mul(), @complexes.cx_pow()]))
  let t517 = @tactics.subgoal_then(@term_syntax.parse_term("o(Cx, (i : Num) => (a : (Num) -> Real)(i) * pow((y : Real), i)) == ((i : Num) => Cx(a(i)) * pow(Cx(y), i))"), fn(x515 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x515
    @simp.rewrite_tac(@list.List([th]))
  })
  let t514 = @simp.rewrite_tac(@list.List([@realanalysis.real_summable_complex(), @trivia.o_thm()]))
  let t519 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("real_summable((s : (Num) -> Bool), (i : Num) => (a : (Num) -> Real)(i) * pow((y : Real), i))")), t514), t517), t518), @tactics.all_tac])
  let t513 = @simp.asm_rewrite_tac(@list.List([@metric.eventually_sequentially()]))
  let t508 = @term_syntax.parse_term("(e : Real)")
  let t509 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t510 = @term_syntax.parse_term("Cx((y : Real))")
  let t511 = @term_syntax.parse_term("o(Cx, (a : (Num) -> Real))")
  let t512 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(M : Real)"), t511, t510, t509, t508]), @canal.power_series_uniform_convergence_stolz()))
  let t506 = @tactics.undisch_tac(@term_syntax.parse_term("abs((t : Real)) < abs((y : Real))"))
  let t505 = @tactics.match_mp_tac(@real.real_div_rmul())
  let t503 = @tactics.undisch_tac(@term_syntax.parse_term("abs((t : Real)) < abs((y : Real))"))
  let t504 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_lt_div()), t503), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t507 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.expand_tac("M"), @tactics.conj_tac), t504), t505), t506), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t502 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (M : Real) && M * (abs((y : Real)) - abs((t : Real))) == abs(y) + abs(t)"), fn(x499 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s500 = @tactics.assume_tac(x499)
    fn(x501 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s500(x501)
    }
  })
  let t498 = @simp.abbrev_tac(@term_syntax.parse_term("(M : Real) == (abs((y : Real)) + abs((t : Real))) / (abs(y) - abs(t))"))
  let t599 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t498), t502), t507), t512), @tactics.ants_tac), t513), t519), @tactics.strip_tac), t520), t521), t522), t529), t530), t537), t538), @tactics.ants_tac), t558), t562), t563), t564), t568), t597), t598)
  power_series_uniform_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ t : Real, ∀ y : Real, real_summable(s, (i : Num) => a(i) * pow(y, i)) && abs(t) < abs(y) → (∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, ∀ x : Real, N <= n && IN(x, real_interval([(-abs(t), abs(t))])) → abs(sum(INTER(s, op_dot_dot(0, n)), (i : Num) => a(i) * pow(x, i)) - real_infsum(s, (i : Num) => a(i) * pow(x, i))) < e))"), t599))
}

///|
let power_series_uniform_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_series_uniform")

///|
/// `Series.power_series_uniform`
pub fn power_series_uniform() -> @kernel.Thm {
  power_series_uniform_c.get()
}

///|
/// has_real_integral_pow_pos
fn step_26() -> Unit raise {
  let t615 = @simp.rewrite_tac(@list.List([@real.real_pow_zero(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) + 1 == 0)")), @realax.real_div(), @calc_int.real_mul_lzero(), @real.real_sub_rzero()]))
  let t613 = @simp.asm_simp_tac(@list.List([@real.real_mul_rinv(), @realax.real_mul_lid()]))
  let t612 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t611 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num((n : Num) + 1) == real_of_num(0))"), fn(x608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s609 = @tactics.assume_tac(x608)
    fn(x610 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s609(x610)
    }
  })
  let t607 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * c * b"))]))
  let t606 = @simp.rewrite_tac(@list.List([@arith.add_sub(), @realarith.real_mul_rid(), @realax.real_div()]))
  let t605 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within())
  let t614 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t605), @realanalysis.real_diff_tac), t606), t607), t611), t612), t613), @tactics.all_tac])
  let t604 = @simp.asm_rewrite_tac(@list.List([]))
  let t600 = @term_syntax.parse_term("(a : Real)")
  let t601 = @term_syntax.parse_term("real_of_num(0)")
  let t602 = @term_syntax.parse_term("(t : Real) => pow(t, (n : Num))")
  let t603 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(t : Real) => pow(t, (n : Num) + 1) / real_of_num(n + 1)"), t602, t601, t600]), @realanalysis.real_fundamental_theorem_of_calculus()))
  let t616 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t603), @tactics.ants_tac), t604), t614), t615)
  has_real_integral_pow_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ a : Real, real_of_num(0) <= a → has_real_integral((x : Real) => pow(x, n), pow(a, n + 1) / real_of_num(n + 1), real_interval([(real_of_num(0), a)]))"), t616))
}

///|
let has_real_integral_pow_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("has_real_integral_pow_pos")

///|
/// `Series.has_real_integral_pow_pos`
pub fn has_real_integral_pow_pos() -> @kernel.Thm {
  has_real_integral_pow_pos_c.get()
}

///|
/// has_real_integral_pow_neg
fn step_27() -> Unit raise {
  let t632 = @simp.rewrite_tac(@list.List([@real.real_pow_zero(), @int.arith_rule(@term_syntax.parse_term("!((n : Num) + 1 == 0)")), @realax.real_div(), @calc_int.real_mul_lzero(), @real.real_sub_lzero()]))
  let t630 = @simp.asm_simp_tac(@list.List([@real.real_mul_rinv(), @realax.real_mul_lid()]))
  let t629 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_add())])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t628 = @tactics.subgoal_then(@term_syntax.parse_term("!(real_of_num((n : Num) + 1) == real_of_num(0))"), fn(x625 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s626 = @tactics.assume_tac(x625)
    fn(x627 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s626(x627)
    }
  })
  let t624 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * c * b"))]))
  let t623 = @simp.rewrite_tac(@list.List([@arith.add_sub(), @realarith.real_mul_rid(), @realax.real_div()]))
  let t622 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within())
  let t631 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t622), @realanalysis.real_diff_tac), t623), t624), t628), t629), t630), @tactics.all_tac])
  let t621 = @simp.asm_rewrite_tac(@list.List([]))
  let t617 = @term_syntax.parse_term("real_of_num(0)")
  let t618 = @term_syntax.parse_term("(a : Real)")
  let t619 = @term_syntax.parse_term("(t : Real) => pow(t, (n : Num))")
  let t620 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(t : Real) => pow(t, (n : Num) + 1) / real_of_num(n + 1)"), t619, t618, t617]), @realanalysis.real_fundamental_theorem_of_calculus()))
  let t633 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t620), @tactics.ants_tac), t621), t631), t632)
  has_real_integral_pow_neg_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ a : Real, a <= real_of_num(0) → has_real_integral((x : Real) => pow(x, n), -(pow(a, n + 1) / real_of_num(n + 1)), real_interval([(a, real_of_num(0))]))"), t633))
}

///|
let has_real_integral_pow_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("has_real_integral_pow_neg")

///|
/// `Series.has_real_integral_pow_neg`
pub fn has_real_integral_pow_neg() -> @kernel.Thm {
  has_real_integral_pow_neg_c.get()
}

///|
/// power_series_integral
fn step_28() -> Unit raise {
  let t741 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid()]))
  let t739 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-((a : Real) * (-real_of_num(1) * (b : Real))) == a * b"))]))
  let t737 = @drule.match_mp(@realanalysis.real_series_neg())
  let t740 = @list.List([@tactics.then_tac(@tactics.disch_then(fn(x738 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s735 = @tactics.mp_tac(x734)
      fn(x736 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s735(x736)
      }
    })(t737(x738))
  }), t739), @tactics.all_tac])
  let t733 = @simp.rewrite_tac(@list.List([]))
  let t732 = @tactics.pop_assum(fn(x729 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s730 = @tactics.mp_tac(x729)
    fn(x731 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s730(x731)
    }
  })
  let t728 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t726 = @simp.asm_rewrite_tac(@list.List([]))
  let t724 = @simp.rewrite_tac(@list.List([]))
  let t721 = @drule.match_mp(@realanalysis.real_integral_unique())
  let t723 = @tactics.disch_then(fn(x722 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x718 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s719 = @tactics.mp_tac(x718)
      fn(x720 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s719(x720)
      }
    })(t721(x722))
  })
  let t717 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) < real_of_num(0)) → min(x, real_of_num(0)) == real_of_num(0) && max(x, real_of_num(0)) == x"))]))
  let t713 = @drule.match_mp(@realanalysis.real_integral_unique())
  let t715 = @tactics.disch_then(fn(x714 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x710 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s711 = @tactics.mp_tac(x710)
      fn(x712 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s711(x712)
      }
    })(t713(x714))
  })
  let t716 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < real_of_num(0) → min(x, real_of_num(0)) == x && max(x, real_of_num(0)) == real_of_num(0)"))])), t715), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t709 = @simp.expand_tac("v")
  let t708 = @tactics.pop_assum(fn(x705 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s706 = @tactics.mp_tac(x705)
    fn(x707 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s706(x707)
    }
  })
  let t725 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  }), t708), t709), @class.cond_cases_tac), t716), t717), t723), t724), @tactics.all_tac])
  let t703 = @tactics.subgoal_then(@term_syntax.parse_term("(v : Real) == (if (x : Real) < real_of_num(0) { -(v' : Real) } else { v' })"), fn(x700 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s701 = @tactics.assume_tac(x700)
    fn(x702 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s701(x702)
    }
  })
  let t698 = @tactics.pop_assum(fn(x695 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s696 = @tactics.mp_tac(x695)
    fn(x697 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s696(x697)
    }
  })
  let t694 = @tactics.match_mp_tac(has_real_integral_pow_pos())
  let t693 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) < real_of_num(0)) → min(x, real_of_num(0)) == real_of_num(0) && max(x, real_of_num(0)) == x")), @realax.real_mul_lid()]))
  let t691 = @tactics.pop_assum(fn(x688 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s689 = @tactics.mp_tac(x688)
    fn(x690 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s689(x690)
    }
  })
  let t687 = @tactics.match_mp_tac(has_real_integral_pow_neg())
  let t686 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) * (t : Real) == -t"))]))
  let t692 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < real_of_num(0) → min(x, real_of_num(0)) == x && max(x, real_of_num(0)) == real_of_num(0)"))])), t686), t687), t691), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t685 = @tactics.match_mp_tac(@realanalysis.has_real_integral_lmul())
  let t684 = @simp.rewrite_tac(@list.List([]))
  let t683 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t682 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (r : Real)"))
  let t681 = @tactics.pop_assum(fn(x678 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s679 = @tactics.mp_tac(x678)
    fn(x680 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s679(x680)
    }
  })
  let t677 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t676 = @tactics.match_mp_tac(@realanalysis.real_infsum_unique())
  let t675 = @tactics.subgoal_then(@term_syntax.parse_term("real_infsum((s : (Num) -> Bool), (i : Num) => (a : (Num) -> Real)(i) * pow((x' : Real), i)) == (f : (Real) -> Real)(x')"), fn(x673 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x673
    @simp.simp_tac(@list.List([th_1]))
  })
  let t671 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t672 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s669 = @tactics.mp_tac(x668)
    fn(x670 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s669(x670)
    }
  }), t671), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t667 = @simp.asm_rewrite_tac(@list.List([]))
  let t662 = @term_syntax.parse_term("(x' : Real)")
  let t663 = @list.List([@term_syntax.parse_term("(n : Num)"), t662])
  let t666 = @tactics.first_x_assum(fn(x665 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s660 = @tactics.mp_tac(x659)
      fn(x661 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s660(x661)
      }
    })(((x664 : @kernel.Thm) => @bool.specl(t663, x664))(x665))
  })
  let t658 = @tactics.repeat_tac(@tactics.strip_tac)
  let t657 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t656 = @tactics.pop_assum(fn(x652 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x652
    @tactics.first_x_assum(fn(x655 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.strip_assume_tac((fn(x654 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x654)(th)
      })(x655))
    })
  })
  let t651 = @tactics.repeat_tac(@tactics.strip_tac)
  let t649 = @simp.expand_tac("y")
  let t648 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (r : Real)"))
  let t647 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t646 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Real) -> Real)((y : Real))"))
  let t645 = @simp.rewrite_tac(@list.List([@realanalysis.real_summable()]))
  let t644 = @simp.expand_tac("y")
  let t650 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (r : Real)")), t644), @calc_rat.real_arith_tac)])), t645), t646), t647), t648), t649), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t640 = @term_syntax.parse_term("(y : Real)")
  let t641 = @term_syntax.parse_term("(x : Real)")
  let t642 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t643 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t642, t641, t640]), power_series_uniform()))
  let t699 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(y : Real) == abs((x : Real)) + ((r : Real) - abs(x)) / real_of_num(2)")), t643), @tactics.ants_tac), t650), t651), t656), t657), t658), t666), @tactics.ants_tac), t667), t672), t675), t676), t677), t681), t682), t683), @calc_rat.real_arith_tac), @tactics.all_tac])), @tactics.gen_tac), t684), t685), @class.cond_cases_tac), t692), t693), t694), t698), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t634 = @term_syntax.parse_term("max((x : Real), real_of_num(0))")
  let t635 = @term_syntax.parse_term("min((x : Real), real_of_num(0))")
  let t636 = @term_syntax.parse_term("(i : Num) => (a : (Num) -> Real)(i) * ((if (x : Real) < real_of_num(0) { -real_of_num(1) } else { real_of_num(1) }) * (pow(x, i + 1) / real_of_num(i + 1)))")
  let t637 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t638 = @term_syntax.parse_term("(f : (Real) -> Real)")
  let t639 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => (x : Real) => (a : (Num) -> Real)(i) * pow(x, i)"), t638, t637, t636, t635, t634]), integral_series()))
  let t742 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @pair.let_tac), t639), @tactics.ants_tac), t699), @tactics.strip_tac), t703), t725), t726), t728), t732), @class.cond_cases_tac), t733), t740), t741)
  power_series_integral_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ r : Real, (∀ x : Real, abs(x) < r → real_sums((i : Num) => a(i) * pow(x, i), f(x), s)) → (∀ x : Real, abs(x) < r → LET((v : Real) => LET_END(real_sums((i : Num) => a(i) * (pow(x, i + 1) / real_of_num(i + 1)), v, s)), if x < real_of_num(0) { -real_integral(real_interval([(x, real_of_num(0))]), f) } else { real_integral(real_interval([(real_of_num(0), x)]), f) }))"), t742))
}

///|
let power_series_integral_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_series_integral")

///|
/// `Series.power_series_integral`
pub fn power_series_integral() -> @kernel.Thm {
  power_series_integral_c.get()
}

///|
/// power_series_integral2
fn step_29() -> Unit raise {
  let t800 = @drule.match_mp(@realanalysis.real_integral_unique())
  let t802 = @tactics.disch_then(fn(x801 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x797 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s798 = @tactics.mp_tac(x797)
      fn(x799 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s798(x799)
      }
    })(t800(x801))
  })
  let t795 = @tactics.repeat_tac(@tactics.pop_assum(fn(x792 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s793 = @tactics.mp_tac(x792)
    fn(x794 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s793(x794)
    }
  }))
  let t791 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t790 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within())
  let t789 = @tactics.repeat_tac(@tactics.strip_tac)
  let t788 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t796 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x785 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s786 = @tactics.mp_tac(x785)
    fn(x787 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s786(x787)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])), t788), t789), t790), t791), t795), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t781 = @term_syntax.parse_term("(x : Real)")
  let t782 = @term_syntax.parse_term("real_of_num(0)")
  let t783 = @term_syntax.parse_term("(f' : (Real) -> Real)")
  let t784 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t783, t782, t781]), @realanalysis.real_fundamental_theorem_of_calculus()))
  let t777 = @drule.match_mp(@realanalysis.real_integral_unique())
  let t779 = @tactics.disch_then(fn(x778 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x774 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s775 = @tactics.mp_tac(x774)
      fn(x776 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s775(x776)
      }
    })(t777(x778))
  })
  let t772 = @tactics.repeat_tac(@tactics.pop_assum(fn(x769 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s770 = @tactics.mp_tac(x769)
    fn(x771 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s770(x771)
    }
  }))
  let t768 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t767 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within())
  let t766 = @tactics.repeat_tac(@tactics.strip_tac)
  let t773 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@realarith.real_lt_imp_le(), @misc.in_real_interval()])), t766), t767), t768), t772), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t763 = @term_syntax.parse_term("real_of_num(0)")
  let t764 = @term_syntax.parse_term("(x : Real)")
  let t765 = @term_syntax.parse_term("(f' : (Real) -> Real)")
  let t780 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Real) -> Real)"), t765, t764, t763]), @realanalysis.real_fundamental_theorem_of_calculus())), @tactics.ants_tac), t773), t779), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t762 = @simp.expand_tac("v")
  let t761 = @tactics.subgoal_then(@term_syntax.parse_term("(v : Real) == (f : (Real) -> Real)((x : Real)) - f(real_of_num(0))"), fn(x759 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x759
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t758 = @tactics.first_assum(fn(x751 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x751
    @tactics.first_x_assum(fn(x757 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x753 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s754 = @tactics.mp_tac(x753)
        fn(x755 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s754(x755)
        }
      })((fn(x756 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x756)(th)
      })(x757))
    })
  })
  let t750 = @tactics.repeat_tac(@tactics.strip_tac)
  let t747 = @drule.match_mp(power_series_integral())
  let t749 = @tactics.disch_then(fn(x748 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x744 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s745 = @tactics.mp_tac(x744)
      fn(x746 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s745(x746)
      }
    })(t747(x748))
  })
  let t743 = @tactics.repeat_tac(@tactics.gen_tac)
  let t803 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@theorems.imp_imp())])), t743), @tactics.disch_tac), t749), t750), t758), @pair.let_tac), t761), t762), @class.cond_cases_tac), t780), t784), @tactics.ants_tac), t796), t802), @calc_rat.real_arith_tac)
  power_series_integral2_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ f' : (Real) -> Real, ∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ r : Real, (∀ x : Real, abs(x) < r → has_real_derivative(f, f'(x), atreal(x))) && (∀ x : Real, abs(x) < r → real_sums((i : Num) => a(i) * pow(x, i), f'(x), s)) → (∀ x : Real, abs(x) < r → real_sums((i : Num) => a(i) * (pow(x, i + 1) / real_of_num(i + 1)), f(x) - f(real_of_num(0)), s))"), t803))
}

///|
let power_series_integral2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_series_integral2")

///|
/// `Series.power_series_integral2`
pub fn power_series_integral2() -> @kernel.Thm {
  power_series_integral2_c.get()
}

///|
/// strict_increasing_num_le
fn step_30() -> Unit raise {
  let t816 = @tactics.pop_assum(fn(x813 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s814 = @tactics.mp_tac(x813)
    fn(x815 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s814(x815)
    }
  })
  let t812 = @simp.rewrite_tac(@list.List([@arith.add1()]))
  let t808 = @term_syntax.parse_term("(n : Num)")
  let t811 = @tactics.first_x_assum(fn(x810 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x805 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s806 = @tactics.mp_tac(x805)
      fn(x807 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s806(x807)
      }
    })(((x809 : @kernel.Thm) => @bool.spec(t808, x809))(x810))
  })
  let t804 = @tactics.try_tac(@int.arith_tac)
  let t817 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), @nums.induct_tac), t804), t811), t812), t816), @int.arith_tac)
  strict_increasing_num_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : (Num) -> Num, (∀ n : Num, h(n) < h(n + 1)) → (∀ n : Num, n <= h(n))"), t817))
}

///|
let strict_increasing_num_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("strict_increasing_num_le")

///|
/// `Series.strict_increasing_num_le`
pub fn strict_increasing_num_le() -> @kernel.Thm {
  strict_increasing_num_le_c.get()
}

///|
/// strict_increasing_num_lt
fn step_31() -> Unit raise {
  let t834 = @term_syntax.parse_term("(m : Num)")
  let t837 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x836 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x831 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s832 = @tactics.mp_tac(x831)
      fn(x833 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s832(x833)
      }
    })(((x835 : @kernel.Thm) => @bool.spec(t834, x835))(x836))
  }))
  let t830 = @simp.asm_rewrite_tac(@list.List([@arith.add1()]))
  let t829 = @class.asm_cases_tac(@term_syntax.parse_term("SUC((n : Num)) == (m : Num)"))
  let t828 = @simp.rewrite_tac(@list.List([@arith.lt_suc()]))
  let t826 = @simp.asm_simp_tac(@list.List([@arith.add1()]))
  let t825 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Num) == 0"))
  let t822 = @term_syntax.parse_term("(m : Num)")
  let t827 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x824 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x819 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s820 = @tactics.mp_tac(x819)
      fn(x821 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s820(x821)
      }
    })(((x823 : @kernel.Thm) => @bool.spec(t822, x823))(x824))
  }), t825), t826), @int.asm_arith_tac), @tactics.all_tac])
  let t818 = @tactics.try_tac(@int.arith_tac)
  let t838 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), @nums.induct_tac), @nums.induct_tac), t818), t827), t828), t829), t830), @tactics.disch_tac), t837), @int.asm_arith_tac)
  strict_increasing_num_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : (Num) -> Num, (∀ n : Num, h(n) < h(n + 1)) → (∀ n : Num, ∀ m : Num, n < m → h(n) < h(m))"), t838))
}

///|
let strict_increasing_num_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("strict_increasing_num_lt")

///|
/// `Series.strict_increasing_num_lt`
pub fn strict_increasing_num_lt() -> @kernel.Thm {
  strict_increasing_num_lt_c.get()
}

///|
/// strict_increasing_num_inj
fn step_32() -> Unit raise {
  let t855 = @tactics.pop_assum(fn(x848 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x848
    @tactics.first_x_assum(fn(x854 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x850 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s851 = @tactics.mp_tac(x850)
        fn(x852 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s851(x852)
        }
      })((fn(x853 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x853)(th)
      })(x854))
    })
  })
  let t847 = @tactics.pop_assum(@tactics.disj_cases_tac)
  let t846 = @simp.asm_rewrite_tac(@list.List([]))
  let t845 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) == (m : Num) || n < m || m < n")))
  let t844 = @tactics.repeat_tac(@tactics.strip_tac)
  let t842 = @drule.match_mp(strict_increasing_num_lt())
  let t856 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x843 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x839 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s840 = @tactics.mp_tac(x839)
      fn(x841 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s840(x841)
      }
    })(t842(x843))
  })), t844), t845), t846), t847), t855), @int.asm_arith_tac)
  strict_increasing_num_inj_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : (Num) -> Num, (∀ n : Num, h(n) < h(n + 1)) → (∀ n : Num, ∀ m : Num, h(n) == h(m) → n == m)"), t856))
}

///|
let strict_increasing_num_inj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("strict_increasing_num_inj")

///|
/// `Series.strict_increasing_num_inj`
pub fn strict_increasing_num_inj() -> @kernel.Thm {
  strict_increasing_num_inj_c.get()
}

///|
/// strict_increasing_num_le_eq
fn step_33() -> Unit raise {
  let t857 = @meson.meson_tac(@list.List([strict_increasing_num_lt(), @arith.le_lt(), @arith.not_le()]))
  strict_increasing_num_le_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : (Num) -> Num, (∀ n : Num, h(n) < h(n + 1)) → (∀ n : Num, ∀ m : Num, (h(n) <= h(m)) == (n <= m))"), t857))
}

///|
let strict_increasing_num_le_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("strict_increasing_num_le_eq")

///|
/// `Series.strict_increasing_num_le_eq`
pub fn strict_increasing_num_le_eq() -> @kernel.Thm {
  strict_increasing_num_le_eq_c.get()
}

///|
/// strict_increasing_num_lt_eq
fn step_34() -> Unit raise {
  let t858 = @meson.meson_tac(@list.List([strict_increasing_num_lt(), @arith.lt_le(), @arith.not_lt()]))
  strict_increasing_num_lt_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : (Num) -> Num, (∀ n : Num, h(n) < h(n + 1)) → (∀ n : Num, ∀ m : Num, (h(n) < h(m)) == (n < m))"), t858))
}

///|
let strict_increasing_num_lt_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("strict_increasing_num_lt_eq")

///|
/// `Series.strict_increasing_num_lt_eq`
pub fn strict_increasing_num_lt_eq() -> @kernel.Thm {
  strict_increasing_num_lt_eq_c.get()
}

///|
/// strict_increasing_num_le2
fn step_35() -> Unit raise {
  let t859 = @meson.meson_tac(@list.List([strict_increasing_num_le(), strict_increasing_num_le_eq(), @arith.le_trans()]))
  strict_increasing_num_le2_c.set(@tactics.prove(@term_syntax.parse_term("∀ h : (Num) -> Num, (∀ n : Num, h(n) < h(n + 1)) → (∀ n : Num, ∀ m : Num, h(n) <= m → n <= m)"), t859))
}

///|
let strict_increasing_num_le2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("strict_increasing_num_le2")

///|
/// `Series.strict_increasing_num_le2`
pub fn strict_increasing_num_le2() -> @kernel.Thm {
  strict_increasing_num_le2_c.get()
}

///|
/// real_sums_image
fn step_36() -> Unit raise {
  let t1009 = @simp.simp_tac(@list.List([]))
  let t1006 = @drule.match_mp(@iterate.sum_image())
  let t1008 = @tactics.pop_assum(fn(x1007 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1003 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1004 = @tactics.mp_tac(x1003)
      fn(x1005 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1004(x1005)
      }
    })(t1006(x1007))
  })
  let t1002 = @list.List([@meson.asm_meson_tac(@list.List([strict_increasing_num_inj()])), @tactics.all_tac])
  let t1001 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, IN(x, INTER((s : (Num) -> Bool), op_dot_dot(0, (k : Num)))) && IN(y, INTER(s, op_dot_dot(0, k))) && (h : (Num) -> Num)(x) == h(y) → x == y"), fn(x998 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s999 = @tactics.assume_tac(x998)
    fn(x1000 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s999(x1000)
    }
  })
  let t997 = @simp.asm_rewrite_tac(@list.List([]))
  let t993 = @term_syntax.parse_term("(k : Num)")
  let t996 = @tactics.first_x_assum(fn(x995 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x990 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s991 = @tactics.mp_tac(x990)
      fn(x992 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s991(x992)
      }
    })(((x994 : @kernel.Thm) => @bool.spec(t993, x994))(x995))
  })
  let t989 = @tactics.remove_then("i_le_k", fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t986 = @simp.asm_rewrite_tac(@list.List([]))
  let t983 = @drule.match_mp(strict_increasing_num_le_eq())
  let t979 = @term_syntax.parse_term("(k : Num)")
  let t980 = @list.List([@term_syntax.parse_term("(x' : Num)"), t979])
  let t985 = @tactics.first_assum(fn(x984 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x982 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x976 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s977 = @tactics.mp_tac(x976)
        fn(x978 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s977(x978)
        }
      })(((x981 : @kernel.Thm) => @bool.specl(t980, x981))(x982))
    })(t983(x984))
  })
  let t974 = @simp.asm_rewrite_tac(@list.List([]))
  let t975 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x' : Num)")), t974), @tactics.all_tac])
  let t972 = @tactics.disch_then(fn(x970 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x970
    @simp.asm_rewrite_tac(@list.List([@equal.gsym(th_2)]))
  })
  let t969 = @tactics.undisch_tac(@term_syntax.parse_term("(x : Num) == (h : (Num) -> Num)((x' : Num))"))
  let t968 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t967 = @simp.asm_rewrite_tac(@list.List([]))
  let t973 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x' : Num)")), t967), t968), t969), t972), @tactics.all_tac])
  let t966 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.in_image(), @iterate.in_numseg(), @arith.le_0()]))
  let t964 = @drule.match_mp(strict_increasing_num_le())
  let t987 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x965 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x961 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s962 = ((x960 : @kernel.Thm) => @tactics.label_tac("h_le", x960))(x961)
      fn(x963 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s962(x963)
      }
    })(t964(x965))
  }), t966), @tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t973), @tactics.conj_tac), t975), t985), t986), @int.asm_arith_tac), @tactics.all_tac])
  let t959 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(IMAGE((h : (Num) -> Num), (s : (Num) -> Bool)), op_dot_dot(0, (n : Num))) == IMAGE(h, INTER(s, op_dot_dot(0, (k : Num))))"), fn(x956 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s957 = @tactics.assume_tac(x956)
    fn(x958 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s957(x958)
    }
  })
  let t954 = @simp.asm_rewrite_tac(@list.List([]))
  let t951 = @term_syntax.parse_term("(N : Num)")
  let t955 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x953 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x948 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s949 = @tactics.mp_tac(x948)
      fn(x950 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s949(x950)
      }
    })(((x952 : @kernel.Thm) => @bool.spec(t951, x952))(x953))
  }), t954), @tactics.all_tac])
  let t947 = @tactics.subgoal_then(@term_syntax.parse_term("(N : Num) <= (k : Num)"), fn(x944 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s945 = @tactics.assume_tac(x944)
    fn(x946 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s945(x946)
    }
  })
  let t943 = @tactics.pop_assum(fn(x940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s941 = ((x939 : @kernel.Thm) => @tactics.label_tac("i_le_k", x939))(x940)
    fn(x942 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s941(x942)
    }
  })
  let t937 = @meson.asm_meson_tac(@list.List([strict_increasing_num_le2()]))
  let t935 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t934 = @simp.asm_rewrite_tac(@list.List([]))
  let t936 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(N : Num)")), t934), t935])
  let t933 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.num_max())]))
  let t932 = @tactics.conv_tac(@class.select_conv)
  let t938 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("k"), t932), t933), @tactics.conj_tac), t936), t937), @tactics.all_tac])
  let t931 = @tactics.subgoal_then(@term_syntax.parse_term("(h : (Num) -> Num)((k : Num)) <= (n : Num) && (∀ i : Num, h(i) <= n → i <= k)"), @tactics.strip_assume_tac)
  let t930 = @simp.abbrev_tac(@term_syntax.parse_term("(k : Num) == select((t : Num) => (h : (Num) -> Num)(t) <= (n : Num) && (∀ i : Num, h(i) <= n → i <= t))"))
  let t929 = @tactics.repeat_tac(@tactics.strip_tac)
  let t928 = @tactics.exists_tac(@term_syntax.parse_term("(h : (Num) -> Num)((N : Num))"))
  let t927 = @tactics.pop_assum(fn(x923 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x923
    @tactics.first_x_assum(fn(x926 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.strip_assume_tac((fn(x925 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x925)(th_1)
      })(x926))
    })
  })
  let t921 = @simp.simp_tac(@list.List([]))
  let t918 = @drule.match_mp(@iterate.sum_image())
  let t920 = @tactics.pop_assum(fn(x919 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x915 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s916 = @tactics.mp_tac(x915)
      fn(x917 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s916(x917)
      }
    })(t918(x919))
  })
  let t914 = @list.List([@meson.asm_meson_tac(@list.List([strict_increasing_num_inj()])), @tactics.all_tac])
  let t913 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, IN(x, INTER((s : (Num) -> Bool), op_dot_dot(0, (n : Num)))) && IN(y, INTER(s, op_dot_dot(0, n))) && (h : (Num) -> Num)(x) == h(y) → x == y"), fn(x910 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s911 = @tactics.assume_tac(x910)
    fn(x912 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s911(x912)
    }
  })
  let t909 = @simp.asm_rewrite_tac(@list.List([]))
  let t905 = @term_syntax.parse_term("(m : Num)")
  let t908 = @tactics.first_x_assum(fn(x907 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x902 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s903 = @tactics.mp_tac(x902)
      fn(x904 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s903(x904)
      }
    })(((x906 : @kernel.Thm) => @bool.spec(t905, x906))(x907))
  })
  let t900 = @simp.asm_rewrite_tac(@list.List([]))
  let t899 = @tactics.exists_tac(@term_syntax.parse_term("(x' : Num)"))
  let t898 = @simp.asm_rewrite_tac(@list.List([]))
  let t896 = @simp.asm_rewrite_tac(@list.List([]))
  let t895 = @tactics.pop_assum(fn(x892 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s893 = @tactics.mp_tac(x892)
    fn(x894 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s893(x894)
    }
  })
  let t897 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x' : Num)")), t895), t896), @tactics.all_tac])
  let t891 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_inter(), @sets.in_image(), @iterate.in_numseg(), @arith.le_0()]))
  let t886 = @term_syntax.parse_term("(n : Num)")
  let t889 = @tactics.remove_then("h_le", fn(x888 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x883 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s884 = @tactics.mp_tac(x883)
      fn(x885 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s884(x885)
      }
    })(((x887 : @kernel.Thm) => @bool.spec(t886, x887))(x888))
  })
  let t890 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("(N : Num) <= (n : Num)")), t889), @int.arith_tac), @tactics.all_tac])
  let t880 = @drule.match_mp(strict_increasing_num_le_eq())
  let t882 = @tactics.first_assum(fn(x881 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x877 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s878 = ((x876 : @kernel.Thm) => @tactics.label_tac("h_le_eq", x876))(x877)
      fn(x879 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s878(x879)
      }
    })(t880(x881))
  })
  let t873 = @drule.match_mp(strict_increasing_num_le())
  let t875 = @tactics.first_assum(fn(x874 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x870 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s871 = ((x869 : @kernel.Thm) => @tactics.label_tac("h_le", x869))(x870)
      fn(x872 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s871(x872)
      }
    })(t873(x874))
  })
  let t901 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(h : (Num) -> Num)((n : Num))")), t875), t882), @tactics.conj_tac), t890), t891), @tactics.gen_tac), @tactics.eq_tac), @tactics.strip_tac), t897), t898), t899), t900), @tactics.all_tac])
  let t868 = @tactics.subgoal_then(@term_syntax.parse_term("∃ m : Num, (N : Num) <= m && INTER(IMAGE((h : (Num) -> Num), (s : (Num) -> Bool)), op_dot_dot(0, m)) == IMAGE(h, INTER(s, op_dot_dot(0, (n : Num))))"), @tactics.strip_assume_tac)
  let t867 = @tactics.repeat_tac(@tactics.strip_tac)
  let t866 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t922 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x862 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x862
    @tactics.first_x_assum(fn(x865 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      @tactics.strip_assume_tac((fn(x864 : @kernel.Thm) -> @kernel.Thm raise {
        @drule.match_mp(x864)(th)
      })(x865))
    })
  }), t866), t867), t868), t901), t908), t909), t913), t914), t920), t921), @tactics.all_tac])
  let t861 = @tactics.repeat_tac(@tactics.strip_tac)
  let t860 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1010 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.real_sums(), @realanalysis.reallim_sequentially()])), t860), @tactics.eq_tac), t861), t922), t927), t928), t929), t930), t931), t938), t943), t947), t955), t959), t987), t989), t996), t997), t1001), t1002), t1008), t1009)
  real_sums_image_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ h : (Num) -> Num, ∀ s : (Num) -> Bool, ∀ l : Real, (∀ n : Num, h(n) < h(n + 1)) → real_sums(f, l, IMAGE(h, s)) == real_sums(o(f, h), l, s)"), t1010))
}

///|
let real_sums_image_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sums_image")

///|
/// `Series.real_sums_image`
pub fn real_sums_image() -> @kernel.Thm {
  real_sums_image_c.get()
}

///|
/// real_summable_image
fn step_37() -> Unit raise {
  let t1024 = @simp.asm_rewrite_tac(@list.List([]))
  let t1025 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(l : Real)")), t1024)
  let t1023 = @simp.asm_rewrite_tac(@list.List([]))
  let t1022 = @tactics.pop_assum(fn(x1019 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1020 = @tactics.mp_tac(x1019)
    fn(x1021 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1020(x1021)
    }
  })
  let t1026 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(l : Real)")), t1022), t1023), t1025])
  let t1018 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1017 = @simp.rewrite_tac(@list.List([@realanalysis.real_summable()]))
  let t1014 = @drule.match_mp(real_sums_image())
  let t1016 = @tactics.disch_then(fn(x1015 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1011 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1012 = @tactics.mp_tac(x1011)
      fn(x1013 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1012(x1013)
      }
    })(t1014(x1015))
  })
  let t1027 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1016), t1017), @tactics.disch_tac), @tactics.eq_tac), t1018), t1026)
  real_summable_image_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ h : (Num) -> Num, ∀ s : (Num) -> Bool, (∀ n : Num, h(n) < h(n + 1)) → real_summable(IMAGE(h, s), f) == real_summable(s, o(f, h))"), t1027))
}

///|
let real_summable_image_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_summable_image")

///|
/// `Series.real_summable_image`
pub fn real_summable_image() -> @kernel.Thm {
  real_summable_image_c.get()
}

///|
/// real_sums_image_odd
fn step_38() -> Unit raise {
  let t1054 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm()]))
  let t1053 = @simp.expand_tac("h")
  let t1052 = @tactics.subgoal_then(@term_syntax.parse_term("o((f : (Num) -> Real), (h : (Num) -> Num)) == ((i : Num) => f(2 * i + 1))"), fn(x1050 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x1050
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t1049 = @tactics.disch_then(fn(x1047 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1047
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t1044 = @drule.match_mp(real_sums_image())
  let t1046 = @tactics.disch_then(fn(x1045 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1041 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1042 = @tactics.mp_tac(x1041)
      fn(x1043 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1042(x1043)
      }
    })(t1044(x1045))
  })
  let t1040 = @list.List([@tactics.then_tac(@simp.expand_tac("h"), @int.arith_tac), @tactics.all_tac])
  let t1039 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (h : (Num) -> Num)(n) < h(n + 1)"), fn(x1036 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1037 = @tactics.mp_tac(x1036)
    fn(x1038 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1037(x1038)
    }
  })
  let t1034 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_univ(), @sets.in_(), @arith.odd_exists(), @arith.add1()]))
  let t1035 = @list.List([@tactics.then_tac(@simp.expand_tac("h"), t1034), @tactics.all_tac])
  let t1033 = @tactics.subgoal_then(@term_syntax.parse_term("ODD == IMAGE((h : (Num) -> Num), UNIV)"), fn(x1031 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1031
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1030 = @simp.abbrev_tac(@term_syntax.parse_term("(h : (Num) -> Num) == ((i : Num) => 2 * i + 1)"))
  let t1029 = @simp.rewrite_tac(@list.List([@realanalysis.real_series_restrict()]))
  let t1028 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.ispec(@term_syntax.parse_term("ODD"), @sets.in_()))]))
  let t1055 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1028), t1029), t1030), t1033), t1035), t1039), t1040), t1046), t1049), t1052), t1053), t1054)
  real_sums_image_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ l : Real, real_sums((i : Num) => if ODD(i) { f(i) } else { real_of_num(0) }, l, UNIV) == real_sums((i : Num) => f(2 * i + 1), l, UNIV)"), t1055))
}

///|
let real_sums_image_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sums_image_odd")

///|
/// `Series.real_sums_image_odd`
pub fn real_sums_image_odd() -> @kernel.Thm {
  real_sums_image_odd_c.get()
}

///|
/// real_sums_image_even
fn step_39() -> Unit raise {
  let t1082 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm()]))
  let t1081 = @simp.expand_tac("h")
  let t1080 = @tactics.subgoal_then(@term_syntax.parse_term("o((f : (Num) -> Real), (h : (Num) -> Num)) == ((i : Num) => f(2 * i))"), fn(x1078 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x1078
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t1077 = @tactics.disch_then(fn(x1075 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1075
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t1072 = @drule.match_mp(real_sums_image())
  let t1074 = @tactics.disch_then(fn(x1073 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1069 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1070 = @tactics.mp_tac(x1069)
      fn(x1071 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1070(x1071)
      }
    })(t1072(x1073))
  })
  let t1068 = @list.List([@tactics.then_tac(@simp.expand_tac("h"), @int.arith_tac), @tactics.all_tac])
  let t1067 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (h : (Num) -> Num)(n) < h(n + 1)"), fn(x1064 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1065 = @tactics.mp_tac(x1064)
    fn(x1066 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1065(x1066)
    }
  })
  let t1062 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_univ(), @sets.in_(), @arith.even_exists(), @arith.add1()]))
  let t1063 = @list.List([@tactics.then_tac(@simp.expand_tac("h"), t1062), @tactics.all_tac])
  let t1061 = @tactics.subgoal_then(@term_syntax.parse_term("EVEN == IMAGE((h : (Num) -> Num), UNIV)"), fn(x1059 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1059
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1058 = @simp.abbrev_tac(@term_syntax.parse_term("(h : (Num) -> Num) == ((i : Num) => 2 * i)"))
  let t1057 = @simp.rewrite_tac(@list.List([@realanalysis.real_series_restrict()]))
  let t1056 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@bool.ispec(@term_syntax.parse_term("EVEN"), @sets.in_()))]))
  let t1083 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1056), t1057), t1058), t1061), t1063), t1067), t1068), t1074), t1077), t1080), t1081), t1082)
  real_sums_image_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ l : Real, real_sums((i : Num) => if EVEN(i) { f(i) } else { real_of_num(0) }, l, UNIV) == real_sums((i : Num) => f(2 * i), l, UNIV)"), t1083))
}

///|
let real_sums_image_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sums_image_even")

///|
/// `Series.real_sums_image_even`
pub fn real_sums_image_even() -> @kernel.Thm {
  real_sums_image_even_c.get()
}

///|
/// n_le_pow_lemma
fn step_40() -> Unit raise {
  let t1157 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (e : Real) → real_of_num(0) <= e"))]))
  let t1156 = @tactics.match_mp_tac(@real.real_pow_le())
  let t1155 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t1154 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t1153 = @list.List([@simp.asm_rewrite_tac(@list.List([@realax.real_le_refl()])), @tactics.all_tac])
  let t1152 = @simp.rewrite_tac(@list.List([@real.real_pow_one(), @realarith.real_mul_rid()]))
  let t1151 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1150 = @simp.rewrite_tac(@list.List([@sets.in_sing()]))
  let t1149 = @tactics.match_mp_tac(@iterate.sum_le_numseg())
  let t1147 = @simp.rewrite_tac(@list.List([@iterate.sum_sing()]))
  let t1146 = @tactics.try_tac(@int.arith_tac)
  let t1145 = @simp.asm_rewrite_tac(@list.List([]))
  let t1144 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1143 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1142 = @simp.rewrite_tac(@list.List([@sets.finite_sing(), @sets.subset(), @sets.in_sing(), @iterate.in_numseg()]))
  let t1141 = @tactics.match_mp_tac(@iterate.sum_eq_superset())
  let t1140 = @simp.once_rewrite_tac(@list.List([@theorems.eq_sym_eq()]))
  let t1139 = @list.List([@simp.rewrite_tac(@list.List([@iterate.sum_sing()])), @tactics.all_tac])
  let t1148 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(r : Real) == sum({2}, (i : Num) => r)"), fn(x1137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1137
    @simp.once_rewrite_tac(@list.List([th_1]))
  }), t1139), t1140), t1141), t1142), t1143), t1144), t1145), t1146), t1147), @tactics.all_tac])
  let t1136 = @tactics.subgoal_then(@term_syntax.parse_term("(r : Real) == sum(op_dot_dot(0, (i : Num)), (k : Num) => if IN(k, {2}) { r } else { real_of_num(0) })"), fn(x1134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1134
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t1133 = @simp.abbrev_tac(@term_syntax.parse_term("(r : Real) == real_of_num(binom(((i : Num), 2))) * pow((e : Real), 2)"))
  let t1132 = @simp.rewrite_tac(@list.List([@binomial.real_binomial_theorem()]))
  let t1131 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + (e : Real) == e + real_of_num(1)"))]))
  let t1129 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le())]))
  let t1128 = @tactics.undisch_tac(@term_syntax.parse_term("(n : Num) <= (i : Num)"))
  let t1127 = @simp.rewrite_tac(@list.List([@real.real_le_pow_2()]))
  let t1126 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1124 = @tactics.repeat_tac(@tactics.pop_assum(fn(x1121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1122 = @tactics.mp_tac(x1121)
    fn(x1123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1122(x1123)
    }
  }))
  let t1120 = @simp.rewrite_tac(@list.List([@real.real_le_pow_2()]))
  let t1119 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1117 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(2) <= real_of_num(2) * real_of_num(1) + (x : Real)) == (real_of_num(0) <= x)")), @real.real_le_pow_2()]))
  let t1116 = @simp.asm_simp_tac(@list.List([@realax.real_mul_linv(), @real.real_lt_pow_2(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (e : Real) → !(e == real_of_num(0))"))]))
  let t1118 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) / (b : Real) + real_of_num(1)) * b == a * (inv(b) * b) + b"))])), t1116), t1117), @tactics.all_tac])
  let t1115 = @tactics.exists_tac(@term_syntax.parse_term("(real_of_num(2) / pow((e : Real), 2) + real_of_num(1)) * pow(e, 2)"))
  let t1125 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.real_le_trans()), t1115), @tactics.conj_tac), t1118), t1119), t1120), t1124), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1114 = @tactics.exists_tac(@term_syntax.parse_term("(real_of_num((n : Num)) - real_of_num(1)) * pow((e : Real), 2)"))
  let t1113 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1112 = @simp.rewrite_tac(@list.List([@realarith.real_pos()]))
  let t1111 = @tactics.match_mp_tac(@real.real_le_lmul())
  let t1110 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= x * ((b : Real) / real_of_num(2)) * (c : Real)) == (x * real_of_num(2) <= x * (b * c))"))]))
  let t1108 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t1107 = @simp.rewrite_tac(@list.List([@binomial.binom_bottom_step_real(), @arith.add1(), @binomial.binom()]))
  let t1109 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.two(), @arith.one()])), t1107), t1108), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1130 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("real_of_num(binom(((i : Num), 2))) == real_of_num(i) * ((real_of_num(i) - real_of_num(1)) / real_of_num(2))"), fn(x1104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1105 = @tactics.assume_tac(x1104)
    fn(x1106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1105(x1106)
    }
  }), t1109), t1110), t1111), t1112), t1113), t1114), @tactics.conj_tac), t1125), t1126), t1127), t1128), t1129), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1102 = @simp.rewrite_tac(@list.List([@real.real_le_pow_2(), @realarith.real_pos()]))
  let t1101 = @tactics.match_mp_tac(@real.real_le_div())
  let t1100 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) <= (b : Real) + a) == (real_of_num(0) <= b)"))]))
  let t1099 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(2) / pow((e : Real), 2) + real_of_num(2)"))
  let t1098 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1097 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1095 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_of_num_le())]))
  let t1094 = @simp.asm_rewrite_tac(@list.List([]))
  let t1093 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t1103 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.le_trans()), t1093), t1094), t1095), t1097), t1098), t1099), t1100), t1101), t1102), @tactics.all_tac])
  let t1092 = @tactics.subgoal_then(@term_syntax.parse_term("2 <= (i : Num)"), fn(x1089 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1090 = @tactics.assume_tac(x1089)
    fn(x1091 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1090(x1091)
    }
  })
  let t1088 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(binom(((i : Num), 2))) * pow((e : Real), 2)"))
  let t1087 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t1086 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1085 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t1084 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("real_of_num(2) / pow((e : Real), 2) + real_of_num(2)"), @real.real_arch_simple()))
  let t1158 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1084), @tactics.strip_tac), t1085), t1086), @tactics.disch_tac), t1087), t1088), t1092), t1103), @tactics.conj_tac), t1130), t1131), t1132), t1133), t1136), t1148), t1149), t1150), t1151), t1152), @class.cond_cases_tac), t1153), t1154), t1155), t1156), t1157)
  n_le_pow_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ e : Real, real_of_num(0) < e → (∃ N : Num, ∀ n : Num, N <= n → real_of_num(n) <= pow(real_of_num(1) + e, n))"), t1158))
}

///|
let n_le_pow_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("n_le_pow_lemma")

///|
/// `Series.n_le_pow_lemma`
pub fn n_le_pow_lemma() -> @kernel.Thm {
  n_le_pow_lemma_c.get()
}

///|
/// real_summable_lmul_eq
fn step_41() -> Unit raise {
  let t1166 = @simp.asm_rewrite_tac(@list.List([]))
  let t1165 = @tactics.match_mp_tac(@realanalysis.real_summable_lmul())
  let t1163 = @simp.asm_rewrite_tac(@list.List([]))
  let t1162 = @tactics.match_mp_tac(@realanalysis.real_summable_lmul())
  let t1161 = @list.List([@simp.asm_simp_tac(@list.List([@realax.real_mul_assoc(), @realax.real_mul_linv(), @realax.real_mul_lid(), @class.eta_ax()])), @tactics.all_tac])
  let t1164 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(f : (Num) -> Real) == ((i : Num) => inv((c : Real)) * (c * f(i)))"), fn(x1159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1159
    @simp.once_rewrite_tac(@list.List([th]))
  }), t1161), t1162), t1163), @tactics.all_tac])
  let t1167 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), @tactics.disch_tac), t1164), t1165), t1166)
  real_summable_lmul_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ f : (Num) -> Real, ∀ s : (Num) -> Bool, !(c == real_of_num(0)) → real_summable(s, (i : Num) => c * f(i)) == real_summable(s, f)"), t1167))
}

///|
let real_summable_lmul_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_summable_lmul_eq")

///|
/// `Series.real_summable_lmul_eq`
pub fn real_summable_lmul_eq() -> @kernel.Thm {
  real_summable_lmul_eq_c.get()
}

///|
/// summable_power_series_shift
fn step_42() -> Unit raise {
  let t1190 = @simp.asm_simp_tac(@list.List([]))
  let t1188 = @simp.asm_simp_tac(@list.List([@real.real_div_refl(), @real.real_pow_nz(), @realax.real_mul_lid()]))
  let t1187 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * ((a : Real) * ((x2 : Real) / x)) == x / x * (a * x2)"))]))
  let t1186 = @simp.asm_simp_tac(@list.List([@real.real_pow_sub()]))
  let t1185 = @simp.rewrite_tac(@list.List([]))
  let t1184 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1189 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(k : Num)")), t1184), t1185), t1186), t1187), t1188), @tactics.all_tac])
  let t1181 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t1182 = @term_syntax.parse_term("(i : Num) => pow((x : Real), (k : Num)) * ((a : (Num) -> Real)(i) * pow(x, i - k))")
  let t1183 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => (a : (Num) -> Real)(i) * pow((x : Real), i)"), t1182, t1181]), @realanalysis.real_summable_iff_eventually()))
  let t1180 = @simp.rewrite_tac(@list.List([]))
  let t1179 = @tactics.disch_then(fn(x1177 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1177
    @simp.once_rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t1176 = @simp.asm_simp_tac(@list.List([@real.real_pow_nz()]))
  let t1175 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pow((x : Real), (k : Num))"), real_summable_lmul_eq()))
  let t1173 = @simp.asm_simp_tac(@list.List([@real.real_pow_zero(), @int.arith_rule(@term_syntax.parse_term("(n : Num) >= (k : Num) + 2 → !(n - k == 0)"))]))
  let t1172 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1171 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) + 2"))
  let t1170 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.real_summable_0()])), @tactics.all_tac])
  let t1169 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(0)"))
  let t1174 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_summable_comparison()), t1169), @tactics.conj_tac), t1170), t1171), t1172), t1173), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1168 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t1191 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1168), t1174), t1175), t1176), t1179), t1180), t1183), @tactics.ants_tac), t1189), t1190)
  summable_power_series_shift_c.set(@tactics.prove(@term_syntax.parse_term("∀ k : Num, ∀ s : (Num) -> Bool, ∀ a : (Num) -> Real, ∀ x : Real, real_summable(s, (i : Num) => a(i) * pow(x, i)) → real_summable(s, (i : Num) => a(i) * pow(x, i - k))"), t1191))
}

///|
let summable_power_series_shift_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("summable_power_series_shift")

///|
/// `Series.summable_power_series_shift`
pub fn summable_power_series_shift() -> @kernel.Thm {
  summable_power_series_shift_c.get()
}

///|
/// power_sum_derivative_shift_lemma
fn step_43() -> Unit raise {
  let t1199 = @simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_lzero()]))
  let t1198 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1197 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((A : Bool) && (B : Bool)) && ((!A || (C : Bool)) || !B)) == (A && B && C)"))]))
  let t1196 = @simp.rewrite_tac(@list.List([@sets.in_inter(), @sets.in_diff(), @class.de_morgan_thm(), @sets.in_sing()]))
  let t1195 = @list.List([@simp.simp_tac(@list.List([@sets.subset(), @sets.in_inter(), @sets.in_diff()])), @tactics.all_tac])
  let t1194 = @simp.asm_simp_tac(@list.List([@sets.finite_inter(), @iterate.finite_numseg(), @sets.subset_inter(), @sets.inter_subset()]))
  let t1193 = @tactics.match_mp_tac(@iterate.sum_eq_superset())
  let t1192 = @tactics.match_mp_tac(@theorems.eq_sym())
  let t1200 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1192), t1193), t1194), @tactics.conj_tac), t1195), t1196), t1197), t1198), t1199)
  power_sum_derivative_shift_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ n : Num, sum(INTER(DIFF(s, {0}), op_dot_dot(0, n)), (i : Num) => real_of_num(i) * a(i)) == sum(INTER(s, op_dot_dot(0, n)), (i : Num) => real_of_num(i) * a(i))"), t1200))
}

///|
let power_sum_derivative_shift_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_sum_derivative_shift_lemma")

///|
/// `Series.power_sum_derivative_shift_lemma`
pub fn power_sum_derivative_shift_lemma() -> @kernel.Thm {
  power_sum_derivative_shift_lemma_c.get()
}

///|
/// power_sum_derivative_shift_lemma2
fn step_44() -> Unit raise {
  let t1227 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) == 0) → SUC(PRE(x)) == x"))]))
  let t1226 = @simp.rewrite_tac(@list.List([@sets.in_diff(), @sets.in_inter(), @sets.in_sing(), @trivia.o_thm()]))
  let t1225 = @simp.expand_tac("t")
  let t1224 = @tactics.match_mp_tac(@iterate.sum_eq())
  let t1223 = @tactics.disch_then(fn(x1221 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1221
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t1219 = @simp.rewrite_tac(@list.List([@sets.in_inter(), @sets.in_diff(), @sets.in_sing()]))
  let t1218 = @simp.expand_tac("t")
  let t1220 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1218), t1219), @int.arith_tac), @tactics.all_tac])
  let t1215 = @term_syntax.parse_term("(t : (Num) -> Bool)")
  let t1216 = @term_syntax.parse_term("(i : Num) => real_of_num(SUC(i)) * (a : (Num) -> Real)(SUC(i))")
  let t1217 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("PRE"), t1216, t1215]), @iterate.sum_image()))
  let t1214 = @simp.asm_rewrite_tac(@list.List([]))
  let t1213 = @simp.once_rewrite_tac(@list.List([@equal.gsym(power_sum_derivative_shift_lemma())]))
  let t1212 = @simp.abbrev_tac(@term_syntax.parse_term("(t : (Num) -> Bool) == INTER(DIFF((s : (Num) -> Bool), {0}), op_dot_dot(0, (n : Num)))"))
  let t1208 = @simp.rewrite_tac(@list.List([@arith.le_0()]))
  let t1207 = @simp.asm_rewrite_tac(@list.List([]))
  let t1209 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x' : Num)")), t1207), @int.arith_tac)
  let t1206 = @simp.asm_rewrite_tac(@list.List([]))
  let t1210 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x' : Num)")), t1206), @int.asm_arith_tac), t1209, t1208, @int.asm_arith_tac])
  let t1205 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1211 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_inter(), @sets.in_diff(), @iterate.in_numseg(), @sets.in_sing()])), @tactics.gen_tac), @tactics.eq_tac), t1205), t1210), @tactics.all_tac])
  let t1204 = @tactics.subgoal_then(@term_syntax.parse_term("INTER(IMAGE(PRE, DIFF((s : (Num) -> Bool), {0})), op_dot_dot(0, PRE((n : Num)))) == IMAGE(PRE, INTER(DIFF(s, {0}), op_dot_dot(0, n)))"), fn(x1202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1202
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1201 = @tactics.match_mp_tac(@theorems.eq_sym())
  let t1228 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1201), t1204), t1211), t1212), t1213), t1214), t1217), @tactics.ants_tac), t1220), t1223), t1224), @tactics.gen_tac), t1225), t1226), @tactics.strip_tac), t1227)
  power_sum_derivative_shift_lemma2_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ n : Num, 0 < n → sum(INTER(IMAGE(PRE, DIFF(s, {0})), op_dot_dot(0, PRE(n))), (i : Num) => real_of_num(SUC(i)) * a(SUC(i))) == sum(INTER(s, op_dot_dot(0, n)), (i : Num) => real_of_num(i) * a(i))"), t1228))
}

///|
let power_sum_derivative_shift_lemma2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_sum_derivative_shift_lemma2")

///|
/// `Series.power_sum_derivative_shift_lemma2`
pub fn power_sum_derivative_shift_lemma2() -> @kernel.Thm {
  power_sum_derivative_shift_lemma2_c.get()
}

///|
/// power_sum_derivative_shift_lemma3
fn step_45() -> Unit raise {
  let t1232 = @simp.asm_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((i : Num)) - 1 == i")), @realax.real_mul_assoc()]))
  let t1229 = @term_syntax.parse_term("(n : Num)")
  let t1230 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t1231 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => (a : (Num) -> Real)(i) * pow((x : Real), i - 1)"), t1230, t1229]), power_sum_derivative_shift_lemma2()))
  let t1233 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1231), t1232)
  power_sum_derivative_shift_lemma3_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ n : Num, ∀ x : Real, 0 < n → sum(INTER(IMAGE(PRE, DIFF(s, {0})), op_dot_dot(0, PRE(n))), (i : Num) => real_of_num(SUC(i)) * a(SUC(i)) * pow(x, i)) == sum(INTER(s, op_dot_dot(0, n)), (i : Num) => real_of_num(i) * a(i) * pow(x, i - 1))"), t1233))
}

///|
let power_sum_derivative_shift_lemma3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_sum_derivative_shift_lemma3")

///|
/// `Series.power_sum_derivative_shift_lemma3`
pub fn power_sum_derivative_shift_lemma3() -> @kernel.Thm {
  power_sum_derivative_shift_lemma3_c.get()
}

///|
/// power_series_derivative_shift_lemma
fn step_46() -> Unit raise {
  let t1235 = @simp.rewrite_tac(@list.List([power_sum_derivative_shift_lemma()]))
  let t1234 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums()]))
  let t1236 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1234), t1235)
  power_series_derivative_shift_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ l : Real, real_sums((i : Num) => real_of_num(i) * a(i), l, s) == real_sums((i : Num) => real_of_num(i) * a(i), l, DIFF(s, {0}))"), t1236))
}

///|
let power_series_derivative_shift_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_series_derivative_shift_lemma")

///|
/// `Series.power_series_derivative_shift_lemma`
pub fn power_series_derivative_shift_lemma() -> @kernel.Thm {
  power_series_derivative_shift_lemma_c.get()
}

///|
/// power_series_derivative_shift
fn step_47() -> Unit raise {
  let t1264 = @simp.asm_rewrite_tac(@list.List([]))
  let t1265 = @tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1261 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1262 = @tactics.mp_tac(x1261)
    fn(x1263 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1262(x1263)
    }
  }), t1264), @int.arith_tac)
  let t1266 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((a : Num) == 0) → SUC(PRE(a)) == a"))]))
  let t1260 = @simp.asm_rewrite_tac(@list.List([]))
  let t1259 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num)"))
  let t1258 = @tactics.try_tac(@int.asm_arith_tac)
  let t1267 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("PRE((x : Num))")), @tactics.conj_tac), t1258), t1259), t1260), t1266, t1265])
  let t1257 = @simp.asm_rewrite_tac(@list.List([]))
  let t1256 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1255 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_diff(), @sets.in_image(), @sets.in_sing()]))
  let t1254 = @simp.expand_tac("t")
  let t1253 = @simp.gen_rewrite_tac(fn(x1250 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s1251 = @equal.land_conv(x1250)
    fn(x1252 : @kernel.Term) -> @kernel.Thm raise {
      s1251(x1252)
    }
  }, @list.List([power_series_derivative_shift_lemma()]))
  let t1249 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_mul_assoc())]))
  let t1248 = @tactics.disch_then(fn(x1246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1246
    @simp.rewrite_tac(@list.List([@equal.gsym(th_1)]))
  })
  let t1245 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) < SUC(n + 1)"))]))
  let t1242 = @term_syntax.parse_term("(t : (Num) -> Bool)")
  let t1243 = @term_syntax.parse_term("SUC")
  let t1244 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => real_of_num(i) * (a : (Num) -> Real)(i) * pow((x : Real), i - 1)"), t1243, t1242]), real_sums_image()))
  let t1241 = @list.List([@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm(), @int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) - 1 == n")), @realax.real_mul_assoc()])), @tactics.all_tac])
  let t1240 = @tactics.subgoal_then(@term_syntax.parse_term("((i : Num) => real_of_num(SUC(i)) * (a : (Num) -> Real)(SUC(i)) * pow((x : Real), i)) == o((i : Num) => real_of_num(i) * a(i) * pow(x, i - 1), SUC)"), fn(x1238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1238
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1237 = @simp.abbrev_tac(@term_syntax.parse_term("(t : (Num) -> Bool) == IMAGE(PRE, DIFF((s : (Num) -> Bool), {0}))"))
  let t1268 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1237), t1240), t1241), t1244), t1245), t1248), t1249), t1253), @tactics.ap_term_tac), t1254), t1255), @tactics.gen_tac), @tactics.eq_tac), t1256), t1257), t1267)
  power_series_derivative_shift_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ x : Real, ∀ l : Real, real_sums((i : Num) => real_of_num(i) * a(i) * pow(x, i - 1), l, s) == real_sums((i : Num) => real_of_num(SUC(i)) * a(SUC(i)) * pow(x, i), l, IMAGE(PRE, DIFF(s, {0})))"), t1268))
}

///|
let power_series_derivative_shift_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_series_derivative_shift")

///|
/// `Series.power_series_derivative_shift`
pub fn power_series_derivative_shift() -> @kernel.Thm {
  power_series_derivative_shift_c.get()
}

///|
/// summable_power_series_derivative
fn step_48() -> Unit raise {
  let t1325 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1324 = @tactics.match_mp_tac(@real.real_pow_le())
  let t1322 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@arith.ge())]))
  let t1321 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1320 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs(real_of_num((n : Num))) == real_of_num(n)"))]))
  let t1319 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (e : Real) → abs(real_of_num(1) + e) == real_of_num(1) + e"))]))
  let t1318 = @simp.rewrite_tac(@list.List([@real.real_abs_pos()]))
  let t1323 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@real.real_le_rmul()), t1318), t1319), t1320), t1321), t1322), @tactics.all_tac])
  let t1317 = @tactics.match_mp_tac(@real.real_le_rmul())
  let t1316 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((a : (Num) -> Real)((n : Num))) * (pow((t : Real), n) * (y : Real)) == y * abs(a(n)) * pow(t, n)"))]))
  let t1315 = @simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_pow(), @real.real_pow_mul()]))
  let t1314 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1313 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t1312 = @simp.asm_rewrite_tac(@list.List([]))
  let t1311 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(e : Real)"), n_le_pow_lemma()))
  let t1309 = @simp.asm_simp_tac(@list.List([]))
  let t1308 = @tactics.mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < (y : Real) → abs(y) == y")))
  let t1307 = @simp.asm_rewrite_tac(@list.List([]))
  let t1306 = @tactics.exists_tac(@term_syntax.parse_term("(y : Real)"))
  let t1310 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_power_series_conv_imp_absconv()), t1306), t1307), t1308), t1309), @tactics.all_tac])
  let t1305 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => abs((a : (Num) -> Real)(i) * pow((x : Real) * (real_of_num(1) + (e : Real)), i))"))
  let t1304 = @tactics.match_mp_tac(@realanalysis.real_summable_comparison())
  let t1302 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (y : Real)"))
  let t1301 = @simp.asm_simp_tac(@list.List([@calc_rat.real_field(@term_syntax.parse_term("∀ x : Real, !(x == real_of_num(0)) → x * (((y : Real) / x - real_of_num(1)) / real_of_num(2)) == (y - x) / real_of_num(2)"))]))
  let t1300 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * (real_of_num(1) + (e : Real)) == x + x * e"))]))
  let t1299 = @simp.expand_tac("e")
  let t1303 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@real.real_abs_mul(), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (e : Real) → abs(real_of_num(1) + e) == real_of_num(1) + e"))])), t1299), t1300), t1301), t1302), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1298 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real) * (real_of_num(1) + (e : Real))) < (y : Real)"), fn(x1295 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1296 = @tactics.assume_tac(x1295)
    fn(x1297 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1296(x1297)
    }
  })
  let t1293 = @simp.asm_simp_tac(@list.List([@real.real_lt_rdiv_eq(), @realax.real_mul_lid()]))
  let t1292 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (a : Real) - (b : Real)) == (b < a)"))]))
  let t1291 = @tactics.try_tac(@calc_rat.real_arith_tac)
  let t1290 = @tactics.match_mp_tac(@real.real_lt_div())
  let t1294 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("e"), t1290), @tactics.conj_tac), t1291), t1292), t1293), @tactics.all_tac])
  let t1289 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (e : Real)"), fn(x1286 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1287 = @tactics.assume_tac(x1286)
    fn(x1288 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1287(x1288)
    }
  })
  let t1285 = @simp.abbrev_tac(@term_syntax.parse_term("(e : Real) == ((y : Real) / abs((x : Real)) - real_of_num(1)) / real_of_num(2)"))
  let t1284 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x1281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1282 = @tactics.mp_tac(x1281)
    fn(x1283 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1282(x1283)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1280 = @tactics.subgoal_then(@term_syntax.parse_term("!((y : Real) == real_of_num(0)) && real_of_num(0) < y && real_of_num(0) < abs((x : Real)) && !(abs(x) == real_of_num(0))"), fn(x1277 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1278 = @tactics.assume_tac(x1277)
    fn(x1279 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1278(x1279)
    }
  })
  let t1275 = @simp.asm_simp_tac(@list.List([@real.real_pow_zero(), @int.arith_rule(@term_syntax.parse_term("(n : Num) >= 2 → !(n == 0)"))]))
  let t1274 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1273 = @tactics.exists_tac(@term_syntax.parse_term("2"))
  let t1272 = @list.List([@simp.rewrite_tac(@list.List([@realanalysis.real_summable_0()])), @tactics.all_tac])
  let t1271 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(0)"))
  let t1276 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_summable_comparison()), t1271), @tactics.conj_tac), t1272), t1273), t1274), t1275), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1270 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) == real_of_num(0)"))
  let t1269 = @tactics.match_mp_tac(summable_power_series_shift())
  let t1326 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1269), t1270), t1276), t1280), t1284), t1285), t1289), t1294), t1298), t1303), t1304), t1305), @tactics.conj_tac), t1310), t1311), t1312), @tactics.strip_tac), t1313), t1314), t1315), t1316), t1317), @tactics.conj_tac), t1323), t1324), t1325)
  summable_power_series_derivative_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ y : Real, real_summable(s, (i : Num) => a(i) * pow(y, i)) → (∀ x : Real, abs(x) < y → real_summable(s, (i : Num) => real_of_num(i) * a(i) * pow(x, i - 1)))"), t1326))
}

///|
let summable_power_series_derivative_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("summable_power_series_derivative")

///|
/// `Series.summable_power_series_derivative`
pub fn summable_power_series_derivative() -> @kernel.Thm {
  summable_power_series_derivative_c.get()
}

///|
/// power_series_has_derivative
fn step_49() -> Unit raise {
  let t1558 = @simp.asm_rewrite_tac(@list.List([]))
  let t1557 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1555 = @simp.asm_rewrite_tac(@list.List([]))
  let t1554 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1553 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Real) -> Real)((w : Real))"))
  let t1556 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.real_summable()])), t1553), t1554), t1555), @tactics.all_tac])
  let t1550 = @term_syntax.parse_term("(w : Real)")
  let t1551 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t1552 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t1551, t1550]), summable_power_series_derivative()))
  let t1549 = @simp.rewrite_tac(@list.List([@realanalysis.real_sums_infsum()]))
  let t1547 = @simp.asm_rewrite_tac(@list.List([]))
  let t1546 = @tactics.disch_then(fn(x1544 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1544
    @simp.once_rewrite_tac(@list.List([@equal.gsym(th)]))
  })
  let t1541 = @drule.match_mp(@realanalysis.has_real_derivative_within_real_open())
  let t1543 = @tactics.pop_assum(fn(x1542 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1538 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1539 = @tactics.mp_tac(x1538)
      fn(x1540 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1539(x1540)
      }
    })(t1541(x1542))
  })
  let t1536 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (w : Real)"))
  let t1537 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@metric.real_open_real_interval(), @misc.in_real_interval()])), t1536), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1535 = @tactics.subgoal_then(@term_syntax.parse_term("IN((x : Real), real_interval((-(w : Real), w))) && real_open(real_interval((-w, w)))"), fn(x1532 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1533 = @tactics.assume_tac(x1532)
    fn(x1534 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1533(x1534)
    }
  })
  let t1530 = @tactics.pop_assum(fn(x1527 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1528 = @tactics.mp_tac(x1527)
    fn(x1529 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1528(x1529)
    }
  })
  let t1526 = @tactics.pop_assum(fn(x1523 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1524 = @tactics.mp_tac(x1523)
    fn(x1525 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1524(x1525)
    }
  })
  let t1522 = @tactics.pop_assum(fn(x1519 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1520 = @tactics.mp_tac(x1519)
    fn(x1521 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1520(x1521)
    }
  })
  let t1518 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1531 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1518), t1522), t1526), t1530), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1517 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < (w : Real)")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1515 = @term_syntax.parse_term("((w : Real) - abs((x : Real))) / real_of_num(2)")
  let t1516 = @tactics.map_every(fn(x1512 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1513 = @tactics.exists_tac(x1512)
    fn(x1514 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1513(x1514)
    }
  }, @list.List([@term_syntax.parse_term("(g : (Real) -> Real)"), t1515]))
  let t1511 = @tactics.match_mp_tac(@realanalysis.has_real_derivative_transform_atreal())
  let t1510 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1509 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x1506 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1507 = @tactics.mp_tac(x1506)
    fn(x1508 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1507(x1508)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1502 = @term_syntax.parse_term("(x : Real)")
  let t1505 = @tactics.first_x_assum(fn(x1504 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1499 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1500 = @tactics.mp_tac(x1499)
      fn(x1501 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1500(x1501)
      }
    })(((x1503 : @kernel.Thm) => @bool.spec(t1502, x1503))(x1504))
  })
  let t1498 = @tactics.pop_assum(fn(x1495 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1496 = @tactics.mp_tac(x1495)
    fn(x1497 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1496(x1497)
    }
  })
  let t1493 = @simp.asm_simp_tac(@list.List([]))
  let t1492 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x1489 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1490 = @tactics.mp_tac(x1489)
    fn(x1491 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1490(x1491)
    }
  })), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1485 = @term_syntax.parse_term("(y : Real)")
  let t1488 = @tactics.first_x_assum(fn(x1487 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1482 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1483 = @tactics.mp_tac(x1482)
      fn(x1484 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1483(x1484)
      }
    })(((x1486 : @kernel.Thm) => @bool.spec(t1485, x1486))(x1487))
  })
  let t1480 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t1481 = @tactics.map_every(fn(x1477 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1478 = @tactics.exists_tac(x1477)
    fn(x1479 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1478(x1479)
    }
  }, @list.List([@term_syntax.parse_term("(n : Num) => (a : (Num) -> Real)(n) * pow((y : Real), n)"), t1480]))
  let t1476 = @tactics.match_mp_tac(@realanalysis.real_series_unique())
  let t1475 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t1472 = @tactics.remove_then("hw", fn(x1469 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1470 = @tactics.mp_tac(x1469)
    fn(x1471 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1470(x1471)
    }
  })
  let t1473 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1466 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1467 = @tactics.mp_tac(x1466)
    fn(x1468 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1467(x1468)
    }
  }), t1472), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1462 = @term_syntax.parse_term("(y : Real)")
  let t1465 = @tactics.first_x_assum(fn(x1464 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1459 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1460 = @tactics.mp_tac(x1459)
      fn(x1461 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1460(x1461)
      }
    })(((x1463 : @kernel.Thm) => @bool.spec(t1462, x1463))(x1464))
  })
  let t1494 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1465), @tactics.ants_tac), t1473), @tactics.strip_tac), t1475), t1476), t1481), t1488), @tactics.ants_tac), t1492), t1493), @tactics.all_tac])
  let t1548 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ y : Real, abs(y) < (w : Real) → (g : (Real) -> Real)(y) == (f : (Real) -> Real)(y)"), fn(x1456 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1457 = ((x1455 : @kernel.Thm) => @tactics.label_tac("eq", x1455))(x1456)
    fn(x1458 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1457(x1458)
    }
  }), t1494), t1498), t1505), @tactics.ants_tac), t1509), t1510), t1511), t1516), @tactics.conj_tac), t1517), @tactics.conj_tac), t1531), t1535), t1537), t1543), t1546), t1547), @tactics.all_tac])
  let t1454 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1453 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => real_infsum((s : (Num) -> Bool), (i : Num) => real_of_num(i) * (a : (Num) -> Real)(i) * pow(x, i - 1))"))
  let t1449 = @simp.asm_simp_tac(@list.List([@real.real_pow_zero(), @int.arith_rule(@term_syntax.parse_term("(n : Num) >= 1 → !(n == 0)"))]))
  let t1448 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1447 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t1445 = @simp.rewrite_tac(@list.List([@realanalysis.real_series_0()]))
  let t1446 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)")), t1445), @tactics.all_tac])
  let t1444 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(0)"))
  let t1443 = @tactics.match_mp_tac(@realanalysis.real_series_comparison())
  let t1442 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x1439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1440 = @tactics.mp_tac(x1439)
    fn(x1441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1440(x1441)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1438 = @simp.rewrite_tac(@list.List([@theorems.right_exists_and_thm()]))
  let t1450 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)")), t1438), @tactics.conj_tac), t1442), t1443), t1444), @tactics.conj_tac), t1446), t1447), t1448), t1449), @calc_rat.real_arith_tac)
  let t1437 = @simp.simp_tac(@list.List([power_series_derivative_shift(), @realarith.real_lt_imp_le()]))
  let t1436 = @simp.rewrite_tac(@list.List([@realanalysis.real_infsum()]))
  let t1435 = @simp.asm_simp_tac(@list.List([power_sum_derivative_shift_lemma3()]))
  let t1433 = @tactics.pop_assum(fn(x1430 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1431 = @tactics.mp_tac(x1430)
    fn(x1432 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1431(x1432)
    }
  })
  let t1429 = @tactics.pop_assum(fn(x1426 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1427 = @tactics.mp_tac(x1426)
    fn(x1428 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1427(x1428)
    }
  })
  let t1425 = @simp.rewrite_tac(@list.List([@misc.in_real_interval()]))
  let t1424 = @tactics.pop_assum(fn(x1421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1422 = @tactics.mp_tac(x1421)
    fn(x1423 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1422(x1423)
    }
  })
  let t1434 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x1418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1419 = @tactics.mp_tac(x1418)
    fn(x1420 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1419(x1420)
    }
  }), t1424), @int.arith_tac), @tactics.all_tac])), t1425), t1429), t1433), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1413 = @term_syntax.parse_term("(t : Real)")
  let t1414 = @list.List([@term_syntax.parse_term("PRE((n : Num))"), t1413])
  let t1417 = @tactics.first_x_assum(fn(x1416 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1410 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1411 = @tactics.mp_tac(x1410)
      fn(x1412 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1411(x1412)
      }
    })(((x1415 : @kernel.Thm) => @bool.specl(t1414, x1415))(x1416))
  })
  let t1409 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x1406 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1407 = @tactics.mp_tac(x1406)
    fn(x1408 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1407(x1408)
    }
  }), @int.arith_tac), @tactics.all_tac])
  let t1405 = @tactics.subgoal_then(@term_syntax.parse_term("0 < (n : Num)"), fn(x1402 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1403 = @tactics.assume_tac(x1402)
    fn(x1404 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1403(x1404)
    }
  })
  let t1401 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : Real)"))
  let t1400 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num) + 1"))
  let t1399 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1398 = @simp.asm_rewrite_tac(@list.List([]))
  let t1394 = @term_syntax.parse_term("(e : Real)")
  let t1397 = @tactics.disch_then(fn(x1396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1391 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1392 = @tactics.mp_tac(x1391)
      fn(x1393 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1392(x1393)
      }
    })(((x1395 : @kernel.Thm) => @bool.spec(t1394, x1395))(x1396))
  })
  let t1389 = @simp.asm_rewrite_tac(@list.List([]))
  let t1388 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1387 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@realanalysis.real_summable())]))
  let t1390 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.real_summable(), @equal.gsym(power_series_derivative_shift())])), t1387), t1388), t1389), @tactics.all_tac])
  let t1386 = @simp.rewrite_tac(@list.List([]))
  let t1382 = @term_syntax.parse_term("(y : Real)")
  let t1383 = @term_syntax.parse_term("(w : Real)")
  let t1384 = @term_syntax.parse_term("IMAGE(PRE, DIFF((s : (Num) -> Bool), {0}))")
  let t1385 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i : Num) => real_of_num(SUC(i)) * (a : (Num) -> Real)(SUC(i))"), t1384, t1383, t1382]), power_series_uniform()))
  let t1380 = @simp.asm_rewrite_tac(@list.List([]))
  let t1379 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1378 = @tactics.exists_tac(@term_syntax.parse_term("(f : (Real) -> Real)((y2 : Real))"))
  let t1381 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.real_summable()])), t1378), t1379), t1380), @tactics.all_tac])
  let t1375 = @term_syntax.parse_term("(y2 : Real)")
  let t1376 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t1377 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : (Num) -> Real)"), t1376, t1375]), summable_power_series_derivative()))
  let t1373 = @simp.expand_tac("y")
  let t1372 = @simp.expand_tac("y2")
  let t1374 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.remove_then("hw", fn(x1369 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1370 = @tactics.mp_tac(x1369)
    fn(x1371 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1370(x1371)
    }
  }), t1372), t1373), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1368 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < (y : Real) && abs(y) < (r : Real) && (w : Real) < y && abs(w) < y && abs(w) < abs(y) && real_of_num(0) < (y2 : Real) && abs(y2) < r && y < y2 && abs(y) < abs(y2) && abs(y) < y2"), fn(x1365 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1366 = ((x1364 : @kernel.Thm) => @tactics.label_tac("hy", x1364))(x1365)
    fn(x1367 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1366(x1367)
    }
  })
  let t1363 = @simp.abbrev_tac(@term_syntax.parse_term("(y2 : Real) == ((y : Real) + (r : Real)) / real_of_num(2)"))
  let t1451 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.abbrev_tac(@term_syntax.parse_term("(y : Real) == ((r : Real) + (w : Real)) / real_of_num(2)")), t1363), t1368), t1374), t1377), @tactics.ants_tac), t1381), @tactics.disch_tac), t1385), t1386), @tactics.ants_tac), t1390), t1397), t1398), t1399), t1400), @tactics.gen_tac), t1401), @tactics.disch_tac), t1405), t1409), t1417), @tactics.ants_tac), t1434), t1435), t1436), t1437)
  let t1452 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.has_real_derivative_atreal_within()), @realanalysis.real_diff_tac), @calc_rat.real_arith_tac), t1451, t1450, @tactics.all_tac])
  let t1362 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1361 = @simp.rewrite_tac(@list.List([@misc.is_realinterval_interval(), @misc.in_real_interval()]))
  let t1356 = @term_syntax.parse_term("(s : (Num) -> Bool)")
  let t1357 = @term_syntax.parse_term("(x : Real) => real_infsum((s : (Num) -> Bool), (i : Num) => real_of_num(i) * (a : (Num) -> Real)(i) * pow(x, i - 1))")
  let t1358 = @term_syntax.parse_term("(i : Num) => (x : Real) => real_of_num(i) * (a : (Num) -> Real)(i) * pow(x, i - 1)")
  let t1359 = @term_syntax.parse_term("(i : Num) => (x : Real) => (a : (Num) -> Real)(i) * pow(x, i)")
  let t1360 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_interval((-(w : Real), w))"), t1359, t1358, t1357, t1356]), @realanalysis.has_real_derivative_series()))
  let t1355 = @tactics.disch_then(fn(x1352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1353 = ((x1351 : @kernel.Thm) => @tactics.label_tac("hw", x1351))(x1352)
    fn(x1354 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1353(x1354)
    }
  })
  let t1349 = @tactics.pop_assum(fn(x1346 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1347 = @tactics.mp_tac(x1346)
    fn(x1348 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1347(x1348)
    }
  })
  let t1345 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1344 = @simp.rewrite_tac(@list.List([]))
  let t1343 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x1340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1341 = @tactics.mp_tac(x1340)
    fn(x1342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1341(x1342)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1336 = @term_syntax.parse_term("(abs((x : Real)) + (r : Real)) / real_of_num(2)")
  let t1339 = @tactics.first_x_assum(fn(x1338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1334 = @tactics.mp_tac(x1333)
      fn(x1335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1334(x1335)
      }
    })(((x1337 : @kernel.Thm) => @bool.spec(t1336, x1337))(x1338))
  })
  let t1332 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (p : (Real, Real) -> Real)((abs(x) + (r : Real)) / real_of_num(2), x)"))
  let t1331 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(p : (Real, Real) -> Real)"))(fn(x1328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1329 = @tactics.assume_tac(x1328)
    fn(x1330 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1329(x1330)
    }
  }))
  let t1350 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.skolem_thm_gen()])), t1331), t1332), @tactics.gen_tac), @tactics.disch_tac), t1339), @tactics.ants_tac), t1343), t1344), t1345), t1349), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1327 = @tactics.subgoal_then(@term_syntax.parse_term("(∀ w : Real, real_of_num(0) < w && abs(w) < (r : Real) && w < r && abs(w) < abs(r) → (∃ f' : (Real) -> Real, ∀ x : Real, abs(x) < w → has_real_derivative((f : (Real) -> Real), f'(x), atreal(x)) && real_sums((i : Num) => real_of_num(i) * (a : (Num) -> Real)(i) * pow(x, i - 1), f'(x), (s : (Num) -> Bool)))) → (∃ f' : (Real) -> Real, ∀ x : Real, abs(x) < r → has_real_derivative(f, f'(x), atreal(x)) && real_sums((i : Num) => real_of_num(i) * a(i) * pow(x, i - 1), f'(x), s))"), @tactics.match_mp_tac)
  let t1559 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1327), t1350), @tactics.gen_tac), t1355), t1360), t1361), @tactics.ants_tac), t1362), t1452), t1453), t1454), t1548), t1549), t1552), @tactics.ants_tac), t1556), t1557), t1558)
  power_series_has_derivative_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : (Num) -> Real, ∀ s : (Num) -> Bool, ∀ r : Real, (∀ x : Real, abs(x) < r → real_sums((i : Num) => a(i) * pow(x, i), f(x), s)) → (∃ f' : (Real) -> Real, ∀ x : Real, abs(x) < r → has_real_derivative(f, f'(x), atreal(x)) && real_sums((i : Num) => real_of_num(i) * a(i) * pow(x, i - 1), f'(x), s))"), t1559))
}

///|
let power_series_has_derivative_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_series_has_derivative")

///|
/// `Series.power_series_has_derivative`
pub fn power_series_has_derivative() -> @kernel.Thm {
  power_series_has_derivative_c.get()
}

///|
/// power_series_has_derivative2
fn step_50() -> Unit raise {
  let t1571 = @tactics.exists_tac(@term_syntax.parse_term("SUC((x : Num))"))
  let t1570 = @simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_image(), @sets.in_univ(), @sets.in_diff(), @sets.in_sing()]))
  let t1569 = @tactics.subgoal_then(@term_syntax.parse_term("IMAGE(PRE, DIFF(UNIV, {0})) == UNIV"), fn(x1567 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1567
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1566 = @simp.rewrite_tac(@list.List([power_series_derivative_shift()]))
  let t1563 = @drule.match_mp(power_series_has_derivative())
  let t1565 = @tactics.disch_then(fn(x1564 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1560 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1561 = @tactics.mp_tac(x1560)
      fn(x1562 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1561(x1562)
      }
    })(t1563(x1564))
  })
  let t1572 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1565), t1566), t1569), t1570), @tactics.gen_tac), t1571), @int.arith_tac)
  power_series_has_derivative2_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ a : (Num) -> Real, ∀ r : Real, (∀ x : Real, abs(x) < r → real_sums((i : Num) => a(i) * pow(x, i), f(x), UNIV)) → (∃ f' : (Real) -> Real, ∀ x : Real, abs(x) < r → has_real_derivative(f, f'(x), atreal(x)) && real_sums((i : Num) => real_of_num(SUC(i)) * a(SUC(i)) * pow(x, i), f'(x), UNIV))"), t1572))
}

///|
let power_series_has_derivative2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("power_series_has_derivative2")

///|
/// `Series.power_series_has_derivative2`
pub fn power_series_has_derivative2() -> @kernel.Thm {
  power_series_has_derivative2_c.get()
}

///|
/// real_sums_i_xi
fn step_51() -> Unit raise {
  let t1641 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 0) → SUC(n - 1) == n"))]))
  let t1640 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.real_pow())]))
  let t1642 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * real_of_num((n : Num)) * (t : Real) == real_of_num(n) * (x * t)"))])), t1640), t1641)
  let t1643 = @list.List([@simp.asm_rewrite_tac(@list.List([@calc_int.real_mul_lzero(), @calc_int.real_mul_rzero()])), t1642])
  let t1639 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t1638 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, (x : Real) * real_of_num(n) * pow(x, n - 1) == real_of_num(n) * pow(x, n)"), fn(x1636 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1636
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1635 = @simp.rewrite_tac(@list.List([@realax.real_div(), @realax.real_mul_assoc(), @realarith.real_mul_rid()]))
  let t1632 = @drule.match_mp(@realanalysis.real_series_lmul())
  let t1629 = @term_syntax.parse_term("(x : Real)")
  let t1634 = @tactics.disch_then(fn(x1633 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1626 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1627 = @tactics.mp_tac(x1626)
        fn(x1628 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1627(x1628)
        }
      })(((x1630 : @kernel.Thm) => @bool.spec(t1629, x1630))(x1631))
    })(t1632(x1633))
  })
  let t1625 = @simp.asm_rewrite_tac(@list.List([]))
  let t1624 = @tactics.remove_then("sums", fn(x1621 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1622 = @tactics.mp_tac(x1621)
    fn(x1623 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1622(x1623)
    }
  })
  let t1619 = @simp.asm_simp_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1) → !(real_of_num(1) - x == real_of_num(0))"))]))
  let t1618 = @simp.asm_rewrite_tac(@list.List([]))
  let t1616 = @term_syntax.parse_term("(x : Real)")
  let t1617 = @tactics.map_every(fn(x1613 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1614 = @tactics.exists_tac(x1613)
    fn(x1615 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1614(x1615)
    }
  }, @list.List([@term_syntax.parse_term("(x : Real) => real_of_num(1) / (real_of_num(1) - x)"), t1616]))
  let t1620 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.real_derivative_unique_atreal()), t1617), t1618), @realanalysis.real_diff_tac), t1619), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1612 = @tactics.subgoal_then(@term_syntax.parse_term("(f' : (Real) -> Real)((x : Real)) == real_of_num(1) / pow(real_of_num(1) - x, 2)"), fn(x1609 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1610 = @tactics.assume_tac(x1609)
    fn(x1611 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1610(x1611)
    }
  })
  let t1608 = @tactics.disch_then(fn(x1605 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1606 = ((x1604 : @kernel.Thm) => @tactics.label_tac("sums", x1604))(x1605)
    fn(x1607 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1606(x1607)
    }
  })
  let t1603 = @tactics.pop_assum(fn(x1600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1601 = ((x1599 : @kernel.Thm) => @tactics.label_tac("d", x1599))(x1600)
    fn(x1602 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1601(x1602)
    }
  })
  let t1598 = @tactics.pop_assum(fn(x1595 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1596 = @tactics.mp_tac(x1595)
    fn(x1597 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1596(x1597)
    }
  })
  let t1594 = @simp.asm_rewrite_tac(@list.List([]))
  let t1590 = @term_syntax.parse_term("(x : Real)")
  let t1593 = @tactics.pop_assum(fn(x1592 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1587 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1588 = @tactics.mp_tac(x1587)
      fn(x1589 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1588(x1589)
      }
    })(((x1591 : @kernel.Thm) => @bool.spec(t1590, x1591))(x1592))
  })
  let t1585 = @simp.rewrite_tac(@list.List([@realax.real_mul_lid(), @realax.real_pow(), @misc.from_0()]))
  let t1583 = @drule.match_mp(@realanalysis.real_sums_gp())
  let t1580 = @term_syntax.parse_term("0")
  let t1586 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x1584 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1582 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1577 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1578 = @tactics.mp_tac(x1577)
        fn(x1579 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1578(x1579)
        }
      })(((x1581 : @kernel.Thm) => @bool.spec(t1580, x1581))(x1582))
    })(t1583(x1584))
  })), t1585), @tactics.all_tac])
  let t1573 = @term_syntax.parse_term("real_of_num(1)")
  let t1574 = @term_syntax.parse_term("(UNIV : (Num) -> Bool)")
  let t1575 = @term_syntax.parse_term("(i : Num) => real_of_num(1)")
  let t1576 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => real_of_num(1) / (real_of_num(1) - x)"), t1575, t1574, t1573]), power_series_has_derivative()))
  let t1644 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1576), @tactics.ants_tac), t1586), @tactics.strip_tac), t1593), t1594), @tactics.strip_tac), t1598), t1603), t1608), t1612), t1620), t1624), t1625), t1634), t1635), t1638), @tactics.gen_tac), t1639), t1643)
  real_sums_i_xi_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((i : Num) => real_of_num(i) * pow(x, i), x / pow(real_of_num(1) - x, 2), UNIV)"), t1644))
}

///|
let real_sums_i_xi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sums_i_xi")

///|
/// `Series.real_sums_i_xi`
pub fn real_sums_i_xi() -> @kernel.Thm {
  real_sums_i_xi_c.get()
}

///|
/// real_sums_neg_i_xi
fn step_52() -> Unit raise {
  let t1653 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) / (a : Real) == -(x / a) && real_of_num(1) - -x == real_of_num(1) + x"))]))
  let t1652 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num((i : Num)) * ((a : Real) * (b : Real)) == a * real_of_num(i) * b"))]))
  let t1651 = @simp.rewrite_tac(@list.List([@real.real_pow_mul(), @real.real_pow_one(), @realarith.real_mul_rid(), @calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) * (x : Real) == -x"))]))
  let t1650 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) == -real_of_num(1) * x"))]))
  let t1649 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x1646 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1647 = @tactics.mp_tac(x1646)
    fn(x1648 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1647(x1648)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1645 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("-(x : Real)"), real_sums_i_xi()))
  let t1654 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1645), @tactics.ants_tac), t1649), t1650), t1651), t1652), t1653)
  real_sums_neg_i_xi_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((i : Num) => pow(-real_of_num(1), i) * real_of_num(i) * pow(x, i), -(x / pow(real_of_num(1) + x, 2)), UNIV)"), t1654))
}

///|
let real_sums_neg_i_xi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sums_neg_i_xi")

///|
/// `Series.real_sums_neg_i_xi`
pub fn real_sums_neg_i_xi() -> @kernel.Thm {
  real_sums_neg_i_xi_c.get()
}

///|
/// real_sums_neg_xi
fn step_53() -> Unit raise {
  let t1663 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @realax.real_mul_lid(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - -(b : Real) == a + b")), @misc.from_0()]))
  let t1662 = @simp.rewrite_tac(@list.List([@real.real_pow_mul(), @real.real_pow_one(), @realarith.real_mul_rid(), @calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) * (x : Real) == -x"))]))
  let t1661 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) == -real_of_num(1) * x"))]))
  let t1660 = @list.List([@tactics.then_tac(@tactics.pop_assum(fn(x1657 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1658 = @tactics.mp_tac(x1657)
    fn(x1659 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1658(x1659)
    }
  }), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t1655 = @term_syntax.parse_term("-(x : Real)")
  let t1656 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("0"), t1655]), @realanalysis.real_sums_gp()))
  let t1664 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1656), @tactics.ants_tac), t1660), t1661), t1662), t1663)
  real_sums_neg_xi_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((i : Num) => pow(-real_of_num(1), i) * pow(x, i), real_of_num(1) / (real_of_num(1) + x), UNIV)"), t1664))
}

///|
let real_sums_neg_xi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_sums_neg_xi")

///|
/// `Series.real_sums_neg_xi`
pub fn real_sums_neg_xi() -> @kernel.Thm {
  real_sums_neg_xi_c.get()
}

///|
/// exp_series
fn step_54() -> Unit raise {
  let t1678 = @simp.asm_rewrite_tac(@list.List([@misc.from_0()]))
  let t1677 = @list.List([@simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm()])), @tactics.all_tac])
  let t1676 = @tactics.subgoal_then(@term_syntax.parse_term("o(lift, (k : Num) => real_of_num(1) / real_of_num(FACT(k)) * pow((x : Real), k)) == ((k : Num) => lift(real_of_num(1) / real_of_num(FACT(k)) * pow(x, k)))"), fn(x1673 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1674 = @tactics.assume_tac(x1673)
    fn(x1675 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1674(x1675)
    }
  })
  let t1672 = @simp.asm_rewrite_tac(@list.List([@canal.series_cx_lift()]))
  let t1671 = @list.List([@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) / (a : Real) * (b : Real) == b / a")), @complexes.cx_div(), @complexes.cx_pow()])), @tactics.all_tac])
  let t1670 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, pow(Cx((x : Real)), n) / Cx(real_of_num(FACT(n))) == Cx(real_of_num(1) / real_of_num(FACT(n)) * pow(x, n))"), fn(x1667 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s1668 = @tactics.assume_tac(x1667)
    fn(x1669 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1668(x1669)
    }
  })
  let t1666 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.cx_exp())]))
  let t1665 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("Cx((x : Real))")]), @transcendentals.cexp_converges()))
  let t1679 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realanalysis.real_sums_v1()]))), t1665), t1666), t1670), t1671), t1672), t1676), t1677), t1678)
  exp_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_sums((k : Num) => real_of_num(1) / real_of_num(FACT(k)) * pow(x, k), exp(x), UNIV)"), t1679))
}

///|
let exp_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_series")

///|
/// `Series.exp_series`
pub fn exp_series() -> @kernel.Thm {
  exp_series_c.get()
}

///|
/// exp_infsum
fn step_55() -> Unit raise {
  let t1681 = @simp.rewrite_tac(@list.List([@misc.from_0()]))
  let t1680 = @bool.spec_all(exp_series())
  let t1682 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@drule.match_mp(@realanalysis.real_infsum_unique())(t1680))), t1681)
  exp_infsum_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_infsum(from(0), (k : Num) => real_of_num(1) / real_of_num(FACT(k)) * pow(x, k)) == exp(x)"), t1682))
}

///|
let exp_infsum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exp_infsum")

///|
/// `Series.exp_infsum`
pub fn exp_infsum() -> @kernel.Thm {
  exp_infsum_c.get()
}

///|
/// log_derivative_series
fn step_56() -> Unit raise {
  let t1686 = @simp.rewrite_tac(@list.List([@misc.from_0(), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - -real_of_num(1) * (x : Real) == a + x")), @realax.real_mul_lid(), @realax.real_div()]))
  let t1685 = @simp.asm_rewrite_tac(@list.List([@real.real_pow_mul(), @realax.real_pow(), @calc_rat.real_arith(@term_syntax.parse_term("abs(-real_of_num(1) * (x : Real)) == abs(x)"))]))
  let t1683 = @term_syntax.parse_term("-real_of_num(1) * (x : Real)")
  let t1684 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("0"), t1683]), @realanalysis.real_sums_gp()))
  let t1687 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1684), t1685), t1686)
  log_derivative_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((k : Num) => pow(-real_of_num(1), k) * pow(x, k), inv(real_of_num(1) + x), UNIV)"), t1687))
}

///|
let log_derivative_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_derivative_series")

///|
/// `Series.log_derivative_series`
pub fn log_derivative_series() -> @kernel.Thm {
  log_derivative_series_c.get()
}

///|
/// log_series
fn step_57() -> Unit raise {
  let t1706 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((x : Real) / (b : Real)) == a / b * x"))]))
  let t1705 = @simp.rewrite_tac(@list.List([@calc_int.real_add_rid(), @transcendentals.log_1(), @real.real_sub_rzero()]))
  let t1704 = @simp.asm_rewrite_tac(@list.List([]))
  let t1700 = @term_syntax.parse_term("(x : Real)")
  let t1703 = @tactics.first_x_assum(fn(x1702 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1697 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1698 = @tactics.mp_tac(x1697)
      fn(x1699 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1698(x1699)
      }
    })(((x1701 : @kernel.Thm) => @bool.spec(t1700, x1701))(x1702))
  })
  let t1695 = @simp.asm_simp_tac(@list.List([log_derivative_series()]))
  let t1696 = @list.List([@tactics.then_tac(@realanalysis.real_diff_tac, @int.asm_arith_tac), t1695, @tactics.all_tac])
  let t1694 = @simp.rewrite_tac(@list.List([]))
  let t1693 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1688 = @term_syntax.parse_term("real_of_num(1)")
  let t1689 = @term_syntax.parse_term("(UNIV : (Num) -> Bool)")
  let t1690 = @term_syntax.parse_term("(k : Num) => pow(-real_of_num(1), k)")
  let t1691 = @term_syntax.parse_term("(x : Real) => inv(real_of_num(1) + x)")
  let t1692 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : Real) => log(real_of_num(1) + x)"), t1691, t1690, t1689, t1688]), power_series_integral2()))
  let t1707 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1692), @tactics.ants_tac), t1693), t1694), t1696), t1703), t1704), t1705), t1706)
  log_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((k : Num) => pow(-real_of_num(1), k) / real_of_num(k + 1) * pow(x, k + 1), log(real_of_num(1) + x), UNIV)"), t1707))
}

///|
let log_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_series")

///|
/// `Series.log_series`
pub fn log_series() -> @kernel.Thm {
  log_series_c.get()
}

///|
/// log_infsum
fn step_58() -> Unit raise {
  let t1715 = @simp.rewrite_tac(@list.List([@misc.from_0()]))
  let t1713 = @drule.match_mp(log_series())
  let t1711 = @drule.match_mp(@realanalysis.real_infsum_unique())
  let t1716 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x1714 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1712 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1708 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1709 = @tactics.mp_tac(x1708)
        fn(x1710 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1709(x1710)
        }
      })(t1711(x1712))
    })(t1713(x1714))
  })), t1715)
  log_infsum_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_infsum(from(0), (k : Num) => pow(-real_of_num(1), k) / real_of_num(k + 1) * pow(x, k + 1)) == log(real_of_num(1) + x)"), t1716))
}

///|
let log_infsum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("log_infsum")

///|
/// `Series.log_infsum`
pub fn log_infsum() -> @kernel.Thm {
  log_infsum_c.get()
}

///|
/// atn_derivative_series
fn step_59() -> Unit raise {
  let t1723 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @realax.real_div(), @arith.mult_0(), @realax.real_mul_lid(), @real.real_sub_rneg(), @calc_int.real_mul_lneg()]))
  let t1722 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("DIV(2 * (k : Num), 2) == k")), @real.real_pow_mul(), @real.real_pow_pow()]))
  let t1721 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @class.cond_rator(), @calc_int.real_mul_lzero(), real_sums_image_even(), @misc.from_0()]))
  let t1719 = @simp.asm_rewrite_tac(@list.List([@misc.abs_square_lt_1(), @real.real_abs_abs()]))
  let t1720 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_abs_mul(), @real.real_abs_pow(), @calc_rat.real_arith(@term_syntax.parse_term("abs(-real_of_num(1)) == real_of_num(1)")), @realax.real_mul_lid()])), t1719), @tactics.all_tac])
  let t1717 = @term_syntax.parse_term("-real_of_num(1) * pow((x : Real), 2)")
  let t1718 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("0"), t1717]), @realanalysis.real_sums_gp()))
  let t1724 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1718), @tactics.ants_tac), t1720), t1721), t1722), t1723)
  atn_derivative_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((k : Num) => (if EVEN(k) { pow(-real_of_num(1), DIV(k, 2)) } else { real_of_num(0) }) * pow(x, k), inv(real_of_num(1) + pow(x, 2)), UNIV)"), t1724))
}

///|
let atn_derivative_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_derivative_series")

///|
/// `Series.atn_derivative_series`
pub fn atn_derivative_series() -> @kernel.Thm {
  atn_derivative_series_c.get()
}

///|
/// atn_series
fn step_60() -> Unit raise {
  let t1740 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("DIV(2 * (i : Num), 2) == i")), @realax.real_div(), @real.real_mul_ac()]))
  let t1739 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @class.cond_rator(), @calc_int.real_mul_lzero(), real_sums_image_even()]))
  let t1738 = @simp.asm_rewrite_tac(@list.List([@transcendentals.atn_0(), @real.real_sub_rzero()]))
  let t1734 = @term_syntax.parse_term("(x : Real)")
  let t1737 = @tactics.disch_then(fn(x1736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1731 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s1732 = @tactics.mp_tac(x1731)
      fn(x1733 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1732(x1733)
      }
    })(((x1735 : @kernel.Thm) => @bool.spec(t1734, x1735))(x1736))
  })
  let t1730 = @simp.rewrite_tac(@list.List([@realanalysis.has_real_derivative_atn(), atn_derivative_series()]))
  let t1725 = @term_syntax.parse_term("real_of_num(1)")
  let t1726 = @term_syntax.parse_term("(UNIV : (Num) -> Bool)")
  let t1727 = @term_syntax.parse_term("(k : Num) => if EVEN(k) { pow(-real_of_num(1), DIV(k, 2)) } else { real_of_num(0) }")
  let t1728 = @term_syntax.parse_term("(x : Real) => inv(real_of_num(1) + pow(x, 2))")
  let t1729 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("atn"), t1728, t1727, t1726, t1725]), power_series_integral2()))
  let t1741 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1729), t1730), t1737), t1738), t1739), t1740)
  atn_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_sums((k : Num) => pow(-real_of_num(1), k) / real_of_num(2 * k + 1) * pow(x, 2 * k + 1), atn(x), UNIV)"), t1741))
}

///|
let atn_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_series")

///|
/// `Series.atn_series`
pub fn atn_series() -> @kernel.Thm {
  atn_series_c.get()
}

///|
/// atn_infsum
fn step_61() -> Unit raise {
  let t1749 = @simp.rewrite_tac(@list.List([@misc.from_0()]))
  let t1747 = @drule.match_mp(atn_series())
  let t1745 = @drule.match_mp(@realanalysis.real_infsum_unique())
  let t1750 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x1748 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1742 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s1743 = @tactics.mp_tac(x1742)
        fn(x1744 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1743(x1744)
        }
      })(t1745(x1746))
    })(t1747(x1748))
  })), t1749)
  atn_infsum_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → real_infsum(from(0), (k : Num) => pow(-real_of_num(1), k) / real_of_num(2 * k + 1) * pow(x, 2 * k + 1)) == atn(x)"), t1750))
}

///|
let atn_infsum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("atn_infsum")

///|
/// `Series.atn_infsum`
pub fn atn_infsum() -> @kernel.Thm {
  atn_infsum_c.get()
}

///|
/// sin_series
fn step_62() -> Unit raise {
  let t1761 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm()]))
  let t1760 = @tactics.subgoal_then(@term_syntax.parse_term("o(lift, (k : Num) => pow(-real_of_num(1), k) / real_of_num(FACT(2 * k + 1)) * pow((x : Real), 2 * k + 1)) == ((k : Num) => lift(pow(-real_of_num(1), k) / real_of_num(FACT(2 * k + 1)) * pow(x, 2 * k + 1)))"), fn(x1758 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1758
    @simp.simp_tac(@list.List([th_1, @misc.from_0()]))
  })
  let t1757 = @simp.rewrite_tac(@list.List([@canal.series_cx_lift()]))
  let t1756 = @list.List([@simp.rewrite_tac(@list.List([@complexes.cx_mul(), @complexes.cx_pow(), @complexes.cx_div(), @complexes.cx_neg(), @complexes.complex_div(), @complexes.complex_mul_ac()])), @tactics.all_tac])
  let t1755 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, pow(-Cx(real_of_num(1)), n) * (pow(Cx((x : Real)), 2 * n + 1) / Cx(real_of_num(FACT(2 * n + 1)))) == Cx(pow(-real_of_num(1), n) / real_of_num(FACT(2 * n + 1)) * pow(x, 2 * n + 1))"), fn(x1753 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1753
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1752 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.cx_sin())]))
  let t1751 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("Cx((x : Real))")]), @transcendentals.csin_converges()))
  let t1762 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realanalysis.real_sums_v1()]))), t1751), t1752), t1755), t1756), t1757), t1760), t1761)
  sin_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_sums((k : Num) => pow(-real_of_num(1), k) / real_of_num(FACT(2 * k + 1)) * pow(x, 2 * k + 1), sin(x), UNIV)"), t1762))
}

///|
let sin_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_series")

///|
/// `Series.sin_series`
pub fn sin_series() -> @kernel.Thm {
  sin_series_c.get()
}

///|
/// sin_infsum
fn step_63() -> Unit raise {
  let t1764 = @simp.rewrite_tac(@list.List([@misc.from_0()]))
  let t1763 = @bool.spec_all(sin_series())
  let t1765 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@drule.match_mp(@realanalysis.real_infsum_unique())(t1763))), t1764)
  sin_infsum_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_infsum(from(0), (k : Num) => pow(-real_of_num(1), k) / real_of_num(FACT(2 * k + 1)) * pow(x, 2 * k + 1)) == sin(x)"), t1765))
}

///|
let sin_infsum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sin_infsum")

///|
/// `Series.sin_infsum`
pub fn sin_infsum() -> @kernel.Thm {
  sin_infsum_c.get()
}

///|
/// cos_series
fn step_64() -> Unit raise {
  let t1776 = @simp.rewrite_tac(@list.List([@class.fun_eq_thm(), @trivia.o_thm()]))
  let t1775 = @tactics.subgoal_then(@term_syntax.parse_term("o(lift, (k : Num) => pow(-real_of_num(1), k) / real_of_num(FACT(2 * k)) * pow((x : Real), 2 * k)) == ((k : Num) => lift(pow(-real_of_num(1), k) / real_of_num(FACT(2 * k)) * pow(x, 2 * k)))"), fn(x1773 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x1773
    @simp.simp_tac(@list.List([th_1, @misc.from_0()]))
  })
  let t1772 = @simp.rewrite_tac(@list.List([@canal.series_cx_lift()]))
  let t1771 = @list.List([@simp.rewrite_tac(@list.List([@complexes.cx_mul(), @complexes.cx_pow(), @complexes.cx_div(), @complexes.cx_neg(), @complexes.complex_div(), @complexes.complex_mul_ac()])), @tactics.all_tac])
  let t1770 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, pow(-Cx(real_of_num(1)), n) * (pow(Cx((x : Real)), 2 * n) / Cx(real_of_num(FACT(2 * n)))) == Cx(pow(-real_of_num(1), n) / real_of_num(FACT(2 * n)) * pow(x, 2 * n))"), fn(x1768 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1768
    @simp.rewrite_tac(@list.List([th]))
  })
  let t1767 = @simp.rewrite_tac(@list.List([@equal.gsym(@transcendentals.cx_cos())]))
  let t1766 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("Cx((x : Real))")]), @transcendentals.ccos_converges()))
  let t1777 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realanalysis.real_sums_v1()]))), t1766), t1767), t1770), t1771), t1772), t1775), t1776)
  cos_series_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_sums((k : Num) => pow(-real_of_num(1), k) / real_of_num(FACT(2 * k)) * pow(x, 2 * k), cos(x), UNIV)"), t1777))
}

///|
let cos_series_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_series")

///|
/// `Series.cos_series`
pub fn cos_series() -> @kernel.Thm {
  cos_series_c.get()
}

///|
/// cos_infsum
fn step_65() -> Unit raise {
  let t1779 = @simp.rewrite_tac(@list.List([@misc.from_0()]))
  let t1778 = @bool.spec_all(cos_series())
  let t1780 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@drule.match_mp(@realanalysis.real_infsum_unique())(t1778))), t1779)
  cos_infsum_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, real_infsum(from(0), (k : Num) => pow(-real_of_num(1), k) / real_of_num(FACT(2 * k)) * pow(x, 2 * k)) == cos(x)"), t1780))
}

///|
let cos_infsum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cos_infsum")

///|
/// `Series.cos_infsum`
pub fn cos_infsum() -> @kernel.Thm {
  cos_infsum_c.get()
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
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
}
