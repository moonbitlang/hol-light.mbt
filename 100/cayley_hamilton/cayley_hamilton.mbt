// Translated from upstream 100/cayley_hamilton.ml; edit this file directly.

///|
/// 100/cayley_hamilton.ml:12
fn step_1() -> Unit {
  @printer.parse_as_infix("mpow", (24L, "left"))
}

///|
/// mpow
fn step_2() -> Unit raise {
  mpow_c.set(@define.define_(@term_syntax.parse_term("(∀ A : Cart[Cart[Real, N], N], (mpow : (Cart[Cart[Real, N], N], Num) -> Cart[Cart[Real, N], N])(A, 0) == mat(1)) && (∀ A : Cart[Cart[Real, N], N], ∀ n : Num, mpow(A, SUC(n)) == matrix_mul(A, mpow(A, n)))")))
}

///|
let mpow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("mpow")

///|
/// `mpow`
pub fn mpow() -> @kernel.Thm {
  mpow_c.get()
}

///|
/// MPOW_ADD
fn step_3() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([@vectors.matrix_mul_assoc()]))
  let t1 = @simp.asm_rewrite_tac(@list.List([@arith.add_clauses(), mpow(), @vectors.matrix_mul_lid()]))
  let t3 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t1), t2)
  mpow_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ m : Num, ∀ n : Num, mpow(A, m + n) == matrix_mul(mpow(A, m), mpow(A, n))"), t3))
}

///|
let mpow_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MPOW_ADD")

///|
/// `MPOW_ADD`
pub fn mpow_add() -> @kernel.Thm {
  mpow_add_c.get()
}

///|
/// MPOW_1
fn step_4() -> Unit raise {
  let t4 = @simp.rewrite_tac(@list.List([@equal.sym(@calc_num.num_conv(@term_syntax.parse_term("1"))), @vectors.matrix_mul_rid()]))
  let t5 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), mpow()])), t4)
  mpow_1_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], mpow(A, 1) == A"), t5))
}

///|
let mpow_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MPOW_1")

///|
/// `MPOW_1`
pub fn mpow_1() -> @kernel.Thm {
  mpow_1_c.get()
}

///|
/// MPOW_SUC
fn step_5() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([@arith.add1(), mpow_add(), mpow_1()]))
  mpow_suc_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ n : Num, mpow(A, SUC(n)) == matrix_mul(mpow(A, n), A)"), t6))
}

///|
let mpow_suc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MPOW_SUC")

///|
/// `MPOW_SUC`
pub fn mpow_suc() -> @kernel.Thm {
  mpow_suc_c.get()
}

///|
/// MATRIC_POLYFUN_EQ_0
fn step_6() -> Unit raise {
  let t9 = @meson.meson_tac(@list.List([]))
  let t8 = @simp.rewrite_tac(@list.List([@iterate.real_polyfun_eq_0()]))
  let t7 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : _, ∀ i : _, (P : (_) -> Bool)(i) → (∀ j : _, (Q : (_) -> Bool)(j) → (R : (_, _, _) -> Bool)(x, i, j))) == (∀ i : _, P(i) → (∀ j : _, Q(j) → (∀ x : _, R(x, i, j))))"))]))
  let t10 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.cart_eq(), @msum.msum_component(), @vectors.mat_component(), @cart.lambda_beta(), @iterate.finite_numseg(), @class.cond_id(), @simp.once_rewrite_rule(@list.List([@realax.real_mul_sym()]))(@vectors.matrix_cmul_component())])), t7), t8), t9)
  matric_polyfun_eq_0_c.set(@tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ A : (Num) -> Cart[Cart[Real, N], M], (∀ x : Real, msum(op_dot_dot(0, n), (i : Num) => op_pct_pct(pow(x, i), A(i))) == mat(0)) == (∀ i : Num, IN(i, op_dot_dot(0, n)) → A(i) == mat(0))"), t10))
}

///|
let matric_polyfun_eq_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MATRIC_POLYFUN_EQ_0")

///|
/// `MATRIC_POLYFUN_EQ_0`
pub fn matric_polyfun_eq_0() -> @kernel.Thm {
  matric_polyfun_eq_0_c.get()
}

///|
/// MATRIC_POLY_LEMMA
fn step_7() -> Unit raise {
  let t87 = @simp.rewrite_tac(@list.List([@vectors.matrix_sub_rzero(), @vectors.matrix_neg_eq_0()]))
  let t86 = @simp.asm_rewrite_tac(@list.List([@arith.le_0(), @vectors.matrix_mul_lzero(), @vectors.matrix_add_rid()]))
  let t82 = @term_syntax.parse_term("0")
  let t85 = @tactics.first_x_assum(fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x79 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s80 = @tactics.mp_tac(x79)
      fn(x81 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s80(x81)
      }
    })(((x83 : @kernel.Thm) => @bool.spec(t82, x83))(x84))
  })
  let t78 = @simp.rewrite_tac(@list.List([@arith.sub_refl()]))
  let t75 = @term_syntax.parse_term("(n : Num)")
  let t88 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s73 = @tactics.mp_tac(x72)
      fn(x74 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s73(x74)
      }
    })(((x76 : @kernel.Thm) => @bool.spec(t75, x76))(x77))
  }), t78), @tactics.disch_tac), t85), t86), t87)
  let t69 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) - (m : Num) - 1 == n - SUC(m)"))]))
  let t68 = @simp.rewrite_tac(@list.List([@vectors.matrix_mul_rid(), @vectors.matrix_neg_eq_0()]))
  let t67 = @simp.rewrite_tac(@list.List([@vectors.matrix_mul_lzero(), @vectors.matrix_add_lid(), @vectors.matrix_sub_lzero()]))
  let t65 = @int.arith_rule(@term_syntax.parse_term("(n : Num) - (m : Num) <= SUC(n) && n - m <= n"))
  let t66 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) < (n : Num) → !(n - m == 0)")), t65]))
  let t61 = @term_syntax.parse_term("(n : Num) - (m : Num)")
  let t64 = @tactics.first_x_assum(fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x58 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s59 = @tactics.mp_tac(x58)
      fn(x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s59(x60)
      }
    })(((x62 : @kernel.Thm) => @bool.spec(t61, x62))(x63))
  })
  let t57 = @simp.asm_rewrite_tac(@list.List([]))
  let t56 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) - SUC((m : Num)) == n - m || m < n")))
  let t70 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)")), @tactics.disch_tac), t56), t57), t64), t66), t67), t68), t69)
  let t55 = @simp.rewrite_tac(@list.List([@vectors.matrix_sub_lzero(), @vectors.matrix_neg_eq_0()]))
  let t54 = @simp.rewrite_tac(@list.List([@vectors.matrix_add_lid(), @arith.suc_sub1(), @vectors.matrix_mul_rid()]))
  let t53 = @simp.rewrite_tac(@list.List([@arith.le_refl(), @arith.sub_0(), @nums.not_suc(), @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)"))]))
  let t50 = @term_syntax.parse_term("SUC((n : Num))")
  let t71 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x52 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x47 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s48 = @tactics.mp_tac(x47)
      fn(x49 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s48(x49)
      }
    })(((x51 : @kernel.Thm) => @bool.spec(t50, x51))(x52))
  }), t53), t54), t55), t70])
  let t89 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@nums.num_induction()), @tactics.conj_tac), t71), t88])
  let t46 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, (B : (Num) -> Cart[Cart[Real, N], N])((n : Num) - i) == mat(0)"), fn(x43 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s44 = @tactics.mp_tac(x43)
    fn(x45 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s44(x45)
    }
  })
  let t90 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([matric_polyfun_eq_0(), @iterate.in_numseg(), @arith.le_0()])), @tactics.disch_tac), t46), t89)
  let t42 = @simp.rewrite_tac(@list.List([@arith.add_clauses(), @arith.add_sub(), @vectors.matrix_add_rneg()]))
  let t41 = @simp.rewrite_tac(@list.List([@arith.add1(), @msum.msum_offset()]))
  let t40 = @simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1"))]))
  let t39 = @simp.rewrite_tac(@list.List([@vectors.matrix_add_lneg(), @vectors.matrix_add_lid()]))
  let t37 = @term_syntax.parse_term("(A : Cart[Cart[Real, N], N]) + -(B : Cart[Cart[Real, N], N]) + B + (C : Cart[Cart[Real, N], N]) == -B + B + (A + C)")
  let t38 = @simp.rewrite_tac(@list.List([@vectors.matrix_sub_v1(), @theorems.ac(@vectors.matrix_add_ac())(t37)]))
  let t36 = @simp.rewrite_tac(@list.List([@vectors.matrix_neg_sub()]))
  let t35 = @tactics.first_x_assum(fn(x30 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x30
    @simp.gen_rewrite_tac(fn(x32 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s33 = @equal.once_depth_conv(x32)
      fn(x34 : @kernel.Term) -> @kernel.Thm raise {
        s33(x34)
      }
    }, @list.List([@equal.gsym(th)]))
  })
  let t29 = @simp.rewrite_tac(@list.List([@vectors.matrix_cmul_lid()]))
  let t28 = @simp.rewrite_tac(@list.List([@sets.sing_gspec(), @equal.gsym(@iterate.numseg()), @msum.msum_sing(), @realax.real_pow()]))
  let t25 = @int.arith_rule(@term_syntax.parse_term("((0 <= (i : Num) && i <= SUC((n : Num))) && !(i == 0)) == (1 <= i && i <= SUC(n))"))
  let t26 = @int.arith_rule(@term_syntax.parse_term("((0 <= (i : Num) && i <= SUC((n : Num))) && i <= n) == (0 <= i && i <= n)"))
  let t27 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((0 <= (i : Num) && i <= SUC((n : Num))) && i == 0) == (i == 0)")), t26, t25]))
  let t24 = @simp.rewrite_tac(@list.List([@equal.gsym(@msum.msum_restrict_set()), @iterate.in_numseg()]))
  let t23 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(if (p : Bool) { mat(0) } else { (x : Cart[Cart[Real, _], _]) }) == (if !p { x } else { mat(0) })"))]))
  let t22 = @simp.rewrite_tac(@list.List([@vectors.matrix_cmul_rzero()]))
  let t21 = @simp.once_rewrite_tac(@list.List([@class.cond_rand()]))
  let t91 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@vectors.matrix_cmul_sub_ldistrib(), @msum.msum_sub(), @iterate.finite_numseg(), @vectors.matrix_cmul_add_ldistrib(), @msum.msum_add()])), t21), t22), t23), t24), t27), t28), t29), t35), t36), t38), t39), t40), t41), t42), t90])
  let t20 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, msum(op_dot_dot(0, SUC((n : Num))), (i : Num) => op_pct_pct(pow(x, i), (if i == 0 { -(C : Cart[Cart[Real, N], N]) } else { mat(0) }) + (if i <= n { matrix_mul((B : (Num) -> Cart[Cart[Real, N], N])(i), (A : Cart[Cart[Real, N], N])) } else { mat(0) }) - (if i == 0 { mat(0) } else { matrix_mul(B(i - 1), mat(1)) }))) == mat(0)"), fn(x17 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s18 = @tactics.mp_tac(x17)
    fn(x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s18(x19)
    }
  })
  let t16 = @tactics.repeat_tac(@tactics.strip_tac)
  let t15 = @simp.simp_tac(@list.List([@msum.msum_sub(), @iterate.finite_numseg()]))
  let t14 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.real_pow()))]))
  let t13 = @simp.once_rewrite_tac(@list.List([@vectors.matrix_cmul_assoc()]))
  let t12 = @simp.once_rewrite_tac(@list.List([@vectors.matrix_mul_lmul()]))
  let t11 = @simp.rewrite_tac(@list.List([@vectors.matrix_mul_rmul()]))
  let t92 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(@msum.msum_matrix_rmul()), @iterate.finite_numseg(), @vectors.matrix_sub_ldistrib()])), t11), t12), t13), t14), t15), t16), t20), t91)
  matric_poly_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : (Num) -> Cart[Cart[Real, N], N], ∀ C : Cart[Cart[Real, N], N], ∀ n : Num, (∀ x : Real, matrix_mul(msum(op_dot_dot(0, n), (i : Num) => op_pct_pct(pow(x, i), B(i))), A - op_pct_pct(x, mat(1))) == C) → C == mat(0)"), t92))
}

///|
let matric_poly_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MATRIC_POLY_LEMMA")

///|
/// `MATRIC_POLY_LEMMA`
pub fn matric_poly_lemma() -> @kernel.Thm {
  matric_poly_lemma_c.get()
}

///|
/// POLYFUN_N_CONST
fn step_8() -> Unit raise {
  let t97 = @simp.rewrite_tac(@list.List([@sets.sing_gspec(), @iterate.sum_sing(), @realax.real_pow(), @realarith.real_mul_rid()]))
  let t96 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((0 <= (i : Num) && i <= (n : Num)) && i == 0) == (i == 0)"))]))
  let t95 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.sum_restrict_set()), @iterate.in_numseg()]))
  let t94 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @class.cond_rator(), @calc_int.real_mul_lzero()]))
  let t93 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if i == 0 { (c : Real) } else { real_of_num(0) }"))
  let t98 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t93), t94), t95), t96), t97)
  polyfun_n_const_c.set(@tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ n : Num, ∃ b : (Num) -> Real, ∀ x : Real, c == sum(op_dot_dot(0, n), (i : Num) => b(i) * pow(x, i))"), t98))
}

///|
let polyfun_n_const_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLYFUN_N_CONST")

///|
/// `POLYFUN_N_CONST`
pub fn polyfun_n_const() -> @kernel.Thm {
  polyfun_n_const_c.get()
}

///|
/// POLYFUN_N_ADD
fn step_9() -> Unit raise {
  let t100 = @simp.asm_rewrite_tac(@list.List([@iterate.sum_add_numseg(), @real.real_add_rdistrib()]))
  let t99 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (b : (Num) -> Real)(i) + (c : (Num) -> Real)(i)"))
  let t101 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t99), t100)
  polyfun_n_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ g : (Real) -> Real, (∃ b : (Num) -> Real, ∀ x : Real, f(x) == sum(op_dot_dot(0, (n : Num)), (i : Num) => b(i) * pow(x, i))) && (∃ c : (Num) -> Real, ∀ x : Real, g(x) == sum(op_dot_dot(0, n), (i : Num) => c(i) * pow(x, i))) → (∃ d : (Num) -> Real, ∀ x : Real, f(x) + g(x) == sum(op_dot_dot(0, n), (i : Num) => d(i) * pow(x, i)))"), t101))
}

///|
let polyfun_n_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLYFUN_N_ADD")

///|
/// `POLYFUN_N_ADD`
pub fn polyfun_n_add() -> @kernel.Thm {
  polyfun_n_add_c.get()
}

///|
/// POLYFUN_N_CMUL
fn step_10() -> Unit raise {
  let t103 = @simp.asm_rewrite_tac(@list.List([@iterate.sum_lmul(), @equal.gsym(@realax.real_mul_assoc())]))
  let t102 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (c : Real) * (b : (Num) -> Real)(i)"))
  let t104 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t102), t103)
  polyfun_n_cmul_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real) -> Real, ∀ c : Real, (∃ b : (Num) -> Real, ∀ x : Real, f(x) == sum(op_dot_dot(0, (n : Num)), (i : Num) => b(i) * pow(x, i))) → (∃ b : (Num) -> Real, ∀ x : Real, c * f(x) == sum(op_dot_dot(0, n), (i : Num) => b(i) * pow(x, i)))"), t104))
}

///|
let polyfun_n_cmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLYFUN_N_CMUL")

///|
/// `POLYFUN_N_CMUL`
pub fn polyfun_n_cmul() -> @kernel.Thm {
  polyfun_n_cmul_c.get()
}

///|
/// POLYFUN_N_SUM
fn step_11() -> Unit raise {
  let t110 = @simp.asm_simp_tac(@list.List([]))
  let t109 = @tactics.match_mp_tac(polyfun_n_add())
  let t108 = @tactics.repeat_tac(@tactics.disch_tac)
  let t107 = @tactics.repeat_tac(@tactics.gen_tac)
  let t106 = @simp.simp_tac(@list.List([@iterate.sum_clauses(), @sets.forall_in_insert(), @sets.not_in_empty(), polyfun_n_const()]))
  let t105 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t111 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.imp_conj()]))), t105), t106), t107), t108), t109), t110)
  polyfun_n_sum_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real, _) -> Real, ∀ s : (_) -> Bool, FINITE(s) && (∀ a : _, IN(a, s) → (∃ b : (Num) -> Real, ∀ x : Real, f(x, a) == sum(op_dot_dot(0, (n : Num)), (i : Num) => b(i) * pow(x, i)))) → (∃ b : (Num) -> Real, ∀ x : Real, sum(s, f(x)) == sum(op_dot_dot(0, n), (i : Num) => b(i) * pow(x, i)))"), t111))
}

///|
let polyfun_n_sum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLYFUN_N_SUM")

///|
/// `POLYFUN_N_SUM`
pub fn polyfun_n_sum() -> @kernel.Thm {
  polyfun_n_sum_c.get()
}

///|
/// POLYFUN_N_PRODUCT
fn step_12() -> Unit raise {
  let t150 = @tactics.match_mp_tac(@iterate.sum_eq_numseg())
  let t149 = @simp.rewrite_tac(@list.List([@iterate.sum_offset(), @arith.add_sub(), @real.real_pow_add()]))
  let t147 = @term_syntax.parse_term("op_dot_dot(1, SUC((n : Num))) == op_dot_dot(0 + 1, n + 1)")
  let t148 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([@calc_num.num_conv(@term_syntax.parse_term("1")), @arith.add1()]), t147)]))
  let t146 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.numseg())]))
  let t145 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((0 <= (i : Num) && i <= SUC((n : Num))) && i <= n) == (0 <= i && i <= n) && ((0 <= i && i <= SUC(n)) && !(i == 0)) == (1 <= i && i <= SUC(n))"))]))
  let t144 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.sum_restrict_set()), @iterate.in_numseg()]))
  let t143 = @simp.rewrite_tac(@list.List([@class.cond_rand(), @class.cond_rator(), @equal.gsym(@iterate.sum_lmul()), @calc_int.real_mul_lzero()]))
  let t142 = @simp.rewrite_tac(@list.List([@real.real_add_rdistrib(), @iterate.sum_add_numseg()]))
  let t141 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t140 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (if i <= (n : Num) { (c : Real) * (b : (Num) -> Real)(i) } else { real_of_num(0) }) + (if !(i == 0) { (d : Real) * b(i - 1) } else { real_of_num(0) })"))
  let t139 = @simp.asm_rewrite_tac(@list.List([]))
  let t136 = @term_syntax.parse_term("(d : Real)")
  let t138 = @tactics.first_x_assum(@tactics.x_choose_then(@term_syntax.parse_term("(c : Real)"))((x137 : @kernel.Thm) => @tactics.x_choose_tac(t136, x137)))
  let t133 = @term_syntax.parse_term("(b : (Num) -> Real)")
  let t135 = @tactics.disch_then((x134 : @kernel.Thm) => @tactics.x_choose_tac(t133, x134))
  let t132 = @simp.asm_rewrite_tac(@list.List([]))
  let t128 = @term_syntax.parse_term("(n : Num)")
  let t131 = @tactics.first_x_assum(fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s126 = @tactics.mp_tac(x125)
      fn(x127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s126(x127)
      }
    })(((x129 : @kernel.Thm) => @bool.spec(t128, x129))(x130))
  })
  let t124 = @list.List([@int.arith_tac, @simp.rewrite_tac(@list.List([@arith.le_suc()]))])
  let t123 = @simp.asm_simp_tac(@list.List([@sets.card_clauses()]))
  let t122 = @simp.asm_rewrite_tac(@list.List([]))
  let t121 = @tactics.disch_then(fn(x115 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x115
    let t120 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.disch_then(@tactics.conjuncts_then(fn(x117 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s118 = @tactics.assume_tac(x117)
      fn(x119 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s118(x119)
      }
    })), t120)
  })
  let t114 = @tactics.repeat_tac(@tactics.gen_tac)
  let t113 = @simp.simp_tac(@list.List([@iterate.product_clauses(), polyfun_n_const(), @sets.forall_in_insert()]))
  let t112 = @tactics.match_mp_tac(@sets.finite_induct_strong())
  let t151 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))), t112), t113), t114), t121), t122), @tactics.strip_tac), t123), @nums.induct_tac), t124), @tactics.disch_tac), t131), t132), t135), t138), t139), t140), t141), t142), t143), t144), t145), t146), t148), t149), @tactics.binop_tac), t150), @calc_rat.real_arith_tac)
  polyfun_n_product_c.set(@tactics.prove(@term_syntax.parse_term("∀ f : (Real, A) -> Real, ∀ s : (A) -> Bool, ∀ n : Num, FINITE(s) && (∀ a : A, IN(a, s) → (∃ c : Real, ∃ d : Real, ∀ x : Real, f(x, a) == c + d * x)) && CARD(s) <= n → (∃ b : (Num) -> Real, ∀ x : Real, product(s, f(x)) == sum(op_dot_dot(0, n), (i : Num) => b(i) * pow(x, i)))"), t151))
}

///|
let polyfun_n_product_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLYFUN_N_PRODUCT")

///|
/// `POLYFUN_N_PRODUCT`
pub fn polyfun_n_product() -> @kernel.Thm {
  polyfun_n_product_c.get()
}

///|
/// COFACTOR_ENTRY_AS_POLYFUN
fn step_13() -> Unit raise {
  let t180 = @meson.meson_tac(@list.List([]))
  let t179 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (x : Real) * (d : Real) == a + -d * x"))]))
  let t178 = @simp.asm_simp_tac(@list.List([@vectors.matrix_sub_component(), @vectors.matrix_cmul_component(), @vectors.mat_component()]))
  let t177 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t176 = @simp.asm_rewrite_tac(@list.List([]))
  let t175 = @class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((k : Num)) == (j : Num)"))
  let t174 = @simp.asm_simp_tac(@list.List([@iterate.in_numseg(), @cart.lambda_beta()]))
  let t173 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.permutes_in_image(), @iterate.in_numseg()])), @tactics.all_tac])
  let t172 = @tactics.subgoal_then(@term_syntax.parse_term("IN((p : (Num) -> Num)((k : Num)), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))"), fn(x169 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s170 = @tactics.mp_tac(x169)
    fn(x171 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s170(x171)
    }
  })
  let t168 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t167 = @simp.asm_rewrite_tac(@list.List([@iterate.in_numseg(), @sets.in_delete(), @iterate.card_numseg_1(), @arith.le_refl()]))
  let t166 = @simp.simp_tac(@list.List([@sets.card_delete(), @sets.finite_delete(), @iterate.finite_numseg()]))
  let t165 = @tactics.match_mp_tac(polyfun_n_product())
  let t164 = @tactics.match_mp_tac(polyfun_n_cmul())
  let t163 = @simp.asm_rewrite_tac(@list.List([@sets.in_delete(), @iterate.in_numseg()]))
  let t161 = @simp.simp_tac(@list.List([@iterate.product_clauses(), @sets.finite_delete(), @iterate.finite_numseg()]))
  let t162 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_insert(), @sets.in_delete(), @iterate.in_numseg()])), @int.asm_arith_tac), t161])
  let t160 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == INSERT((i : Num), DELETE(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), i))"), fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s158 = @tactics.subst1_tac(x157)
    fn(x159 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s158(x159)
    }
  })
  let t156 = @tactics.match_mp_tac(polyfun_n_cmul())
  let t155 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t154 = @simp.simp_tac(@list.List([@permutations.finite_permutations(), @iterate.finite_numseg(), @sets.forall_in_gspec()]))
  let t153 = @tactics.match_mp_tac(polyfun_n_sum())
  let t152 = @simp.asm_simp_tac(@list.List([@determinants.cofactor(), @cart.lambda_beta(), @determinants.det()]))
  let t181 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t152), t153), t154), t155), @tactics.disch_tac), t156), t160), t162), t163), t164), t165), t166), t167), t168), @tactics.strip_tac), t172), t173), t174), @tactics.strip_tac), t175), t176), t177), t178), t179), t180)
  cofactor_entry_as_polyfun_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ x : _, ∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (∃ c : (Num) -> Real, ∀ x : Real, (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A - (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(x, (mat : (Num) -> Cart[Cart[Real, N], N])(1))), i), j) == (sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) - 1), (i : Num) => c(i) * pow(x, i)))"), t181))
}

///|
let cofactor_entry_as_polyfun_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COFACTOR_ENTRY_AS_POLYFUN")

///|
/// `COFACTOR_ENTRY_AS_POLYFUN`
pub fn cofactor_entry_as_polyfun() -> @kernel.Thm {
  cofactor_entry_as_polyfun_c.get()
}

///|
/// DETERMINANT_AS_POLYFUN
fn step_14() -> Unit raise {
  let t197 = @meson.meson_tac(@list.List([]))
  let t196 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - (x : Real) * (d : Real) == a + -d * x"))]))
  let t195 = @simp.asm_simp_tac(@list.List([@vectors.matrix_sub_component(), @vectors.matrix_cmul_component(), @vectors.mat_component()]))
  let t194 = @simp.asm_simp_tac(@list.List([@iterate.in_numseg(), @cart.lambda_beta()]))
  let t193 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.permutes_in_image(), @iterate.in_numseg()])), @tactics.all_tac])
  let t192 = @tactics.subgoal_then(@term_syntax.parse_term("IN((p : (Num) -> Num)((k : Num)), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))"), fn(x189 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s190 = @tactics.mp_tac(x189)
    fn(x191 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s190(x191)
    }
  })
  let t188 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t187 = @simp.simp_tac(@list.List([@iterate.finite_numseg(), @iterate.card_numseg_1(), @arith.le_refl(), @iterate.in_numseg()]))
  let t186 = @tactics.match_mp_tac(polyfun_n_product())
  let t185 = @tactics.match_mp_tac(polyfun_n_cmul())
  let t184 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t183 = @simp.simp_tac(@list.List([@permutations.finite_permutations(), @iterate.finite_numseg(), @sets.forall_in_gspec()]))
  let t182 = @tactics.match_mp_tac(polyfun_n_sum())
  let t198 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@determinants.det()]))), t182), t183), t184), @tactics.disch_tac), t185), t186), t187), t188), @tactics.strip_tac), t192), t193), t194), @tactics.strip_tac), t195), t196), t197)
  determinant_as_polyfun_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∃ c : (Num) -> Real, ∀ x : Real, (det : (Cart[Cart[Real, N], N]) -> Real)(A - (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(x, (mat : (Num) -> Cart[Cart[Real, N], N])(1))) == (sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => c(i) * pow(x, i))"), t198))
}

///|
let determinant_as_polyfun_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DETERMINANT_AS_POLYFUN")

///|
/// `DETERMINANT_AS_POLYFUN`
pub fn determinant_as_polyfun() -> @kernel.Thm {
  determinant_as_polyfun_c.get()
}

///|
/// char_poly
fn step_15() -> Unit raise {
  let t199 = @simp.rewrite_rule(@list.List([@class.skolem_thm()]))(determinant_as_polyfun())
  char_poly_c.set(@nums.new_specification(@list.List(["char_poly"]))(t199))
}

///|
let char_poly_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("char_poly")

///|
/// `char_poly`
pub fn char_poly() -> @kernel.Thm {
  char_poly_c.get()
}

///|
/// COFACTOR_AS_MATRIC_POLYNOMIAL
fn step_16() -> Unit raise {
  let t215 = @simp.asm_simp_tac(@list.List([@vectors.matrix_cmul_component(), @cart.lambda_beta()]))
  let t214 = @tactics.repeat_tac(@tactics.strip_tac)
  let t213 = @tactics.match_mp_tac(@iterate.sum_eq_numseg())
  let t212 = @simp.asm_simp_tac(@list.List([]))
  let t211 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t209 = @term_syntax.parse_term("(i : Num)")
  let t210 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)"), t209]))
  let t208 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((j : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((k : Num) => (op_dollar : (Cart[(Num) -> Real, N], Num, Num) -> Real)((op_dollar : (Cart[Cart[(Num) -> Real, N], N], Num) -> Cart[(Num) -> Real, N])((c : Cart[Cart[(Num) -> Real, N], N]), j), k, i)))"))
  let t207 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : Cart[Cart[(Num) -> Real, N], N])"))(fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s205 = @tactics.assume_tac(x204)
    fn(x206 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s205(x206)
    }
  }))
  let t203 = @simp.rewrite_tac(@list.List([@misc.lambda_skolem()]))
  let t202 = @simp.rewrite_tac(@list.List([@theorems.imp_imp()]))
  let t201 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t200 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), cofactor_entry_as_polyfun()))
  let t216 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.simp_tac(@list.List([@cart.cart_eq(), @msum.msum_component(), @iterate.finite_numseg()]))), t200), t201), t202), t203), t207), t208), t210), @tactics.strip_tac), t211), @tactics.strip_tac), t212), t213), t214), t215), @calc_rat.real_arith_tac)
  cofactor_as_matric_polynomial_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∃ C : (Num) -> Cart[Cart[Real, N], N], ∀ x : Real, (cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A - (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(x, (mat : (Num) -> Cart[Cart[Real, N], N])(1))) == (msum : ((Num) -> Bool, (Num) -> Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) - 1), (i : Num) => (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(pow(x, i), C(i)))"), t216))
}

///|
let cofactor_as_matric_polynomial_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COFACTOR_AS_MATRIC_POLYNOMIAL")

///|
/// `COFACTOR_AS_MATRIC_POLYNOMIAL`
pub fn cofactor_as_matric_polynomial() -> @kernel.Thm {
  cofactor_as_matric_polynomial_c.get()
}

///|
/// MATRIC_POWER_DIFFERENCE
fn step_17() -> Unit raise {
  let t244 = @simp.rewrite_tac(@list.List([@vectors.matrix_mul_lid(), @vectors.matrix_mul_rid()]))
  let t243 = @simp.rewrite_tac(@list.List([@vectors.matrix_mul_rmul(), @vectors.matrix_mul_lmul()]))
  let t242 = @simp.rewrite_tac(@list.List([@vectors.matrix_sub_ldistrib(), @vectors.matrix_sub_rdistrib()]))
  let t241 = @simp.rewrite_tac(@list.List([mpow_suc(), @equal.gsym(@vectors.matrix_mul_assoc())]))
  let t240 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → SUC(n) - i == SUC(n - i)"))]))
  let t239 = @simp.asm_simp_tac(@list.List([@vectors.matrix_mul_lmul()]))
  let t238 = @simp.rewrite_tac(@list.List([@iterate.in_numseg()]))
  let t237 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t236 = @simp.rewrite_tac(@list.List([@iterate.finite_numseg()]))
  let t235 = @tactics.match_mp_tac(@msum.msum_eq())
  let t234 = @simp.simp_tac(@list.List([@equal.gsym(@msum.msum_matrix_rmul()), @iterate.finite_numseg()]))
  let t233 = @simp.rewrite_tac(@list.List([@arith.sub_refl(), mpow(), @vectors.matrix_add_rdistrib()]))
  let t245 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@msum.msum_clauses_numseg(), @arith.le_0()])), t233), @tactics.ap_thm_tac), @tactics.ap_term_tac), t234), t235), t236), t237), t238), @tactics.strip_tac), t239), @tactics.ap_term_tac), t240), t241), @tactics.ap_term_tac), t242), t243), t244)
  let t232 = @simp.rewrite_tac(@list.List([@real.real_mul_ac()]))
  let t231 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @vectors.matrix_cmul_assoc()]))
  let t230 = @simp.rewrite_tac(@list.List([@vectors.matrix_add_assoc(), @vectors.matrix_add_lneg(), @vectors.matrix_add_lid()]))
  let t229 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.matrix_add_assoc())]))
  let t228 = @simp.rewrite_tac(@list.List([@vectors.matrix_sub_v1(), @vectors.matrix_mul_lmul(), @vectors.matrix_mul_lid()]))
  let t227 = @simp.rewrite_tac(@list.List([@vectors.matrix_sub_rdistrib(), @vectors.matrix_sub_ldistrib()]))
  let t246 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x226 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x220 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s221 = @equal.land_conv(x220)
      fn(x222 : @kernel.Term) -> @kernel.Thm raise {
        s221(x222)
      }
    })((fn(x223 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s224 = @equal.once_depth_conv(x223)
      fn(x225 : @kernel.Term) -> @kernel.Thm raise {
        s224(x225)
      }
    })(x226))
  }, @list.List([mpow_suc()])), t227), t228), t229), @tactics.ap_term_tac), t230), t231), t232), t245])
  let t219 = @tactics.exists_tac(@term_syntax.parse_term("matrix_mul(mpow((A : Cart[Cart[Real, N], N]), SUC((n : Num))) - op_pct_pct(pow((x : Real), SUC(n)), mat(1)), A) + matrix_mul(op_pct_pct(pow(x, SUC(n)), mat(1)), A - op_pct_pct(x, mat(1)))"))
  let t247 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.eq_trans()), t219), @tactics.conj_tac), t246)
  let t218 = @simp.rewrite_tac(@list.List([@realarith.real_mul_rid()]))
  let t217 = @simp.rewrite_tac(@list.List([@vectors.matrix_mul_rid(), @vectors.matrix_cmul_lid(), @vectors.matrix_mul_lid()]))
  let t248 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@msum.msum_clauses_numseg(), @realax.real_pow(), @arith.sub_0(), mpow()])), t217), t218), t247])
  let t249 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @nums.induct_tac), t248)
  matric_power_difference_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ x : Real, ∀ n : Num, mpow(A, SUC(n)) - op_pct_pct(pow(x, SUC(n)), mat(1)) == matrix_mul(msum(op_dot_dot(0, n), (i : Num) => op_pct_pct(pow(x, i), mpow(A, n - i))), A - op_pct_pct(x, mat(1)))"), t249))
}

///|
let matric_power_difference_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MATRIC_POWER_DIFFERENCE")

///|
/// `MATRIC_POWER_DIFFERENCE`
pub fn matric_power_difference() -> @kernel.Thm {
  matric_power_difference_c.get()
}

///|
/// MATRIC_CHARPOLY_DIFFERENCE
fn step_18() -> Unit raise {
  let t273 = @simp.rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t274 = @tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(@msum.msum_lmul()), @iterate.finite_numseg(), @vectors.matrix_cmul_assoc()])), t273)
  let t272 = @simp.rewrite_tac(@list.List([@iterate.numseg(), @int.arith_rule(@term_syntax.parse_term("((0 <= (i : Num) && i <= (n : Num)) && i <= n - 1) == (0 <= i && i <= n - 1)"))]))
  let t271 = @simp.rewrite_tac(@list.List([@equal.gsym(@msum.msum_restrict_set()), @iterate.in_numseg()]))
  let t275 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.cond_rand(), @class.cond_rator(), @vectors.matrix_cmul_rzero()])), t271), t272), t274])
  let t270 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.matrix_mul_lmul())]))
  let t269 = @simp.simp_tac(@list.List([@msum.msum_add(), @iterate.finite_numseg(), @vectors.matrix_add_rdistrib()]))
  let t268 = @simp.rewrite_tac(@list.List([@vectors.matrix_cmul_add_ldistrib()]))
  let t267 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t266 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (if i <= (n : Num) - 1 { (B : (Num) -> Cart[Cart[Real, N], N])(i) } else { mat(0) }) + op_pct_pct((c : (Num) -> Real)(SUC(n)), mpow((A : Cart[Cart[Real, N], N]), n - i))"))
  let t265 = @simp.rewrite_tac(@list.List([matric_power_difference(), @arith.suc_sub1()]))
  let t263 = @equal.gsym(@vectors.matrix_cmul_sub_ldistrib())
  let t264 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.matrix_cmul_assoc()), t263]))
  let t262 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.matrix_sub_v1())]))
  let t260 = @term_syntax.parse_term("(A : Cart[Cart[Real, N], N]) + (B : Cart[Cart[Real, N], N]) + ((C : Cart[Cart[Real, N], N]) + (D : Cart[Cart[Real, N], N])) == A + C + (B + D)")
  let t261 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@vectors.matrix_add_ac())(t260)]))
  let t259 = @simp.rewrite_tac(@list.List([@vectors.matrix_sub_v1(), @vectors.matrix_neg_add(), @vectors.matrix_cmul_add_rdistrib()]))
  let t257 = @term_syntax.parse_term("(B : (Num) -> Cart[Cart[Real, N], N])")
  let t276 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum((x258 : @kernel.Thm) => @tactics.x_choose_tac(t257, x258)), t259), t261), t262), t264), t265), t266), t267), t268), t269), t270), @tactics.binop_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t275)
  let t256 = @simp.rewrite_tac(@list.List([@realax.real_pow(), @vectors.matrix_mul_lmul(), @vectors.matrix_mul_lzero(), mpow(), @realarith.real_mul_rid(), @vectors.matrix_cmul_rzero(), @vectors.matrix_sub_refl()]))
  let t255 = @simp.rewrite_tac(@list.List([@msum.msum_clauses_numseg()]))
  let t254 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t277 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (mat : (Num) -> Cart[Cart[Real, N], N])(0)")), t254), t255), t256), t276])
  let t253 = @simp.simp_tac(@list.List([@msum.msum_clauses_numseg(), @iterate.sum_clauses_numseg(), @arith.le_0()]))
  let t251 = @term_syntax.parse_term("(c : (Num) -> Real)")
  let t252 = @tactics.spec_tac(@term_syntax.parse_term("char_poly((A : Cart[Cart[Real, N], N]))"), t251)
  let t250 = @term_syntax.parse_term("(n : Num)")
  let t278 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.spec_tac(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t250)), t252), @tactics.gen_tac), @nums.induct_tac), t253), t277)
  matric_charpoly_difference_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∃ B : (Num) -> Cart[Cart[Real, N], N], ∀ x : Real, (msum : ((Num) -> Bool, (Num) -> Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((char_poly : (Cart[Cart[Real, N], N], Num) -> Real)(A, i), (mpow : (Cart[Cart[Real, N], N], Num) -> Cart[Cart[Real, N], N])(A, i))) - (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (char_poly : (Cart[Cart[Real, N], N], Num) -> Real)(A, i) * pow(x, i)), (mat : (Num) -> Cart[Cart[Real, N], N])(1)) == (matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((msum : ((Num) -> Bool, (Num) -> Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) - 1), (i : Num) => (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(pow(x, i), B(i))), A - (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(x, (mat : (Num) -> Cart[Cart[Real, N], N])(1)))"), t278))
}

///|
let matric_charpoly_difference_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MATRIC_CHARPOLY_DIFFERENCE")

///|
/// `MATRIC_CHARPOLY_DIFFERENCE`
pub fn matric_charpoly_difference() -> @kernel.Thm {
  matric_charpoly_difference_c.get()
}

///|
/// CAYLEY_HAMILTON
fn step_19() -> Unit raise {
  let t301 = @simp.simp_tac(@list.List([@equal.gsym(@msum.msum_add()), @iterate.finite_numseg(), @vectors.matrix_cmul_add_ldistrib()]))
  let t298 = @term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) - 1")
  let t299 = @term_syntax.parse_term("(i : Num) => (B : (Num) -> Cart[Cart[Real, N], N])(i) + (C : (Num) -> Cart[Cart[Real, N], N])(i)")
  let t300 = @tactics.map_every(fn(x295 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s296 = @tactics.exists_tac(x295)
    fn(x297 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s296(x297)
    }
  }, @list.List([@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), t299, t298]))
  let t293 = @bool.ispec(@term_syntax.parse_term("transp((A : Cart[Cart[Real, N], N]))"), cofactor_as_matric_polynomial())
  let t294 = @tactics.x_choose_then(@term_syntax.parse_term("(C : (Num) -> Cart[Cart[Real, N], N])"))(fn(x291 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x291
    @simp.once_rewrite_tac(@list.List([th_1]))
  })(t293)
  let t290 = @simp.rewrite_tac(@list.List([@vectors.transp_matrix_cmul(), @vectors.transp_mat()]))
  let t289 = @simp.rewrite_tac(@list.List([@equal.gsym(@determinants.cofactor_transp()), @vectors.transp_matrix_sub()]))
  let t288 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.matrix_add_rdistrib())]))
  let t286 = @equal.gsym(@determinants.matrix_mul_left_cofactor())
  let t287 = @simp.rewrite_tac(@list.List([@equal.gsym(char_poly()), t286]))
  let t285 = @bool.ispec(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), matric_charpoly_difference())
  let t302 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_choose_then(@term_syntax.parse_term("(B : (Num) -> Cart[Cart[Real, N], N])"))(fn(x283 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x283
    @simp.once_rewrite_tac(@list.List([th]))
  })(t285), t287), t288), t289), t290), t294), t300), t301)
  let t282 = @simp.rewrite_tac(@list.List([@vectors.matrix_add_rid()]))
  let t303 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.matrix_sub_v1(), @equal.gsym(@vectors.matrix_add_assoc()), @vectors.matrix_add_lneg()])), t282), t302])
  let t281 = @simp.rewrite_tac(@list.List([]))
  let t280 = @tactics.exists_tac(@term_syntax.parse_term("(x : Real) => (msum : ((Num) -> Bool, (Num) -> Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((char_poly : (Cart[Cart[Real, N], N], Num) -> Real)((A : Cart[Cart[Real, N], N]), i), (mpow : (Cart[Cart[Real, N], N], Num) -> Cart[Cart[Real, N], N])(A, i))) - (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (char_poly : (Cart[Cart[Real, N], N], Num) -> Real)(A, i) * pow(x, i)), (mat : (Num) -> Cart[Cart[Real, N], N])(1)) + (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (char_poly : (Cart[Cart[Real, N], N], Num) -> Real)(A, i) * pow(x, i)), (mat : (Num) -> Cart[Cart[Real, N], N])(1))"))
  let t279 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("∀ g : (_) -> _, (∀ x : _, g(x) == (k : _)) && (∃ a : _, ∃ b : _, ∃ c : _, ∀ x : _, (f : (_, _, _, _) -> _)(a, b, c, x) == g(x)) → (∃ a : _, ∃ b : _, ∃ c : _, ∀ x : _, f(a, b, c, x) == k)")))
  let t304 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(matric_poly_lemma())), t279), t280), t281), @tactics.conj_tac), t303)
  cayley_hamilton_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (msum : ((Num) -> Bool, (Num) -> Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((char_poly : (Cart[Cart[Real, N], N], Num) -> Real)(A, i), (mpow : (Cart[Cart[Real, N], N], Num) -> Cart[Cart[Real, N], N])(A, i))) == (mat : (Num) -> Cart[Cart[Real, N], N])(0)"), t304))
}

///|
let cayley_hamilton_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CAYLEY_HAMILTON")

///|
/// `CAYLEY_HAMILTON`
pub fn cayley_hamilton() -> @kernel.Thm {
  cayley_hamilton_c.get()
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
}
