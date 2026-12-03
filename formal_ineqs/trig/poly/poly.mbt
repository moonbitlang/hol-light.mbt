// Translated from upstream Formal_ineqs/trig/poly.hl; edit this file directly.

///|
/// Formal_ineqs/trig/poly.hl:21
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// real_zero
fn step_2() -> Unit raise {
  real_zero_c.set(@pair.new_definition(@term_syntax.parse_term("(real_zero : Real) == real_of_num(0)")))
}

///|
let real_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("real_zero")

///|
/// `Poly.real_zero`
pub fn real_zero() -> @kernel.Thm {
  real_zero_c.get()
}

///|
/// poly_f
fn step_3() -> Unit raise {
  poly_f_c.set(@pair.new_definition(@term_syntax.parse_term("(poly_f : (List[Real], Real) -> Real)((cs : List[Real]), (x : Real)) == ITLIST((c : Real) => (s : Real) => c + x * s, cs, real_of_num(0))")))
}

///|
let poly_f_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f")

///|
/// `Poly.poly_f`
pub fn poly_f() -> @kernel.Thm {
  poly_f_c.get()
}

///|
/// poly_f_even
fn step_4() -> Unit raise {
  poly_f_even_c.set(@pair.new_definition(@term_syntax.parse_term("(poly_f_even : (List[Real], Real) -> Real)((cs : List[Real]), (x : Real)) == poly_f(cs, x * x)")))
}

///|
let poly_f_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_even")

///|
/// `Poly.poly_f_even`
pub fn poly_f_even() -> @kernel.Thm {
  poly_f_even_c.get()
}

///|
/// poly_f_odd
fn step_5() -> Unit raise {
  poly_f_odd_c.set(@pair.new_definition(@term_syntax.parse_term("(poly_f_odd : (List[Real], Real) -> Real)((cs : List[Real]), (x : Real)) == x * poly_f_even(cs, x)")))
}

///|
let poly_f_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_odd")

///|
/// `Poly.poly_f_odd`
pub fn poly_f_odd() -> @kernel.Thm {
  poly_f_odd_c.get()
}

///|
/// poly_f_empty
fn step_6() -> Unit raise {
  let t1 = @simp.rewrite_tac(@list.List([poly_f(), @lists.itlist()]))
  poly_f_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, poly_f(NIL, x) == real_of_num(0)"), t1))
}

///|
let poly_f_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_empty")

///|
/// `Poly.poly_f_empty`
pub fn poly_f_empty() -> @kernel.Thm {
  poly_f_empty_c.get()
}

///|
/// poly_f_cons
fn step_7() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([poly_f(), @lists.itlist()]))
  poly_f_cons_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ h : Real, ∀ t : List[Real], poly_f(CONS(h, t), x) == h + x * poly_f(t, x)"), t2))
}

///|
let poly_f_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_cons")

///|
/// `Poly.poly_f_cons`
pub fn poly_f_cons() -> @kernel.Thm {
  poly_f_cons_c.get()
}

///|
/// poly_f_even_empty
fn step_8() -> Unit raise {
  let t3 = @simp.rewrite_tac(@list.List([poly_f_even(), poly_f_empty()]))
  poly_f_even_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, poly_f_even(NIL, x) == real_of_num(0)"), t3))
}

///|
let poly_f_even_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_even_empty")

///|
/// `Poly.poly_f_even_empty`
pub fn poly_f_even_empty() -> @kernel.Thm {
  poly_f_even_empty_c.get()
}

///|
/// poly_f_even_cons
fn step_9() -> Unit raise {
  let t4 = @simp.rewrite_tac(@list.List([poly_f_even(), poly_f_cons()]))
  poly_f_even_cons_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ h : Real, ∀ t : List[Real], poly_f_even(CONS(h, t), x) == h + x * x * poly_f_even(t, x)"), t4))
}

///|
let poly_f_even_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_even_cons")

///|
/// `Poly.poly_f_even_cons`
pub fn poly_f_even_cons() -> @kernel.Thm {
  poly_f_even_cons_c.get()
}

///|
/// poly_f_odd_empty
fn step_10() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([poly_f_odd(), poly_f_even_empty(), @calc_int.real_mul_rzero()]))
  poly_f_odd_empty_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, poly_f_odd(NIL, x) == real_of_num(0)"), t5))
}

///|
let poly_f_odd_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_odd_empty")

///|
/// `Poly.poly_f_odd_empty`
pub fn poly_f_odd_empty() -> @kernel.Thm {
  poly_f_odd_empty_c.get()
}

///|
/// poly_f_append
fn step_11() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([@lists.length(), @realax.real_pow()]))
  let t11 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(poly_f())]))
  let t10 = @simp.rewrite_tac(@list.List([@lists.append(), poly_f(), @lists.itlist()]))
  let t8 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @realax.real_mul_lid(), @realax.real_add_lid()]))
  let t9 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@lists.append(), poly_f(), @lists.itlist(), @lists.length()])), t8), @tactics.all_tac])
  let t7 = @tactics.repeat_tac(@tactics.strip_tac)
  let t6 = @tactics.match_mp_tac(@ind_types.list_induct())
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t6), t7), t9), t10), t11), t12), @calc_rat.real_arith_tac)
  poly_f_append_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ b : List[Real], ∀ a : List[Real], poly_f(APPEND(a, b), x) == poly_f(a, x) + pow(x, LENGTH(a)) * poly_f(b, x)"), t13))
}

///|
let poly_f_append_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_append")

///|
/// `Poly.poly_f_append`
pub fn poly_f_append() -> @kernel.Thm {
  poly_f_append_c.get()
}

///|
/// poly_f_even_append
fn step_12() -> Unit raise {
  let t14 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.real_pow_2()), @real.real_pow_pow()]))
  let t15 = @tactics.then_tac(@simp.rewrite_tac(@list.List([poly_f_even(), poly_f_append()])), t14)
  poly_f_even_append_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ b : List[Real], ∀ a : List[Real], poly_f_even(APPEND(a, b), x) == poly_f_even(a, x) + pow(x, 2 * LENGTH(a)) * poly_f_even(b, x)"), t15))
}

///|
let poly_f_even_append_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_even_append")

///|
/// `Poly.poly_f_even_append`
pub fn poly_f_even_append() -> @kernel.Thm {
  poly_f_even_append_c.get()
}

///|
/// poly_f_odd_append
fn step_13() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([poly_f_even_append()]))
  let t16 = @simp.rewrite_tac(@list.List([poly_f_odd()]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t16), t17), @calc_rat.real_arith_tac)
  poly_f_odd_append_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ b : List[Real], ∀ a : List[Real], poly_f_odd(APPEND(a, b), x) == poly_f_odd(a, x) + pow(x, 2 * LENGTH(a)) * poly_f_odd(b, x)"), t18))
}

///|
let poly_f_odd_append_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_odd_append")

///|
/// `Poly.poly_f_odd_append`
pub fn poly_f_odd_append() -> @kernel.Thm {
  poly_f_odd_append_c.get()
}

///|
/// poly_f_empty_interval
fn step_14() -> Unit raise {
  let t19 = @simp.rewrite_tac(@list.List([@interval_arith.interval_arith(), poly_f_empty(), @realax.real_le_refl()]))
  poly_f_empty_interval_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, interval_arith(poly_f(NIL, x), (real_of_num(0), real_of_num(0)))"), t19))
}

///|
let poly_f_empty_interval_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_empty_interval")

///|
/// `Poly.poly_f_empty_interval`
pub fn poly_f_empty_interval() -> @kernel.Thm {
  poly_f_empty_interval_c.get()
}

///|
/// poly_f_sing
fn step_15() -> Unit raise {
  let t20 = @simp.rewrite_tac(@list.List([poly_f(), @lists.itlist(), @calc_int.real_mul_rzero(), @calc_int.real_add_rid()]))
  poly_f_sing_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, poly_f([c], x) == c"), t20))
}

///|
let poly_f_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_sing")

///|
/// `Poly.poly_f_sing`
pub fn poly_f_sing() -> @kernel.Thm {
  poly_f_sing_c.get()
}

///|
/// poly_f_even_sing
fn step_16() -> Unit raise {
  let t21 = @simp.rewrite_tac(@list.List([poly_f_even(), poly_f_sing()]))
  poly_f_even_sing_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, poly_f_even([c], x) == c"), t21))
}

///|
let poly_f_even_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_even_sing")

///|
/// `Poly.poly_f_even_sing`
pub fn poly_f_even_sing() -> @kernel.Thm {
  poly_f_even_sing_c.get()
}

///|
/// poly_f_odd_sing
fn step_17() -> Unit raise {
  let t22 = @simp.rewrite_tac(@list.List([poly_f_odd(), poly_f_even_sing(), @real.real_mul_ac()]))
  poly_f_odd_sing_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, poly_f_odd([c], x) == c * x"), t22))
}

///|
let poly_f_odd_sing_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_odd_sing")

///|
/// `Poly.poly_f_odd_sing`
pub fn poly_f_odd_sing() -> @kernel.Thm {
  poly_f_odd_sing_c.get()
}

///|
/// poly_f_empty_high_pos
fn step_18() -> Unit raise {
  let t23 = @simp.rewrite_tac(@list.List([real_zero(), @interval_arith.interval_arith(), poly_f_empty(), @realax.real_le_refl()]))
  poly_f_empty_high_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, interval_arith(poly_f(NIL, x), (real_zero, real_of_num(0)))"), t23))
}

///|
let poly_f_empty_high_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_empty_high_pos")

///|
/// `Poly.poly_f_empty_high_pos`
pub fn poly_f_empty_high_pos() -> @kernel.Thm {
  poly_f_empty_high_pos_c.get()
}

///|
/// poly_f_sing_high_pos
fn step_19() -> Unit raise {
  let t24 = @simp.simp_tac(@list.List([poly_f_sing()]))
  poly_f_sing_high_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ x : Real, ∀ bounds : (Real, Real), interval_arith(c, bounds) → interval_arith(poly_f([c], x), bounds)"), t24))
}

///|
let poly_f_sing_high_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_sing_high_pos")

///|
/// `Poly.poly_f_sing_high_pos`
pub fn poly_f_sing_high_pos() -> @kernel.Thm {
  poly_f_sing_high_pos_c.get()
}

///|
/// poly_f_cons_high_pos_pos
fn step_20() -> Unit raise {
  let t39 = @simp.asm_rewrite_tac(@list.List([]))
  let t38 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t37 = @simp.asm_rewrite_tac(@list.List([]))
  let t36 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real) * (a : Real)"))
  let t35 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t34 = @simp.asm_rewrite_tac(@list.List([]))
  let t33 = @tactics.match_mp_tac(@real.real_le_add2())
  let t32 = @simp.asm_rewrite_tac(@list.List([]))
  let t31 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) + (m : Real)"))
  let t30 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t28 = @simp.asm_rewrite_tac(@list.List([]))
  let t27 = @tactics.match_mp_tac(@realax.real_le_mul())
  let t26 = @simp.asm_rewrite_tac(@list.List([]))
  let t29 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realarith.real_le_add()), t26), t27), t28), @tactics.all_tac])
  let t25 = @tactics.repeat_tac(@tactics.strip_tac)
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([poly_f_cons(), @interval_arith.interval_arith(), real_zero()])), t25), t29), t30), t31), t32), t33), t34), t35), t36), t37), t38), t39)
  poly_f_cons_high_pos_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ h : Real, ∀ t : List[Real], ∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ m : Real, ∀ r : Real, interval_arith(poly_f(t, x), (real_zero, a)) && interval_arith(h, (real_zero, b)) && interval_arith(x, (real_zero, c)) && c * a <= m && b + m <= r → interval_arith(poly_f(CONS(h, t), x), (real_zero, r))"), t40))
}

///|
let poly_f_cons_high_pos_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_cons_high_pos_pos")

///|
/// `Poly.poly_f_cons_high_pos_pos`
pub fn poly_f_cons_high_pos_pos() -> @kernel.Thm {
  poly_f_cons_high_pos_pos_c.get()
}

///|
/// poly_f_empty_low_pos
fn step_21() -> Unit raise {
  let t41 = @simp.rewrite_tac(@list.List([real_zero(), @interval_arith.interval_arith(), poly_f_empty(), @realax.real_le_refl()]))
  poly_f_empty_low_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, interval_arith(real_of_num(0), (real_zero, poly_f(NIL, x)))"), t41))
}

///|
let poly_f_empty_low_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_empty_low_pos")

///|
/// `Poly.poly_f_empty_low_pos`
pub fn poly_f_empty_low_pos() -> @kernel.Thm {
  poly_f_empty_low_pos_c.get()
}

///|
/// poly_f_sing_low_pos
fn step_22() -> Unit raise {
  let t42 = @simp.simp_tac(@list.List([poly_f_sing()]))
  poly_f_sing_low_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ b : Real, ∀ x : Real, interval_arith(b, (real_zero, c)) → interval_arith(b, (real_zero, poly_f([c], x)))"), t42))
}

///|
let poly_f_sing_low_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_sing_low_pos")

///|
/// `Poly.poly_f_sing_low_pos`
pub fn poly_f_sing_low_pos() -> @kernel.Thm {
  poly_f_sing_low_pos_c.get()
}

///|
/// poly_f_cons_low_pos_pos
fn step_23() -> Unit raise {
  let t54 = @simp.asm_rewrite_tac(@list.List([]))
  let t53 = @tactics.match_mp_tac(@real.real_le_mul2())
  let t52 = @simp.asm_rewrite_tac(@list.List([]))
  let t51 = @tactics.exists_tac(@term_syntax.parse_term("(c : Real) * (a : Real)"))
  let t50 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t49 = @simp.asm_rewrite_tac(@list.List([]))
  let t48 = @tactics.match_mp_tac(@real.real_le_add2())
  let t47 = @simp.asm_rewrite_tac(@list.List([]))
  let t46 = @tactics.exists_tac(@term_syntax.parse_term("(b : Real) + (m : Real)"))
  let t45 = @tactics.match_mp_tac(@realax.real_le_trans())
  let t44 = @simp.asm_rewrite_tac(@list.List([]))
  let t43 = @tactics.repeat_tac(@tactics.strip_tac)
  let t55 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([poly_f_cons(), @interval_arith.interval_arith(), real_zero()])), t43), t44), t45), t46), t47), t48), t49), t50), t51), t52), t53), t54)
  poly_f_cons_low_pos_pos_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Real, ∀ h : Real, ∀ t : List[Real], ∀ a : Real, ∀ b : Real, ∀ c : Real, ∀ m : Real, ∀ r : Real, interval_arith(a, (real_zero, poly_f(t, x))) && interval_arith(b, (real_zero, h)) && interval_arith(c, (real_zero, x)) && m <= c * a && r <= b + m && real_zero <= r → interval_arith(r, (real_zero, poly_f(CONS(h, t), x)))"), t55))
}

///|
let poly_f_cons_low_pos_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("poly_f_cons_low_pos_pos")

///|
/// `Poly.poly_f_cons_low_pos_pos`
pub fn poly_f_cons_low_pos_pos() -> @kernel.Thm {
  poly_f_cons_low_pos_pos_c.get()
}

///|
/// sum_eq_poly_f
fn step_24() -> Unit raise {
  let t59 = @simp.asm_rewrite_tac(@list.List([poly_f_append(), @more_list.length_table(), poly_f_sing(), @real.real_mul_ac()]))
  let t58 = @simp.once_rewrite_tac(@list.List([@more_list.table_suc()]))
  let t57 = @list.List([@simp.rewrite_tac(@list.List([@iterate.sum_clauses_numseg(), @more_list.table_suc(), @more_list.table_0(), @lists.append(), poly_f_sing(), @realax.real_pow(), @realarith.real_mul_rid()])), @tactics.all_tac])
  let t56 = @simp.rewrite_tac(@list.List([@iterate.sum_clauses_numseg(), @arith.le_0()]))
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t56), t57), t58), t59)
  sum_eq_poly_f_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i)) == poly_f(TABLE(a, SUC(n)), x)"), t60))
}

///|
let sum_eq_poly_f_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sum_eq_poly_f")

///|
/// `Poly.sum_eq_poly_f`
pub fn sum_eq_poly_f() -> @kernel.Thm {
  sum_eq_poly_f_c.get()
}

///|
/// sum_eq_poly_f_even
fn step_25() -> Unit raise {
  let t61 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow()), sum_eq_poly_f(), poly_f_even(), @realarith.real_pow_2()]))
  sum_eq_poly_f_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, 2 * i)) == poly_f_even(TABLE(a, SUC(n)), x)"), t61))
}

///|
let sum_eq_poly_f_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sum_eq_poly_f_even")

///|
/// `Poly.sum_eq_poly_f_even`
pub fn sum_eq_poly_f_even() -> @kernel.Thm {
  sum_eq_poly_f_even_c.get()
}

///|
/// sum_eq_poly_f_odd
fn step_26() -> Unit raise {
  let t63 = @simp.rewrite_tac(@list.List([@realarith.real_pow_2(), @real.real_mul_ac()]))
  let t62 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow()), sum_eq_poly_f(), poly_f_odd(), poly_f_even()]))
  let t64 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_pow_add(), @realax.real_mul_assoc(), @iterate.sum_rmul(), @real.real_pow_1()])), t62), t63)
  sum_eq_poly_f_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, 2 * i + 1)) == poly_f_odd(TABLE(a, SUC(n)), x)"), t64))
}

///|
let sum_eq_poly_f_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("sum_eq_poly_f_odd")

///|
/// `Poly.sum_eq_poly_f_odd`
pub fn sum_eq_poly_f_odd() -> @kernel.Thm {
  sum_eq_poly_f_odd_c.get()
}

///|
/// two_induct
fn step_27() -> Unit raise {
  let t70 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(k : Num) + 1 + 1 == k + 2"))]))
  let t69 = @simp.asm_rewrite_tac(@list.List([@arith.add1()]))
  let t68 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t67 = @tactics.subgoal_then(@term_syntax.parse_term("∀ k : Num, (P : (Num) -> Bool)(k) && P(k + 1)"), fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x65
    @simp.rewrite_tac(@list.List([th]))
  })
  let t71 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t67), @nums.induct_tac), t68), t69), t70)
  two_induct_c.set(@tactics.prove(@term_syntax.parse_term("∀ P : (Num) -> Bool, P(0) && P(1) && (∀ k : Num, P(k) && P(k + 1) → P(k + 2)) → (∀ k : Num, P(k))"), t71))
}

///|
let two_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("two_induct")

///|
/// `Poly.two_induct`
pub fn two_induct() -> @kernel.Thm {
  two_induct_c.get()
}

///|
/// alt_sum_eq_poly_f
fn step_28() -> Unit raise {
  let t140 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_add())]))
  let t139 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow((x : Real), 2 * ((m : Num) + 1)) * ((a : Real) * x) == pow(x, 2 * (m + 1)) * pow(x, 1) * a"))]))
  let t138 = @simp.rewrite_tac(@list.List([@real.real_pow_one()]))
  let t136 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) + 1"))
  let t137 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.not_even(), @arith.odd_exists()])), t136), @int.arith_tac), @tactics.all_tac])
  let t135 = @tactics.subgoal_then(@term_syntax.parse_term("!EVEN(2 * ((m : Num) + 1) + 1)"), fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x133
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t132 = @simp.rewrite_tac(@list.List([@calc_int.real_pow_neg(), @arith.even_double()]))
  let t131 = @simp.asm_rewrite_tac(@list.List([@arith.add1(), @int.arith_rule(@term_syntax.parse_term("2 * (m : Num) + 1 + 1 == 2 * (m + 1)"))]))
  let t130 = @simp.asm_rewrite_tac(@list.List([]))
  let t129 = @simp.rewrite_tac(@list.List([@arith.not_even(), @arith.odd_exists()]))
  let t128 = @tactics.pop_assum(fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s126 = @tactics.mp_tac(x125)
    fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s126(x127)
    }
  })
  let t123 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_add())]))
  let t122 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("pow((x : Real), 2 * (m : Num)) * ((a : Real) * x) == pow(x, 2 * m) * pow(x, 1) * a"))]))
  let t121 = @simp.rewrite_tac(@list.List([@real.real_pow_one(), @int.arith_rule(@term_syntax.parse_term("2 * (m : Num) + 1 + 1 == 2 * (m + 1)"))]))
  let t119 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num)"))
  let t118 = @simp.rewrite_tac(@list.List([@arith.not_even(), @arith.odd_exists()]))
  let t117 = @tactics.exists_tac(@term_syntax.parse_term("(m : Num) + 1"))
  let t120 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.even_exists()])), t117), @int.arith_tac), @tactics.all_tac])), t118), t119), @int.arith_tac), @tactics.all_tac])
  let t116 = @tactics.subgoal_then(@term_syntax.parse_term("EVEN(2 * (m : Num) + 1 + 1) && !EVEN(2 * m + 1)"), fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x114
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t113 = @simp.rewrite_tac(@list.List([@calc_int.real_pow_neg()]))
  let t112 = @simp.asm_rewrite_tac(@list.List([@arith.add1()]))
  let t111 = @simp.asm_rewrite_tac(@list.List([]))
  let t110 = @simp.rewrite_tac(@list.List([@arith.even_exists()]))
  let t124 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.pop_assum(fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s108 = @tactics.mp_tac(x107)
    fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s108(x109)
    }
  }), t110), @tactics.strip_tac), t111), t112), t113), t116), t120), t121), t122), t123), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t106 = @class.asm_cases_tac(@term_syntax.parse_term("EVEN((n : Num))"))
  let t104 = @simp.asm_simp_tac(@list.List([@arith.div_mult(), @int.arith_rule(@term_syntax.parse_term("2 * (m : Num) == m * 2")), @arith.div_mult_add()]))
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
  let t96 = @simp.rewrite_tac(@list.List([poly_f_even_sing(), poly_f_odd_sing()]))
  let t95 = @simp.rewrite_tac(@list.List([@more_list.table_suc(), poly_f_even_append(), poly_f_odd_append(), @more_list.length_table()]))
  let t93 = @simp.asm_simp_tac(@list.List([@arith.div_mult_add(), @int.arith_rule(@term_syntax.parse_term("!(2 == 0)"))]))
  let t94 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(SUC(SUC((n : Num)))) == 1 * 2 + SUC(n)"))])), t93), @int.arith_tac), @tactics.all_tac])
  let t92 = @tactics.subgoal_then(@term_syntax.parse_term("DIV(SUC(SUC(SUC((n : Num)))), 2) == SUC(DIV(SUC(n), 2))"), fn(x90 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x90
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t88 = @simp.asm_simp_tac(@list.List([@arith.div_mult_add(), @int.arith_rule(@term_syntax.parse_term("!(2 == 0)"))]))
  let t89 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(SUC((n : Num))) == 1 * 2 + n"))])), t88), @int.arith_tac), @tactics.all_tac])
  let t87 = @tactics.subgoal_then(@term_syntax.parse_term("DIV(SUC(SUC((n : Num))), 2) + 1 == SUC(DIV(n, 2) + 1)"), fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x85
    @simp.rewrite_tac(@list.List([th]))
  })
  let t84 = @simp.asm_rewrite_tac(@list.List([@iterate.sum_clauses_numseg(), @arith.le_0()]))
  let t83 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 2 == SUC(SUC(n))"))]))
  let t80 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t79 = @simp.rewrite_tac(@list.List([poly_f_even(), poly_f_sing(), poly_f_odd()]))
  let t78 = @simp.rewrite_tac(@list.List([@arith.one(), @more_list.table_0(), @more_list.table_suc(), @lists.append()]))
  let t77 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t81 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.one(), @iterate.sum_clauses_numseg(), @arith.le_0()])), t77), t78), t79), t80), @calc_rat.real_arith_tac)
  let t76 = @simp.rewrite_tac(@list.List([@arith.mult_0()]))
  let t75 = @simp.rewrite_tac(@list.List([@more_list.table_0(), @arith.one(), @more_list.table_suc(), @lists.append(), poly_f_even(), poly_f_odd_empty(), poly_f_sing()]))
  let t74 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t82 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.sum_sing_numseg()])), t74), t75), t76), @calc_rat.real_arith_tac), t81, @tactics.all_tac])
  let t73 = @tactics.repeat_tac(@tactics.strip_tac)
  let t72 = @tactics.match_mp_tac(two_induct())
  let t141 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t72), t73), t82), t83), t84), t87), t89), t92), t94), t95), t96), t100), t105), t106), t124), t128), t129), @tactics.strip_tac), t130), t131), t132), t135), t137), t138), t139), t140), @calc_rat.real_arith_tac)
  alt_sum_eq_poly_f_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) * a(i) * pow(x, i)) == poly_f_even(TABLE((i : Num) => a(2 * i), DIV(n, 2) + 1), x) - poly_f_odd(TABLE((i : Num) => a(2 * i + 1), DIV(SUC(n), 2)), x)"), t141))
}

///|
let alt_sum_eq_poly_f_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sum_eq_poly_f")

///|
/// `Poly.alt_sum_eq_poly_f`
pub fn alt_sum_eq_poly_f() -> @kernel.Thm {
  alt_sum_eq_poly_f_c.get()
}

///|
/// alt_sum_eq_poly_f_even
fn step_29() -> Unit raise {
  let t142 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.real_pow_pow()), alt_sum_eq_poly_f(), @realarith.real_pow_2()]))
  alt_sum_eq_poly_f_even_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) * a(i) * pow(x, 2 * i)) == poly_f_even(TABLE((i : Num) => a(2 * i), DIV(n, 2) + 1), x * x) - poly_f_odd(TABLE((i : Num) => a(2 * i + 1), DIV(SUC(n), 2)), x * x)"), t142))
}

///|
let alt_sum_eq_poly_f_even_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sum_eq_poly_f_even")

///|
/// `Poly.alt_sum_eq_poly_f_even`
pub fn alt_sum_eq_poly_f_even() -> @kernel.Thm {
  alt_sum_eq_poly_f_even_c.get()
}

///|
/// alt_sum_eq_poly_f_odd
fn step_30() -> Unit raise {
  let t143 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.real_pow_add(), @realax.real_mul_assoc(), @iterate.sum_rmul(), alt_sum_eq_poly_f_even()])), @calc_rat.real_arith_tac)
  alt_sum_eq_poly_f_odd_c.set(@tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Real, ∀ x : Real, ∀ n : Num, sum(op_dot_dot(0, n), (i : Num) => pow(-real_of_num(1), i) * a(i) * pow(x, 2 * i + 1)) == x * (poly_f_even(TABLE((i : Num) => a(2 * i), DIV(n, 2) + 1), x * x) - poly_f_odd(TABLE((i : Num) => a(2 * i + 1), DIV(SUC(n), 2)), x * x))"), t143))
}

///|
let alt_sum_eq_poly_f_odd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alt_sum_eq_poly_f_odd")

///|
/// `Poly.alt_sum_eq_poly_f_odd`
pub fn alt_sum_eq_poly_f_odd() -> @kernel.Thm {
  alt_sum_eq_poly_f_odd_c.get()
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
