// Translated from upstream Multivariate/determinants.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Multivariate/determinants")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Multivariate/determinants.ml:12
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// trace
fn step_2() -> Unit raise {
  thm_store.set("trace", @pair.new_definition(@term_syntax.parse_term("(trace : (Cart[Cart[Real, N], N]) -> Real)((A : Cart[Cart[Real, N], N])) == (sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i))")))
}

///|
/// TRACE_0
fn step_3() -> Unit raise {
  let t1 = @simp.simp_tac(@list.List([thm_store.get("trace"), @vectors.thm("mat"), @cart.thm("LAMBDA_BETA"), @iterate.thm("SUM_0")]))
  thm_store.set("TRACE_0", @tactics.prove(@term_syntax.parse_term("(trace : (Cart[Cart[Real, _], _]) -> Real)((mat : (Num) -> Cart[Cart[Real, _], _])(0)) == real_of_num(0)"), t1))
}

///|
/// TRACE_I
fn step_4() -> Unit raise {
  let t2 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("trace"), @vectors.thm("mat"), @cart.thm("LAMBDA_BETA"), @iterate.thm("SUM_CONST_NUMSEG"), @realarith.thm("REAL_MUL_RID")])), @tactics.ap_term_tac), @int.arith_tac)
  thm_store.set("TRACE_I", @tactics.prove(@term_syntax.parse_term("(trace : (Cart[Cart[Real, N], N]) -> Real)((mat : (Num) -> Cart[Cart[Real, N], N])(1)) == real_of_num((dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))"), t2))
}

///|
/// TRACE_ADD
fn step_5() -> Unit raise {
  let t3 = @simp.simp_tac(@list.List([thm_store.get("trace"), @vectors.thm("matrix_add"), @iterate.thm("SUM_ADD_NUMSEG"), @cart.thm("LAMBDA_BETA")]))
  thm_store.set("TRACE_ADD", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], trace(A + B) == trace(A) + trace(B)"), t3))
}

///|
/// TRACE_SUB
fn step_6() -> Unit raise {
  let t4 = @simp.simp_tac(@list.List([thm_store.get("trace"), @vectors.thm("matrix_sub"), @iterate.thm("SUM_SUB_NUMSEG"), @cart.thm("LAMBDA_BETA")]))
  thm_store.set("TRACE_SUB", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], trace(A - B) == trace(A) - trace(B)"), t4))
}

///|
/// TRACE_CMUL
fn step_7() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([thm_store.get("trace"), @vectors.thm("MATRIX_CMUL_COMPONENT"), @iterate.thm("SUM_LMUL")]))
  thm_store.set("TRACE_CMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ A : Cart[Cart[Real, N], N], trace(op_pct_pct(c, A)) == c * trace(A)"), t5))
}

///|
/// TRACE_NEG
fn step_8() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([thm_store.get("trace"), @vectors.thm("MATRIX_NEG_COMPONENT"), @iterate.thm("SUM_NEG")]))
  thm_store.set("TRACE_NEG", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], trace(-A) == -trace(A)"), t6))
}

///|
/// TRACE_MUL_SYM
fn step_9() -> Unit raise {
  let t12 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t11 = @simp.gen_rewrite_tac(fn(x8 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s9 = @equal.rand_conv(x8)
    fn(x10 : @kernel.Term) -> @kernel.Thm raise {
      s9(x10)
    }
  }, @list.List([@iterate.thm("SUM_SWAP_NUMSEG")]))
  let t7 = @simp.simp_tac(@list.List([thm_store.get("trace"), @vectors.thm("matrix_mul"), @cart.thm("LAMBDA_BETA")]))
  let t13 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t7), t11), t12)
  thm_store.set("TRACE_MUL_SYM", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], N], ∀ B : Cart[Cart[Real, N], M], trace(matrix_mul(A, B)) == trace(matrix_mul(B, A))"), t13))
}

///|
/// TRACE_TRANSP
fn step_10() -> Unit raise {
  let t14 = @simp.simp_tac(@list.List([thm_store.get("trace"), @vectors.thm("transp"), @cart.thm("LAMBDA_BETA")]))
  thm_store.set("TRACE_TRANSP", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], trace(transp(A)) == trace(A)"), t14))
}

///|
/// TRACE_SIMILAR
fn step_11() -> Unit raise {
  let t16 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC")), @vectors.thm("MATRIX_INV"), @vectors.thm("MATRIX_MUL_RID")]))
  let t15 = @simp.once_rewrite_tac(@list.List([thm_store.get("TRACE_MUL_SYM")]))
  let t17 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t15), t16)
  thm_store.set("TRACE_SIMILAR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ U : Cart[Cart[Real, N], N], invertible(U) → trace(matrix_mul(matrix_inv(U), matrix_mul(A, U))) == trace(A)"), t17))
}

///|
/// TRACE_MUL_CYCLIC
fn step_12() -> Unit raise {
  let t23 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_MUL_ASSOC")]))
  let t22 = @simp.gen_rewrite_tac(fn(x19 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s20 = @equal.rand_conv(x19)
    fn(x21 : @kernel.Term) -> @kernel.Thm raise {
      s20(x21)
    }
  }, @list.List([thm_store.get("TRACE_MUL_SYM")]))
  let t18 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_MUL_ASSOC")]))
  let t24 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t18), t22), t23)
  thm_store.set("TRACE_MUL_CYCLIC", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, P], M], ∀ B : Cart[Cart[Real, N], P], ∀ C : Cart[Cart[Real, M], N], trace(matrix_mul(A, matrix_mul(B, C))) == trace(matrix_mul(B, matrix_mul(C, A)))"), t24))
}

///|
/// det
fn step_13() -> Unit raise {
  thm_store.set("det", @pair.new_definition(@term_syntax.parse_term("(det : (Cart[Cart[Real, N], N]) -> Real)((A : Cart[Cart[Real, N], N])) == (sum : (((Num) -> Num) -> Bool, ((Num) -> Num) -> Real) -> Real)({(p : (Num) -> Num) | (permutes : ((Num) -> Num, (Num) -> Bool) -> Bool)(p, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))}, (p : (Num) -> Num) => (sign : ((Num) -> Num) -> Real)(p) * (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), p(i))))")))
}

///|
/// IN_DIMINDEX_SWAP
fn step_14() -> Unit raise {
  let t25 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@permutations.thm("swap")])), @int.arith_tac)
  thm_store.set("IN_DIMINDEX_SWAP", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ j : Num, 1 <= m && m <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= n && n <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → 1 <= swap((m, n), j) && swap((m, n), j) <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), t25))
}

///|
/// LAMBDA_BETA_PERM
fn step_15() -> Unit raise {
  let t26 = @meson.asm_meson_tac(@list.List([@cart.thm("LAMBDA_BETA"), @permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG")]))
  thm_store.set("LAMBDA_BETA_PERM", @tactics.prove(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ i : Num, permutes(p, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[A, N], Num) -> A)((lambda : ((Num) -> A) -> Cart[A, N])((g : (Num) -> A)), p(i)) == g(p(i))"), t26))
}

///|
/// PRODUCT_PERMUTE
fn step_16() -> Unit raise {
  let t28 = @simp.rewrite_tac(@list.List([@iterate.thm("MONOIDAL_REAL_MUL")]))
  let t27 = @tactics.match_mp_tac(@permutations.thm("ITERATE_PERMUTE"))
  let t29 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("product")])), t27), t28)
  thm_store.set("PRODUCT_PERMUTE", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Real, ∀ p : (_) -> _, ∀ s : (_) -> Bool, permutes(p, s) → product(s, f) == product(s, o(f, p))"), t29))
}

///|
/// PRODUCT_PERMUTE_NUMSEG
fn step_17() -> Unit raise {
  let t30 = @meson.meson_tac(@list.List([thm_store.get("PRODUCT_PERMUTE"), @iterate.thm("FINITE_NUMSEG")]))
  thm_store.set("PRODUCT_PERMUTE_NUMSEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ p : (Num) -> Num, ∀ m : Num, ∀ n : Num, permutes(p, op_dot_dot(m, n)) → product(op_dot_dot(m, n), f) == product(op_dot_dot(m, n), o(f, p))"), t30))
}

///|
/// REAL_MUL_SUM
fn step_18() -> Unit raise {
  let t32 = @simp.simp_tac(@list.List([@iterate.thm("SUM_LMUL")]))
  let t31 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t33 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.thm("SUM_LMUL")])), t31), t32)
  thm_store.set("REAL_MUL_SUM", @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, ∀ t : (_) -> Bool, ∀ f : (_) -> Real, ∀ g : (_) -> Real, FINITE(s) && FINITE(t) → sum(s, f) * sum(t, g) == sum(s, (i : _) => sum(t, (j : _) => f(i) * g(j)))"), t33))
}

///|
/// REAL_MUL_SUM_NUMSEG
fn step_19() -> Unit raise {
  let t34 = @simp.simp_tac(@list.List([thm_store.get("REAL_MUL_SUM"), @iterate.thm("FINITE_NUMSEG")]))
  thm_store.set("REAL_MUL_SUM_NUMSEG", @tactics.prove(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ p : Num, ∀ q : Num, sum(op_dot_dot(m, n), (f : (Num) -> Real)) * sum(op_dot_dot(p, q), (g : (Num) -> Real)) == sum(op_dot_dot(m, n), (i : Num) => sum(op_dot_dot(p, q), (j : Num) => f(i) * g(j)))"), t34))
}

///|
/// DET_CMUL
fn step_20() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t36 = @simp.simp_tac(@list.List([@products.thm("PRODUCT_CONST_NUMSEG_1"), @equal.gsym(@iterate.thm("SUM_LMUL"))]))
  let t35 = @simp.simp_tac(@list.List([thm_store.get("det"), @vectors.thm("MATRIX_CMUL_COMPONENT"), @products.thm("PRODUCT_MUL"), @iterate.thm("FINITE_NUMSEG")]))
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t35), t36), t37)
  thm_store.set("DET_CMUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ c : Real, (det : (Cart[Cart[Real, N], N]) -> Real)((op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(c, A)) == pow(c, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) * (det : (Cart[Cart[Real, N], N]) -> Real)(A)"), t38))
}

///|
/// DET_NEG
fn step_21() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_NEG_MINUS1"), thm_store.get("DET_CMUL")]))
  thm_store.set("DET_NEG", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (det : (Cart[Cart[Real, N], N]) -> Real)(-A) == pow(-real_of_num(1), (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) * (det : (Cart[Cart[Real, N], N]) -> Real)(A)"), t39))
}

///|
/// DET_TRANSP
fn step_22() -> Unit raise {
  let t71 = @simp.asm_simp_tac(@list.List([@permutations.thm("PERMUTES_IN_NUMSEG"), thm_store.get("LAMBDA_BETA_PERM"), @cart.thm("LAMBDA_BETA")]))
  let t70 = @simp.simp_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("I_THM"), @trivia.thm("o_THM")]))
  let t67 = @drule.match_mp(@permutations.thm("PERMUTES_INVERSES_o"))
  let t69 = @tactics.first_assum(fn(x68 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s65 = @tactics.mp_tac(x64)
      fn(x66 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s65(x66)
      }
    })(t67(x68))
  })
  let t63 = @simp.simp_tac(@list.List([@vectors.thm("transp"), @cart.thm("LAMBDA_BETA"), @trivia.thm("o_THM")]))
  let t62 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@products.thm("PRODUCT_EQ")), t62), t63), t69), t70), @tactics.strip_tac), t71)
  let t61 = @meson.asm_meson_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @permutations.thm("PERMUTES_INJECTIVE"), @permutations.thm("PERMUTES_INVERSE")]))
  let t73 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@products.thm("PRODUCT_IMAGE")), t61), t72])
  let t60 = @tactics.exists_tac(@term_syntax.parse_term("(product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (o : ((Num) -> Real, (Num) -> Num, Num) -> Real)((i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((transp : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((A : Cart[Cart[Real, N], N])), i), (inverse : ((Num) -> Num, Num) -> Num)((p : (Num) -> Num), i)), p))"))
  let t59 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t58 = @tactics.first_assum(fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x49
    @simp.gen_rewrite_tac(fn(x57 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x51 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s52 = @equal.land_conv(x51)
        fn(x53 : @kernel.Term) -> @kernel.Thm raise {
          s52(x53)
        }
      })((fn(x54 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s55 = @equal.once_depth_conv(x54)
        fn(x56 : @kernel.Term) -> @kernel.Thm raise {
          s55(x56)
        }
      })(x57))
    }, @list.List([@equal.gsym(@drule.match_mp(@permutations.thm("PERMUTES_IMAGE"))(th))]))
  })
  let t48 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.thm("SIGN_INVERSE"), @permutations.thm("PERMUTATION_PERMUTES"), @iterate.thm("FINITE_NUMSEG")])), @tactics.all_tac])
  let t47 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t46 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t45 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t44 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t43 = @simp.gen_rewrite_tac(fn(x40 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s41 = @equal.land_conv(x40)
    fn(x42 : @kernel.Term) -> @kernel.Thm raise {
      s41(x42)
    }
  }, @list.List([@permutations.thm("SUM_PERMUTATIONS_INVERSE")]))
  let t74 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("det")]))), t43), t44), t45), t46), t47), @tactics.disch_tac), @tactics.binop_tac), t48), t58), t59), t60), @tactics.conj_tac), t73)
  thm_store.set("DET_TRANSP", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], det(transp(A)) == det(A)"), t74))
}

///|
/// DET_LOWERTRIANGULAR
fn step_23() -> Unit raise {
  let t85 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("NOT_LT")]))
  let t83 = @term_syntax.parse_term("op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))")
  let t84 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t83]), @permutations.thm("PERMUTES_NUMSET_LE")))
  let t82 = @simp.asm_rewrite_tac(@list.List([@products.thm("PRODUCT_EQ_0_NUMSEG"), @realarith.thm("REAL_ENTIRE"), @permutations.thm("SIGN_NZ")]))
  let t81 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t80 = @simp.simp_tac(@list.List([@sets.thm("IN_SING"), @sets.thm("FINITE_RULES"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @permutations.thm("PERMUTES_I")]))
  let t79 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t78 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@iterate.thm("SUM_SING"), @permutations.thm("SIGN_I"), @realax.thm("REAL_MUL_LID"), @trivia.thm("I_THM")]))])
  let t77 = @tactics.exists_tac(@term_syntax.parse_term("(sum : (((Num) -> Num) -> Bool, ((Num) -> Num) -> Real) -> Real)({(I : (Num) -> Num)}, (p : (Num) -> Num) => (sign : ((Num) -> Num) -> Real)(p) * (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), i), p(i))))"))
  let t76 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t75 = @simp.rewrite_tac(@list.List([thm_store.get("det")]))
  let t86 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t75), t76), t77), @tactics.conj_tac), t78), t79), t80), t81), @tactics.strip_tac), t82), t84), t85)
  thm_store.set("DET_LOWERTRIANGULAR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && i < j → (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j) == real_of_num(0)) → (det : (Cart[Cart[Real, N], N]) -> Real)(A) == (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i))"), t86))
}

///|
/// DET_UPPERTRIANGULAR
fn step_24() -> Unit raise {
  let t97 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @arith.thm("NOT_LT")]))
  let t95 = @term_syntax.parse_term("op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))")
  let t96 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num)"), t95]), @permutations.thm("PERMUTES_NUMSET_GE")))
  let t94 = @simp.asm_rewrite_tac(@list.List([@products.thm("PRODUCT_EQ_0_NUMSEG"), @realarith.thm("REAL_ENTIRE"), @permutations.thm("SIGN_NZ")]))
  let t93 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t92 = @simp.simp_tac(@list.List([@sets.thm("IN_SING"), @sets.thm("FINITE_RULES"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @permutations.thm("PERMUTES_I")]))
  let t91 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t90 = @list.List([@tactics.all_tac, @simp.rewrite_tac(@list.List([@iterate.thm("SUM_SING"), @permutations.thm("SIGN_I"), @realax.thm("REAL_MUL_LID"), @trivia.thm("I_THM")]))])
  let t89 = @tactics.exists_tac(@term_syntax.parse_term("(sum : (((Num) -> Num) -> Bool, ((Num) -> Num) -> Real) -> Real)({(I : (Num) -> Num)}, (p : (Num) -> Num) => (sign : ((Num) -> Num) -> Real)(p) * (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), i), p(i))))"))
  let t88 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t87 = @simp.rewrite_tac(@list.List([thm_store.get("det")]))
  let t98 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t87), t88), t89), @tactics.conj_tac), t90), t91), t92), t93), @tactics.strip_tac), t94), t96), t97)
  thm_store.set("DET_UPPERTRIANGULAR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && j < i → (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j) == real_of_num(0)) → (det : (Cart[Cart[Real, N], N]) -> Real)(A) == (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i))"), t98))
}

///|
/// DET_I
fn step_25() -> Unit raise {
  let t103 = @meson.meson_tac(@list.List([@arith.thm("LT_REFL")]))
  let t102 = @simp.simp_tac(@list.List([@vectors.thm("mat"), @cart.thm("LAMBDA_BETA")]))
  let t100 = @tactics.match_mp_tac(@products.thm("PRODUCT_EQ_1_NUMSEG"))
  let t101 = @list.List([@tactics.match_mp_tac(thm_store.get("DET_LOWERTRIANGULAR")), t100])
  let t99 = @tactics.exists_tac(@term_syntax.parse_term("product(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((mat : (Num) -> Cart[Cart[Real, N], N])(1), i), i))"))
  let t104 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_TRANS")), t99), @tactics.conj_tac), t101), t102), t103)
  thm_store.set("DET_I", @tactics.prove(@term_syntax.parse_term("(det : (Cart[Cart[Real, N], N]) -> Real)((mat : (Num) -> Cart[Cart[Real, N], N])(1)) == real_of_num(1)"), t104))
}

///|
/// DET_0
fn step_26() -> Unit raise {
  let t109 = @simp.simp_tac(@list.List([@vectors.thm("mat"), @cart.thm("LAMBDA_BETA"), @class.thm("COND_ID"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")]))
  let t106 = @tactics.exists_tac(@term_syntax.parse_term("1"))
  let t107 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@products.thm("PRODUCT_EQ_0_NUMSEG")])), t106)
  let t108 = @list.List([@tactics.match_mp_tac(thm_store.get("DET_LOWERTRIANGULAR")), t107])
  let t105 = @tactics.exists_tac(@term_syntax.parse_term("product(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((mat : (Num) -> Cart[Cart[Real, N], N])(0), i), i))"))
  let t110 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_TRANS")), t105), @tactics.conj_tac), t108), t109)
  thm_store.set("DET_0", @tactics.prove(@term_syntax.parse_term("(det : (Cart[Cart[Real, N], N]) -> Real)((mat : (Num) -> Cart[Cart[Real, N], N])(0)) == real_of_num(0)"), t110))
}

///|
/// DET_PERMUTE_ROWS
fn step_27() -> Unit raise {
  let t138 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_INVERSES")]))
  let t137 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t136 = @tactics.repeat_tac(@tactics.strip_tac)
  let t135 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @iterate.thm("FINITE_NUMSEG")]))
  let t134 = @tactics.match_mp_tac(@products.thm("PRODUCT_EQ"))
  let t133 = @tactics.disch_then(fn(x128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x128
    @simp.gen_rewrite_tac(fn(x130 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s131 = @equal.land_conv(x130)
      fn(x132 : @kernel.Term) -> @kernel.Thm raise {
        s131(x132)
      }
    }, @list.List([@drule.match_mp(thm_store.get("PRODUCT_PERMUTE_NUMSEG"))(th_1)]))
  })
  let t126 = @kernel.assume_rule(@term_syntax.parse_term("permutes((p : (Num) -> Num), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))"))
  let t127 = @tactics.mp_tac(@drule.match_mp(@permutations.thm("PERMUTES_INVERSE"))(t126))
  let t124 = @meson.asm_meson_tac(@list.List([@permutations.thm("SIGN_COMPOSE"), @permutations.thm("PERMUTATION_PERMUTES"), @iterate.thm("FINITE_NUMSEG")]))
  let t125 = @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")])), t124), @tactics.all_tac])
  let t123 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @realax.thm("REAL_MUL_ASSOC")]))
  let t122 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : (Num) -> Num)"))
  let t121 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t120 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t119 = @tactics.first_assum(fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x114
    @simp.gen_rewrite_tac(fn(x116 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s117 = @equal.land_conv(x116)
      fn(x118 : @kernel.Term) -> @kernel.Thm raise {
        s117(x118)
      }
    }, @list.List([@drule.match_mp(@permutations.thm("SUM_PERMUTATIONS_COMPOSE_R"))(th)]))
  })
  let t113 = @simp.simp_tac(@list.List([@equal.gsym(@iterate.thm("SUM_LMUL")), @permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t112 = @tactics.repeat_tac(@tactics.strip_tac)
  let t111 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA")]))
  let t139 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("det")])), t111), t112), t113), t119), t120), t121), t122), t123), @tactics.disch_tac), @tactics.binop_tac), t125), t127), t133), t134), t135), t136), t137), t138)
  thm_store.set("DET_PERMUTE_ROWS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ p : (Num) -> Num, (permutes : ((Num) -> Num, (Num) -> Bool) -> Bool)(p, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, p(i)))) == (sign : ((Num) -> Num) -> Real)(p) * (det : (Cart[Cart[Real, N], N]) -> Real)(A)"), t139))
}

///|
/// DET_PERMUTE_COLUMNS
fn step_28() -> Unit raise {
  let t152 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("transp"), @cart.thm("LAMBDA_BETA"), thm_store.get("LAMBDA_BETA_PERM")]))
  let t151 = @simp.gen_rewrite_tac(fn(x148 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s149 = @equal.rand_conv(x148)
    fn(x150 : @kernel.Term) -> @kernel.Thm raise {
      s149(x150)
    }
  }, @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t147 = @tactics.first_assum(fn(x145 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x145
    @simp.once_rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(thm_store.get("DET_PERMUTE_ROWS"))(th))]))
  })
  let t144 = @simp.gen_rewrite_tac((x143 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(2, fn(x140 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s141 = @equal.rand_conv(x140)
    fn(x142 : @kernel.Term) -> @kernel.Thm raise {
      s141(x142)
    }
  }, x143), @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t153 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t144), t147), t151), @tactics.ap_term_tac), t152)
  thm_store.set("DET_PERMUTE_COLUMNS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ p : (Num) -> Num, (permutes : ((Num) -> Num, (Num) -> Bool) -> Bool)(p, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), p(j))))) == (sign : ((Num) -> Num) -> Real)(p) * (det : (Cart[Cart[Real, N], N]) -> Real)(A)"), t153))
}

///|
/// DET_IDENTICAL_ROWS
fn step_29() -> Unit raise {
  let t165 = @meson.asm_meson_tac(@list.List([]))
  let t164 = @simp.rewrite_tac(@list.List([@permutations.thm("swap")]))
  let t163 = @simp.simp_tac(@list.List([@vectors.thm("row"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t162 = @tactics.first_x_assum(fn(x161 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s159 = @tactics.mp_tac(x158)
      fn(x160 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s159(x160)
      }
    })(@equal.sym(x161))
  })
  let t157 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → b == -real_of_num(1) * a → a == real_of_num(0)")))
  let t156 = @simp.asm_simp_tac(@list.List([@permutations.thm("PERMUTES_SWAP"), @iterate.thm("IN_NUMSEG"), @permutations.thm("SIGN_SWAP")]))
  let t154 = @term_syntax.parse_term("swap(((i : Num), (j : Num)))")
  let t155 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), t154]), thm_store.get("DET_PERMUTE_ROWS")))
  let t166 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t155), t156), t157), @tactics.ap_term_tac), t162), t163), t164), t165)
  thm_store.set("DET_IDENTICAL_ROWS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(i == j) && (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A) == (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(j, A) → (det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)"), t166))
}

///|
/// DET_IDENTICAL_COLUMNS
fn step_30() -> Unit raise {
  let t169 = @meson.asm_meson_tac(@list.List([@vectors.thm("ROW_TRANSP")]))
  let t168 = @tactics.match_mp_tac(thm_store.get("DET_IDENTICAL_ROWS"))
  let t167 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t170 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t167), t168), t169)
  thm_store.set("DET_IDENTICAL_COLUMNS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(i == j) && (column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A) == (column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(j, A) → (det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)"), t170))
}

///|
/// DET_ZERO_ROW
fn step_31() -> Unit raise {
  let t176 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG")]))
  let t175 = @simp.simp_tac(@list.List([@products.thm("PRODUCT_EQ_0"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t174 = @tactics.repeat_tac(@tactics.strip_tac)
  let t173 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @realarith.thm("REAL_ENTIRE"), @permutations.thm("SIGN_NZ")]))
  let t172 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ_0"))
  let t171 = @tactics.repeat_tac(@tactics.strip_tac)
  let t177 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("det"), @vectors.thm("row"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("VEC_COMPONENT")])), t171), t172), t173), t174), t175), t176)
  thm_store.set("DET_ZERO_ROW", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A) == (vec : (Num) -> Cart[Real, N])(0) → (det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)"), t177))
}

///|
/// DET_ZERO_COLUMN
fn step_32() -> Unit raise {
  let t180 = @meson.asm_meson_tac(@list.List([@vectors.thm("ROW_TRANSP")]))
  let t179 = @tactics.match_mp_tac(thm_store.get("DET_ZERO_ROW"))
  let t178 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t181 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t178), t179), t180)
  thm_store.set("DET_ZERO_COLUMN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A) == (vec : (Num) -> Cart[Real, N])(0) → (det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)"), t181))
}

///|
/// DET_ROW_ADD
fn step_33() -> Unit raise {
  let t197 = @simp.simp_tac(@list.List([@sets.thm("IN_DELETE"), @sets.thm("FINITE_DELETE"), @iterate.thm("FINITE_NUMSEG")]))
  let t196 = @tactics.match_mp_tac(@products.thm("PRODUCT_EQ"))
  let t195 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_ADD_COMPONENT")]))
  let t194 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(c : Real) == (a : Real) + (b : Real) && (y : Real) == (x : Real) && (z : Real) == x → c * x == a * y + b * z")))
  let t193 = @simp.simp_tac(@list.List([@iterate.thm("PRODUCT_CLAUSES"), @sets.thm("FINITE_DELETE"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("IN_DELETE")]))
  let t192 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("INSERT_DELETE"), @iterate.thm("IN_NUMSEG")])), @tactics.all_tac])
  let t191 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == INSERT((k : Num), DELETE(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), k))"), fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s189 = @tactics.subst1_tac(x188)
    fn(x190 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s189(x190)
    }
  })
  let t187 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_ADD_LDISTRIB"))]))
  let t186 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t185 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t184 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t183 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t182 = @tactics.repeat_tac(@tactics.strip_tac)
  let t198 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("det"), @cart.thm("LAMBDA_BETA"), @equal.gsym(@iterate.thm("SUM_ADD")), @permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")])), t182), t183), t184), t185), t186), @tactics.disch_tac), t187), @tactics.ap_term_tac), t191), t192), t193), t194), t195), @tactics.conj_tac), t196), t197)
  thm_store.set("DET_ROW_ADD", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : (Num) -> Cart[Real, N], ∀ k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == k { a + b } else { c(i) })) == (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == k { a } else { c(i) })) + (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == k { b } else { c(i) }))"), t198))
}

///|
/// DET_ROW_MUL
fn step_34() -> Unit raise {
  let t213 = @simp.simp_tac(@list.List([@sets.thm("IN_DELETE"), @sets.thm("FINITE_DELETE"), @iterate.thm("FINITE_NUMSEG")]))
  let t212 = @tactics.match_mp_tac(@products.thm("PRODUCT_EQ"))
  let t211 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t210 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(cp : Real) == (c : Real) * (p : Real) && (p1 : Real) == (p2 : Real) → (s : Real) * (cp * p1) == c * (s * (p * p2))")))
  let t209 = @simp.simp_tac(@list.List([@iterate.thm("PRODUCT_CLAUSES"), @sets.thm("FINITE_DELETE"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("IN_DELETE")]))
  let t208 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("INSERT_DELETE"), @iterate.thm("IN_NUMSEG")])), @tactics.all_tac])
  let t207 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == INSERT((k : Num), DELETE(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), k))"), fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s205 = @tactics.subst1_tac(x204)
    fn(x206 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s205(x206)
    }
  })
  let t203 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t202 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t201 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t200 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t199 = @tactics.repeat_tac(@tactics.strip_tac)
  let t214 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("det"), @cart.thm("LAMBDA_BETA"), @equal.gsym(@iterate.thm("SUM_LMUL")), @permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")])), t199), t200), t201), t202), t203), @tactics.disch_tac), t207), t208), t209), t210), t211), t212), t213)
  thm_store.set("DET_ROW_MUL", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : (Num) -> Cart[Real, N], ∀ c : Real, ∀ k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == k { (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(c, a) } else { b(i) })) == c * (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == k { a } else { b(i) }))"), t214))
}

///|
/// DET_ROW_OPERATION
fn step_35() -> Unit raise {
  let t224 = @simp.asm_simp_tac(@list.List([@vectors.thm("row"), @cart.thm("LAMBDA_BETA"), @cart.thm("CART_EQ")]))
  let t222 = @term_syntax.parse_term("(j : Num)")
  let t223 = @tactics.map_every(fn(x219 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s220 = @tactics.exists_tac(x219)
    fn(x221 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s220(x221)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num)"), t222]))
  let t225 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DET_IDENTICAL_ROWS")), t223), t224)
  let t218 = @simp.asm_simp_tac(@list.List([@vectors.thm("row"), @cart.thm("LAMBDA_BETA"), @cart.thm("CART_EQ")]))
  let t217 = @tactics.repeat_tac(@tactics.strip_tac)
  let t226 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @cart.thm("CART_EQ")]))), t217), @class.cond_cases_tac), t218), t225])
  let t216 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(a : Real) == (b : Real) && (d : Real) == real_of_num(0) → a + (c : Real) * d == b")))
  let t215 = @simp.asm_simp_tac(@list.List([thm_store.get("DET_ROW_ADD"), thm_store.get("DET_ROW_MUL")]))
  let t227 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t215), t216), @tactics.conj_tac), t226)
  thm_store.set("DET_ROW_OPERATION", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= (j : Num) && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(i == j) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => if k == i { (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A) + (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])((c : Real), (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(j, A)) } else { (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(k, A) })) == (det : (Cart[Cart[Real, N], N]) -> Real)(A)"), t227))
}

///|
/// DET_ROW_SPAN
fn step_36() -> Unit raise {
  let t253 = @simp.asm_simp_tac(@list.List([@vectors.thm("row"), @cart.thm("LAMBDA_BETA"), @cart.thm("CART_EQ")]))
  let t251 = @term_syntax.parse_term("(j : Num)")
  let t252 = @tactics.map_every(fn(x248 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s249 = @tactics.exists_tac(x248)
    fn(x250 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s249(x250)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num)"), t251]))
  let t247 = @tactics.match_mp_tac(thm_store.get("DET_IDENTICAL_ROWS"))
  let t246 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(d : Real) == real_of_num(0) → (a : Real) + (c : Real) * d == a")))
  let t245 = @simp.asm_simp_tac(@list.List([thm_store.get("DET_ROW_MUL"), thm_store.get("DET_ROW_ADD")]))
  let t244 = @simp.abbrev_tac(@term_syntax.parse_term("(z : Cart[Real, N]) == row((i : Num), (A : Cart[Cart[Real, N], N])) + (y : Cart[Real, N])"))
  let t243 = @simp.once_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + (op_pct((c : Real), (x : Cart[Real, N])) + (y : Cart[Real, N])) == a + y + op_pct(c, x)"))]))
  let t236 = @term_syntax.parse_term("(j : Num)")
  let t242 = @tactics.disch_then(@tactics.conjuncts_then2((x237 : @kernel.Thm) => @tactics.x_choose_tac(t236, x237), fn(x241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s239 = @tactics.subst_all_tac(x238)
      fn(x240 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s239(x240)
      }
    })(@equal.sym(x241))
  }))
  let t235 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t234 = @tactics.repeat_tac(@tactics.gen_tac)
  let t232 = @simp.asm_simp_tac(@list.List([@vectors.thm("row"), @cart.thm("LAMBDA_BETA")]))
  let t231 = @tactics.repeat_tac(@tactics.strip_tac)
  let t233 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("VECTOR_ADD_RID")]))), t231), @class.cond_cases_tac), t232), @tactics.all_tac])
  let t230 = @tactics.match_mp_tac(@vectors.thm("SPAN_INDUCT_ALT"))
  let t229 = @tactics.repeat_tac(@tactics.disch_tac)
  let t228 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t254 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t228), t229), t230), @tactics.conj_tac), t233), t234), t235), t242), t243), t244), t245), t246), t247), t252), t253)
  thm_store.set("DET_ROW_SPAN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, ∀ x : Cart[Real, N], 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (IN : (Cart[Real, N], (Cart[Real, N]) -> Bool) -> Bool)(x, (span : ((Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)({(row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])((j : Num), A) | 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(j == i)})) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => if k == i { (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A) + x } else { (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(k, A) })) == (det : (Cart[Cart[Real, N], N]) -> Real)(A)"), t254))
}

///|
/// DET_DEPENDENT_ROWS
fn step_37() -> Unit raise {
  let t284 = @simp.asm_simp_tac(@list.List([@vectors.thm("row"), @cart.thm("LAMBDA_BETA"), @cart.thm("CART_EQ"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_NEG_COMPONENT"), @vectors.thm("VEC_COMPONENT")]))
  let t283 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t282 = @tactics.match_mp_tac(thm_store.get("DET_ZERO_ROW"))
  let t285 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x281 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x278 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s279 = @tactics.subst1_tac(x278)
      fn(x280 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s279(x280)
      }
    })(@equal.sym(x281))
  }), t282), t283), t284), @calc_rat.real_arith_tac)
  let t277 = @meson.asm_meson_tac(@list.List([]))
  let t276 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_DELETE"), @sets.thm("IN_ELIM_THM")]))
  let t275 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t274 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (b : Bool) → a → b")))
  let t271 = @simp.gen_rewrite_rule(fn(x270 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x270
  }, @list.List([@sets.thm("IN")]))
  let t273 = @tactics.first_x_assum(fn(x272 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x267 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s268 = @tactics.mp_tac(x267)
      fn(x269 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s268(x269)
      }
    })(t271(x272))
  })
  let t266 = @tactics.match_mp_tac(@vectors.thm("SPAN_NEG"))
  let t286 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t266), t273), t274), t275), @tactics.ap_thm_tac), @tactics.ap_term_tac), t276), t277), t285])
  let t263 = @term_syntax.parse_term("-row((i : Num), (A : Cart[Cart[Real, N], N]))")
  let t264 = @term_syntax.parse_term("(i : Num)")
  let t265 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), t264, t263]), thm_store.get("DET_ROW_SPAN")))
  let t262 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("DET_IDENTICAL_ROWS")])), @tactics.all_tac])
  let t261 = @class.asm_cases_tac(@term_syntax.parse_term("∃ i : Num, ∃ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(i == j) && (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, (A : Cart[Cart[Real, N], N])) == (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(j, A)"))
  let t260 = @tactics.first_x_assum(fn(x257 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s258 = @tactics.subst_all_tac(x257)
    fn(x259 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s258(x259)
    }
  })
  let t256 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t255 = @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t287 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@vectors.thm("dependent"), @vectors.thm("rows"), @sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_AND_EXISTS_THM")]))), t255), @tactics.gen_tac), t256), @tactics.strip_tac), t260), t261), t262), t265), @tactics.ants_tac), t286)
  thm_store.set("DET_DEPENDENT_ROWS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], dependent(rows(A)) → det(A) == real_of_num(0)"), t287))
}

///|
/// DET_DEPENDENT_COLUMNS
fn step_38() -> Unit raise {
  let t288 = @meson.meson_tac(@list.List([thm_store.get("DET_DEPENDENT_ROWS"), @vectors.thm("ROWS_TRANSP"), thm_store.get("DET_TRANSP")]))
  thm_store.set("DET_DEPENDENT_COLUMNS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], dependent(columns(A)) → det(A) == real_of_num(0)"), t288))
}

///|
/// DET_LINEAR_ROW_VSUM
fn step_39() -> Unit raise {
  let t296 = @simp.asm_simp_tac(@list.List([@vectors.thm("row"), @cart.thm("LAMBDA_BETA"), @cart.thm("CART_EQ"), @vectors.thm("VEC_COMPONENT")]))
  let t295 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num)"))
  let t294 = @tactics.match_mp_tac(thm_store.get("DET_ZERO_ROW"))
  let t293 = @tactics.repeat_tac(@tactics.strip_tac)
  let t292 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), @iterate.thm("SUM_CLAUSES"), thm_store.get("DET_ROW_ADD")]))
  let t291 = @tactics.match_mp_tac(@sets.thm("FINITE_INDUCT_STRONG"))
  let t290 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t289 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t297 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t289), t290), t291), t292), t293), t294), t295), t296)
  thm_store.set("DET_LINEAR_ROW_VSUM", @tactics.prove(@term_syntax.parse_term("∀ a : (_) -> Cart[Real, N], ∀ c : (Num) -> Cart[Real, N], ∀ s : (_) -> Bool, ∀ k : Num, (FINITE : ((_) -> Bool) -> Bool)(s) && 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == k { (vsum : ((_) -> Bool, (_) -> Cart[Real, N]) -> Cart[Real, N])(s, a) } else { c(i) })) == (sum : ((_) -> Bool, (_) -> Real) -> Real)(s, (j : _) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == k { a(j) } else { c(i) })))"), t297))
}

///|
/// BOUNDED_FUNCTIONS_BIJECTIONS_1
fn step_40() -> Unit raise {
  let t303 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(SUC((k : Num)) <= k)"))]))
  let t304 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ"), @class.thm("FUN_EQ_THM")])), t303)
  let t305 = @meson.asm_meson_tac(@list.List([@arith.thm("LE"), @int.arith_rule(@term_syntax.parse_term("!(1 <= (i : Num) && i <= SUC((k : Num))) → !(i == SUC(k))"))]))
  let t306 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LE")])), t305, t304])
  let t302 = @tactics.repeat_tac(@tactics.strip_tac)
  let t300 = @term_syntax.parse_term("(h : (Num) -> Num)")
  let t301 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : Num)"), t300]))
  let t299 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t298 = @tactics.conv_tac(@equal.redepth_conv(@pair.gen_beta_conv))
  let t307 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_PAIR_THM")])), t298), t299), t301), t302), t306)
  thm_store.set("BOUNDED_FUNCTIONS_BIJECTIONS_1", @tactics.prove(@term_syntax.parse_term("∀ p : (Num, (Num) -> Num), IN(p, {((y : Num), (g : (Num) -> Num)) | IN(y, (s : (Num) -> Bool)) && IN(g, {(f : (Num) -> Num) | (∀ i : Num, 1 <= i && i <= (k : Num) → IN(f(i), s)) && (∀ i : Num, !(1 <= i && i <= k) → f(i) == i)})}) → IN(GABS((f : ((Num, (Num) -> Num), Num) -> Num) => ∀ y : Num, ∀ g : (Num) -> Num, GEQ(f((y, g)), (i : Num) => if i == SUC(k) { y } else { g(i) }), p), {(f : (Num) -> Num) | (∀ i : Num, 1 <= i && i <= SUC(k) → IN(f(i), s)) && (∀ i : Num, !(1 <= i && i <= SUC(k)) → f(i) == i)}) && ((h : (Num) -> Num) => (h(SUC(k)), (i : Num) => if i == SUC(k) { i } else { h(i) }))(GABS((f : ((Num, (Num) -> Num), Num) -> Num) => ∀ y : Num, ∀ g : (Num) -> Num, GEQ(f((y, g)), (i : Num) => if i == SUC(k) { y } else { g(i) }), p)) == p"), t307))
}

///|
/// BOUNDED_FUNCTIONS_BIJECTIONS_2
fn step_41() -> Unit raise {
  let t312 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_REFL")]))
  let t313 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t312)
  let t314 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= SUC((k : Num)) && !(i == SUC(k)) → i <= k"))]))
  let t315 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= (k : Num) → i <= SUC(k) && !(i == SUC(k))"))]))
  let t316 = @list.List([@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), @int.arith_tac), t315, t314, t313])
  let t311 = @tactics.repeat_tac(@tactics.strip_tac)
  let t310 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : (Num) -> Num)"))
  let t309 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t308 = @tactics.conv_tac(@equal.redepth_conv(@pair.gen_beta_conv))
  let t317 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_PAIR_THM")])), t308), t309), t310), t311), t316)
  thm_store.set("BOUNDED_FUNCTIONS_BIJECTIONS_2", @tactics.prove(@term_syntax.parse_term("∀ h : (Num) -> Num, IN(h, {(f : (Num) -> Num) | (∀ i : Num, 1 <= i && i <= SUC((k : Num)) → IN(f(i), (s : (Num) -> Bool))) && (∀ i : Num, !(1 <= i && i <= SUC(k)) → f(i) == i)}) → IN(((h : (Num) -> Num) => (h(SUC(k)), (i : Num) => if i == SUC(k) { i } else { h(i) }))(h), {((y : Num), (g : (Num) -> Num)) | IN(y, s) && IN(g, {(f : (Num) -> Num) | (∀ i : Num, 1 <= i && i <= k → IN(f(i), s)) && (∀ i : Num, !(1 <= i && i <= k) → f(i) == i)})}) && GABS((f : ((Num, (Num) -> Num), Num) -> Num) => ∀ y : Num, ∀ g : (Num) -> Num, GEQ(f((y, g)), (i : Num) => if i == SUC(k) { y } else { g(i) }), ((h : (Num) -> Num) => (h(SUC(k)), (i : Num) => if i == SUC(k) { i } else { h(i) }))(h)) == h"), t317))
}

///|
/// FINITE_BOUNDED_FUNCTIONS
fn step_42() -> Unit raise {
  let t350 = @simp.asm_rewrite_tac(@list.List([]))
  let t349 = @tactics.match_mp_tac(thm_store.get("BOUNDED_FUNCTIONS_BIJECTIONS_2"))
  let t348 = @tactics.conv_tac(@equal.rand_conv(@equal.sym_conv))
  let t347 = @simp.pure_once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t346 = @tactics.exists_tac(@term_syntax.parse_term("((h : (Num) -> Num) => (h(SUC((k : Num))), (i : Num) => if i == SUC(k) { i } else { h(i) }))((h : (Num) -> Num))"))
  let t345 = @list.List([@tactics.then_tac(@tactics.strip_tac, @simp.asm_simp_tac(@list.List([thm_store.get("BOUNDED_FUNCTIONS_BIJECTIONS_1")]))), @tactics.all_tac])
  let t344 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : (Num) -> Num)"))
  let t343 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE")]))
  let t342 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (b : Bool) → a → b")))
  let t339 = @drule.match_mp(@sets.thm("FINITE_IMAGE"))
  let t336 = @term_syntax.parse_term("GABS((f : ((Num, (Num) -> Num), Num) -> Num) => ∀ y : Num, ∀ g : (Num) -> Num, GEQ(f((y, g)), (i : Num) => if i == SUC((k : Num)) { y } else { g(i) }))")
  let t341 = @tactics.disch_then(fn(x340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s334 = @tactics.mp_tac(x333)
        fn(x335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s334(x335)
        }
      })(((x337 : @kernel.Thm) => @bool.ispec(t336, x337))(x338))
    })(t339(x340))
  })
  let t330 = @drule.match_mp(@sets.thm("FINITE_PRODUCT"))
  let t332 = @tactics.disch_then(fn(x331 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s328 = @tactics.mp_tac(x327)
      fn(x329 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s328(x329)
      }
    })(t330(x331))
  })
  let t326 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b && a → c)"))]))
  let t325 = @tactics.pop_assum(fn(x322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s323 = @tactics.mp_tac(x322)
    fn(x324 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s323(x324)
    }
  })
  let t321 = @tactics.undisch_tac(@term_syntax.parse_term("FINITE((s : (Num) -> Bool))"))
  let t318 = @sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (y : _)} == {y}"))
  let t319 = @simp.simp_tac(@list.List([@equal.gsym(@class.thm("FUN_EQ_THM")), t318, @sets.thm("FINITE_RULES")]))
  let t320 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(1 <= (i : Num) && i <= 0)"))])), t319), @tactics.all_tac])
  let t351 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")])), @tactics.gen_tac), @tactics.disch_tac), @nums.induct_tac), t320), t321), t325), t326), t332), t341), t342), @tactics.ap_term_tac), t343), t344), @tactics.eq_tac), t345), @tactics.disch_tac), t346), t347), t348), t349), t350)
  thm_store.set("FINITE_BOUNDED_FUNCTIONS", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ k : Num, FINITE(s) → FINITE({(f : (Num) -> Num) | (∀ i : Num, 1 <= i && i <= k → IN(f(i), s)) && (∀ i : Num, !(1 <= i && i <= k) → f(i) == i)})"), t351))
}

///|
/// DET_LINEAR_ROWS_VSUM_LEMMA
fn step_43() -> Unit raise {
  let t352 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @calc_num.thm("ARITH"), @cart.thm("LAMBDA_BETA"), @int.arith_rule(@term_syntax.parse_term("1 <= (k : Num) → !(k <= 0)"))]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(lambda : ((Num) -> _) -> Cart[_, _])((i : Num) => if i <= 0 { (x : (Num) -> _)(i) } else { (y : (Num) -> _)(i) }) == (lambda : ((Num) -> _) -> Cart[_, _])((i : Num) => y(i))"), t352)
  let t401 = @meson.asm_meson_tac(@list.List([@arith.thm("LE"), @int.arith_rule(@term_syntax.parse_term("!(SUC((k : Num)) <= k)"))]))
  let t400 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t399 = @tactics.repeat_tac(@tactics.strip_tac)
  let t398 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t396 = @term_syntax.parse_term("(g : (Num) -> Num)")
  let t397 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(y : Num)"), t396]))
  let t395 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t394 = @simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM")]))
  let t392 = @term_syntax.parse_term("(q : (Num, (Num) -> Num))")
  let t393 = @tactics.spec_tac(@term_syntax.parse_term("(p : (Num, (Num) -> Num))"), t392)
  let t391 = @simp.asm_rewrite_tac(@list.List([]))
  let t388 = @drule.match_mp(thm_store.get("BOUNDED_FUNCTIONS_BIJECTIONS_1"))
  let t390 = @tactics.disch_then(fn(x389 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(t388(x389))
  })
  let t387 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num, (Num) -> Num))"))
  let t386 = @list.List([@tactics.accept_tac(thm_store.get("BOUNDED_FUNCTIONS_BIJECTIONS_2")), @tactics.all_tac])
  let t385 = @tactics.exists_tac(@term_syntax.parse_term("(h : (Num) -> Num) => (h(SUC((k : Num))), (i : Num) => if i == SUC(k) { i } else { h(i) })"))
  let t384 = @tactics.exists_tac(@term_syntax.parse_term("GABS((f : ((Num, (Num) -> Num), Num) -> Num) => ∀ y : Num, ∀ g : (Num) -> Num, GEQ(f((y, g)), (i : Num) => if i == SUC((k : Num)) { y } else { g(i) }))"))
  let t383 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ_GENERAL_INVERSES"))
  let t382 = @simp.asm_simp_tac(@list.List([@iterate.thm("SUM_SUM_PRODUCT"), thm_store.get("FINITE_BOUNDED_FUNCTIONS")]))
  let t381 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= (k : Num) → !(i == SUC(k))"))]))
  let t380 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(if (a : Bool) { (b : _) } else { if (c : Bool) { (d : _) } else { (e : _) } }) == (if c { if a { b } else { d } } else { if a { b } else { e } })"))]))
  let t379 = @simp.asm_simp_tac(@list.List([thm_store.get("DET_LINEAR_ROW_VSUM"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((k : Num))"))]))
  let t378 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(if (a : Bool) || (b : Bool) { (c : _) } else { (d : _) }) == (if a { c } else { if b { c } else { d } })"))]))
  let t377 = @simp.gen_rewrite_tac(fn(x376 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x370 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s371 = @equal.land_conv(x370)
      fn(x372 : @kernel.Term) -> @kernel.Thm raise {
        s371(x372)
      }
    })((fn(x373 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s374 = @equal.once_depth_conv(x373)
      fn(x375 : @kernel.Term) -> @kernel.Thm raise {
        s374(x375)
      }
    })(x376))
  }, @list.List([@arith.thm("LE")]))
  let t369 = @tactics.repeat_tac(@tactics.strip_tac)
  let t368 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((k : Num)) <= (n : Num) → k <= n"))]))
  let t367 = @tactics.first_x_assum(fn(x366 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s360 = @tactics.mp_tac(x359)
      fn(x361 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s360(x361)
      }
    })(((x365 : @kernel.Thm) => @lib.check(fn(x364 : @kernel.Thm) -> Bool {
      (fn(x362 : @kernel.Term) -> Bool {
        @basics.is_imp(x362)
      })((fn(x363 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x363)
      })(x364))
    }, x365))(x366))
  })
  let t357 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_SING")]))
  let t355 = @sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (y : _)} == {y}"))
  let t356 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("FUN_EQ_THM")), t355]))
  let t354 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(1 <= (i : Num) && i <= 0)"))]))
  let t358 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([lemma, @arith.thm("LE_0")])), @tactics.gen_tac), t354), t356), t357), @tactics.all_tac])
  let t353 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))
  let t402 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")])), t353), @tactics.gen_tac), @tactics.disch_tac), @nums.induct_tac), t358), @tactics.disch_tac), t367), t368), t369), t377), t378), t379), t380), t381), t382), t383), t384), t385), @tactics.conj_tac), t386), t387), t390), t391), t393), t394), t395), t397), @tactics.ap_term_tac), t398), t399), t400), t401)
  thm_store.set("DET_LINEAR_ROWS_VSUM_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ k : Num, ∀ a : (Num, Num) -> Cart[Real, N], ∀ c : (Num) -> Cart[Real, N], (FINITE : ((Num) -> Bool) -> Bool)(s) && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i <= k { (vsum : ((Num) -> Bool, (Num) -> Cart[Real, N]) -> Cart[Real, N])(s, a(i)) } else { c(i) })) == (sum : (((Num) -> Num) -> Bool, ((Num) -> Num) -> Real) -> Real)({(f : (Num) -> Num) | (∀ i : Num, 1 <= i && i <= k → (IN : (Num, (Num) -> Bool) -> Bool)(f(i), s)) && (∀ i : Num, !(1 <= i && i <= k) → f(i) == i)}, (f : (Num) -> Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i <= k { a(i, f(i)) } else { c(i) })))"), t402))
}

///|
/// DET_LINEAR_ROWS_VSUM
fn step_44() -> Unit raise {
  let t403 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let lemma = @tactics.prove(@term_syntax.parse_term("(lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) { (x : (Num) -> Cart[Real, N])(i) } else { (y : (Num) -> Cart[Real, N])(i) }) == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => x(i))"), t403)
  let t407 = @simp.simp_tac(@list.List([]))
  let t406 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL"), lemma]))
  let t404 = @term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))")
  let t405 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(s : (Num) -> Bool)"), t404]), thm_store.get("DET_LINEAR_ROWS_VSUM_LEMMA")))
  let t408 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t405), t406), t407)
  thm_store.set("DET_LINEAR_ROWS_VSUM", @tactics.prove(@term_syntax.parse_term("∀ s : (Num) -> Bool, ∀ a : (Num, Num) -> Cart[Real, N], (FINITE : ((Num) -> Bool) -> Bool)(s) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (vsum : ((Num) -> Bool, (Num) -> Cart[Real, N]) -> Cart[Real, N])(s, a(i)))) == (sum : (((Num) -> Num) -> Bool, ((Num) -> Num) -> Real) -> Real)({(f : (Num) -> Num) | (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (IN : (Num, (Num) -> Bool) -> Bool)(f(i), s)) && (∀ i : Num, !(1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) → f(i) == i)}, (f : (Num) -> Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => a(i, f(i)))))"), t408))
}

///|
/// MATRIX_MUL_VSUM_ALT
fn step_45() -> Unit raise {
  let t409 = @simp.simp_tac(@list.List([@vectors.thm("matrix_mul"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VSUM_COMPONENT")]))
  thm_store.set("MATRIX_MUL_VSUM_ALT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], (matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A, B) == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (vsum : ((Num) -> Bool, (Num) -> Cart[Real, N]) -> Cart[Real, N])(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (k : Num) => (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), k), (op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(B, k))))"), t409))
}

///|
/// DET_ROWS_MUL
fn step_46() -> Unit raise {
  let t419 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t418 = @tactics.match_mp_tac(@products.thm("PRODUCT_EQ_NUMSEG"))
  let t417 = @simp.simp_tac(@list.List([@equal.gsym(@products.thm("PRODUCT_MUL_NUMSEG"))]))
  let t416 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(b : Real) == (c : Real) * (d : Real) → (s : Real) * b == c * (s * d)")))
  let t415 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t414 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t413 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t412 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t411 = @simp.simp_tac(@list.List([@equal.gsym(@iterate.thm("SUM_LMUL")), @permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t410 = @simp.simp_tac(@list.List([thm_store.get("det"), @cart.thm("LAMBDA_BETA")]))
  let t420 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t410), t411), t412), t413), t414), t415), @tactics.disch_tac), t416), t417), t418), t419)
  thm_store.set("DET_ROWS_MUL", @tactics.prove(@term_syntax.parse_term("∀ a : (Num) -> Cart[Real, N], ∀ c : (Num) -> Real, (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(c(i), a(i)))) == (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => c(i)) * (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => a(i)))"), t420))
}

///|
/// DET_MUL
fn step_47() -> Unit raise {
  let t493 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_INVERSES")]))
  let t494 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT"), @permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG")])), t493])
  let t492 = @tactics.exists_tac(@term_syntax.parse_term("op_dollar(op_dollar((A : Cart[Cart[Real, N], N]), (i : Num)), (p : (Num) -> Num)(i)) * op_dollar(op_dollar((B : Cart[Cart[Real, N], N]), p(i)), (q : (Num) -> Num)(i))"))
  let t491 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t490 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t489 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), thm_store.get("LAMBDA_BETA_PERM"), @trivia.thm("o_THM")]))
  let t488 = @tactics.match_mp_tac(@products.thm("PRODUCT_EQ_NUMSEG"))
  let t487 = @simp.simp_tac(@list.List([@equal.gsym(@products.thm("PRODUCT_MUL")), @iterate.thm("FINITE_NUMSEG")]))
  let t485 = @kernel.assume_rule(@term_syntax.parse_term("permutes((p : (Num) -> Num), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))"))
  let t486 = @simp.gen_rewrite_tac(fn(x484 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x478 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s479 = @equal.rand_conv(x478)
      fn(x480 : @kernel.Term) -> @kernel.Thm raise {
        s479(x480)
      }
    })((fn(x481 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s482 = @equal.rand_conv(x481)
      fn(x483 : @kernel.Term) -> @kernel.Thm raise {
        s482(x483)
      }
    })(x484))
  }, @list.List([@drule.match_mp(thm_store.get("PRODUCT_PERMUTE_NUMSEG"))(t485)]))
  let t476 = @meson.asm_meson_tac(@list.List([@permutations.thm("SIGN_COMPOSE"), @permutations.thm("PERMUTES_INVERSE"), @permutations.thm("PERMUTATION_PERMUTES"), @iterate.thm("FINITE_NUMSEG"), @permutations.thm("SIGN_INVERSE"), @realax.thm("REAL_MUL_SYM")]))
  let t477 = @list.List([@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("sign(o((q : (Num) -> Num), inverse((p : (Num) -> Num)))) == sign(p) * sign(q)"), fn(x474 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let t = x474
    @simp.simp_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @permutations.thm("SIGN_IDEMPOTENT"), @realax.thm("REAL_MUL_LID"), t]))
  }), t476), @tactics.all_tac])
  let t472 = @term_syntax.parse_term("(p : Real) * (x : Real) * ((q : Real) * (y : Real)) == p * q * (x * y)")
  let t473 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t472)]))
  let t471 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t470 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t469 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : (Num) -> Num)"))
  let t468 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t467 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t466 = @tactics.first_assum(fn(x460 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x460
    let t465 = @drule.match_mp(@permutations.thm("PERMUTES_INVERSE"))(th)
    @simp.gen_rewrite_tac(fn(x462 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s463 = @equal.rand_conv(x462)
      fn(x464 : @kernel.Term) -> @kernel.Thm raise {
        s463(x464)
      }
    }, @list.List([@drule.match_mp(@permutations.thm("SUM_PERMUTATIONS_COMPOSE_R"))(t465)]))
  })
  let t459 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t458 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t457 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t456 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t455 = @simp.simp_tac(@list.List([thm_store.get("det"), thm_store.get("REAL_MUL_SUM"), @permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t453 = @meson.asm_meson_tac(@list.List([]))
  let t451 = @meson.asm_meson_tac(@list.List([]))
  let t450 = @class.asm_cases_tac(@term_syntax.parse_term("1 <= (y : Num) && y <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"))
  let t449 = @class.asm_cases_tac(@term_syntax.parse_term("1 <= (x : Num) && x <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"))
  let t452 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t449), t450), t451), @tactics.all_tac])
  let t448 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Num, ∀ y : Num, (f : (Num) -> Num)(x) == f(y) → x == y"), fn(x445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s446 = @tactics.assume_tac(x445)
    fn(x447 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s446(x447)
    }
  })
  let t443 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("row"), @class.thm("NOT_IMP")]))
  let t442 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), @tactics.gen_tac))
  let t444 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM")])), t442), t443), @tactics.all_tac])
  let t441 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(b : Bool) → (c : Bool)) && (b → !(a : Bool)) → a == b → c")))
  let t440 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET"), @iterate.thm("IN_NUMSEG"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("FORALL_IN_IMAGE")]))
  let t438 = @term_syntax.parse_term("(f : (Num) -> Num)")
  let t439 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))"), t438]), @sets.thm("SURJECTIVE_IFF_INJECTIVE")))
  let t437 = @tactics.match_mp_tac(thm_store.get("DET_IDENTICAL_ROWS"))
  let t436 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t435 = @simp.asm_rewrite_tac(@list.List([]))
  let t434 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x431 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s432 = @tactics.mp_tac(x431)
    fn(x433 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s432(x433)
    }
  }))
  let t430 = @simp.rewrite_tac(@list.List([@permutations.thm("permutes"), @iterate.thm("IN_NUMSEG")]))
  let t429 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Num) -> Num)"))
  let t428 = @list.List([@meson.meson_tac(@list.List([@permutations.thm("permutes"), @iterate.thm("IN_NUMSEG")])), @tactics.all_tac])
  let t427 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t426 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t425 = @tactics.match_mp_tac(@iterate.thm("SUM_SUPERSET"))
  let t454 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DET_ROWS_MUL")])), t425), t426), t427), @tactics.conj_tac), t428), t429), t430), t434), t435), @tactics.disch_tac), t436), @tactics.disj2_tac), t437), t439), t440), t441), @tactics.conj_tac), t444), @tactics.disch_tac), t448), t452), t453), @tactics.all_tac])
  let t424 = @tactics.exists_tac(@term_syntax.parse_term("(sum : (((Num) -> Num) -> Bool, ((Num) -> Num) -> Real) -> Real)({(p : (Num) -> Num) | (permutes : ((Num) -> Num, (Num) -> Bool) -> Bool)(p, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))}, (f : (Num) -> Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), i), f(i)), (op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((B : Cart[Cart[Real, N], N]), f(i))))))"))
  let t423 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t422 = @simp.simp_tac(@list.List([thm_store.get("DET_LINEAR_ROWS_VSUM"), @iterate.thm("FINITE_NUMSEG")]))
  let t421 = @simp.rewrite_tac(@list.List([thm_store.get("MATRIX_MUL_VSUM_ALT")]))
  let t495 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t421), t422), t423), t424), @tactics.conj_tac), t454), t455), t456), t457), t458), t459), @tactics.disch_tac), t466), t467), t468), t469), t470), @tactics.disch_tac), t471), t473), @tactics.binop_tac), t477), t486), t487), t488), t489), t490), @tactics.strip_tac), t491), t492), @tactics.conj_tac), t494)
  thm_store.set("DET_MUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], det(matrix_mul(A, B)) == det(A) * det(B)"), t495))
}

///|
/// DET_LINEAR_ROWS
fn step_48() -> Unit raise {
  let t513 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t512 = @simp.rewrite_tac(@list.List([@vectors.thm("matrix_mul"), @vectors.thm("matrix_vector_mul"), @vectors.thm("transp")]))
  let t511 = @simp.gen_rewrite_tac(fn(x508 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s509 = @equal.land_conv(x508)
    fn(x510 : @kernel.Term) -> @kernel.Thm raise {
      s509(x510)
    }
  }, @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t507 = @tactics.first_assum(fn(x505 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x505
    @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@vectors.thm("MATRIX_WORKS"))(th))]))
  })
  let t504 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("DET_MUL"))]))
  let t503 = @simp.gen_rewrite_tac(fn(x502 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x496 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s497 = @equal.rand_conv(x496)
      fn(x498 : @kernel.Term) -> @kernel.Thm raise {
        s497(x498)
      }
    })((fn(x499 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s500 = @equal.rand_conv(x499)
      fn(x501 : @kernel.Term) -> @kernel.Thm raise {
        s500(x501)
      }
    })(x502))
  }, @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t514 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t503), t504), t507), t511), t512), @tactics.ap_term_tac), t513)
  thm_store.set("DET_LINEAR_ROWS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ A : Cart[Cart[Real, N], N], linear(f) → det(lambda((i : Num) => f(op_dollar(A, i)))) == det(matrix(f)) * det(A)"), t514))
}

///|
/// INVERTIBLE_DET_NZ
fn step_49() -> Unit raise {
  let t556 = @simp.asm_simp_tac(@list.List([@vectors.thm("row"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("VEC_COMPONENT"), @vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) + -x == vec(0)"))]))
  let t555 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t554 = @tactics.match_mp_tac(thm_store.get("DET_ZERO_ROW"))
  let t553 = @tactics.disch_then(fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x549 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s550 = @tactics.subst1_tac(x549)
      fn(x551 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s550(x551)
      }
    })(@equal.sym(x552))
  })
  let t547 = @meson.asm_meson_tac(@list.List([]))
  let t546 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t545 = @tactics.match_mp_tac(@bool.conjunct1(@vectors.thm("SPAN_CLAUSES")))
  let t544 = @tactics.repeat_tac(@tactics.match_mp_tac(@vectors.thm("SPAN_MUL")))
  let t543 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t542 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG"), @sets.thm("FINITE_DELETE"), @sets.thm("IN_DELETE")]))
  let t541 = @tactics.match_mp_tac(@vectors.thm("SPAN_VSUM"))
  let t539 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV")]))
  let t540 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("VSUM_DELETE_CASES"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG"), @vectors.thm("VSUM_LMUL")])), t539), @vectors.vector_arith_tac), @tactics.all_tac])
  let t538 = @tactics.subgoal_then(@term_syntax.parse_term("-(row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])((i : Num), (A : Cart[Cart[Real, N], N])) == (vsum : ((Num) -> Bool, (Num) -> Cart[Real, N]) -> Cart[Real, N])((DELETE : ((Num) -> Bool, Num, Num) -> Bool)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), i), (j : Num) => (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(inv((c : (Num) -> Real)(i)), (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(c(j), (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(j, A))))"), fn(x535 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s536 = @tactics.subst1_tac(x535)
    fn(x537 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s536(x537)
    }
  })
  let t548 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t538), t540), t541), t542), t543), @tactics.strip_tac), t544), t545), t546), t547), @tactics.all_tac])
  let t532 = @term_syntax.parse_term("-row((i : Num), (A : Cart[Cart[Real, N], N]))")
  let t533 = @term_syntax.parse_term("(i : Num)")
  let t534 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), t533, t532]), thm_store.get("DET_ROW_SPAN")))
  let t530 = @term_syntax.parse_term("(i : Num)")
  let t531 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(c : (Num) -> Real)"), t530]))
  let t529 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_AND_EXISTS_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t528 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP")]))
  let t527 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_RIGHT_INVERTIBLE_INDEPENDENT_ROWS")]))
  let t526 = @simp.rewrite_tac(@list.List([@vectors.thm("INVERTIBLE_RIGHT_INVERSE")]))
  let t525 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t523 = @tactics.conv_tac(@calc_rat.real_ring)
  let t522 = @simp.rewrite_tac(@list.List([thm_store.get("DET_MUL"), thm_store.get("DET_I")]))
  let t518 = @term_syntax.parse_term("(det : (Cart[Cart[Real, N], N]) -> Real)")
  let t521 = @tactics.disch_then(fn(x520 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x515 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s516 = @tactics.mp_tac(x515)
      fn(x517 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s516(x517)
      }
    })(((x519 : @kernel.Thm) => @equal.ap_term(t518, x519))(x520))
  })
  let t524 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("INVERTIBLE_RIGHT_INVERSE"), @theorems.thm("LEFT_IMP_EXISTS_THM")])), @tactics.gen_tac), t521), t522), t523), @tactics.all_tac])
  let t557 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), t524), t525), t526), t527), t528), t529), t531), @tactics.strip_tac), t534), @tactics.ants_tac), t548), t553), t554), t555), t556)
  thm_store.set("INVERTIBLE_DET_NZ", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], invertible(A) == !(det(A) == real_of_num(0))"), t557))
}

///|
/// DET_EQ_0
fn step_50() -> Unit raise {
  let t558 = @simp.rewrite_tac(@list.List([thm_store.get("INVERTIBLE_DET_NZ")]))
  thm_store.set("DET_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (det(A) == real_of_num(0)) == !invertible(A)"), t558))
}

///|
/// DET_MATRIX_INV
fn step_51() -> Unit raise {
  let t560 = @meson.asm_meson_tac(@list.List([thm_store.get("DET_EQ_0"), @vectors.thm("INVERTIBLE_MATRIX_INV"), @realax.thm("REAL_INV_0")]))
  let t559 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("DET_MUL")), @vectors.thm("MATRIX_INV"), thm_store.get("DET_I")]))
  let t561 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("(a : Real) * (b : Real) == real_of_num(1) → a == inv(b)"))), t559), t560])
  let t562 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("invertible((A : Cart[Cart[Real, N], N]))"))), t561)
  thm_store.set("DET_MATRIX_INV", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], det(matrix_inv(A)) == inv(det(A))"), t562))
}

///|
/// MATRIX_MUL_LINV
fn step_52() -> Unit raise {
  let t563 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_INV"), thm_store.get("DET_EQ_0")]))
  thm_store.set("MATRIX_MUL_LINV", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], !(det(A) == real_of_num(0)) → matrix_mul(matrix_inv(A), A) == mat(1)"), t563))
}

///|
/// MATRIX_MUL_RINV
fn step_53() -> Unit raise {
  let t564 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_INV"), thm_store.get("DET_EQ_0")]))
  thm_store.set("MATRIX_MUL_RINV", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], !(det(A) == real_of_num(0)) → matrix_mul(A, matrix_inv(A)) == mat(1)"), t564))
}

///|
/// DET_MATRIX_EQ_0
fn step_54() -> Unit raise {
  let t565 = @simp.simp_tac(@list.List([thm_store.get("DET_EQ_0"), @vectors.thm("MATRIX_INVERTIBLE")]))
  thm_store.set("DET_MATRIX_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) → (det(matrix(f)) == real_of_num(0)) == !(∃ g : (Cart[Real, N]) -> Cart[Real, N], linear(g) && o(f, g) == I && o(g, f) == I)"), t565))
}

///|
/// DET_MATRIX_EQ_0_LEFT
fn step_55() -> Unit raise {
  let t566 = @meson.meson_tac(@list.List([@vectors.thm("LINEAR_INVERSE_LEFT")]))
  let t567 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("DET_MATRIX_EQ_0")])), t566)
  thm_store.set("DET_MATRIX_EQ_0_LEFT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) → (det(matrix(f)) == real_of_num(0)) == !(∃ g : (Cart[Real, N]) -> Cart[Real, N], linear(g) && o(g, f) == I)"), t567))
}

///|
/// DET_MATRIX_EQ_0_RIGHT
fn step_56() -> Unit raise {
  let t568 = @meson.meson_tac(@list.List([@vectors.thm("LINEAR_INVERSE_LEFT")]))
  let t569 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("DET_MATRIX_EQ_0")])), t568)
  thm_store.set("DET_MATRIX_EQ_0_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) → (det(matrix(f)) == real_of_num(0)) == !(∃ g : (Cart[Real, N]) -> Cart[Real, N], linear(g) && o(f, g) == I)"), t569))
}

///|
/// DET_EQ_0_RANK
fn step_57() -> Unit raise {
  let t570 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), @vectors.thm("RANK_BOUND")))
  let t571 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DET_EQ_0"), @vectors.thm("INVERTIBLE_LEFT_INVERSE"), @equal.gsym(@vectors.thm("FULL_RANK_INJECTIVE")), @vectors.thm("MATRIX_LEFT_INVERTIBLE_INJECTIVE")])), @tactics.gen_tac), t570), @int.arith_tac)
  thm_store.set("DET_EQ_0_RANK", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ((det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)) == ((rank : (Cart[Cart[Real, N], N]) -> Num)(A) < (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))"), t571))
}

///|
/// RANK_EQ_FULL_DET
fn step_58() -> Unit raise {
  let t572 = @int.arith_rule(@term_syntax.parse_term("MIN((n : Num), n) == n"))
  let t573 = @simp.simp_tac(@list.List([thm_store.get("DET_EQ_0_RANK"), @arith.thm("NOT_LT"), @equal.gsym(@arith.thm("LE_ANTISYM")), t572]))
  let t574 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), @vectors.thm("RANK_BOUND")))), t573)
  thm_store.set("RANK_EQ_FULL_DET", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ((rank : (Cart[Cart[Real, N], N]) -> Num)(A) == (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == !((det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0))"), t574))
}

///|
/// INVERTIBLE_COVARIANCE_RANK
fn step_59() -> Unit raise {
  let t575 = @simp.rewrite_tac(@list.List([thm_store.get("INVERTIBLE_DET_NZ"), @equal.gsym(thm_store.get("RANK_EQ_FULL_DET")), @vectors.thm("RANK_GRAM")]))
  thm_store.set("INVERTIBLE_COVARIANCE_RANK", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], (invertible : (Cart[Cart[Real, N], N]) -> Bool)((matrix_mul : (Cart[Cart[Real, M], N], Cart[Cart[Real, N], M]) -> Cart[Cart[Real, N], N])((transp : (Cart[Cart[Real, N], M]) -> Cart[Cart[Real, M], N])(A), A)) == ((rank : (Cart[Cart[Real, N], M]) -> Num)(A) == (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))"), t575))
}

///|
/// HOMOGENEOUS_LINEAR_EQUATIONS_DET
fn step_60() -> Unit raise {
  let t577 = @simp.rewrite_tac(@list.List([@vectors.thm("RANK_BOUND")]))
  let t576 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(r : Num) <= MIN((N : Num), N) → !(r == N) == (r < N)")))
  let t578 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_NONFULL_LINEAR_EQUATIONS_EQ"), thm_store.get("DET_EQ_0_RANK")]))), t576), t577)
  thm_store.set("HOMOGENEOUS_LINEAR_EQUATIONS_DET", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (∃ x : Cart[Real, N], !(x == vec(0)) && matrix_vector_mul(A, x) == vec(0)) == (det(A) == real_of_num(0))"), t578))
}

///|
/// INVERTIBLE_MATRIX_MUL
fn step_61() -> Unit raise {
  let t579 = @simp.rewrite_tac(@list.List([thm_store.get("INVERTIBLE_DET_NZ"), thm_store.get("DET_MUL"), @class.thm("DE_MORGAN_THM"), @realarith.thm("REAL_ENTIRE")]))
  thm_store.set("INVERTIBLE_MATRIX_MUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], invertible(matrix_mul(A, B)) == (invertible(A) && invertible(B))"), t579))
}

///|
/// MATRIX_INV_MUL
fn step_62() -> Unit raise {
  let t594 = @simp.asm_simp_tac(@list.List([thm_store.get("MATRIX_MUL_LINV"), thm_store.get("DET_EQ_0"), @vectors.thm("MATRIX_MUL_RID"), thm_store.get("MATRIX_MUL_RINV")]))
  let t593 = @simp.gen_rewrite_tac(fn(x592 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x588 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x582 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s583 = @equal.binop_conv(x582)
        fn(x584 : @kernel.Term) -> @kernel.Thm raise {
          s583(x584)
        }
      })((fn(x585 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s586 = @equal.land_conv(x585)
        fn(x587 : @kernel.Term) -> @kernel.Thm raise {
          s586(x587)
        }
      })(x588))
    })((fn(x589 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s590 = @equal.land_conv(x589)
      fn(x591 : @kernel.Term) -> @kernel.Thm raise {
        s590(x591)
      }
    })(x592))
  }, @list.List([@equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC"))]))
  let t581 = @simp.once_rewrite_tac(@list.List([@vectors.thm("MATRIX_MUL_ASSOC")]))
  let t580 = @tactics.match_mp_tac(@vectors.thm("MATRIX_INV_UNIQUE"))
  let t595 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t580), t581), t593), t594)
  thm_store.set("MATRIX_INV_MUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], invertible(A) && invertible(B) → matrix_inv(matrix_mul(A, B)) == matrix_mul(matrix_inv(B), matrix_inv(A))"), t595))
}

///|
/// DET_SIMILAR
fn step_63() -> Unit raise {
  let t596 = @tactics.conv_tac(@calc_rat.real_field)
  let t597 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("INVERTIBLE_DET_NZ"), thm_store.get("DET_MUL"), thm_store.get("DET_MATRIX_INV")])), t596)
  thm_store.set("DET_SIMILAR", @tactics.prove(@term_syntax.parse_term("∀ S : Cart[Cart[Real, N], N], ∀ A : Cart[Cart[Real, N], N], invertible(S) → det(matrix_mul(matrix_inv(S), matrix_mul(A, S))) == det(A)"), t597))
}

///|
/// INVERTIBLE_NEARBY_ONORM
fn step_64() -> Unit raise {
  let t670 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_RMUL_EQ"), @vectors.thm("NORM_POS_LT")]))
  let t669 = @simp.gen_rewrite_tac(fn(x668 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x662 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s663 = @equal.land_conv(x662)
      fn(x664 : @kernel.Term) -> @kernel.Thm raise {
        s663(x664)
      }
    })((fn(x665 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s666 = @equal.land_conv(x665)
      fn(x667 : @kernel.Term) -> @kernel.Thm raise {
        s666(x667)
      }
    })(x668))
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t661 = @simp.asm_rewrite_tac(@list.List([]))
  let t656 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t660 = @tactics.disch_then(fn(x659 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x658 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x653 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s654 = @tactics.mp_tac(x653)
        fn(x655 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s654(x655)
        }
      })(((x657 : @kernel.Thm) => @bool.spec(t656, x657))(x658))
    })(@bool.conjunct1(x659))
  })
  let t652 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_LINEAR")]))
  let t671 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(x : Cart[Real, N]) => matrix_vector_mul((S : Cart[Cart[Real, N], N]), x)"), @vectors.thm("ONORM"))), t652), t660), t661), t669), t670)
  let t651 = @meson.asm_meson_tac(@list.List([@vectors.thm("INVERTIBLE_MAT")]))
  let t650 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_EQ_0")), @vectors.thm("MATRIX_INV_EQ_0")]))
  let t649 = @simp.simp_tac(@list.List([@vectors.thm("ONORM_POS_LT"), @vectors.thm("MATRIX_VECTOR_MUL_LINEAR")]))
  let t648 = @tactics.disch_then(@tactics.match_mp_tac)
  let t647 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_LID")]))
  let t642 = @drule.part_match(fn(x641 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x641))
  }, @real.thm("REAL_LT_RDIV_EQ"))
  let t672 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")])), fn(x646 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x645 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x643 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x638 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
          let s639 = @tactics.mp_tac(x638)
          fn(x640 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
            s639(x640)
          }
        })(t642(x643))
      })((fn(x644 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x644.1
      })(x645))
    })(x646)(x646)
  }), t647), t648), t649), t650), t651), t671])
  let t636 = @term_syntax.parse_term("real_of_num(1)")
  let t637 = @tactics.trans_tac(@realarith.thm("REAL_LTE_TRANS"))(t636)
  let t635 = @simp.rewrite_tac(@list.List([@real.thm("REAL_NOT_LE")]))
  let t634 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_LINEAR"), @trivia.thm("o_DEF"), @vectors.thm("MATRIX_VECTOR_MUL_ASSOC")]))
  let t632 = @term_syntax.parse_term("(x : Cart[Real, N]) => matrix_vector_mul((A : Cart[Cart[Real, N], N]) - (B : Cart[Cart[Real, N], N]), x)")
  let t633 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : Cart[Real, N]) => matrix_vector_mul(matrix_inv((A : Cart[Cart[Real, N], N])), x)"), t632]), @vectors.thm("ONORM_COMPOSE")))
  let t631 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(p : Bool) → false) → p")))
  let t630 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_LID")]))
  let t629 = @tactics.conv_tac(@equal.land_conv(@equal.sym_conv))
  let t628 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_SUB_RDISTRIB"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t627 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t626 = @simp.rewrite_tac(@list.List([@vectors.thm("INVERTIBLE_LEFT_INVERSE"), @vectors.thm("MATRIX_LEFT_INVERTIBLE_KER")]))
  let t624 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INVERTIBLE_MATRIX_MUL")]))
  let t623 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_NEG_NEG")]))
  let t622 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_ADD_RNEG"), @vectors.thm("MATRIX_ADD_ASSOC"), @vectors.thm("MATRIX_ADD_LID")]))
  let t621 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_SUB"), @vectors.thm("MATRIX_NEG_ADD")]))
  let t620 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_INV"), @vectors.thm("MATRIX_MUL_RID"), @vectors.thm("MATRIX_MUL_LID")]))
  let t619 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_SUB_LDISTRIB"), @vectors.thm("MATRIX_MUL_ASSOC")]))
  let t625 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("S"), t619), t620), t621), t622), t623), t624])
  let t618 = @tactics.subgoal_then(@term_syntax.parse_term("(B : Cart[Cart[Real, N], N]) == matrix_mul((A : Cart[Cart[Real, N], N]), mat(1) - (S : Cart[Cart[Real, N], N]))"), fn(x615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s616 = @tactics.subst1_tac(x615)
    fn(x617 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s616(x617)
    }
  })
  let t614 = @simp.abbrev_tac(@term_syntax.parse_term("(S : Cart[Cart[Real, N], N]) == matrix_mul(matrix_inv((A : Cart[Cart[Real, N], N])), A - (B : Cart[Cart[Real, N], N]))"))
  let t613 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_VECTOR_MUL_LNEG")), @vectors.thm("MATRIX_NEG_SUB")]))
  let t612 = @simp.gen_rewrite_tac(fn(x611 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x605 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s606 = @equal.land_conv(x605)
      fn(x607 : @kernel.Term) -> @kernel.Thm raise {
        s606(x607)
      }
    })((fn(x608 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s609 = @equal.land_conv(x608)
      fn(x610 : @kernel.Term) -> @kernel.Thm raise {
        s609(x610)
      }
    })(x611))
  }, @list.List([@equal.gsym(@vectors.thm("ONORM_NEG"))]))
  let t604 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s599 = @tactics.assume_tac(x598)
    fn(x600 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s599(x600)
    }
  }, fn(x601 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s602 = @tactics.mp_tac(x601)
    fn(x603 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s602(x603)
    }
  }))
  let t673 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t604), t612), t613), @tactics.disch_tac), t614), t618), t625), t626), t627), t628), t629), t630), @tactics.disch_tac), t631), @tactics.disch_tac), t633), t634), t635), t637), @tactics.conj_tac), t672)
  thm_store.set("INVERTIBLE_NEARBY_ONORM", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], invertible(A) && onorm((x : Cart[Real, N]) => matrix_vector_mul(B - A, x)) < inv(onorm((x : Cart[Real, N]) => matrix_vector_mul(matrix_inv(A), x))) → invertible(B)"), t673))
}

///|
/// INVERTIBLE_NEARBY
fn step_65() -> Unit raise {
  let t678 = @meson.asm_meson_tac(@list.List([@vectors.thm("INVERTIBLE_MAT")]))
  let t677 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_EQ_0")), @vectors.thm("MATRIX_INV_EQ_0")]))
  let t676 = @simp.simp_tac(@list.List([@real.thm("REAL_LT_INV_EQ"), @vectors.thm("ONORM_POS_LT"), @vectors.thm("MATRIX_VECTOR_MUL_LINEAR")]))
  let t675 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([thm_store.get("INVERTIBLE_NEARBY_ONORM")]))])
  let t674 = @tactics.exists_tac(@term_syntax.parse_term("inv(onorm((x : Cart[Real, N]) => matrix_vector_mul(matrix_inv((A : Cart[Cart[Real, N], N])), x)))"))
  let t679 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t674), @tactics.conj_tac), t675), t676), t677), t678)
  thm_store.set("INVERTIBLE_NEARBY", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], invertible(A) → (∃ e : Real, real_of_num(0) < e && (∀ B : Cart[Cart[Real, N], N], onorm((x : Cart[Real, N]) => matrix_vector_mul(B - A, x)) < e → invertible(B)))"), t679))
}

///|
/// CRAMER_LEMMA_TRANSP
fn step_66() -> Unit raise {
  let t711 = @meson.asm_meson_tac(@list.List([]))
  let t710 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t709 = @tactics.match_mp_tac(@bool.conjunct1(@vectors.thm("SPAN_CLAUSES")))
  let t708 = @tactics.match_mp_tac(@vectors.thm("SPAN_MUL"))
  let t707 = @tactics.repeat_tac(@tactics.strip_tac)
  let t706 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG"), @sets.thm("FINITE_DELETE"), @sets.thm("IN_DELETE")]))
  let t705 = @tactics.match_mp_tac(@vectors.thm("SPAN_VSUM"))
  let t704 = @simp.asm_rewrite_tac(@list.List([]))
  let t703 = @simp.asm_rewrite_tac(@list.List([]))
  let t712 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("DET_ROW_SPAN")), t703), t704), t705), t706), t707), t708), t709), t710), t711)
  let t702 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @vectors.thm("row")]))
  let t701 = @tactics.repeat_tac(@tactics.strip_tac)
  let t713 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))), t701), @class.cond_cases_tac), t702), t712])
  let t700 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(d : Real) == (d' : Real) && (e : Real) == d' → ((c : Real) - real_of_num(1)) * d + e == c * d'")))
  let t699 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t697 = @simp.asm_simp_tac(@list.List([thm_store.get("DET_ROW_MUL")]))
  let t691 = @drule.part_match(fn(x690 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x690))
  }, thm_store.get("DET_ROW_ADD"))
  let t686 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("op_pct(op_dollar((x : Cart[Real, N]), (k : Num)), row(k, (A : Cart[Cart[Real, N], N]))) + (s : Cart[Real, N]) == op_pct(op_dollar(x, k) - real_of_num(1), row(k, A)) + (row(k, A) + s)"))]))
  let t685 = @simp.simp_tac(@list.List([@vectors.thm("VSUM_CLAUSES"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("FINITE_DELETE"), @sets.thm("IN_DELETE")]))
  let t684 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("INSERT_DELETE"), @iterate.thm("IN_NUMSEG")])), @tactics.all_tac])
  let t683 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == INSERT((k : Num), DELETE(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), k))"), fn(x680 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s681 = @tactics.subst1_tac(x680)
    fn(x682 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s681(x682)
    }
  })
  let t714 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t683), t684), t685), t686), fn(x696 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x695 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x693 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x692 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x687 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s688 = @tactics.mp_tac(x687)
            fn(x689 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s688(x689)
            }
          })(t691(x692))
        })(@equal.lhand(x693))
      })((fn(x694 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x694.1
      })(x695))
    })(x696)(x696)
  }), t697), t699), t700), @tactics.conj_tac), t713)
  thm_store.set("CRAMER_LEMMA_TRANSP", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ x : Cart[Real, N], 1 <= (k : Num) && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == k { (vsum : ((Num) -> Bool, (Num) -> Cart[Real, N]) -> Cart[Real, N])(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])((op_dollar : (Cart[Real, N], Num) -> Real)(x, i), (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A))) } else { (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A) })) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, k) * (det : (Cart[Cart[Real, N], N]) -> Real)(A)"), t714))
}

///|
/// CRAMER_LEMMA
fn step_67() -> Unit raise {
  let t736 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("transp"), @cart.thm("LAMBDA_BETA"), @vectors.thm("MATRIX_MUL_VSUM"), @vectors.thm("row"), @vectors.thm("column"), @vectors.thm("COND_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VSUM_COMPONENT")]))
  let t735 = @simp.gen_rewrite_tac(fn(x732 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s733 = @equal.land_conv(x732)
    fn(x734 : @kernel.Term) -> @kernel.Thm raise {
      s733(x734)
    }
  }, @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t731 = @tactics.disch_then(fn(x728 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s729 = @tactics.subst1_tac(x728)
    fn(x730 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s729(x730)
    }
  })
  let t727 = @simp.rewrite_tac(@list.List([thm_store.get("DET_TRANSP")]))
  let t724 = @drule.match_mp(thm_store.get("CRAMER_LEMMA_TRANSP"))
  let t720 = @term_syntax.parse_term("(x : Cart[Real, N])")
  let t721 = @list.List([@term_syntax.parse_term("transp((A : Cart[Cart[Real, N], N]))"), t720])
  let t726 = @tactics.first_assum(fn(x725 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x723 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x719 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x716 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
          let s717 = @tactics.mp_tac(x716)
          fn(x718 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
            s717(x718)
          }
        })(@equal.sym(x719))
      })(((x722 : @kernel.Thm) => @bool.specl(t721, x722))(x723))
    })(t724(x725))
  })
  let t715 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_MUL_VSUM")]))
  let t737 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t715), t726), t727), t731), t735), @tactics.ap_term_tac), t736)
  thm_store.set("CRAMER_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ x : Cart[Real, N], 1 <= (k : Num) && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => if j == k { (op_dollar : (Cart[Real, N], Num) -> Real)((matrix_vector_mul : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Cart[Real, N])(A, x), i) } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j) }))) == (op_dollar : (Cart[Real, N], Num) -> Real)(x, k) * (det : (Cart[Cart[Real, N], N]) -> Real)(A)"), t737))
}

///|
/// CRAMER
fn step_68() -> Unit raise {
  let t745 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), thm_store.get("CRAMER_LEMMA"), @cart.thm("LAMBDA_BETA"), @calc_rat.real_field(@term_syntax.parse_term("!((z : Real) == real_of_num(0)) → ((x : Real) == (y : Real) / z) == (x * z == y)"))]))
  let t746 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x744 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x741 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s742 = @tactics.subst1_tac(x741)
      fn(x743 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s742(x743)
      }
    })(@equal.sym(x744))
  })), t745)
  let t740 = @meson.asm_meson_tac(@list.List([@vectors.thm("invertible"), @vectors.thm("MATRIX_VECTOR_MUL_ASSOC"), @vectors.thm("MATRIX_VECTOR_MUL_LID")]))
  let t747 = @list.List([@tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), thm_store.get("INVERTIBLE_DET_NZ"))), t740), t746])
  let t739 = @tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∃ x : _, (p : (_) -> Bool)(x)) && (∀ x : _, p(x) → x == (a : _)) → (∀ x : _, p(x) == (x == a))")))
  let t738 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t748 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))), @tactics.disch_tac), t738), @tactics.gen_tac), t739), @tactics.conj_tac), t747)
  thm_store.set("CRAMER", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ x : Cart[Real, N], ∀ b : Cart[Real, N], !((det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)) → ((matrix_vector_mul : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Cart[Real, N])(A, x) == b) == (x == (lambda : ((Num) -> Real) -> Cart[Real, N])((k : Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => if j == k { (op_dollar : (Cart[Real, N], Num) -> Real)(b, i) } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j) }))) / (det : (Cart[Cart[Real, N], N]) -> Real)(A)))"), t748))
}

///|
/// CRAMER_MATRIX_LEFT
fn step_69() -> Unit raise {
  let t753 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp")]))
  let t752 = @tactics.replicate_tac(2, @tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.abs_tac), @tactics.ap_term_tac))
  let t751 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t750 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_MUL_COMPONENT"), thm_store.get("CRAMER"), thm_store.get("DET_TRANSP")]))
  let t749 = @simp.once_rewrite_tac(@list.List([@cart.thm("CART_EQ")]))
  let t754 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t749), t750), t751), t752), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t753)
  thm_store.set("CRAMER_MATRIX_LEFT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ X : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], !((det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)) → ((matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(X, A) == B) == (X == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((l : Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => if j == l { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(B, k), i) } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, j), i) }))) / (det : (Cart[Cart[Real, N], N]) -> Real)(A))))"), t754))
}

///|
/// CRAMER_MATRIX_RIGHT
fn step_70() -> Unit raise {
  let t768 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp")]))
  let t767 = @tactics.repeat_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac))
  let t766 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp")]))
  let t765 = @simp.rewrite_tac(@list.List([@vectors.thm("TRANSP_TRANSP")]))
  let t764 = @simp.gen_rewrite_tac(fn(x761 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s762 = @equal.land_conv(x761)
    fn(x763 : @kernel.Term) -> @kernel.Thm raise {
      s762(x763)
    }
  }, @list.List([@equal.gsym(@vectors.thm("TRANSP_EQ"))]))
  let t760 = @simp.asm_simp_tac(@list.List([thm_store.get("CRAMER_MATRIX_LEFT"), thm_store.get("DET_TRANSP")]))
  let t759 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_TRANSP_MUL")]))
  let t758 = @simp.gen_rewrite_tac(fn(x755 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s756 = @equal.land_conv(x755)
    fn(x757 : @kernel.Term) -> @kernel.Thm raise {
      s756(x757)
    }
  }, @list.List([@equal.gsym(@vectors.thm("TRANSP_EQ"))]))
  let t769 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t758), t759), t760), t764), t765), @tactics.ap_term_tac), t766), t767), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t768)
  thm_store.set("CRAMER_MATRIX_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ X : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], !((det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)) → ((matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A, X) == B) == (X == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((l : Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => if j == k { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(B, i), l) } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j) }))) / (det : (Cart[Cart[Real, N], N]) -> Real)(A))))"), t769))
}

///|
/// CRAMER_MATRIX_RIGHT_INVERSE
fn step_71() -> Unit raise {
  let t781 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("mat")]))
  let t780 = @tactics.repeat_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac))
  let t779 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t782 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("CRAMER_MATRIX_RIGHT")])), @tactics.ap_term_tac), t779), t780), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t781)
  let t778 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DET_MUL"), thm_store.get("DET_I")]))
  let t774 = @term_syntax.parse_term("(det : (Cart[Cart[Real, N], N]) -> Real)")
  let t777 = @tactics.disch_then(fn(x776 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x771 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s772 = @tactics.mp_tac(x771)
      fn(x773 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s772(x773)
      }
    })(((x775 : @kernel.Thm) => @equal.ap_term(t774, x775))(x776))
  })
  let t783 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t777), t778), @calc_rat.real_arith_tac), t782])
  let t770 = @class.asm_cases_tac(@term_syntax.parse_term("det((A : Cart[Cart[Real, N], N])) == real_of_num(0)"))
  let t784 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t770), t783)
  thm_store.set("CRAMER_MATRIX_RIGHT_INVERSE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ A' : Cart[Cart[Real, N], N], ((matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A, A') == (mat : (Num) -> Cart[Cart[Real, N], N])(1)) == (!((det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)) && A' == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((l : Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => if j == k { if i == l { real_of_num(1) } else { real_of_num(0) } } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j) }))) / (det : (Cart[Cart[Real, N], N]) -> Real)(A))))"), t784))
}

///|
/// CRAMER_MATRIX_LEFT_INVERSE
fn step_72() -> Unit raise {
  let t797 = @meson.meson_tac(@list.List([]))
  let t796 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("mat")]))
  let t795 = @tactics.repeat_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac))
  let t794 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t798 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("CRAMER_MATRIX_LEFT")])), @tactics.ap_term_tac), t794), t795), @tactics.ap_thm_tac), @tactics.ap_term_tac), @tactics.ap_term_tac), t796), t797)
  let t793 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DET_MUL"), thm_store.get("DET_I")]))
  let t789 = @term_syntax.parse_term("(det : (Cart[Cart[Real, N], N]) -> Real)")
  let t792 = @tactics.disch_then(fn(x791 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x786 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s787 = @tactics.mp_tac(x786)
      fn(x788 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s787(x788)
      }
    })(((x790 : @kernel.Thm) => @equal.ap_term(t789, x790))(x791))
  })
  let t799 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t792), t793), @calc_rat.real_arith_tac), t798])
  let t785 = @class.asm_cases_tac(@term_syntax.parse_term("det((A : Cart[Cart[Real, N], N])) == real_of_num(0)"))
  let t800 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t785), t799)
  thm_store.set("CRAMER_MATRIX_LEFT_INVERSE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ A' : Cart[Cart[Real, N], N], ((matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A', A) == (mat : (Num) -> Cart[Cart[Real, N], N])(1)) == (!((det : (Cart[Cart[Real, N], N]) -> Real)(A) == real_of_num(0)) && A' == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((l : Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => if j == l { if i == k { real_of_num(1) } else { real_of_num(0) } } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, j), i) }))) / (det : (Cart[Cart[Real, N], N]) -> Real)(A))))"), t800))
}

///|
/// cofactor
fn step_73() -> Unit raise {
  thm_store.set("cofactor", @pair.new_definition(@term_syntax.parse_term("(cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((A : Cart[Cart[Real, N], N])) == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((l : Num) => if k == i && l == j { real_of_num(1) } else { if k == i || l == j { real_of_num(0) } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, k), l) } })))))")))
}

///|
/// COFACTOR_TRANSP
fn step_74() -> Unit raise {
  let t807 = @meson.meson_tac(@list.List([]))
  let t806 = @simp.simp_tac(@list.List([thm_store.get("cofactor"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp")]))
  let t805 = @simp.gen_rewrite_tac(fn(x802 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s803 = @equal.rand_conv(x802)
    fn(x804 : @kernel.Term) -> @kernel.Thm raise {
      s803(x804)
    }
  }, @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t801 = @tactics.repeat_tac(@tactics.strip_tac)
  let t808 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("cofactor"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp")])), t801), t805), @tactics.ap_term_tac), t806), t807)
  thm_store.set("COFACTOR_TRANSP", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], cofactor(transp(A)) == transp(cofactor(A))"), t808))
}

///|
/// COFACTOR_COLUMN
fn step_75() -> Unit raise {
  let t840 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_INVERSE_EQ")]))
  let t841 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA")])), t840)
  let t842 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_INVERSES"), @iterate.thm("IN_NUMSEG")])), t841])
  let t839 = @tactics.subgoal_then(@term_syntax.parse_term("(p : (Num) -> Num)(inverse(p, (j : Num))) == j"), fn(x836 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s837 = @tactics.subst1_tac(x836)
    fn(x838 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s837(x838)
    }
  })
  let t834 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @iterate.thm("IN_NUMSEG")])), @tactics.strip_tac)
  let t835 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IN_IMAGE"), @permutations.thm("PERMUTES_INVERSE"), @iterate.thm("IN_NUMSEG")])), t834])
  let t843 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("IN(inverse((p : (Num) -> Num), (j : Num)), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))"), fn(x831 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s832 = @tactics.mp_tac(x831)
    fn(x833 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s832(x833)
    }
  }), t835), t839), t842)
  let t830 = @simp.asm_simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), @cart.thm("LAMBDA_BETA")]))
  let t829 = @tactics.exists_tac(@term_syntax.parse_term("inverse((p : (Num) -> Num), (j : Num))"))
  let t828 = @simp.asm_simp_tac(@list.List([@products.thm("PRODUCT_EQ_0"), @iterate.thm("FINITE_NUMSEG")]))
  let t844 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) == real_of_num(0) && (t : Real) == real_of_num(0) → s == t"))), t828), @tactics.conj_tac), t829), t830), t843)
  let t827 = @meson.asm_meson_tac(@list.List([]))
  let t826 = @simp.asm_rewrite_tac(@list.List([]))
  let t825 = @simp.asm_rewrite_tac(@list.List([]))
  let t824 = @class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((k : Num)) == (j : Num)"))
  let t822 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @iterate.thm("IN_NUMSEG")])), @tactics.strip_tac)
  let t823 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG")])), t822])
  let t821 = @tactics.subgoal_then(@term_syntax.parse_term("IN((p : (Num) -> Num)((k : Num)), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))"), fn(x818 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s819 = @tactics.mp_tac(x818)
    fn(x820 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s819(x820)
    }
  })
  let t817 = @simp.simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), @cart.thm("LAMBDA_BETA")]))
  let t816 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t845 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@products.thm("PRODUCT_EQ")), t816), t817), @tactics.strip_tac), t821), t823), t824), t825), @class.cond_cases_tac), t826), t827), t844])
  let t815 = @class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)((i : Num)) == (j : Num)"))
  let t814 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t813 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t812 = @simp.rewrite_tac(@list.List([thm_store.get("det")]))
  let t811 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t810 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t809 = @simp.simp_tac(@list.List([thm_store.get("cofactor"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t846 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.conv_tac(@equal.sym_conv)), t809), t810), @tactics.strip_tac), t811), @tactics.strip_tac), t812), t813), t814), @tactics.gen_tac), @tactics.disch_tac), @tactics.ap_term_tac), t815), t845)
  thm_store.set("COFACTOR_COLUMN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A) == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((l : Num) => if l == j { if k == i { real_of_num(1) } else { real_of_num(0) } } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, k), l) })))))"), t846))
}

///|
/// COFACTOR_ROW
fn step_76() -> Unit raise {
  let t854 = @simp.simp_tac(@list.List([thm_store.get("cofactor"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp")]))
  let t853 = @simp.gen_rewrite_tac(fn(x850 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s851 = @equal.rand_conv(x850)
    fn(x852 : @kernel.Term) -> @kernel.Thm raise {
      s851(x852)
    }
  }, @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t849 = @tactics.repeat_tac(@tactics.strip_tac)
  let t848 = @simp.simp_tac(@list.List([thm_store.get("COFACTOR_COLUMN"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp")]))
  let t847 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("COFACTOR_TRANSP"))]))
  let t855 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("TRANSP_EQ"))]))), t847), t848), t849), t853), @tactics.ap_term_tac), t854)
  thm_store.set("COFACTOR_ROW", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A) == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => (det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((l : Num) => if k == i { if l == j { real_of_num(1) } else { real_of_num(0) } } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, k), l) })))))"), t855))
}

///|
/// MATRIX_RIGHT_INVERSE_COFACTOR
fn step_77() -> Unit raise {
  let t864 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t863 = @simp.asm_simp_tac(@list.List([@vectors.thm("transp"), thm_store.get("COFACTOR_COLUMN"), @cart.thm("LAMBDA_BETA")]))
  let t862 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(@realax.thm("real_div"))]))
  let t861 = @tactics.x_gen_tac(@term_syntax.parse_term("(l : Num)"))
  let t860 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t859 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("MATRIX_CMUL_COMPONENT")]))
  let t858 = @simp.asm_rewrite_tac(@list.List([]))
  let t857 = @class.asm_cases_tac(@term_syntax.parse_term("det((A : Cart[Cart[Real, N], N])) == real_of_num(0)"))
  let t856 = @simp.rewrite_tac(@list.List([thm_store.get("CRAMER_MATRIX_RIGHT_INVERSE")]))
  let t865 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t856), t857), t858), @tactics.ap_term_tac), t859), t860), @tactics.strip_tac), t861), @tactics.strip_tac), t862), @tactics.ap_term_tac), t863), @tactics.ap_term_tac), t864)
  thm_store.set("MATRIX_RIGHT_INVERSE_COFACTOR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ A' : Cart[Cart[Real, N], N], (matrix_mul(A, A') == mat(1)) == (!(det(A) == real_of_num(0)) && A' == op_pct_pct(inv(det(A)), transp(cofactor(A))))"), t865))
}

///|
/// MATRIX_LEFT_INVERSE_COFACTOR
fn step_78() -> Unit raise {
  let t867 = @simp.rewrite_tac(@list.List([thm_store.get("MATRIX_RIGHT_INVERSE_COFACTOR")]))
  let t866 = @simp.once_rewrite_tac(@list.List([@vectors.thm("MATRIX_LEFT_RIGHT_INVERSE")]))
  let t868 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t866), t867)
  thm_store.set("MATRIX_LEFT_INVERSE_COFACTOR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ A' : Cart[Cart[Real, N], N], (matrix_mul(A', A) == mat(1)) == (!(det(A) == real_of_num(0)) && A' == op_pct_pct(inv(det(A)), transp(cofactor(A))))"), t868))
}

///|
/// MATRIX_INV_COFACTOR
fn step_79() -> Unit raise {
  let t874 = @simp.simp_tac(@list.List([thm_store.get("MATRIX_LEFT_INVERSE_COFACTOR")]))
  let t872 = @drule.match_mp(thm_store.get("MATRIX_MUL_LINV"))
  let t875 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x873 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x869 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s870 = @tactics.mp_tac(x869)
      fn(x871 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s870(x871)
      }
    })(t872(x873))
  })), t874)
  thm_store.set("MATRIX_INV_COFACTOR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, _], _], !(det(A) == real_of_num(0)) → matrix_inv(A) == op_pct_pct(inv(det(A)), transp(cofactor(A)))"), t875))
}

///|
/// COFACTOR_MATRIX_INV
fn step_80() -> Unit raise {
  let t876 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_CMUL_ASSOC"), @real.thm("REAL_MUL_RINV"), @vectors.thm("MATRIX_CMUL_LID")]))
  let t877 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("MATRIX_INV_COFACTOR"), @vectors.thm("TRANSP_MATRIX_CMUL"), @vectors.thm("TRANSP_TRANSP")])), t876)
  thm_store.set("COFACTOR_MATRIX_INV", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], !(det(A) == real_of_num(0)) → cofactor(A) == op_pct_pct(det(A), transp(matrix_inv(A)))"), t877))
}

///|
/// COFACTOR_I
fn step_81() -> Unit raise {
  let t878 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_INV_I"), @vectors.thm("MATRIX_CMUL_LID"), @vectors.thm("TRANSP_MAT")]))
  let t879 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("COFACTOR_MATRIX_INV"), thm_store.get("DET_I"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")])), t878)
  thm_store.set("COFACTOR_I", @tactics.prove(@term_syntax.parse_term("(cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((mat : (Num) -> Cart[Cart[Real, N], N])(1)) == (mat : (Num) -> Cart[Cart[Real, N], N])(1)"), t879))
}

///|
/// DET_COFACTOR_EXPANSION
fn step_82() -> Unit raise {
  let t936 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_INVERSES"), @iterate.thm("IN_NUMSEG")]))
  let t935 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @iterate.thm("IN_NUMSEG")]))
  let t934 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG")])), @tactics.all_tac])
  let t933 = @tactics.subgoal_then(@term_syntax.parse_term("IN((p : (Num) -> Num)((k : Num)), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))"), fn(x930 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s931 = @tactics.mp_tac(x930)
    fn(x932 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s931(x932)
    }
  })
  let t929 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t937 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), t929), @tactics.strip_tac), t933), t934), t935), t936)
  let t928 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @permutations.thm("PERMUTES_INVERSE")]))
  let t938 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(INSERT((x : _), DELETE((s : (_) -> Bool), x)) == s) == IN(x, s)"))])), t928), t937])
  let t927 = @tactics.match_mp_tac(@meson.meson(@list.List([@products.thm("PRODUCT_EQ")]), @term_syntax.parse_term("(s : (_) -> Bool) == (t : (_) -> Bool) && (∀ x : _, IN(x, t) → (f : (_) -> Real)(x) == (g : (_) -> Real)(x)) → product(s, f) == product(t, g)")))
  let t926 = @simp.rewrite_tac(@list.List([]))
  let t925 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t939 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ_NUMSEG")), t925), @tactics.strip_tac), t926), @tactics.ap_term_tac), t927), @tactics.conj_tac), t938)
  let t922 = @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_INVERSES"), @iterate.thm("IN_NUMSEG")]))
  let t921 = @simp.simp_tac(@list.List([@sets.thm("IN_DELETE")]))
  let t920 = @tactics.match_mp_tac(@meson.meson(@list.List([@products.thm("PRODUCT_EQ")]), @term_syntax.parse_term("(s : (_) -> Bool) == (t : (_) -> Bool) && (∀ x : _, IN(x, t) → (f : (_) -> Real)(x) == (g : (_) -> Real)(x)) → product(s, f) == product(t, g)")))
  let t923 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.thm("PRODUCT_CLAUSES"), @sets.thm("FINITE_DELETE"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("IN_DELETE")])), @tactics.ap_term_tac), t920), t921), t922)
  let t924 = @list.List([@simp.asm_simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), @sets.set_rule(@term_syntax.parse_term("((s : (_) -> Bool) == INSERT((x : _), DELETE(s, x))) == IN(x, s)"))])), t923])
  let t919 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == INSERT((i : Num), DELETE(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), i))"), fn(x910 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x910
    @simp.gen_rewrite_tac(fn(x918 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x912 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s913 = @equal.land_conv(x912)
        fn(x914 : @kernel.Term) -> @kernel.Thm raise {
          s913(x914)
        }
      })((fn(x915 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s916 = @equal.once_depth_conv(x915)
        fn(x917 : @kernel.Term) -> @kernel.Thm raise {
          s916(x917)
        }
      })(x918))
    }, @list.List([th_1]))
  })
  let t909 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IN_IMAGE"), @iterate.thm("IN_NUMSEG")]))])
  let t908 = @simp.simp_tac(@list.List([@iterate.thm("SUM_DELTA")]))
  let t907 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * ((if (p : Bool) { real_of_num(1) } else { real_of_num(0) }) * (y : Real)) == (if p { x * y } else { real_of_num(0) })"))]))
  let t906 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_INVERSES"), @iterate.thm("IN_NUMSEG")])), @tactics.all_tac])
  let t905 = @tactics.subgoal_then(@term_syntax.parse_term("∀ j : Num, (inverse((p : (Num) -> Num), j) == (i : Num)) == (j == p(i))"), fn(x903 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x903
    @simp.rewrite_tac(@list.List([th]))
  })
  let t940 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.thm("PRODUCT_CLAUSES"), @sets.thm("FINITE_DELETE"), @permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("IN_DELETE")])), t905), t906), t907), t908), @class.cond_cases_tac), t909), t919), t924), t939])
  let t902 = @tactics.exists_tac(@term_syntax.parse_term("(sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (j : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), (i : Num)), j) * (product : ((Num) -> Bool, (Num) -> Real) -> Real)((INSERT : (Num, (Num) -> Bool, Num) -> Bool)((inverse : ((Num) -> Num, Num) -> Num)((p : (Num) -> Num), j), (DELETE : ((Num) -> Bool, Num, Num) -> Bool)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (inverse : ((Num) -> Num, Num) -> Num)(p, j))), (k : Num) => if k == (inverse : ((Num) -> Num, Num) -> Num)(p, j) { if k == i { real_of_num(1) } else { real_of_num(0) } } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, k), p(k)) }))"))
  let t901 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t900 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_LMUL")]))
  let t899 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((s : Real) * (p : Real)) == s * (a * p)"))]))
  let t898 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t897 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t896 = @tactics.disch_then(fn(x893 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s894 = @tactics.subst1_tac(x893)
    fn(x895 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s894(x895)
    }
  })
  let t892 = @list.List([@simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")])), @tactics.all_tac])
  let t886 = @drule.part_match(fn(x885 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x885))
  }, @iterate.thm("SUM_SWAP"))
  let t881 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("SUM_LMUL"))]))
  let t880 = @simp.asm_simp_tac(@list.List([thm_store.get("COFACTOR_COLUMN"), @cart.thm("LAMBDA_BETA"), thm_store.get("det")]))
  let t941 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t880), t881), fn(x891 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x890 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x888 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x887 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x882 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s883 = @tactics.mp_tac(x882)
            fn(x884 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s883(x884)
            }
          })(t886(x887))
        })(@kernel.rand(x888))
      })((fn(x889 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x889.1
      })(x890))
    })(x891)(x891)
  }), @tactics.ants_tac), t892), t896), t897), t898), @tactics.gen_tac), @tactics.disch_tac), t899), t900), @tactics.ap_term_tac), t901), t902), @tactics.conj_tac), t940)
  thm_store.set("DET_COFACTOR_EXPANSION", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)(A) == (sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (j : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j) * (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A), i), j))"), t941))
}

///|
/// MATRIX_MUL_RIGHT_COFACTOR
fn step_83() -> Unit raise {
  let t966 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("row")]))
  let t964 = @term_syntax.parse_term("(i' : Num)")
  let t965 = @tactics.map_every(fn(x961 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s962 = @tactics.exists_tac(x961)
    fn(x963 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s962(x963)
    }
  }, @list.List([@term_syntax.parse_term("(i : Num)"), t964]))
  let t960 = @tactics.match_mp_tac(thm_store.get("DET_IDENTICAL_ROWS"))
  let t967 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")])), t960), t965), t966)
  let t959 = @meson.asm_meson_tac(@list.List([]))
  let t958 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t957 = @simp.asm_simp_tac(@list.List([thm_store.get("cofactor"), @cart.thm("LAMBDA_BETA")]))
  let t956 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA")]))
  let t955 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t954 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t953 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t952 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t950 = @simp.asm_simp_tac(@list.List([]))
  let t949 = @simp.asm_rewrite_tac(@list.List([]))
  let t947 = @term_syntax.parse_term("(i' : Num)")
  let t948 = @bool.ispecl(@list.List([@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), t947]), thm_store.get("DET_COFACTOR_EXPANSION"))
  let t968 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.gen(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), t948)), t949), t950), t952), t953), t954), t955), @tactics.strip_tac), t956), @tactics.ap_term_tac), t957), @tactics.ap_term_tac), t958), t959), t967])
  let t946 = @tactics.exists_tac(@term_syntax.parse_term("(det : (Cart[Cart[Real, N], N]) -> Real)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((k : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((l : Num) => if k == (i' : Num) { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), (i : Num)), l) } else { (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, k), l) })))"))
  let t945 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t944 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("DET_COFACTOR_EXPANSION")), @realarith.thm("REAL_MUL_RID")]))
  let t943 = @tactics.x_gen_tac(@term_syntax.parse_term("(i' : Num)"))
  let t942 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t969 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("MATRIX_CMUL_COMPONENT"), @vectors.thm("mat"), @vectors.thm("matrix_mul"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp")]))), t942), @tactics.strip_tac), t943), @tactics.strip_tac), @class.cond_cases_tac), t944), t945), t946), @tactics.conj_tac), t968)
  thm_store.set("MATRIX_MUL_RIGHT_COFACTOR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], matrix_mul(A, transp(cofactor(A))) == op_pct_pct(det(A), mat(1))"), t969))
}

///|
/// MATRIX_MUL_LEFT_COFACTOR
fn step_84() -> Unit raise {
  let t973 = @simp.rewrite_tac(@list.List([thm_store.get("DET_TRANSP"), @vectors.thm("TRANSP_MAT")]))
  let t972 = @simp.rewrite_tac(@list.List([thm_store.get("MATRIX_MUL_RIGHT_COFACTOR"), @vectors.thm("TRANSP_MATRIX_CMUL")]))
  let t971 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("COFACTOR_TRANSP"))]))
  let t970 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_TRANSP_MUL")]))
  let t974 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("TRANSP_EQ"))]))), t970), t971), t972), t973)
  thm_store.set("MATRIX_MUL_LEFT_COFACTOR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], matrix_mul(transp(cofactor(A)), A) == op_pct_pct(det(A), mat(1))"), t974))
}

///|
/// COFACTOR_CMUL
fn step_85() -> Unit raise {
  let t1024 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA")])), @calc_rat.real_arith_tac)
  let t1023 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1022 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG")]))
  let t1020 = @drule.match_mp(@permutations.thm("PERMUTES_IMAGE"))
  let t1025 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x1021 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1017 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1018 = @tactics.mp_tac(x1017)
      fn(x1019 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1018(x1019)
      }
    })(t1020(x1021))
  }), t1022), t1023), t1024])
  let t1016 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= (p : (Num) -> Num)((k : Num)) && p(k) <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), fn(x1013 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1014 = @tactics.assume_tac(x1013)
    fn(x1015 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1014(x1015)
    }
  })
  let t1012 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DELETE"), @iterate.thm("IN_NUMSEG")]))
  let t1011 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t1010 = @tactics.match_mp_tac(@products.thm("PRODUCT_EQ"))
  let t1007 = @equal.gsym(@products.thm("PRODUCT_MUL"))
  let t1008 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LID"), @equal.gsym(@products.thm("PRODUCT_CONST")), @iterate.thm("FINITE_NUMSEG"), @sets.thm("FINITE_DELETE"), t1007]))
  let t1009 = @list.List([@simp.asm_simp_tac(@list.List([@sets.thm("CARD_DELETE"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG"), @iterate.thm("CARD_NUMSEG_1")])), t1008])
  let t1006 = @tactics.subgoal_then(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) - 1 == CARD(DELETE(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num)))"), fn(x1003 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1004 = @tactics.subst1_tac(x1003)
    fn(x1005 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1004(x1005)
    }
  })
  let t1002 = @simp.asm_rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t1000 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA")]))
  let t999 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t998 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG")]))
  let t996 = @drule.match_mp(@permutations.thm("PERMUTES_IMAGE"))
  let t1001 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x997 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x993 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s994 = @tactics.mp_tac(x993)
      fn(x995 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s994(x995)
      }
    })(t996(x997))
  }), t998), t999), t1000])
  let t992 = @tactics.subgoal_then(@term_syntax.parse_term("1 <= (p : (Num) -> Num)((i : Num)) && p(i) <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), fn(x989 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s990 = @tactics.assume_tac(x989)
    fn(x991 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s990(x991)
    }
  })
  let t987 = @simp.simp_tac(@list.List([@iterate.thm("PRODUCT_CLAUSES"), @sets.thm("FINITE_DELETE"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("IN_DELETE")]))
  let t988 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_INSERT"), @iterate.thm("IN_NUMSEG"), @sets.thm("IN_DELETE")])), @int.asm_arith_tac), t987])
  let t986 = @tactics.subgoal_then(@term_syntax.parse_term("op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == INSERT((i : Num), DELETE(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), i))"), fn(x983 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s984 = @tactics.subst1_tac(x983)
    fn(x985 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s984(x985)
    }
  })
  let t982 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == b * (a * c)"))]))
  let t981 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t980 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t979 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t978 = @simp.rewrite_tac(@list.List([thm_store.get("det"), @equal.gsym(@iterate.thm("SUM_LMUL"))]))
  let t977 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t976 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t975 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), thm_store.get("cofactor"), @cart.thm("LAMBDA_BETA"), @vectors.thm("MATRIX_CMUL_COMPONENT")]))
  let t1026 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t975), t976), @tactics.strip_tac), t977), @tactics.strip_tac), t978), t979), t980), t981), @tactics.disch_tac), t982), @tactics.ap_term_tac), t986), t988), t992), t1001), @class.cond_cases_tac), t1002), t1006), t1009), t1010), t1011), t1012), @tactics.strip_tac), t1016), t1025)
  thm_store.set("COFACTOR_CMUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ c : Real, (cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(c, A)) == (op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(pow(c, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) - 1), (cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A))"), t1026))
}

///|
/// COFACTOR_0
fn step_86() -> Unit raise {
  let t1034 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_CMUL_LZERO"), @vectors.thm("MATRIX_CMUL_LID")]))
  let t1033 = @simp.simp_tac(@list.List([@cart.thm("DIMINDEX_GE_1"), @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) → (n - 1 == 0) == (n == 1)"))]))
  let t1032 = @tactics.disch_then(fn(x1029 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1030 = @tactics.subst1_tac(x1029)
    fn(x1031 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1030(x1031)
    }
  })
  let t1028 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_CMUL_LZERO"), thm_store.get("COFACTOR_I"), @real.thm("REAL_POW_ZERO")]))
  let t1027 = @term_syntax.parse_term("real_of_num(0)")
  let t1035 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(mat : (Num) -> Cart[Cart[Real, N], N])(1)"), t1027]), thm_store.get("COFACTOR_CMUL"))), t1028), t1032), t1033), @class.cond_cases_tac), t1034)
  thm_store.set("COFACTOR_0", @tactics.prove(@term_syntax.parse_term("(cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((mat : (Num) -> Cart[Cart[Real, N], N])(0)) == (if (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 { (mat : (Num) -> Cart[Cart[Real, N], N])(1) } else { (mat : (Num) -> Cart[Cart[Real, N], N])(0) })"), t1035))
}

///|
/// PRODUCT_1
fn step_87() -> Unit raise {
  let t1036 = @simp.rewrite_tac(@list.List([@products.thm("PRODUCT_SING_NUMSEG")]))
  thm_store.set("PRODUCT_1", @tactics.prove(@term_syntax.parse_term("product(op_dot_dot(1, 1), (f : (Num) -> Real)) == f(1)"), t1036))
}

///|
/// PRODUCT_2
fn step_88() -> Unit raise {
  let t1037 = @simp.rewrite_tac(@list.List([@products.thm("PRODUCT_SING_NUMSEG"), @calc_num.thm("ARITH"), @realax.thm("REAL_MUL_ASSOC")]))
  let t1038 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("2")), @products.thm("PRODUCT_CLAUSES_NUMSEG")])), t1037)
  thm_store.set("PRODUCT_2", @tactics.prove(@term_syntax.parse_term("∀ t : (Num) -> Real, product(op_dot_dot(1, 2), t) == t(1) * t(2)"), t1038))
}

///|
/// PRODUCT_3
fn step_89() -> Unit raise {
  let t1040 = @simp.rewrite_tac(@list.List([@products.thm("PRODUCT_SING_NUMSEG"), @calc_num.thm("ARITH"), @realax.thm("REAL_MUL_ASSOC")]))
  let t1039 = @calc_num.num_conv(@term_syntax.parse_term("2"))
  let t1041 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("3")), t1039, @products.thm("PRODUCT_CLAUSES_NUMSEG")])), t1040)
  thm_store.set("PRODUCT_3", @tactics.prove(@term_syntax.parse_term("∀ t : (Num) -> Real, product(op_dot_dot(1, 3), t) == t(1) * (t(2) * t(3))"), t1041))
}

///|
/// PRODUCT_4
fn step_90() -> Unit raise {
  let t1044 = @simp.rewrite_tac(@list.List([@products.thm("PRODUCT_SING_NUMSEG"), @calc_num.thm("ARITH"), @realax.thm("REAL_MUL_ASSOC")]))
  let t1042 = @calc_num.num_conv(@term_syntax.parse_term("2"))
  let t1043 = @calc_num.num_conv(@term_syntax.parse_term("3"))
  let t1045 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_num.num_conv(@term_syntax.parse_term("4")), t1043, t1042, @products.thm("PRODUCT_CLAUSES_NUMSEG")])), t1044)
  thm_store.set("PRODUCT_4", @tactics.prove(@term_syntax.parse_term("∀ t : (Num) -> Real, product(op_dot_dot(1, 4), t) == t(1) * (t(2) * (t(3) * t(4)))"), t1045))
}

///|
/// DET_1_GEN
fn step_91() -> Unit raise {
  let t1048 = @simp.rewrite_tac(@list.List([@permutations.thm("SIGN_I"), @trivia.thm("I_THM")]))
  let t1047 = @simp.rewrite_tac(@list.List([@iterate.thm("SUM_SING"), @sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (a : _)} == {a}")), @products.thm("PRODUCT_SING")]))
  let t1046 = @simp.asm_rewrite_tac(@list.List([thm_store.get("det"), @permutations.thm("PERMUTES_SING"), @iterate.thm("NUMSEG_SING")]))
  let t1049 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1046), t1047), t1048), @calc_rat.real_arith_tac)
  thm_store.set("DET_1_GEN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 → (det : (Cart[Cart[Real, N], N]) -> Real)(A) == (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, 1), 1)"), t1049))
}

///|
/// DET_1
fn step_92() -> Unit raise {
  let t1050 = @simp.simp_tac(@list.List([thm_store.get("DET_1_GEN"), @cart.thm("DIMINDEX_1")]))
  thm_store.set("DET_1", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, Unit], Unit], det(A) == op_dollar(op_dollar(A, 1), 1)"), t1050))
}

///|
/// DET_2
fn step_93() -> Unit raise {
  let t1060 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @permutations.thm("swap"), @calc_num.thm("ARITH")]))
  let t1059 = @simp.rewrite_tac(@list.List([thm_store.get("PRODUCT_2")]))
  let t1058 = @simp.rewrite_tac(@list.List([@permutations.thm("SIGN_SWAP"), @calc_num.thm("ARITH")]))
  let t1057 = @simp.simp_tac(@list.List([@permutations.thm("SIGN_COMPOSE"), @permutations.thm("PERMUTATION_SWAP")]))
  let t1056 = @simp.simp_tac(@list.List([@iterate.thm("SUM_CLAUSES"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @calc_num.thm("ARITH_EQ"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1055 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.numseg_conv(@term_syntax.parse_term("op_dot_dot(1, 2)"))), @vectors.thm("SUM_2")]))
  let t1054 = @simp.rewrite_tac(@list.List([@permutations.thm("SWAP_REFL"), @trivia.thm("I_O_ID")]))
  let t1053 = @simp.rewrite_tac(@list.List([@permutations.thm("PERMUTES_EMPTY"), @iterate.thm("SUM_SING"), @sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (a : _)} == {a}"))]))
  let t1052 = @simp.simp_tac(@list.List([@permutations.thm("SUM_OVER_PERMUTATIONS_INSERT"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @calc_num.thm("ARITH_EQ"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1051 = @tactics.conv_tac(@equal.land_conv(@equal.rator_conv(@equal.once_depth_conv(@iterate.numseg_conv))))
  let t1061 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("det"), @cart.thm("DIMINDEX_2")]))), t1051), t1052), t1053), t1054), t1055), t1056), t1057), t1058), t1059), t1060), @calc_rat.real_arith_tac)
  thm_store.set("DET_2", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, 2], 2], det(A) == op_dollar(op_dollar(A, 1), 1) * op_dollar(op_dollar(A, 2), 2) - op_dollar(op_dollar(A, 1), 2) * op_dollar(op_dollar(A, 2), 1)"), t1061))
}

///|
/// DET_3
fn step_94() -> Unit raise {
  let t1071 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @permutations.thm("swap"), @calc_num.thm("ARITH")]))
  let t1070 = @simp.rewrite_tac(@list.List([thm_store.get("PRODUCT_3")]))
  let t1069 = @simp.rewrite_tac(@list.List([@permutations.thm("SIGN_SWAP"), @calc_num.thm("ARITH")]))
  let t1068 = @simp.simp_tac(@list.List([@permutations.thm("SIGN_COMPOSE"), @permutations.thm("PERMUTATION_SWAP")]))
  let t1067 = @simp.simp_tac(@list.List([@iterate.thm("SUM_CLAUSES"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @calc_num.thm("ARITH_EQ"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1066 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.numseg_conv(@term_syntax.parse_term("op_dot_dot(1, 3)"))), @vectors.thm("SUM_3")]))
  let t1065 = @simp.rewrite_tac(@list.List([@permutations.thm("SWAP_REFL"), @trivia.thm("I_O_ID")]))
  let t1064 = @simp.rewrite_tac(@list.List([@permutations.thm("PERMUTES_EMPTY"), @iterate.thm("SUM_SING"), @sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (a : _)} == {a}"))]))
  let t1063 = @simp.simp_tac(@list.List([@permutations.thm("SUM_OVER_PERMUTATIONS_INSERT"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @calc_num.thm("ARITH_EQ"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1062 = @tactics.conv_tac(@equal.land_conv(@equal.rator_conv(@equal.once_depth_conv(@iterate.numseg_conv))))
  let t1072 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("det"), @cart.thm("DIMINDEX_3")]))), t1062), t1063), t1064), t1065), t1066), t1067), t1068), t1069), t1070), t1071), @calc_rat.real_arith_tac)
  thm_store.set("DET_3", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, 3], 3], det(A) == op_dollar(op_dollar(A, 1), 1) * (op_dollar(op_dollar(A, 2), 2) * op_dollar(op_dollar(A, 3), 3)) + (op_dollar(op_dollar(A, 1), 2) * (op_dollar(op_dollar(A, 2), 3) * op_dollar(op_dollar(A, 3), 1)) + (op_dollar(op_dollar(A, 1), 3) * (op_dollar(op_dollar(A, 2), 1) * op_dollar(op_dollar(A, 3), 2)) - op_dollar(op_dollar(A, 1), 1) * (op_dollar(op_dollar(A, 2), 3) * op_dollar(op_dollar(A, 3), 2)) - op_dollar(op_dollar(A, 1), 2) * (op_dollar(op_dollar(A, 2), 1) * op_dollar(op_dollar(A, 3), 3)) - op_dollar(op_dollar(A, 1), 3) * (op_dollar(op_dollar(A, 2), 2) * op_dollar(op_dollar(A, 3), 1))))"), t1072))
}

///|
/// DET_4
fn step_95() -> Unit raise {
  let t1073 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH_EQ"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1074 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.thm("SUM_CLAUSES"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY")])), t1073), @calc_rat.real_arith_tac)
  let lemma = @tactics.prove(@term_syntax.parse_term("sum({3, 4}, (f : (Num) -> Real)) == f(3) + f(4) && sum({2, 3, 4}, f) == f(2) + (f(3) + f(4))"), t1074)
  let t1083 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM"), @permutations.thm("swap"), @calc_num.thm("ARITH")]))
  let t1082 = @simp.rewrite_tac(@list.List([thm_store.get("PRODUCT_4")]))
  let t1081 = @simp.rewrite_tac(@list.List([@permutations.thm("SIGN_SWAP"), @calc_num.thm("ARITH")]))
  let t1080 = @simp.simp_tac(@list.List([@permutations.thm("SIGN_COMPOSE"), @permutations.thm("PERMUTATION_SWAP"), @permutations.thm("PERMUTATION_COMPOSE")]))
  let t1079 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.numseg_conv(@term_syntax.parse_term("op_dot_dot(1, 4)"))), @vectors.thm("SUM_4"), lemma]))
  let t1078 = @simp.rewrite_tac(@list.List([@permutations.thm("SWAP_REFL"), @trivia.thm("I_O_ID")]))
  let t1077 = @simp.rewrite_tac(@list.List([@permutations.thm("PERMUTES_EMPTY"), @iterate.thm("SUM_SING"), @sets.set_rule(@term_syntax.parse_term("{(x : _) | x == (a : _)} == {a}"))]))
  let t1076 = @simp.simp_tac(@list.List([@permutations.thm("SUM_OVER_PERMUTATIONS_INSERT"), @sets.thm("FINITE_INSERT"), @sets.thm("FINITE_EMPTY"), @calc_num.thm("ARITH_EQ"), @sets.thm("IN_INSERT"), @sets.thm("NOT_IN_EMPTY")]))
  let t1075 = @tactics.conv_tac(@equal.land_conv(@equal.rator_conv(@equal.once_depth_conv(@iterate.numseg_conv))))
  let t1084 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("det"), @cart.thm("DIMINDEX_4")]))), t1075), t1076), t1077), t1078), t1079), t1080), t1081), t1082), t1083), @calc_rat.real_arith_tac)
  thm_store.set("DET_4", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, 4], 4], det(A) == op_dollar(op_dollar(A, 1), 1) * (op_dollar(op_dollar(A, 2), 2) * (op_dollar(op_dollar(A, 3), 3) * op_dollar(op_dollar(A, 4), 4))) + (op_dollar(op_dollar(A, 1), 1) * (op_dollar(op_dollar(A, 2), 3) * (op_dollar(op_dollar(A, 3), 4) * op_dollar(op_dollar(A, 4), 2))) + (op_dollar(op_dollar(A, 1), 1) * (op_dollar(op_dollar(A, 2), 4) * (op_dollar(op_dollar(A, 3), 2) * op_dollar(op_dollar(A, 4), 3))) + (op_dollar(op_dollar(A, 1), 2) * (op_dollar(op_dollar(A, 2), 1) * (op_dollar(op_dollar(A, 3), 4) * op_dollar(op_dollar(A, 4), 3))) + (op_dollar(op_dollar(A, 1), 2) * (op_dollar(op_dollar(A, 2), 3) * (op_dollar(op_dollar(A, 3), 1) * op_dollar(op_dollar(A, 4), 4))) + (op_dollar(op_dollar(A, 1), 2) * (op_dollar(op_dollar(A, 2), 4) * (op_dollar(op_dollar(A, 3), 3) * op_dollar(op_dollar(A, 4), 1))) + (op_dollar(op_dollar(A, 1), 3) * (op_dollar(op_dollar(A, 2), 1) * (op_dollar(op_dollar(A, 3), 2) * op_dollar(op_dollar(A, 4), 4))) + (op_dollar(op_dollar(A, 1), 3) * (op_dollar(op_dollar(A, 2), 2) * (op_dollar(op_dollar(A, 3), 4) * op_dollar(op_dollar(A, 4), 1))) + (op_dollar(op_dollar(A, 1), 3) * (op_dollar(op_dollar(A, 2), 4) * (op_dollar(op_dollar(A, 3), 1) * op_dollar(op_dollar(A, 4), 2))) + (op_dollar(op_dollar(A, 1), 4) * (op_dollar(op_dollar(A, 2), 1) * (op_dollar(op_dollar(A, 3), 3) * op_dollar(op_dollar(A, 4), 2))) + (op_dollar(op_dollar(A, 1), 4) * (op_dollar(op_dollar(A, 2), 2) * (op_dollar(op_dollar(A, 3), 1) * op_dollar(op_dollar(A, 4), 3))) + (op_dollar(op_dollar(A, 1), 4) * (op_dollar(op_dollar(A, 2), 3) * (op_dollar(op_dollar(A, 3), 2) * op_dollar(op_dollar(A, 4), 1))) - op_dollar(op_dollar(A, 1), 1) * (op_dollar(op_dollar(A, 2), 2) * (op_dollar(op_dollar(A, 3), 4) * op_dollar(op_dollar(A, 4), 3))) - op_dollar(op_dollar(A, 1), 1) * (op_dollar(op_dollar(A, 2), 3) * (op_dollar(op_dollar(A, 3), 2) * op_dollar(op_dollar(A, 4), 4))) - op_dollar(op_dollar(A, 1), 1) * (op_dollar(op_dollar(A, 2), 4) * (op_dollar(op_dollar(A, 3), 3) * op_dollar(op_dollar(A, 4), 2))) - op_dollar(op_dollar(A, 1), 2) * (op_dollar(op_dollar(A, 2), 1) * (op_dollar(op_dollar(A, 3), 3) * op_dollar(op_dollar(A, 4), 4))) - op_dollar(op_dollar(A, 1), 2) * (op_dollar(op_dollar(A, 2), 3) * (op_dollar(op_dollar(A, 3), 4) * op_dollar(op_dollar(A, 4), 1))) - op_dollar(op_dollar(A, 1), 2) * (op_dollar(op_dollar(A, 2), 4) * (op_dollar(op_dollar(A, 3), 1) * op_dollar(op_dollar(A, 4), 3))) - op_dollar(op_dollar(A, 1), 3) * (op_dollar(op_dollar(A, 2), 1) * (op_dollar(op_dollar(A, 3), 4) * op_dollar(op_dollar(A, 4), 2))) - op_dollar(op_dollar(A, 1), 3) * (op_dollar(op_dollar(A, 2), 2) * (op_dollar(op_dollar(A, 3), 1) * op_dollar(op_dollar(A, 4), 4))) - op_dollar(op_dollar(A, 1), 3) * (op_dollar(op_dollar(A, 2), 4) * (op_dollar(op_dollar(A, 3), 2) * op_dollar(op_dollar(A, 4), 1))) - op_dollar(op_dollar(A, 1), 4) * (op_dollar(op_dollar(A, 2), 1) * (op_dollar(op_dollar(A, 3), 2) * op_dollar(op_dollar(A, 4), 3))) - op_dollar(op_dollar(A, 1), 4) * (op_dollar(op_dollar(A, 2), 2) * (op_dollar(op_dollar(A, 3), 3) * op_dollar(op_dollar(A, 4), 1))) - op_dollar(op_dollar(A, 1), 4) * (op_dollar(op_dollar(A, 2), 3) * (op_dollar(op_dollar(A, 3), 1) * op_dollar(op_dollar(A, 4), 2))))))))))))))"), t1084))
}

///|
/// COFACTOR_1_GEN
fn step_96() -> Unit raise {
  let t1087 = @meson.meson_tac(@list.List([]))
  let t1086 = @simp.rewrite_tac(@list.List([@arith.thm("LE_ANTISYM")]))
  let t1085 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("mat"), thm_store.get("cofactor"), @cart.thm("LAMBDA_BETA"), thm_store.get("DET_1_GEN"), @calc_num.thm("ARITH")]))
  let t1088 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1085), t1086), t1087)
  thm_store.set("COFACTOR_1_GEN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 → (cofactor : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A) == (mat : (Num) -> Cart[Cart[Real, N], N])(1)"), t1088))
}

///|
/// COFACTOR_1
fn step_97() -> Unit raise {
  let t1089 = @simp.simp_tac(@list.List([thm_store.get("COFACTOR_1_GEN"), @cart.thm("DIMINDEX_1")]))
  thm_store.set("COFACTOR_1", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, Unit], Unit], cofactor(A) == mat(1)"), t1089))
}

///|
/// DISJOINT_HYPERPLANES_IMP_COLLINEAR
fn step_98() -> Unit raise {
  let t1107 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_CAUCHY_SCHWARZ_EQUAL")]))
  let t1106 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real) * b == real_of_num(0)) == (pow(b, 2) == a)"))]))
  let t1104 = @meson.meson_tac(@list.List([@vectors.thm("DOT_SYM"), @realax.thm("REAL_MUL_SYM")]))
  let t1105 = @list.List([@simp.rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM")])), t1104])
  let t1103 = @tactics.match_mp_tac(@theorems.thm("MONO_IMP"))
  let t1102 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("DIMINDEX_2"), @vectors.thm("MATRIX_VECTOR_MUL_COMPONENT"), @calc_num.thm("ARITH"), @vectors.thm("VECTOR_2"), @vectors.thm("FORALL_2"), @vectors.thm("DOT_2"), @vectors.thm("EXISTS_VECTOR_2"), thm_store.get("DET_2")]))
  let t1101 = @simp.rewrite_tac(@list.List([thm_store.get("RANK_EQ_FULL_DET")]))
  let t1099 = @term_syntax.parse_term("(vector : (List[Real]) -> Cart[Real, 2])([(c : Real), (d : Real)])")
  let t1100 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(vector : (List[Cart[Real, 2]]) -> Cart[Cart[Real, 2], 2])([(vector : (List[Real]) -> Cart[Real, 2])([(dot : (Cart[Real, N], Cart[Real, N]) -> Real)((a : Cart[Real, N]), a), (dot : (Cart[Real, N], Cart[Real, N]) -> Real)(a, (b : Cart[Real, N]))]), (vector : (List[Real]) -> Cart[Real, 2])([(dot : (Cart[Real, N], Cart[Real, N]) -> Real)(a, b), (dot : (Cart[Real, N], Cart[Real, N]) -> Real)(b, b)])])"), t1099]), @vectors.thm("MATRIX_FULL_LINEAR_EQUATIONS")))
  let t1098 = @simp.gen_rewrite_tac(fn(x1097 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1097
  }, @list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1096 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_RADD"), @vectors.thm("DOT_RMUL")]))
  let t1093 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("DISJOINT({(x : Cart[Real, N]) | dot((a : Cart[Real, N]), x) == (c : Real)}, {(x : Cart[Real, N]) | dot((b : Cart[Real, N]), x) == (d : Real)}) → (∀ u : Real, ∀ v : Real, dot(a, op_pct(u, a) + op_pct(v, b)) == c && dot(b, op_pct(u, a) + op_pct(v, b)) == d → false)")))
  let t1095 = @tactics.first_assum(fn(x1094 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1090 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1091 = @tactics.mp_tac(x1090)
      fn(x1092 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1091(x1092)
      }
    })(t1093(x1094))
  })
  let t1108 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1095), t1096), t1098), t1100), t1101), t1102), t1103), @tactics.conj_tac), t1105), t1106), t1107)
  thm_store.set("DISJOINT_HYPERPLANES_IMP_COLLINEAR", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})"), t1108))
}

///|
/// DISJOINT_HALFSPACES_IMP_COLLINEAR
fn step_99() -> Unit raise {
  let t1111 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([@calc_int.thm("REAL_NEG_NEG")]), @term_syntax.parse_term("(∃ x : Real, (P : (Real) -> Bool)(-x)) == (∃ x : Real, P(x))"))]))
  let t1109 = @vectors.vector_arith(@term_syntax.parse_term("(-(b : Cart[Real, N]) == op_pct((c : Real), (a : Cart[Real, N]))) == (b == op_pct(-c, a))"))
  let t1110 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((b : Cart[Real, N]) == op_pct((c : Real), -(a : Cart[Real, N]))) == (b == op_pct(-c, a))")), t1109]))
  let t1112 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA_ALT"), @vectors.thm("VECTOR_NEG_EQ_0")])), t1110), t1111)
  let lemma = @tactics.prove(@term_syntax.parse_term("(∀ a : Cart[Real, N], ∀ b : Cart[Real, N], collinear({vec(0), -a, b}) == collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], collinear({vec(0), a, -b}) == collinear({vec(0), a, b}))"), t1112)
  let t1138 = @simp.rewrite_tac(@list.List([lemma]))
  let t1135 = @drule.match_mp(thm_store.get("DISJOINT_HYPERPLANES_IMP_COLLINEAR"))
  let t1137 = @tactics.first_x_assum(fn(x1136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1133 = @tactics.mp_tac(x1132)
      fn(x1134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1133(x1134)
      }
    })(t1135(x1136))
  })
  let t1130 = @tactics.rule_assum_tac(@simp.once_rewrite_rule(@list.List([@sets.thm("DISJOINT_SYM")])))
  let t1129 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(c : Real) - real_of_num(1) < c"))]))
  let t1127 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("DISJOINT({(x : Cart[Real, _]) | dot((a : Cart[Real, _]), x) < (b : Real)}, (t : (Cart[Real, _]) -> Bool)) → b - real_of_num(1) < b → DISJOINT({(x : Cart[Real, _]) | dot(a, x) == b - real_of_num(1)}, t)")))
  let t1131 = @tactics.replicate_tac(2, @tactics.then_tac(@tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1125 = @tactics.mp_tac(x1124)
      fn(x1126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1125(x1126)
      }
    })(t1127(x1128))
  }), t1129), @tactics.disch_tac)), t1130))
  let t1122 = @tactics.rule_assum_tac(@simp.once_rewrite_rule(@list.List([@sets.thm("DISJOINT_SYM")])))
  let t1121 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t1119 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("DISJOINT({(x : Cart[Real, _]) | dot((a : Cart[Real, _]), x) <= (b : Real)}, (t : (Cart[Real, _]) -> Bool)) → (∀ x : Real, ∀ y : Real, x < y → x <= y) → DISJOINT({(x : Cart[Real, _]) | dot(a, x) < b}, t)")))
  let t1123 = @tactics.replicate_tac(2, @tactics.then_tac(@tactics.try_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1116 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1117 = @tactics.mp_tac(x1116)
      fn(x1118 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1117(x1118)
      }
    })(t1119(x1120))
  }), t1121), @tactics.disch_tac)), t1122))
  let t1115 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1114 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_LNEG"))]))
  let t1113 = @calc_rat.real_arith(@term_syntax.parse_term("((x : Real) > (d : Real)) == (-x < -d)"))
  let t1139 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) >= (d : Real)) == (-x <= -d)")), t1113])), t1114), t1115), t1123), t1131), t1137), t1138)
  thm_store.set("DISJOINT_HALFSPACES_IMP_COLLINEAR", @tactics.prove(@term_syntax.parse_term("(∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, DISJOINT({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b}))"), t1139))
}

///|
/// SUBSET_HALFSPACES_IMP_COLLINEAR
fn step_100() -> Unit raise {
  let t1149 = @simp.rewrite_tac(@list.List([thm_store.get("DISJOINT_HALFSPACES_IMP_COLLINEAR")]))
  let t1148 = @tactics.try_tac(@tactics.disch_then(fn(x1147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1145 = @tactics.mp_tac(x1144)
      fn(x1146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1145(x1146)
      }
    })(@bool.conjunct1(x1147))
  }))
  let t1143 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1142 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1141 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("DISJOINT((s : (_) -> Bool), {(x : _) | (P : (_) -> Bool)(x) || (Q : (_) -> Bool)(x)}) == (DISJOINT(s, {(x : _) | P(x)}) && DISJOINT(s, {(x : _) | Q(x)}))"))]))
  let t1140 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) < (a : Real)) == (x >= a) && !(x <= a) == (x > a) && !(x == a) == (x > a || x < a) && !(x > a) == (x <= a) && !(x >= a) == (x < a)"))]))
  let t1150 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), {(x : _) | (P : (_) -> Bool)(x)}) == DISJOINT(s, {(x : _) | !P(x)})"))])), t1140), t1141), t1142), t1143), t1148), t1149)
  thm_store.set("SUBSET_HALFSPACES_IMP_COLLINEAR", @tactics.prove(@term_syntax.parse_term("(∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) < c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) <= c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) == c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) >= c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) < d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) <= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) == d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) >= d}) → collinear({vec(0), a, b})) && (∀ a : Cart[Real, N], ∀ b : Cart[Real, N], ∀ c : Real, ∀ d : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) > c}, {(x : Cart[Real, N]) | dot(b, x) > d}) → collinear({vec(0), a, b}))"), t1150))
}

///|
/// SUBSET_HYPERPLANES
fn step_101() -> Unit raise {
  let t1204 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_RMUL"), @real.thm("REAL_DIV_RMUL"), @vectors.thm("DOT_EQ_0")]))
  let t1200 = @term_syntax.parse_term("op_pct((b : Real) / dot((a : Cart[Real, N]), a), a)")
  let t1203 = @tactics.disch_then(fn(x1202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1197 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1198 = @tactics.mp_tac(x1197)
      fn(x1199 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1198(x1199)
      }
    })(((x1201 : @kernel.Thm) => @bool.spec(t1200, x1201))(x1202))
  })
  let t1196 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1195 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @class.thm("DE_MORGAN_THM"), @vectors.thm("DOT_LMUL"), @calc_rat.real_field(@term_syntax.parse_term("!((c : Real) == real_of_num(0)) → (c * (a : Real) == (b : Real)) == (a == b / c)"))]))
  let t1193 = @tactics.pop_assum(fn(x1190 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1191 = @tactics.mp_tac(x1190)
    fn(x1192 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1191(x1192)
    }
  })
  let t1194 = @list.List([@sets.set_tac(@list.List([])), t1193])
  let t1189 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_LZERO")]))
  let t1188 = @class.asm_cases_tac(@term_syntax.parse_term("op_pct((c : Real), (a : Cart[Real, N])) == vec(0)"))
  let t1187 = @tactics.pop_assum_list(fn(x1186 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1184 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1180 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1181 = @tactics.mp_tac(x1180)
        fn(x1182 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1181(x1182)
        }
      })(((x1183 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x1183))(x1184))
    })((fn(x1185 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] {
      @lib.rev(x1185)
    })(x1186))
  })
  let t1179 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : Real)"))(fn(x1176 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1177 = @tactics.subst_all_tac(x1176)
    fn(x1178 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1177(x1178)
    }
  }))
  let t1175 = @list.List([@sets.set_tac(@list.List([])), @tactics.strip_tac])
  let t1174 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_LZERO")]))
  let t1173 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Cart[Real, N]) == vec(0)"))
  let t1172 = @tactics.pop_assum_list(fn(x1171 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1169 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1166 = @tactics.mp_tac(x1165)
        fn(x1167 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1166(x1167)
        }
      })(((x1168 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x1168))(x1169))
    })((fn(x1170 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] {
      @lib.rev(x1170)
    })(x1171))
  })
  let t1164 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("COLLINEAR_LEMMA_ALT")]))
  let t1162 = @lib.el(12, @bool.conjuncts_rule(thm_store.get("SUBSET_HALFSPACES_IMP_COLLINEAR")))
  let t1159 = @term_syntax.parse_term("(b' : Real)")
  let t1160 = @term_syntax.parse_term("(b : Real)")
  let t1161 = @term_syntax.parse_term("(a' : Cart[Real, N])")
  let t1163 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Cart[Real, N])"), t1161, t1160, t1159]), t1162))
  let t1158 = @simp.asm_rewrite_tac(@list.List([]))
  let t1157 = @class.asm_cases_tac(@term_syntax.parse_term("SUBSET({(x : Cart[Real, N]) | dot((a : Cart[Real, N]), x) == (b : Real)}, {(x : Cart[Real, N]) | dot((a' : Cart[Real, N]), x) == (b' : Real)})"))
  let t1156 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("SUBSET_ANTISYM_EQ"))]))
  let t1155 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.thm("HYPERPLANE_EQ_EMPTY"), @vectors.thm("HYPERPLANE_EQ_UNIV")])))
  let t1154 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t1153 = @class.asm_cases_tac(@term_syntax.parse_term("{(x : Cart[Real, N]) | dot((a' : Cart[Real, N]), x) == (b' : Real)} == UNIV"))
  let t1152 = @simp.asm_rewrite_tac(@list.List([@sets.thm("EMPTY_SUBSET")]))
  let t1151 = @class.asm_cases_tac(@term_syntax.parse_term("{(x : Cart[Real, N]) | dot((a : Cart[Real, N]), x) == (b : Real)} == {}"))
  let t1205 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1151), t1152), t1153), t1154), t1155), t1156), t1157), t1158), t1163), t1164), t1172), t1173), t1174), t1175), t1179), t1187), t1188), t1189), t1194), t1195), @tactics.strip_tac), t1196), t1203), t1204)
  thm_store.set("SUBSET_HYPERPLANES", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Real, ∀ a' : Cart[Real, N], ∀ b' : Real, SUBSET({(x : Cart[Real, N]) | dot(a, x) == b}, {(x : Cart[Real, N]) | dot(a', x) == b'}) == ({(x : Cart[Real, N]) | dot(a, x) == b} == {} || {(x : Cart[Real, N]) | dot(a', x) == b'} == UNIV || {(x : Cart[Real, N]) | dot(a, x) == b} == {(x : Cart[Real, N]) | dot(a', x) == b'})"), t1205))
}

///|
/// EIGENVALUES_CHARACTERISTIC_ALT
fn step_102() -> Unit raise {
  let t1207 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_LMUL"), @vectors.thm("VECTOR_SUB_EQ"), @vectors.thm("MATRIX_VECTOR_MUL_LID")]))
  let t1206 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_SUB_RDISTRIB")]))
  let t1208 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("HOMOGENEOUS_LINEAR_EQUATIONS_DET"))])), t1206), t1207)
  thm_store.set("EIGENVALUES_CHARACTERISTIC_ALT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ c : Real, (∃ v : Cart[Real, N], !(v == vec(0)) && matrix_vector_mul(A, v) == op_pct(c, v)) == (det(A - op_pct_pct(c, mat(1))) == real_of_num(0))"), t1208))
}

///|
/// EIGENVALUES_CHARACTERISTIC
fn step_103() -> Unit raise {
  let t1211 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t1210 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @real.thm("REAL_POW_EQ_0")]))
  let t1209 = @simp.asm_rewrite_tac(@list.List([thm_store.get("EIGENVALUES_CHARACTERISTIC_ALT"), thm_store.get("DET_NEG")]))
  let t1212 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_NEG_SUB"))])), t1209), t1210), t1211)
  thm_store.set("EIGENVALUES_CHARACTERISTIC", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ c : Real, (∃ v : Cart[Real, N], !(v == vec(0)) && matrix_vector_mul(A, v) == op_pct(c, v)) == (det(op_pct_pct(c, mat(1)) - A) == real_of_num(0))"), t1212))
}

///|
/// INVERTIBLE_EIGENVALUES
fn step_104() -> Unit raise {
  let t1216 = @simp.rewrite_tac(@list.List([@theorems.thm("FORALL_UNWIND_THM2"), @vectors.thm("MATRIX_CMUL_LZERO"), @vectors.thm("MATRIX_SUB_RZERO")]))
  let t1215 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))]))
  let t1214 = @simp.rewrite_tac(@list.List([thm_store.get("EIGENVALUES_CHARACTERISTIC_ALT"), thm_store.get("INVERTIBLE_DET_NZ")]))
  let t1213 = @simp.once_rewrite_tac(@list.List([@theorems.thm("CONJ_SYM")]))
  let t1217 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.thm("LEFT_FORALL_IMP_THM")]))), t1213), t1214), t1215), t1216)
  thm_store.set("INVERTIBLE_EIGENVALUES", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], invertible(A) == (∀ c : Real, ∀ v : Cart[Real, N], matrix_vector_mul(A, v) == op_pct(c, v) && !(v == vec(0)) → !(c == real_of_num(0)))"), t1217))
}

///|
/// CHARACTERISTIC_POLYNOMIAL
fn step_105() -> Unit raise {
  let t1380 = @simp.simp_tac(@list.List([]))
  let t1381 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IMAGE"), @sets.thm("SUBSET_REFL")])), t1380])
  let t1376 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t1379 = @tactics.first_x_assum(fn(x1378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1373 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1374 = @tactics.mp_tac(x1373)
      fn(x1375 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1374(x1375)
      }
    })(((x1377 : @kernel.Thm) => @bool.spec(t1376, x1377))(x1378))
  })
  let t1372 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @iterate.thm("SUM_LMUL")]))
  let t1371 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1370 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t1369 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t1368 = @tactics.disch_then(fn(x1365 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1366 = @tactics.subst1_tac(x1365)
    fn(x1367 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1366(x1367)
    }
  })
  let t1364 = @simp.simp_tac(@list.List([@permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t1358 = @drule.part_match(fn(x1357 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x1357))
  }, @iterate.thm("SUM_SWAP"))
  let t1353 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("SUM_RMUL"))]))
  let t1382 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)")), t1353), fn(x1363 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1362 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1360 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x1359 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x1354 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s1355 = @tactics.mp_tac(x1354)
            fn(x1356 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s1355(x1356)
            }
          })(t1358(x1359))
        })(@kernel.rand(x1360))
      })((fn(x1361 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x1361.1
      })(x1362))
    })(x1363)(x1363)
  }), t1364), t1368), t1369), t1370), t1371), @tactics.disch_tac), t1372), @tactics.ap_term_tac), t1379), @tactics.ants_tac), t1381)
  let t1350 = @meson.asm_meson_tac(@list.List([]))
  let t1349 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @trivia.thm("I_THM")]))
  let t1346 = @simp.gen_rewrite_rule(fn(x1343 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1344 = @equal.rand_conv(x1343)
    fn(x1345 : @kernel.Term) -> @kernel.Thm raise {
      s1344(x1345)
    }
  }, @list.List([@class.thm("FUN_EQ_THM")]))
  let t1348 = @tactics.first_x_assum(fn(x1347 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1340 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1341 = @tactics.mp_tac(x1340)
      fn(x1342 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1341(x1342)
      }
    })(t1346(x1347))
  })
  let t1337 = @simp.gen_rewrite_rule(fn(x1336 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1336
  }, @list.List([@permutations.thm("permutes")]))
  let t1339 = @tactics.first_x_assum(fn(x1338 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1334 = @tactics.mp_tac(x1333)
      fn(x1335 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1334(x1335)
      }
    })(t1337(x1338))
  })
  let t1332 = @simp.simp_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t1331 = @list.List([@meson.asm_meson_tac(@list.List([@permutations.thm("PERMUTES_IMAGE"), @sets.thm("SUBSET_REFL")])), @tactics.all_tac])
  let t1327 = @term_syntax.parse_term("(p : (Num) -> Num)")
  let t1330 = @tactics.first_x_assum(fn(x1329 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1324 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1325 = @tactics.mp_tac(x1324)
      fn(x1326 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1325(x1326)
      }
    })(((x1328 : @kernel.Thm) => @bool.spec(t1327, x1328))(x1329))
  })
  let t1323 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_DELETE")]))
  let t1322 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t1351 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ_0")), t1322), t1323), @tactics.strip_tac), t1330), @tactics.ants_tac), t1331), @class.cond_cases_tac), t1332), t1339), t1348), t1349), t1350)
  let t1321 = @simp.simp_tac(@list.List([@sets.thm("IMAGE_I"), @sets.thm("SUBSET_REFL"), @permutations.thm("SIGN_I"), @trivia.thm("I_THM"), @realax.thm("REAL_MUL_LID")]))
  let t1318 = @term_syntax.parse_term("(I : (Num) -> Num)")
  let t1352 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x1320 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1315 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1316 = @tactics.mp_tac(x1315)
      fn(x1317 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1316(x1317)
      }
    })(((x1319 : @kernel.Thm) => @bool.spec(t1318, x1319))(x1320))
  }), t1321), t1351])
  let t1314 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(k : Real) == real_of_num(1) && (s' : Real) == real_of_num(0) → s' == (s : Real) - k → s == real_of_num(1)")))
  let t1313 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @permutations.thm("PERMUTES_I"), @permutations.thm("FINITE_PERMUTATIONS"), @iterate.thm("FINITE_NUMSEG")]))
  let t1311 = @term_syntax.parse_term("(I : (Num) -> Num)")
  let t1312 = @term_syntax.parse_term("{(p : (Num) -> Num) | permutes(p, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))}")
  let t1383 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(p : (Num) -> Num) => sign(p) * (a : ((Num) -> Num, Num) -> Real)(p, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))"), t1312, t1311]), @iterate.thm("SUM_DELETE"))), t1313), t1314), @tactics.conj_tac), t1352), t1382])
  let t1310 = @simp.rewrite_tac(@list.List([]))
  let t1309 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => sum({(p : (Num) -> Num) | permutes(p, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))}, (p : (Num) -> Num) => sign(p) * (a : ((Num) -> Num, Num) -> Real)(p, i))"))
  let t1306 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : ((Num) -> Num, Num) -> Real)"))
  let t1305 = @simp.rewrite_tac(@list.List([@class.thm("SKOLEM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t1304 = @simp.gen_rewrite_tac(fn(x1303 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1297 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1298 = @equal.land_conv(x1297)
      fn(x1299 : @kernel.Term) -> @kernel.Thm raise {
        s1298(x1299)
      }
    })((fn(x1300 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1301 = @equal.binder_conv(x1300)
      fn(x1302 : @kernel.Term) -> @kernel.Thm raise {
        s1301(x1302)
      }
    })(x1303))
  }, @list.List([@class.thm("RIGHT_IMP_EXISTS_THM")]))
  let t1296 = @simp.rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t1292 = @term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))")
  let t1295 = @tactics.disch_then(fn(x1294 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1289 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1290 = @tactics.mp_tac(x1289)
      fn(x1291 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1290(x1291)
      }
    })(((x1293 : @kernel.Thm) => @bool.spec(t1292, x1293))(x1294))
  })
  let t1307 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1286 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1287 = @equal.land_conv(x1286)
    fn(x1288 : @kernel.Term) -> @kernel.Thm raise {
      s1287(x1288)
    }
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")])), t1295), t1296), t1304), t1305), t1306), @tactics.disch_tac)
  let t1283 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LID"), @real.thm("REAL_MUL_AC")]))
  let t1282 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ_NUMSEG"))
  let t1279 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(i : Num) <= (n : Num) → !(i == SUC(n))"))]))
  let t1280 = @tactics.then_tac(@simp.simp_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID")])), t1279)
  let t1278 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @real.thm("REAL_POW_ADD"), @real.thm("REAL_POW_1"), @realax.thm("REAL_ADD_LID")]))
  let t1277 = @simp.rewrite_tac(@list.List([@arith.thm("ADD1"), @iterate.thm("SUM_OFFSET"), @int.arith_rule(@term_syntax.parse_term("!((i : Num) + 1 == 0)")), @arith.thm("ADD_SUB")]))
  let t1281 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@iterate.thm("SUM_CLAUSES_LEFT"), @int.arith_rule(@term_syntax.parse_term("0 <= SUC((n : Num))"))])), t1277), t1278), t1280])
  let t1276 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_RDISTRIB"), @iterate.thm("SUM_SUB_NUMSEG")]))
  let t1275 = @list.List([@meson.asm_meson_tac(@list.List([@arith.thm("LE_REFL")])), @tactics.all_tac])
  let t1274 = @simp.asm_rewrite_tac(@list.List([@nums.thm("NOT_SUC"), @arith.thm("LE"), @arith.thm("SUC_SUB1"), @real.thm("REAL_SUB_RZERO")]))
  let t1273 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => (if i == 0 { real_of_num(0) } else { (a : (Num) -> Real)(i - 1) }) - (if i == SUC((n : Num)) { real_of_num(0) } else { op_dollar(op_dollar((A : Cart[Cart[Real, N], N]), SUC(n)), SUC(n)) * a(i) })"))
  let t1272 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("SUM_RMUL"))]))
  let t1271 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_LDISTRIB"), @realarith.thm("REAL_MUL_RID")]))
  let t1267 = @simp.rewrite_tac(@list.List([]))
  let t1266 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ_NUMSEG"))
  let t1268 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_ADD_RID"), @equal.gsym(@iterate.thm("SUM_RMUL"))])), @tactics.gen_tac), t1266), t1267), @calc_rat.real_arith_tac)
  let t1265 = @simp.asm_rewrite_tac(@list.List([]))
  let t1261 = @term_syntax.parse_term("SUC((n : Num))")
  let t1264 = @tactics.first_x_assum(fn(x1263 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1259 = @tactics.mp_tac(x1258)
      fn(x1260 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1259(x1260)
      }
    })(((x1262 : @kernel.Thm) => @bool.spec(t1261, x1262))(x1263))
  })
  let t1269 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.rewrite_tac(@list.List([]))), t1264), t1265), @int.asm_arith_tac), t1268])
  let t1257 = @simp.simp_tac(@list.List([@iterate.thm("SUM_CLAUSES_NUMSEG"), @arith.thm("LE_0"), @int.arith_rule(@term_syntax.parse_term("!(SUC((n : Num)) <= n)"))]))
  let t1270 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if i <= (n : Num) { -op_dollar(op_dollar((A : Cart[Cart[Real, N], N]), SUC(n)), (p : (Num) -> Num)(SUC(n))) * (a : (Num) -> Real)(i) } else { real_of_num(0) }")), t1257), @tactics.conj_tac), t1269)])
  let t1256 = @simp.asm_rewrite_tac(@list.List([]))
  let t1255 = @class.asm_cases_tac(@term_syntax.parse_term("(p : (Num) -> Num)(SUC((n : Num))) == SUC(n)"))
  let t1254 = @simp.asm_simp_tac(@list.List([@vectors.thm("MAT_COMPONENT")]))
  let t1253 = @simp.asm_rewrite_tac(@list.List([]))
  let t1249 = @term_syntax.parse_term("SUC((n : Num))")
  let t1252 = @tactics.disch_then(fn(x1251 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1246 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1247 = @tactics.mp_tac(x1246)
      fn(x1248 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1247(x1248)
      }
    })(((x1250 : @kernel.Thm) => @bool.spec(t1249, x1250))(x1251))
  })
  let t1245 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @iterate.thm("IN_NUMSEG")]))
  let t1242 = @simp.gen_rewrite_rule(fn(x1241 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1241
  }, @list.List([@sets.thm("SUBSET")]))
  let t1244 = @tactics.first_x_assum(fn(x1243 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1238 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1239 = @tactics.mp_tac(x1238)
      fn(x1240 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1239(x1240)
      }
    })(t1242(x1243))
  })
  let t1237 = @tactics.assume_tac(@int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))")))
  let t1236 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_SUB_COMPONENT"), @vectors.thm("MATRIX_CMUL_COMPONENT")]))
  let t1235 = @simp.asm_rewrite_tac(@list.List([]))
  let t1234 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(a : (Num) -> Real)"))(@tactics.strip_assume_tac))
  let t1233 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) <= (N : Num) → n <= N"))]))
  let t1284 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_x_assum(fn(x1232 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1225 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1226 = @tactics.mp_tac(x1225)
      fn(x1227 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1226(x1227)
      }
    })(((x1231 : @kernel.Thm) => @lib.check(fn(x1230 : @kernel.Thm) -> Bool {
      (fn(x1228 : @kernel.Term) -> Bool {
        @basics.is_imp(x1228)
      })((fn(x1229 : @kernel.Thm) -> @kernel.Term {
        @kernel.concl(x1229)
      })(x1230))
    }, x1231))(x1232))
  })), t1233), t1234), t1235), t1236), t1237), t1244), t1245), t1252), t1253), @tactics.strip_tac), t1254), t1255), t1256), t1270), t1271), t1272), t1273), t1274), @tactics.conj_tac), t1275), t1276), @tactics.gen_tac), @tactics.binop_tac), t1281), t1282), t1283)
  let t1224 = @simp.simp_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_LID"), @int.arith_rule(@term_syntax.parse_term("1 <= (i : Num) → !(i <= 0)")), @iterate.thm("SUM_CLAUSES_NUMSEG")]))
  let t1285 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if i == 0 { real_of_num(1) } else { real_of_num(0) }")), t1224), t1284])
  let t1223 = @simp.rewrite_tac(@list.List([@arith.thm("LE_0"), @calc_num.thm("ARITH_EQ"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t1222 = @simp.rewrite_tac(@list.List([@products.thm("PRODUCT_CLAUSES_NUMSEG")]))
  let t1308 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM")]))), @tactics.disch_tac), @nums.induct_tac), t1222), t1223), t1285), t1307])
  let t1221 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : (Num) -> Num, ∀ n : Num, (SUBSET : ((Num) -> Bool, (Num) -> Bool) -> Bool)((IMAGE : ((Num) -> Num, (Num) -> Bool, Num) -> Bool)(p, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) && n <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (∃ a : (Num) -> Real, a(n) == (if (∀ i : Num, 1 <= i && i <= n → p(i) == i) { real_of_num(1) } else { real_of_num(0) }) && (∀ x : Real, (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, n), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(x, (mat : (Num) -> Cart[Cart[Real, N], N])(1)) - (A : Cart[Cart[Real, N], N]), i), p(i))) == (sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(0, n), (i : Num) => a(i) * pow(x, i))))"), fn(x1218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1219 = @tactics.mp_tac(x1218)
    fn(x1220 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1219(x1220)
    }
  })
  let t1384 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("det")]))), t1221), t1308), t1309), t1310), @tactics.conj_tac), t1383)
  thm_store.set("CHARACTERISTIC_POLYNOMIAL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∃ a : (Num) -> Real, a((dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == real_of_num(1) && (∀ x : Real, (det : (Cart[Cart[Real, N], N]) -> Real)((op_pct_pct : (Real, Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(x, (mat : (Num) -> Cart[Cart[Real, N], N])(1)) - A) == (sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(0, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => a(i) * pow(x, i)))"), t1384))
}

///|
/// FINITE_EIGENVALUES
fn step_106() -> Unit raise {
  let t1389 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @arith.thm("LE_0"), @arith.thm("LE_REFL")]))
  let t1388 = @tactics.exists_tac(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"))
  let t1387 = @simp.rewrite_tac(@list.List([@iterate.thm("REAL_POLYFUN_FINITE_ROOTS")]))
  let t1386 = @simp.asm_rewrite_tac(@list.List([]))
  let t1385 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), thm_store.get("CHARACTERISTIC_POLYNOMIAL")))
  let t1390 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("EIGENVALUES_CHARACTERISTIC")]))), t1385), @tactics.strip_tac), t1386), t1387), t1388), t1389), @calc_rat.real_arith_tac)
  thm_store.set("FINITE_EIGENVALUES", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], FINITE({(c : Real) | ∃ v : Cart[Real, N], !(v == vec(0)) && matrix_vector_mul(A, v) == op_pct(c, v)})"), t1390))
}

///|
/// GRASSMANN_PLUCKER_2
fn step_107() -> Unit raise {
  let t1391 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DET_2"), @vectors.thm("VECTOR_2")])), @calc_rat.real_arith_tac)
  thm_store.set("GRASSMANN_PLUCKER_2", @tactics.prove(@term_syntax.parse_term("∀ x1 : Cart[Real, 2], ∀ x2 : Cart[Real, 2], ∀ y1 : Cart[Real, 2], ∀ y2 : Cart[Real, 2], det(vector([x1, x2])) * det(vector([y1, y2])) == det(vector([y1, x2])) * det(vector([x1, y2])) + det(vector([y2, x2])) * det(vector([y1, x1]))"), t1391))
}

///|
/// GRASSMANN_PLUCKER_3
fn step_108() -> Unit raise {
  let t1392 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DET_3"), @vectors.thm("VECTOR_3")])), @calc_rat.real_arith_tac)
  thm_store.set("GRASSMANN_PLUCKER_3", @tactics.prove(@term_syntax.parse_term("∀ x1 : Cart[Real, 3], ∀ x2 : Cart[Real, 3], ∀ x3 : Cart[Real, 3], ∀ y1 : Cart[Real, 3], ∀ y2 : Cart[Real, 3], ∀ y3 : Cart[Real, 3], det(vector([x1, x2, x3])) * det(vector([y1, y2, y3])) == det(vector([y1, x2, x3])) * det(vector([x1, y2, y3])) + (det(vector([y2, x2, x3])) * det(vector([y1, x1, y3])) + det(vector([y3, x2, x3])) * det(vector([y1, y2, x1])))"), t1392))
}

///|
/// GRASSMANN_PLUCKER_4
fn step_109() -> Unit raise {
  let t1393 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DET_4"), @vectors.thm("VECTOR_4")])), @calc_rat.real_arith_tac)
  thm_store.set("GRASSMANN_PLUCKER_4", @tactics.prove(@term_syntax.parse_term("∀ x1 : Cart[Real, 4], ∀ x2 : Cart[Real, 4], ∀ x3 : Cart[Real, 4], ∀ x4 : Cart[Real, 4], ∀ y1 : Cart[Real, 4], ∀ y2 : Cart[Real, 4], ∀ y3 : Cart[Real, 4], ∀ y4 : Cart[Real, 4], det(vector([x1, x2, x3, x4])) * det(vector([y1, y2, y3, y4])) == det(vector([y1, x2, x3, x4])) * det(vector([x1, y2, y3, y4])) + (det(vector([y2, x2, x3, x4])) * det(vector([y1, x1, y3, y4])) + (det(vector([y3, x2, x3, x4])) * det(vector([y1, y2, x1, y4])) + det(vector([y4, x2, x3, x4])) * det(vector([y1, y2, y3, x1]))))"), t1393))
}

///|
/// INTEGER_PRODUCT
fn step_110() -> Unit raise {
  let t1395 = @simp.asm_rewrite_tac(@list.List([@floor.thm("INTEGER_CLOSED")]))
  let t1394 = @tactics.match_mp_tac(@products.thm("PRODUCT_CLOSED"))
  let t1396 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1394), t1395)
  thm_store.set("INTEGER_PRODUCT", @tactics.prove(@term_syntax.parse_term("∀ f : (_) -> Real, ∀ s : (_) -> Bool, (∀ x : _, IN(x, s) → integer(f(x))) → integer(product(s, f))"), t1396))
}

///|
/// INTEGER_SIGN
fn step_111() -> Unit raise {
  let t1397 = @simp.simp_tac(@list.List([@permutations.thm("sign"), @class.thm("COND_RAND"), @floor.thm("INTEGER_CLOSED"), @class.thm("COND_ID")]))
  thm_store.set("INTEGER_SIGN", @tactics.prove(@term_syntax.parse_term("∀ p : (_) -> _, integer(sign(p))"), t1397))
}

///|
/// INTEGER_DET
fn step_112() -> Unit raise {
  let t1408 = @meson.asm_meson_tac(@list.List([@iterate.thm("IN_NUMSEG"), @permutations.thm("permutes")]))
  let t1407 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1406 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1405 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1404 = @tactics.match_mp_tac(thm_store.get("INTEGER_PRODUCT"))
  let t1403 = @simp.rewrite_tac(@list.List([thm_store.get("INTEGER_SIGN")]))
  let t1402 = @tactics.match_mp_tac(@floor.thm("INTEGER_MUL"))
  let t1401 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1400 = @tactics.x_gen_tac(@term_syntax.parse_term("(p : (Num) -> Num)"))
  let t1399 = @tactics.match_mp_tac(@floor.thm("INTEGER_SUM"))
  let t1398 = @simp.rewrite_tac(@list.List([thm_store.get("det")]))
  let t1409 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1398), t1399), t1400), t1401), @tactics.disch_tac), t1402), t1403), t1404), t1405), t1406), t1407), t1408)
  thm_store.set("INTEGER_DET", @tactics.prove(@term_syntax.parse_term("∀ M : Cart[Cart[Real, N], N], (∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → integer((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(M, i), j))) → integer((det : (Cart[Cart[Real, N], N]) -> Real)(M))"), t1409))
}

///|
/// diagonal_matrix
fn step_113() -> Unit raise {
  thm_store.set("diagonal_matrix", @pair.new_definition(@term_syntax.parse_term("(diagonal_matrix : (Cart[Cart[Real, N], M]) -> Bool)((A : Cart[Cart[Real, N], M])) == (∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(i == j) → (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], M], Num) -> Cart[Real, N])(A, i), j) == real_of_num(0))")))
}

///|
/// DIAGONAL_MATRIX
fn step_114() -> Unit raise {
  let t1410 = @meson.meson_tac(@list.List([]))
  let t1411 = @tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), thm_store.get("diagonal_matrix")])), t1410)
  thm_store.set("DIAGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], diagonal_matrix(A) == (A == lambda((i : Num) => lambda((j : Num) => if i == j { op_dollar(op_dollar(A, i), j) } else { real_of_num(0) })))"), t1411))
}

///|
/// DIAGONAL_MATRIX_MAT
fn step_115() -> Unit raise {
  let t1412 = @simp.simp_tac(@list.List([@vectors.thm("mat"), thm_store.get("diagonal_matrix"), @cart.thm("LAMBDA_BETA")]))
  thm_store.set("DIAGONAL_MATRIX_MAT", @tactics.prove(@term_syntax.parse_term("∀ m : Num, (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)((mat : (Num) -> Cart[Cart[Real, N], N])(m))"), t1412))
}

///|
/// TRANSP_DIAGONAL_MATRIX
fn step_116() -> Unit raise {
  let t1416 = @simp.asm_simp_tac(@list.List([]))
  let t1415 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t1414 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t1413 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1417 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("diagonal_matrix"), @cart.thm("CART_EQ"), @vectors.thm("TRANSP_COMPONENT")]))), @tactics.strip_tac), t1413), @tactics.strip_tac), t1414), @tactics.strip_tac), t1415), t1416)
  thm_store.set("TRANSP_DIAGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], diagonal_matrix(A) → transp(A) == A"), t1417))
}

///|
/// DIAGONAL_IMP_SYMMETRIC_MATRIX
fn step_117() -> Unit raise {
  let t1418 = @simp.rewrite_tac(@list.List([@vectors.thm("symmetric_matrix"), thm_store.get("TRANSP_DIAGONAL_MATRIX")]))
  thm_store.set("DIAGONAL_IMP_SYMMETRIC_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], diagonal_matrix(A) → symmetric_matrix(A)"), t1418))
}

///|
/// DIAGONAL_MATRIX_ADD
fn step_118() -> Unit raise {
  let t1419 = @simp.simp_tac(@list.List([thm_store.get("diagonal_matrix"), @vectors.thm("MATRIX_ADD_COMPONENT"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID")]))
  thm_store.set("DIAGONAL_MATRIX_ADD", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], ∀ B : Cart[Cart[Real, N], M], diagonal_matrix(A) && diagonal_matrix(B) → diagonal_matrix(A + B)"), t1419))
}

///|
/// DIAGONAL_MATRIX_CMUL
fn step_119() -> Unit raise {
  let t1420 = @simp.simp_tac(@list.List([thm_store.get("diagonal_matrix"), @vectors.thm("MATRIX_CMUL_COMPONENT"), @calc_int.thm("REAL_MUL_RZERO")]))
  thm_store.set("DIAGONAL_MATRIX_CMUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], ∀ c : Real, diagonal_matrix(A) → diagonal_matrix(op_pct_pct(c, A))"), t1420))
}

///|
/// MATRIX_MUL_DIAGONAL
fn step_120() -> Unit raise {
  let t1430 = @simp.simp_tac(@list.List([@iterate.thm("SUM_DELTA"), @iterate.thm("IN_NUMSEG"), @class.thm("COND_ID"), @iterate.thm("SUM_0")]))
  let t1429 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")]), @term_syntax.parse_term("(if (p : Bool) { (a : Real) } else { real_of_num(0) }) * (if (q : Bool) { (b : Real) } else { real_of_num(0) }) == (if q { if p { a * b } else { real_of_num(0) } } else { real_of_num(0) })"))]))
  let t1428 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("matrix_mul"), @cart.thm("LAMBDA_BETA")]))
  let t1425 = @simp.gen_rewrite_rule(fn(x1424 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1424
  }, @list.List([thm_store.get("DIAGONAL_MATRIX")]))
  let t1427 = @tactics.repeat_tac(@tactics.first_x_assum(fn(x1426 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1421 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1422 = @tactics.subst1_tac(x1421)
      fn(x1423 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1422(x1423)
      }
    })(t1425(x1426))
  }))
  let t1431 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1427), t1428), t1429), t1430)
  thm_store.set("MATRIX_MUL_DIAGONAL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], diagonal_matrix(A) && diagonal_matrix(B) → matrix_mul(A, B) == lambda((i : Num) => lambda((j : Num) => op_dollar(op_dollar(A, i), j) * op_dollar(op_dollar(B, i), j)))"), t1431))
}

///|
/// DIAGONAL_MATRIX_MUL_COMPONENT
fn step_121() -> Unit raise {
  let t1432 = @simp.asm_simp_tac(@list.List([thm_store.get("MATRIX_MUL_DIAGONAL"), @cart.thm("LAMBDA_BETA")]))
  thm_store.set("DIAGONAL_MATRIX_MUL_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], ∀ i : Num, ∀ j : Num, (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) && (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(B) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A, B), i), j) == (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j) * (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(B, i), j)"), t1432))
}

///|
/// DIAGONAL_MATRIX_MUL
fn step_122() -> Unit raise {
  let t1438 = @simp.simp_tac(@list.List([thm_store.get("diagonal_matrix"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t1437 = @simp.simp_tac(@list.List([thm_store.get("DIAGONAL_MATRIX_MUL_COMPONENT")]))
  let t1436 = @simp.gen_rewrite_tac(fn(x1433 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1434 = @equal.rand_conv(x1433)
    fn(x1435 : @kernel.Term) -> @kernel.Thm raise {
      s1434(x1435)
    }
  }, @list.List([thm_store.get("diagonal_matrix")]))
  let t1439 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1436), t1437), t1438)
  thm_store.set("DIAGONAL_MATRIX_MUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], diagonal_matrix(A) && diagonal_matrix(B) → diagonal_matrix(matrix_mul(A, B))"), t1439))
}

///|
/// DIAGONAL_MATRIX_MUL_EQ
fn step_123() -> Unit raise {
  let t1441 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t1440 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @iterate.thm("IN_NUMSEG"), @vectors.thm("orthogonal"), @vectors.thm("dot"), @vectors.thm("row"), @vectors.thm("column")]))
  let t1442 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("diagonal_matrix"), @vectors.thm("matrix_mul"), @sets.thm("pairwise")])), t1440), t1441)
  thm_store.set("DIAGONAL_MATRIX_MUL_EQ", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], N], ∀ B : Cart[Cart[Real, N], M], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)((matrix_mul : (Cart[Cart[Real, M], N], Cart[Cart[Real, N], M]) -> Cart[Cart[Real, N], N])(A, B)) == (pairwise : ((Num, Num) -> Bool, (Num) -> Bool) -> Bool)((i : Num) => (j : Num) => (orthogonal : (Cart[Real, M], Cart[Real, M]) -> Bool)((row : (Num, Cart[Cart[Real, M], N]) -> Cart[Real, M])(i, A), (column : (Num, Cart[Cart[Real, N], M]) -> Cart[Real, M])(j, B)), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))"), t1442))
}

///|
/// DIAGONAL_MATRIX_INV_EXPLICIT
fn step_124() -> Unit raise {
  let t1464 = @tactics.conv_tac(@calc_rat.real_field)
  let t1463 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_EQ_0"), @calc_rat.real_ring(@term_syntax.parse_term("((a : Real) * ((b : Real) * a) == a) == (b * a == real_of_num(1) || a == real_of_num(0))"))]))
  let t1462 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_INV_0"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t1461 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t1460 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1459 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1458 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA")]))
  let t1457 = @tactics.disch_then(fn(x1454 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1455 = @tactics.subst1_tac(x1454)
    fn(x1456 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1455(x1456)
    }
  })
  let t1453 = @simp.asm_rewrite_tac(@list.List([]))
  let t1452 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"), thm_store.get("DIAGONAL_MATRIX")))
  let t1450 = @simp.asm_simp_tac(@list.List([thm_store.get("DIAGONAL_MATRIX_MUL_COMPONENT"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("TRANSP_COMPONENT"), thm_store.get("DIAGONAL_MATRIX_MUL")]))
  let t1449 = @simp.asm_simp_tac(@list.List([thm_store.get("diagonal_matrix"), @cart.thm("LAMBDA_BETA"), @realax.thm("REAL_INV_0")]))
  let t1451 = @list.List([@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("diagonal_matrix")]))), t1449), t1450])
  let t1448 = @tactics.subgoal_then(@term_syntax.parse_term("(diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => inv((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), i), j)))))"), fn(x1445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1446 = @tactics.assume_tac(x1445)
    fn(x1447 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1446(x1447)
    }
  })
  let t1444 = @simp.rewrite_tac(@list.List([@vectors.thm("symmetric_matrix")]))
  let t1443 = @tactics.match_mp_tac(@vectors.thm("MATRIX_INV_UNIQUE_STRONG"))
  let t1465 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1443), t1444), t1448), t1451), t1452), t1453), t1457), t1458), t1459), t1460), @tactics.strip_tac), t1461), @tactics.strip_tac), @class.cond_cases_tac), t1462), t1463), t1464)
  thm_store.set("DIAGONAL_MATRIX_INV_EXPLICIT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], diagonal_matrix(A) → matrix_inv(A) == lambda((i : Num) => lambda((j : Num) => inv(op_dollar(op_dollar(A, i), j))))"), t1465))
}

///|
/// DIAGONAL_MATRIX_INV_COMPONENT
fn step_125() -> Unit raise {
  let t1466 = @simp.asm_simp_tac(@list.List([thm_store.get("DIAGONAL_MATRIX_INV_EXPLICIT"), @cart.thm("LAMBDA_BETA")]))
  thm_store.set("DIAGONAL_MATRIX_INV_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, ∀ j : Num, (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((matrix_inv : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A), i), j) == inv((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j))"), t1466))
}

///|
/// DIAGONAL_MATRIX_INV
fn step_126() -> Unit raise {
  let t1483 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_INV_0")]))
  let t1482 = @simp.simp_tac(@list.List([thm_store.get("diagonal_matrix"), @cart.thm("LAMBDA_BETA")]))
  let t1481 = @tactics.pop_assum(fn(x1478 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1479 = @tactics.mp_tac(x1478)
    fn(x1480 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1479(x1480)
    }
  })
  let t1475 = @drule.match_mp(thm_store.get("DIAGONAL_MATRIX_INV_EXPLICIT"))
  let t1477 = @tactics.first_assum(fn(x1476 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1472 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1473 = @tactics.subst1_tac(x1472)
      fn(x1474 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1473(x1474)
      }
    })(t1475(x1476))
  })
  let t1470 = @meson.meson_tac(@list.List([@vectors.thm("MATRIX_INV_INV")]))
  let t1471 = @list.List([@tactics.repeat_tac(@tactics.strip_tac), t1470])
  let t1484 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], diagonal_matrix(A) → diagonal_matrix(matrix_inv(A))"), fn(x1467 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1468 = @tactics.mp_tac(x1467)
    fn(x1469 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1468(x1469)
    }
  }), t1471), t1477), t1481), t1482), t1483)
  thm_store.set("DIAGONAL_MATRIX_INV", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], diagonal_matrix(matrix_inv(A)) == diagonal_matrix(A)"), t1484))
}

///|
/// DET_DIAGONAL
fn step_127() -> Unit raise {
  let t1490 = @meson.asm_meson_tac(@list.List([@arith.thm("LT_REFL")]))
  let t1489 = @simp.asm_rewrite_tac(@list.List([]))
  let t1488 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t1487 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1486 = @tactics.match_mp_tac(thm_store.get("DET_LOWERTRIANGULAR"))
  let t1485 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1491 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("diagonal_matrix")])), t1485), t1486), t1487), t1488), t1489), t1490)
  thm_store.set("DET_DIAGONAL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) → (det : (Cart[Cart[Real, N], N]) -> Real)(A) == (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i))"), t1491))
}

///|
/// INVERTIBLE_DIAGONAL_MATRIX
fn step_128() -> Unit raise {
  let t1493 = @meson.meson_tac(@list.List([]))
  let t1492 = @simp.simp_tac(@list.List([@products.thm("PRODUCT_EQ_0"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t1494 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("INVERTIBLE_DET_NZ"), thm_store.get("DET_DIAGONAL")])), t1492), t1493)
  thm_store.set("INVERTIBLE_DIAGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ D : Cart[Cart[Real, N], N], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(D) → (invertible : (Cart[Cart[Real, N], N]) -> Bool)(D) == (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → !((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(D, i), i) == real_of_num(0)))"), t1494))
}

///|
/// COMMUTING_WITH_DIAGONAL_MATRIX
fn step_129() -> Unit raise {
  let t1504 = @meson.meson_tac(@list.List([]))
  let t1503 = @simp.simp_tac(@list.List([@iterate.thm("SUM_DELTA"), @iterate.thm("IN_NUMSEG"), @real.thm("REAL_EQ_MUL_RCANCEL")]))
  let t1502 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_MUL_SYM")]), @term_syntax.parse_term("(if (a : _) == (b : _) { (x : Real) } else { real_of_num(0) }) * (y : Real) == (if b == a { x * y } else { real_of_num(0) }) && y * (if a == b { x } else { real_of_num(0) }) == (if a == b { x * y } else { real_of_num(0) })"))]))
  let t1501 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("matrix_mul"), @cart.thm("LAMBDA_BETA")]))
  let t1498 = @simp.rewrite_rule(@list.List([thm_store.get("DIAGONAL_MATRIX")]))
  let t1500 = @tactics.first_assum(fn(x1499 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1495 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1496 = @tactics.subst1_tac(x1495)
      fn(x1497 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1496(x1497)
      }
    })(t1498(x1499))
  })
  let t1505 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1500), t1501), t1502), t1503), t1504)
  thm_store.set("COMMUTING_WITH_DIAGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ D : Cart[Cart[Real, N], N], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(D) → ((matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A, D) == (matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(D, A)) == (∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j) == real_of_num(0) || (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(D, i), i) == (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(D, j), j))"), t1505))
}

///|
/// RANK_DIAGONAL_MATRIX
fn step_130() -> Unit raise {
  let t1578 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_INJ_EQ")]))
  let t1577 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ")]))
  let t1576 = @simp.simp_tac(@list.List([@sets.thm("FINITE_RESTRICT"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("IN_ELIM_THM"), @iterate.thm("IN_NUMSEG")]))
  let t1575 = @tactics.match_mp_tac(@sets.thm("CARD_IMAGE_INJ"))
  let t1574 = @simp.gen_rewrite_tac(fn(x1573 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1567 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1568 = @equal.land_conv(x1567)
      fn(x1569 : @kernel.Term) -> @kernel.Thm raise {
        s1568(x1569)
      }
    })((fn(x1570 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1571 = @equal.rand_conv(x1570)
      fn(x1572 : @kernel.Term) -> @kernel.Thm raise {
        s1571(x1572)
      }
    })(x1573))
  }, @list.List([@sets.thm("SIMPLE_IMAGE_GEN")]))
  let t1565 = @tactics.disch_then(fn(x1562 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1563 = @tactics.subst1_tac(x1562)
    fn(x1564 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1563(x1564)
    }
  })
  let t1561 = @sets.set_tac(@list.List([]))
  let t1560 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t1566 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@vectors.thm("INDEPENDENT_MONO")))(@vectors.thm("INDEPENDENT_STDBASIS"))), t1560), t1561), t1565])
  let t1554 = @drule.part_match(fn(x1553 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x1553))
  }, @vectors.thm("DIM_EQ_CARD"))
  let t1548 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1547 = @tactics.match_mp_tac(@vectors.thm("SPAN_SUPERSET"))
  let t1546 = @tactics.match_mp_tac(@vectors.thm("SPAN_MUL"))
  let t1544 = @list.List([@simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @realax.thm("REAL_MUL_LINV"), @vectors.thm("VECTOR_MUL_LID")])), @tactics.all_tac])
  let t1545 = @list.List([@tactics.all_tac, @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])((i : Num)) == (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(inv((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), i), i)), (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i), (basis : (Num) -> Cart[Real, N])(i)))"), fn(x1539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1539
    @simp.gen_rewrite_tac(fn(x1541 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1542 = @equal.land_conv(x1541)
      fn(x1543 : @kernel.Term) -> @kernel.Thm raise {
        s1542(x1543)
      }
    }, @list.List([th]))
  }), t1544)])
  let t1538 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1537 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC"), @sets.thm("SUBSET"), @iterate.thm("IN_NUMSEG")]))
  let t1536 = @simp.rewrite_tac(@list.List([@vectors.thm("SUBSPACE_SPAN")]))
  let t1535 = @tactics.match_mp_tac(@vectors.thm("SPAN_SUBSET_SUBSPACE"))
  let t1534 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("SUBSET_ANTISYM_EQ"))]))
  let t1549 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("SPAN_EQ_DIM")), t1534), @tactics.conj_tac), t1535), t1536), t1537), t1538), @tactics.strip_tac), t1545), t1546), t1547), t1548), @tactics.all_tac])
  let t1532 = @term_syntax.parse_term("(dim : ((Cart[Real, N]) -> Bool) -> Num)({(basis : (Num) -> Cart[Real, N])((i : Num)) | (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) && !((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), i), i) == real_of_num(0))})")
  let t1533 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t1532)
  let t1530 = @sets.set_tac(@list.List([]))
  let t1529 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @sets.thm("IN_ELIM_THM"), @vectors.thm("BASIS_NONZERO"), @iterate.thm("IN_NUMSEG")]))
  let t1527 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t1528 = @list.List([@sets.set_tac(@list.List([])), t1527])
  let t1526 = @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET((t : (_) -> Bool), (s : (_) -> Bool)) && (∀ x : _, IN(x, s) → !IN(x, t) → x == (a : _)) → INSERT(a, s) == INSERT(a, t)")))
  let t1531 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([@vectors.thm("DIM_INSERT_0")]), @term_syntax.parse_term("INSERT(vec(0), (s : (Cart[Real, N]) -> Bool)) == INSERT(vec(0), (t : (Cart[Real, N]) -> Bool)) → dim(s) == dim(t)"))), t1526), @tactics.conj_tac), t1528), t1529), t1530), @tactics.all_tac])
  let t1524 = @term_syntax.parse_term("(dim : ((Cart[Real, N]) -> Bool) -> Num)({(op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), i), i), (basis : (Num) -> Cart[Real, N])(i)) | i : Num | (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) && !((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i) == real_of_num(0))})")
  let t1525 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t1524)
  let t1522 = @meson.meson_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO")]))
  let t1521 = @simp.simp_tac(@list.List([@iterate.thm("SUM_DELTA"), @iterate.thm("IN_NUMSEG"), @vectors.thm("BASIS_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t1520 = @simp.once_rewrite_tac(@list.List([@meson.meson(@list.List([@calc_int.thm("REAL_MUL_LZERO")]), @term_syntax.parse_term("(if (i : _) == (j : _) { (a : Real) } else { real_of_num(0) }) * (b : Real) == (if j == i { a * b } else { real_of_num(0) })"))]))
  let t1519 = @simp.simp_tac(@list.List([@vectors.thm("matrix_vector_mul"), @cart.thm("LAMBDA_BETA"), @iterate.thm("IN_NUMSEG"), @cart.thm("CART_EQ")]))
  let t1516 = @simp.gen_rewrite_rule(fn(x1515 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1515
  }, @list.List([thm_store.get("DIAGONAL_MATRIX")]))
  let t1518 = @tactics.first_assum(fn(x1517 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1512 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1513 = @tactics.subst1_tac(x1512)
      fn(x1514 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1513(x1514)
      }
    })(t1516(x1517))
  })
  let t1523 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, IN(x, (s : (_) -> Bool)) → (f : (_) -> _)(x) == (g : (_) -> _)(x)) → IMAGE(f, s) == {g((x : _)) | IN(x, s)}")))), t1518), t1519), t1520), t1521), t1522), @tactics.all_tac])
  let t1510 = @term_syntax.parse_term("(dim : ((Cart[Real, N]) -> Bool) -> Num)({(op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], N]), (i : Num)), i), (basis : (Num) -> Cart[Real, N])(i)) | (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))})")
  let t1511 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t1510)
  let t1508 = @equal.gsym(@sets.thm("IMAGE_o"))
  let t1509 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("IN_NUMSEG")), @sets.thm("SIMPLE_IMAGE"), t1508, @trivia.thm("o_DEF")]))
  let t1507 = @simp.simp_tac(@list.List([@equal.gsym(@vectors.thm("SPAN_LINEAR_IMAGE")), @vectors.thm("MATRIX_VECTOR_MUL_LINEAR"), @vectors.thm("DIM_SPAN")]))
  let t1506 = @simp.rewrite_tac(@list.List([@vectors.thm("RANK_DIM_IM"), @equal.gsym(@vectors.thm("SPAN_STDBASIS"))]))
  let t1579 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1506), t1507), t1509), t1511), @tactics.conj_tac), t1523), t1525), @tactics.conj_tac), t1531), t1533), @tactics.conj_tac), t1549), fn(x1559 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1558 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1556 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x1555 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x1550 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s1551 = @tactics.mp_tac(x1550)
            fn(x1552 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s1551(x1552)
            }
          })(t1554(x1555))
        })(@equal.lhand(x1556))
      })((fn(x1557 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x1557.1
      })(x1558))
    })(x1559)(x1559)
  }), @tactics.ants_tac), t1566), t1574), t1575), t1576), t1577), t1578)
  thm_store.set("RANK_DIAGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) → (rank : (Cart[Cart[Real, N], N]) -> Num)(A) == (CARD : ((Num) -> Bool) -> Num)({(i : Num) | (IN : (Num, (Num) -> Bool) -> Bool)(i, op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) && !((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i) == real_of_num(0))})"), t1579))
}

///|
/// ONORM_DIAGONAL_MATRIX
fn step_131() -> Unit raise {
  let t1639 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")]))
  let t1635 = @term_syntax.parse_term("1")
  let t1638 = @tactics.first_x_assum(fn(x1637 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1632 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1633 = @tactics.mp_tac(x1632)
      fn(x1634 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1633(x1634)
      }
    })(((x1636 : @kernel.Thm) => @bool.spec(t1635, x1636))(x1637))
  })
  let t1640 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_MUL")])), t1638), t1639), @calc_rat.real_arith_tac)
  let t1631 = @simp.asm_simp_tac(@list.List([]))
  let t1630 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (b : Real) → x <= abs(b)")))
  let t1629 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t1628 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1627 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1626 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t1625 = @simp.simp_tac(@list.List([@iterate.thm("SUM_DELTA"), @iterate.thm("IN_NUMSEG")]))
  let t1624 = @tactics.conv_tac(@equal.once_depth_conv(@equal.sym_conv))
  let t1623 = @simp.rewrite_tac(@list.List([@class.thm("COND_RAND"), @class.thm("COND_RATOR"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t1622 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @vectors.thm("MATRIX_VECTOR_MUL_COMPONENT"), @vectors.thm("dot")]))
  let t1621 = @tactics.pop_assum(fn(x1618 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1619 = @tactics.mp_tac(x1618)
    fn(x1620 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1619(x1620)
    }
  })
  let t1617 = @tactics.first_x_assum(fn(x1616 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      @tactics.all_tac
    })(@equal.sym(x1616))
  })
  let t1612 = @simp.gen_rewrite_rule(fn(x1611 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1611
  }, @list.List([thm_store.get("DIAGONAL_MATRIX")]))
  let t1614 = @tactics.first_x_assum(fn(x1613 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1608 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1609 = @tactics.subst_all_tac(x1608)
      fn(x1610 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1609(x1610)
      }
    })(t1612(x1613))
  })
  let t1641 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("NORM_LE_COMPONENTWISE")), t1614), t1617), t1621), t1622), t1623), t1624), t1625), t1626), t1627), t1628), t1629), t1630), t1631), t1640])
  let t1606 = @term_syntax.parse_term("norm(op_pct((b : Real), (x : Cart[Real, N])))")
  let t1607 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t1606)
  let t1642 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])")), @tactics.disch_tac), t1607), @tactics.conj_tac), t1641)
  let t1605 = @simp.asm_simp_tac(@list.List([@vectors.thm("column"), @cart.thm("LAMBDA_BETA")]))
  let t1601 = @term_syntax.parse_term("(i : Num)")
  let t1604 = @tactics.disch_then(fn(x1603 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1598 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1599 = @tactics.mp_tac(x1598)
      fn(x1600 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1599(x1600)
      }
    })(((x1602 : @kernel.Thm) => @bool.spec(t1601, x1602))(x1603))
  })
  let t1595 = @drule.match_mp(@meson.meson(@list.List([@vectors.thm("COMPONENT_LE_NORM"), @realax.thm("REAL_LE_TRANS")]), @term_syntax.parse_term("norm((x : Cart[Real, _])) <= (b : Real) → (∀ i : Num, abs(op_dollar(x, i)) <= b)")))
  let t1597 = @tactics.disch_then(fn(x1596 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1592 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1593 = @tactics.mp_tac(x1592)
      fn(x1594 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1593(x1594)
      }
    })(t1595(x1596))
  })
  let t1591 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_BASIS"), @vectors.thm("MATRIX_VECTOR_MUL_BASIS")]))
  let t1587 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])((i : Num))")
  let t1590 = @tactics.first_x_assum(fn(x1589 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1584 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1585 = @tactics.mp_tac(x1584)
      fn(x1586 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1585(x1586)
      }
    })(((x1588 : @kernel.Thm) => @bool.spec(t1587, x1588))(x1589))
  })
  let t1643 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.strip_tac), t1590), t1591), t1597), t1604), t1605), t1642])
  let t1583 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t1582 = @tactics.x_gen_tac(@term_syntax.parse_term("(b : Real)"))
  let t1581 = @tactics.match_mp_tac(@sets.thm("SUP_EQ"))
  let t1580 = @simp.rewrite_tac(@list.List([@vectors.thm("onorm")]))
  let t1644 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1580), t1581), t1582), t1583), @tactics.eq_tac), @tactics.disch_tac), t1643)
  thm_store.set("ONORM_DIAGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) → (onorm : ((Cart[Real, N]) -> Cart[Real, N]) -> Real)((x : Cart[Real, N]) => (matrix_vector_mul : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Cart[Real, N])(A, x)) == sup({abs((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, (i : Num)), i)) | 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))})"), t1644))
}

///|
/// positive_semidefinite
fn step_132() -> Unit raise {
  thm_store.set("positive_semidefinite", @pair.new_definition(@term_syntax.parse_term("(positive_semidefinite : (Cart[Cart[Real, N], N]) -> Bool)((A : Cart[Cart[Real, N], N])) == (symmetric_matrix(A) && (∀ x : Cart[Real, N], real_of_num(0) <= dot(x, matrix_vector_mul(A, x))))")))
}

///|
/// POSITIVE_SEMIDEFINITE_IMP_SYMMETRIC_MATRIX
fn step_133() -> Unit raise {
  let t1645 = @simp.simp_tac(@list.List([thm_store.get("positive_semidefinite")]))
  thm_store.set("POSITIVE_SEMIDEFINITE_IMP_SYMMETRIC_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_semidefinite(A) → symmetric_matrix(A)"), t1645))
}

///|
/// POSITIVE_SEMIDEFINITE_IMP_SYMMETRIC
fn step_134() -> Unit raise {
  let t1646 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("symmetric_matrix")), thm_store.get("POSITIVE_SEMIDEFINITE_IMP_SYMMETRIC_MATRIX")]))
  thm_store.set("POSITIVE_SEMIDEFINITE_IMP_SYMMETRIC", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_semidefinite(A) → transp(A) == A"), t1646))
}

///|
/// POSITIVE_SEMIDEFINITE_ADD
fn step_135() -> Unit raise {
  let t1647 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_ADD_RDISTRIB"), @vectors.thm("DOT_RADD"), @realarith.thm("REAL_LE_ADD")]))
  let t1648 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("positive_semidefinite"), @vectors.thm("SYMMETRIC_MATRIX_ADD")])), t1647)
  thm_store.set("POSITIVE_SEMIDEFINITE_ADD", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], positive_semidefinite(A) && positive_semidefinite(B) → positive_semidefinite(A + B)"), t1648))
}

///|
/// POSITIVE_SEMIDEFINITE_CMUL
fn step_136() -> Unit raise {
  let t1649 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_LMUL"), @vectors.thm("DOT_RMUL"), @realax.thm("REAL_LE_MUL")]))
  let t1650 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("positive_semidefinite"), @vectors.thm("SYMMETRIC_MATRIX_CMUL")])), t1649)
  thm_store.set("POSITIVE_SEMIDEFINITE_CMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ A : Cart[Cart[Real, N], N], positive_semidefinite(A) && real_of_num(0) <= c → positive_semidefinite(op_pct_pct(c, A))"), t1650))
}

///|
/// POSITIVE_SEMIDEFINITE_TRANSP
fn step_137() -> Unit raise {
  let t1651 = @meson.meson_tac(@list.List([@vectors.thm("TRANSP_TRANSP")]))
  let t1652 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("positive_semidefinite"), @vectors.thm("symmetric_matrix")])), t1651)
  thm_store.set("POSITIVE_SEMIDEFINITE_TRANSP", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_semidefinite(transp(A)) == positive_semidefinite(A)"), t1652))
}

///|
/// POSITIVE_SEMIDEFINITE_COVARIANCE
fn step_138() -> Unit raise {
  let t1655 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_VECTOR_MUL_TRANSP")), @vectors.thm("DOT_POS_LE")]))
  let t1654 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_LMUL_MATRIX"))]))
  let t1653 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_VECTOR_MUL_ASSOC"))]))
  let t1656 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("positive_semidefinite"), @vectors.thm("symmetric_matrix"), @vectors.thm("MATRIX_TRANSP_MUL"), @vectors.thm("TRANSP_TRANSP")])), t1653), t1654), t1655)
  thm_store.set("POSITIVE_SEMIDEFINITE_COVARIANCE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], positive_semidefinite(matrix_mul(transp(A), A))"), t1656))
}

///|
/// POSITIVE_SEMIDEFINITE_SIMILAR
fn step_139() -> Unit raise {
  let t1662 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_LMUL_MATRIX")]))
  let t1660 = @equal.gsym(@vectors.thm("MATRIX_VECTOR_MUL_TRANSP"))
  let t1661 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_LMUL_MATRIX")), t1660]))
  let t1659 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_VECTOR_MUL_ASSOC"))]))
  let t1658 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("MATRIX_TRANSP_MUL"), @vectors.thm("TRANSP_TRANSP"), @equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC"))]))
  let t1657 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1663 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("positive_semidefinite"), @vectors.thm("symmetric_matrix")])), t1657), t1658), t1659), t1661), t1662)
  thm_store.set("POSITIVE_SEMIDEFINITE_SIMILAR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], M], ∀ B : Cart[Cart[Real, N], M], positive_semidefinite(A) → positive_semidefinite(matrix_mul(transp(B), matrix_mul(A, B)))"), t1663))
}

///|
/// POSITIVE_SEMIDEFINITE_SIMILAR_EQ
fn step_140() -> Unit raise {
  let t1676 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_INV"), @vectors.thm("TRANSP_MAT"), @vectors.thm("MATRIX_MUL_LID")]))
  let t1675 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_MUL_ASSOC"), @equal.gsym(@vectors.thm("MATRIX_TRANSP_MUL"))]))
  let t1674 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC")), @vectors.thm("MATRIX_INV"), @vectors.thm("MATRIX_MUL_RID")]))
  let t1671 = @drule.match_mp(thm_store.get("POSITIVE_SEMIDEFINITE_SIMILAR"))
  let t1668 = @term_syntax.parse_term("matrix_inv((B : Cart[Cart[Real, N], N]))")
  let t1673 = @tactics.disch_then(fn(x1672 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1670 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1665 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1666 = @tactics.mp_tac(x1665)
        fn(x1667 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1666(x1667)
        }
      })(((x1669 : @kernel.Thm) => @bool.ispec(t1668, x1669))(x1670))
    })(t1671(x1672))
  })
  let t1664 = @simp.rewrite_tac(@list.List([thm_store.get("POSITIVE_SEMIDEFINITE_SIMILAR")]))
  let t1677 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t1664), t1673), t1674), t1675), t1676)
  thm_store.set("POSITIVE_SEMIDEFINITE_SIMILAR_EQ", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], invertible(B) → positive_semidefinite(matrix_mul(transp(B), matrix_mul(A, B))) == positive_semidefinite(A)"), t1677))
}

///|
/// POSITIVE_SEMIDEFINITE_DIAGONAL_MATRIX
fn step_141() -> Unit raise {
  let t1693 = @simp.asm_simp_tac(@list.List([@realarith.thm("REAL_LE_SQUARE")]))
  let t1692 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t1691 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * ((d : Real) * x) == d * (x * x)"))]))
  let t1690 = @tactics.match_mp_tac(@iterate.thm("SUM_POS_LE_NUMSEG"))
  let t1689 = @simp.simp_tac(@list.List([@iterate.thm("SUM_DELTA")]))
  let t1688 = @tactics.conv_tac(@equal.rand_conv(@equal.once_depth_conv(@equal.sym_conv)))
  let t1687 = @simp.simp_tac(@list.List([@class.thm("COND_RATOR"), @class.thm("COND_RAND"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t1686 = @simp.simp_tac(@list.List([@vectors.thm("matrix_vector_mul"), @cart.thm("LAMBDA_BETA"), @vectors.thm("dot")]))
  let t1683 = @simp.gen_rewrite_rule(fn(x1682 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1682
  }, @list.List([thm_store.get("DIAGONAL_MATRIX")]))
  let t1685 = @tactics.first_assum(fn(x1684 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1679 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1680 = @tactics.subst1_tac(x1679)
      fn(x1681 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1680(x1681)
      }
    })(t1683(x1684))
  })
  let t1678 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1694 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("positive_semidefinite"), thm_store.get("DIAGONAL_IMP_SYMMETRIC_MATRIX")])), t1678), t1685), t1686), t1687), t1688), t1689), t1690), @tactics.gen_tac), @tactics.strip_tac), t1691), t1692), t1693)
  thm_store.set("POSITIVE_SEMIDEFINITE_DIAGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ D : Cart[Cart[Real, N], N], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(D) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → real_of_num(0) <= (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(D, i), i)) → (positive_semidefinite : (Cart[Cart[Real, N], N]) -> Bool)(D)"), t1694))
}

///|
/// POSITIVE_SEMIDEFINITE_DIAGONAL_MATRIX_EQ
fn step_142() -> Unit raise {
  let t1705 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @vectors.thm("MATRIX_VECTOR_MUL_BASIS"), @vectors.thm("column"), @cart.thm("LAMBDA_BETA")]))
  let t1701 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])((i : Num))")
  let t1704 = @tactics.first_x_assum(fn(x1703 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1698 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1699 = @tactics.mp_tac(x1698)
      fn(x1700 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1699(x1700)
      }
    })(((x1702 : @kernel.Thm) => @bool.spec(t1701, x1702))(x1703))
  })
  let t1697 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1696 = @simp.rewrite_tac(@list.List([thm_store.get("positive_semidefinite")]))
  let t1695 = @simp.asm_simp_tac(@list.List([thm_store.get("POSITIVE_SEMIDEFINITE_DIAGONAL_MATRIX")]))
  let t1706 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t1695), t1696), t1697), t1704), t1705)
  thm_store.set("POSITIVE_SEMIDEFINITE_DIAGONAL_MATRIX_EQ", @tactics.prove(@term_syntax.parse_term("∀ D : Cart[Cart[Real, N], N], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(D) → (positive_semidefinite : (Cart[Cart[Real, N], N]) -> Bool)(D) == (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → real_of_num(0) <= (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(D, i), i))"), t1706))
}

///|
/// DIAGONAL_POSITIVE_SEMIDEFINITE
fn step_143() -> Unit raise {
  let t1715 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_BASIS"), @vectors.thm("column"), @vectors.thm("DOT_BASIS"), @cart.thm("LAMBDA_BETA")]))
  let t1711 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])((i : Num))")
  let t1714 = @tactics.first_x_assum(fn(x1713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1708 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1709 = @tactics.mp_tac(x1708)
      fn(x1710 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1709(x1710)
      }
    })(((x1712 : @kernel.Thm) => @bool.spec(t1711, x1712))(x1713))
  })
  let t1707 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1716 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("positive_semidefinite")])), t1707), t1714), t1715)
  thm_store.set("DIAGONAL_POSITIVE_SEMIDEFINITE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, (positive_semidefinite : (Cart[Cart[Real, N], N]) -> Bool)(A) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → real_of_num(0) <= (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i)"), t1716))
}

///|
/// TRACE_POSITIVE_SEMIDEFINITE
fn step_144() -> Unit raise {
  let t1717 = @simp.simp_tac(@list.List([thm_store.get("trace"), @iterate.thm("SUM_POS_LE_NUMSEG"), thm_store.get("DIAGONAL_POSITIVE_SEMIDEFINITE")]))
  thm_store.set("TRACE_POSITIVE_SEMIDEFINITE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_semidefinite(A) → real_of_num(0) <= trace(A)"), t1717))
}

///|
/// TRACE_LE_MUL_SQUARES
fn step_145() -> Unit raise {
  let t1734 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC"))]))
  let t1735 = @tactics.repeat_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1731 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1732 = @equal.land_conv(x1731)
    fn(x1733 : @kernel.Term) -> @kernel.Thm raise {
      s1732(x1733)
    }
  }, @list.List([thm_store.get("TRACE_MUL_SYM")])), t1734))
  let t1730 = @tactics.repeat_tac(@tactics.conj_tac)
  let t1729 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC"))]))
  let t1728 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (y : Real) && (d : Real) == y && (b : Real) == (x : Real) && (c : Real) == x → real_of_num(0) <= a - b - (c - d) → x <= y")))
  let t1727 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("MATRIX_SUB_RDISTRIB"), thm_store.get("TRACE_SUB")]))
  let t1726 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_TRANSP_MUL"), @vectors.thm("TRANSP_MATRIX_SUB"), @vectors.thm("MATRIX_SUB_LDISTRIB")]))
  let t1723 = @drule.match_mp(thm_store.get("TRACE_POSITIVE_SEMIDEFINITE"))
  let t1725 = @tactics.disch_then(fn(x1724 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1720 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1721 = @tactics.mp_tac(x1720)
      fn(x1722 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1721(x1722)
      }
    })(t1723(x1724))
  })
  let t1719 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("matrix_mul((A : Cart[Cart[Real, N], N]), (B : Cart[Cart[Real, N], N])) - matrix_mul(B, A)"), thm_store.get("POSITIVE_SEMIDEFINITE_COVARIANCE")))
  let t1718 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1736 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("symmetric_matrix")])), t1718), t1719), t1725), t1726), t1727), t1728), t1729), t1730), t1735)
  thm_store.set("TRACE_LE_MUL_SQUARES", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], symmetric_matrix(A) && symmetric_matrix(B) → trace(matrix_mul(matrix_mul(A, B), matrix_mul(A, B))) <= trace(matrix_mul(matrix_mul(A, A), matrix_mul(B, B)))"), t1736))
}

///|
/// POSITIVE_SEMIDEFINITE_ZERO_FORM
fn step_146() -> Unit raise {
  let t1744 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_LMUL")]))
  let t1740 = @term_syntax.parse_term("-((a : Real) + real_of_num(1)) / (b : Real)")
  let t1743 = @tactics.disch_then(fn(x1742 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1737 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1738 = @tactics.mp_tac(x1737)
      fn(x1739 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1738(x1739)
      }
    })(((x1741 : @kernel.Thm) => @bool.spec(t1740, x1741))(x1742))
  })
  let t1745 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@class.thm("CONTRAPOS_THM"))])), @tactics.disch_tac), t1743), t1744), @calc_rat.real_arith_tac)
  let lemma = @tactics.prove(@term_syntax.parse_term("(∀ t : Real, real_of_num(0) <= (a : Real) + (b : Real) * t) → b == real_of_num(0)"), t1745)
  let t1772 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @vectors.thm("DOT_EQ_0"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t1769 = @drule.match_mp(lemma)
  let t1771 = @tactics.disch_then(fn(x1770 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1766 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1767 = @tactics.mp_tac(x1766)
      fn(x1768 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1767(x1768)
      }
    })(t1769(x1770))
  })
  let t1764 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (t : Real) * (b : Real) + (t * b + t * (t * real_of_num(0))) == a + real_of_num(2) * b * t"))]))
  let t1765 = @list.List([@simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_LMUL_MATRIX")), @vectors.thm("VECTOR_MATRIX_MUL_TRANSP")])), t1764])
  let t1763 = @tactics.subgoal_then(@term_syntax.parse_term("dot((x : Cart[Real, N]), matrix_vector_mul((A : Cart[Cart[Real, N], N]), matrix_vector_mul(A, x))) == dot(matrix_vector_mul(A, x), matrix_vector_mul(A, x))"), fn(x1760 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s1761 = @tactics.subst1_tac(x1760)
    fn(x1762 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s1761(x1762)
    }
  })
  let t1759 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_RMUL")]))
  let t1758 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LADD"), @vectors.thm("MATRIX_VECTOR_MUL_RMUL"), @vectors.thm("DOT_LMUL")]))
  let t1757 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_ADD_LDISTRIB"), @vectors.thm("DOT_RADD")]))
  let t1753 = @term_syntax.parse_term("matrix_vector_mul((A : Cart[Cart[Real, N], N]), (x : Cart[Real, N])) + op_pct((t : Real), x)")
  let t1750 = @term_syntax.parse_term("(t : Real)")
  let t1756 = @tactics.first_x_assum(fn(x1755 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1752 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1747 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s1748 = @tactics.mp_tac(x1747)
        fn(x1749 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s1748(x1749)
        }
      })(((x1751 : @kernel.Thm) => @bool.gen(t1750, x1751))(x1752))
    })(((x1754 : @kernel.Thm) => @bool.spec(t1753, x1754))(x1755))
  })
  let t1746 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1773 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("positive_semidefinite"), @vectors.thm("symmetric_matrix")])), t1746), t1756), t1757), t1758), t1759), t1763), t1765), t1771), t1772)
  thm_store.set("POSITIVE_SEMIDEFINITE_ZERO_FORM", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_semidefinite(A) && dot((x : Cart[Real, N]), matrix_vector_mul(A, x)) == real_of_num(0) → matrix_vector_mul(A, x) == vec(0)"), t1773))
}

///|
/// POSITIVE_SEMIDEFINITE_ZERO_FORM_EQ
fn step_147() -> Unit raise {
  let t1774 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_RZERO"), thm_store.get("POSITIVE_SEMIDEFINITE_ZERO_FORM")]))
  let t1775 = @tactics.then_tac(@tactics.repeat_tac(@tactics.orelse_tac(@tactics.strip_tac, @tactics.eq_tac)), t1774)
  thm_store.set("POSITIVE_SEMIDEFINITE_ZERO_FORM_EQ", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_semidefinite(A) → (dot((x : Cart[Real, N]), matrix_vector_mul(A, x)) == real_of_num(0)) == (matrix_vector_mul(A, x) == vec(0))"), t1775))
}

///|
/// POSITIVE_SEMIDEFINITE_1_GEN
fn step_148() -> Unit raise {
  let t1788 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")]))
  let t1784 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1)")
  let t1787 = @tactics.disch_then(fn(x1786 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1781 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1782 = @tactics.mp_tac(x1781)
      fn(x1783 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1782(x1783)
      }
    })(((x1785 : @kernel.Thm) => @bool.spec(t1784, x1785))(x1786))
  })
  let t1780 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([@realax.thm("REAL_LE_MUL"), @real.thm("REAL_LE_POW_2")]))])
  let t1779 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * ((a : Real) * x) == a * pow(x, 2)"))]))
  let t1778 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("FORALL_1"), @vectors.thm("SUM_1"), @vectors.thm("dot")]))
  let t1777 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @calc_num.thm("ARITH"), @vectors.thm("MATRIX_VECTOR_MUL_COMPONENT")]))
  let t1776 = @simp.simp_tac(@list.List([thm_store.get("positive_semidefinite"), @vectors.thm("symmetric_matrix"), @vectors.thm("transp"), @cart.thm("CART_EQ"), @vectors.thm("dot")]))
  let t1789 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1776), t1777), t1778), t1779), @tactics.eq_tac), t1780), t1787), t1788), @calc_rat.real_arith_tac)
  thm_store.set("POSITIVE_SEMIDEFINITE_1_GEN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 → (positive_semidefinite : (Cart[Cart[Real, N], N]) -> Bool)(A) == (real_of_num(0) <= (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, 1), 1))"), t1789))
}

///|
/// POSITIVE_SEMIDEFINITE_1
fn step_149() -> Unit raise {
  let t1790 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_1")]))
  let t1791 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("POSITIVE_SEMIDEFINITE_1_GEN"))), t1790)
  thm_store.set("POSITIVE_SEMIDEFINITE_1", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, Unit], Unit], positive_semidefinite(A) == (real_of_num(0) <= op_dollar(op_dollar(A, 1), 1))"), t1791))
}

///|
/// POSITIVE_SEMIDEFINITE_SUBMATRIX_2
fn step_150() -> Unit raise {
  let t1818 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t1817 = @simp.simp_tac(@list.List([@vectors.thm("dot"), @cart.thm("LAMBDA_BETA")]))
  let t1816 = @simp.asm_simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(P : (_) -> Bool)((a : _)) → {(x : _) | P(x) && x == a} == {a}")), @iterate.thm("IN_NUMSEG"), @sets.thm("IN_ELIM_THM"), @iterate.thm("SUM_SING")]))
  let t1815 = @simp.simp_tac(@list.List([@iterate.thm("SUM_CASES"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("SUM_DELTA"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t1819 = @tactics.replicate_tac(2, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.replicate_tac(2, @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))), t1815), t1816), t1817), t1818))
  let t1814 = @simp.simp_tac(@list.List([@vectors.thm("matrix_vector_mul"), @cart.thm("LAMBDA_BETA")]))
  let t1811 = @term_syntax.parse_term("(lambda : ((Num) -> Real) -> Cart[Real, N])((m : Num) => if m == (i : Num) { op_dollar((x : Cart[Real, 2]), 1) } else { if m == (j : Num) { op_dollar(x, 2) } else { real_of_num(0) } })")
  let t1820 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1813 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1808 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1809 = @tactics.mp_tac(x1808)
      fn(x1810 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1809(x1810)
      }
    })(((x1812 : @kernel.Thm) => @bool.spec(t1811, x1812))(x1813))
  }), t1814), t1819)
  let t1807 = @simp.asm_rewrite_tac(@list.List([thm_store.get("positive_semidefinite"), @vectors.thm("symmetric_matrix")]))
  let t1806 = @tactics.match_mp_tac(thm_store.get("DIAGONAL_POSITIVE_SEMIDEFINITE"))
  let t1805 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2")]))
  let t1804 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t1821 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * ((a : Real) * x + a * (y : Real)) + y * (a * x + a * y) == a * pow(x + y, 2)"))])), t1804), t1805), t1806), t1807), t1820])
  let t1803 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) == (i : Num)"))
  let t1801 = @simp.simp_tac(@list.List([@vectors.thm("DOT_2"), @vectors.thm("VECTOR_2"), @vectors.thm("matrix_vector_mul"), @cart.thm("DIMINDEX_2"), @cart.thm("LAMBDA_BETA"), @calc_num.thm("ARITH"), @vectors.thm("SUM_2")]))
  let t1800 = @meson.asm_meson_tac(@list.List([]))
  let t1799 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("transp"), @cart.thm("LAMBDA_BETA"), @cart.thm("DIMINDEX_2"), @vectors.thm("VECTOR_2"), @calc_num.thm("ARITH"), @vectors.thm("FORALL_2")]))
  let t1797 = @simp.gen_rewrite_rule(fn(x1796 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1796
  }, @list.List([@cart.thm("CART_EQ")]))
  let t1802 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x1798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1793 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1794 = @tactics.mp_tac(x1793)
      fn(x1795 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1794(x1795)
      }
    })(t1797(x1798))
  }), t1799), t1800), t1801])
  let t1792 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1822 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("positive_semidefinite"), @vectors.thm("symmetric_matrix")])), t1792), t1802), t1803), t1821)
  thm_store.set("POSITIVE_SEMIDEFINITE_SUBMATRIX_2", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, ∀ j : Num, (positive_semidefinite : (Cart[Cart[Real, N], N]) -> Bool)(A) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (positive_semidefinite : (Cart[Cart[Real, 2], 2]) -> Bool)((vector : (List[Cart[Real, 2]]) -> Cart[Cart[Real, 2], 2])([(vector : (List[Real]) -> Cart[Real, 2])([(op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i), (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), j)]), (vector : (List[Real]) -> Cart[Real, 2])([(op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, j), i), (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, j), j)])]))"), t1822))
}

///|
/// DOT_VECTORIZE
fn step_151() -> Unit raise {
  let t1849 = @simp.simp_tac(@list.List([@cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_1")]))
  let t1848 = @tactics.match_mp_tac(@arith.thm("DIVISION"))
  let t1847 = @simp.asm_rewrite_tac(@list.List([]))
  let t1846 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (x : Num) && x - 1 == (q : Num) * (n : Num) + (r : Num) && r < n → q * n + (1 + r) == x")))
  let t1845 = @simp.simp_tac(@list.List([@arith.thm("DIVISION"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_1"), @arith.thm("ADD_SUB2"), @arith.thm("RDIV_LT_EQ"), @int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) → (1 + (m : Num) <= n) == (m < n)"))]))
  let t1844 = @simp.rewrite_tac(@list.List([@arith.thm("LE_ADD")]))
  let t1850 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)")), @tactics.strip_tac), t1844), t1845), @tactics.conj_tac), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1846), t1847), t1848), t1849)
  let t1839 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) - 1"))
  let t1840 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("DIV_UNIQ")), t1839), @int.asm_arith_tac)
  let t1838 = @tactics.exists_tac(@term_syntax.parse_term("(j : Num) - 1"))
  let t1841 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("MOD_UNIQ")), t1838), @int.asm_arith_tac), t1840])
  let t1837 = @simp.asm_rewrite_tac(@list.List([]))
  let t1842 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (i : Num) && (j : Num) == i - 1 → 1 + j == i")))), t1837), t1841)
  let t1836 = @simp.asm_simp_tac(@list.List([@arith.thm("SUB_ADD"), @arith.thm("LE_MULT_RCANCEL")]))
  let t1835 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) * (n : Num) + n == (x + 1) * n"))]))
  let t1834 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_ADD_LCANCEL")]))
  let t1832 = @term_syntax.parse_term("((j : Num) - 1) * (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) + (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))")
  let t1833 = @tactics.trans_tac(@arith.thm("LE_TRANS"))(t1832)
  let t1843 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@int.asm_arith_tac, @tactics.all_tac])), t1833), t1834), t1835), t1836), t1842])
  let t1831 = @term_syntax.parse_term("(j : Num)")
  let t1851 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t1831])), @tactics.strip_tac), @tactics.conj_tac), t1843), t1850])
  let t1830 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_PAIR_THM"), @pair.thm("PAIR_EQ"), @iterate.thm("IN_NUMSEG")]))
  let t1829 = @tactics.exists_tac(@term_syntax.parse_term("GABS((f : ((Num, Num)) -> Num) => ∀ i : Num, ∀ j : Num, GEQ(f((i, j)), (j - 1) * (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) + i))"))
  let t1828 = @tactics.exists_tac(@term_syntax.parse_term("(k : Num) => (1 + MOD(k - 1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), 1 + DIV(k - 1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))"))
  let t1827 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t1826 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ_GENERAL_INVERSES"))
  let t1825 = @simp.simp_tac(@list.List([@misc.thm("VECTORIZE_COMPONENT"), @cart.thm("DIMINDEX_FINITE_PROD")]))
  let t1824 = @simp.simp_tac(@list.List([@iterate.thm("SUM_SUM_PRODUCT"), @iterate.thm("FINITE_NUMSEG")]))
  let t1823 = @simp.simp_tac(@list.List([@vectors.thm("dot"), thm_store.get("trace"), @vectors.thm("matrix_mul"), @vectors.thm("transp"), @cart.thm("LAMBDA_BETA")]))
  let t1852 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1823), t1824), t1825), t1826), t1827), t1828), t1829), t1830), @tactics.conj_tac), t1851)
  thm_store.set("DOT_VECTORIZE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], ∀ B : Cart[Cart[Real, N], M], dot(vectorize(A), vectorize(B)) == trace(matrix_mul(transp(A), B))"), t1852))
}

///|
/// NORM_VECTORIZE_TRANSP
fn step_152() -> Unit raise {
  let t1854 = @tactics.match_accept_tac(thm_store.get("TRACE_MUL_SYM"))
  let t1853 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ"), thm_store.get("DOT_VECTORIZE"), @vectors.thm("TRANSP_TRANSP")]))
  let t1855 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1853), t1854)
  thm_store.set("NORM_VECTORIZE_TRANSP", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], norm(vectorize(transp(A))) == norm(vectorize(A))"), t1855))
}

///|
/// COMPATIBLE_NORM_VECTORIZE
fn step_153() -> Unit raise {
  let t1871 = @simp.simp_tac(@list.List([@vectors.thm("transp"), @vectors.thm("matrix_mul"), @cart.thm("LAMBDA_BETA"), @vectors.thm("dot"), @realax.thm("REAL_LE_REFL")]))
  let t1870 = @tactics.match_mp_tac(@iterate.thm("SUM_LE_NUMSEG"))
  let t1869 = @simp.rewrite_tac(@list.List([thm_store.get("trace")]))
  let t1868 = @simp.once_rewrite_tac(@list.List([thm_store.get("TRACE_MUL_SYM")]))
  let t1867 = @simp.rewrite_tac(@list.List([@real.thm("REAL_LE_POW_2"), @vectors.thm("NORM_POW_2"), thm_store.get("DOT_VECTORIZE")]))
  let t1866 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t1872 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("SUM_RMUL"), @real.thm("REAL_POW_MUL")])), t1866), t1867), t1868), t1869), t1870), t1871)
  let t1865 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_CAUCHY_SCHWARZ_ABS")]))
  let t1864 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_SQUARE_ABS")), @real.thm("REAL_ABS_MUL"), @vectors.thm("REAL_ABS_NORM")]))
  let t1862 = @equal.gsym(@realarith.thm("REAL_POW_2"))
  let t1863 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_MUL")), t1862]))
  let t1861 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1873 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_LE_NUMSEG")), t1861), @tactics.strip_tac), t1863), t1864), t1865), t1872])
  let t1859 = @term_syntax.parse_term("(sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool))), (i : Num) => pow((norm : (Cart[Real, N]) -> Real)((op_dollar : (Cart[Cart[Real, N], M], Num) -> Cart[Real, N])((A : Cart[Cart[Real, N], M]), i)), 2) * pow((norm : (Cart[Real, N]) -> Real)((x : Cart[Real, N])), 2))")
  let t1860 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t1859)
  let t1858 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_MUL_DOT"), @cart.thm("LAMBDA_BETA")]))
  let t1857 = @simp.rewrite_tac(@list.List([@vectors.thm("dot")]))
  let t1856 = @simp.simp_tac(@list.List([@vectors.thm("NORM_LE_SQUARE"), @realax.thm("REAL_LE_MUL"), @vectors.thm("NORM_POS_LE")]))
  let t1874 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1856), t1857), t1858), t1860), @tactics.conj_tac), t1873)
  thm_store.set("COMPATIBLE_NORM_VECTORIZE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], ∀ x : Cart[Real, N], norm(matrix_vector_mul(A, x)) <= norm(vectorize(A)) * norm(x)"), t1874))
}

///|
/// ONORM_LE_NORM_VECTORIZE
fn step_154() -> Unit raise {
  let t1876 = @simp.rewrite_tac(@list.List([thm_store.get("COMPATIBLE_NORM_VECTORIZE")]))
  let t1875 = @bool.spec_all(@vectors.thm("MATRIX_VECTOR_MUL_LINEAR"))
  let t1877 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@bool.conjunct2(@drule.match_mp(@vectors.thm("ONORM"))(t1875)))), t1876)
  thm_store.set("ONORM_LE_NORM_VECTORIZE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], N], onorm((x : Cart[Real, M]) => matrix_vector_mul(A, x)) <= norm(vectorize(A))"), t1877))
}

///|
/// NORM_VECTORIZE_POW_2
fn step_155() -> Unit raise {
  let t1883 = @simp.rewrite_tac(@list.List([]))
  let t1882 = @simp.gen_rewrite_tac(fn(x1879 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s1880 = @equal.land_conv(x1879)
    fn(x1881 : @kernel.Term) -> @kernel.Thm raise {
      s1880(x1881)
    }
  }, @list.List([@iterate.thm("SUM_SWAP_NUMSEG")]))
  let t1878 = @simp.simp_tac(@list.List([thm_store.get("trace"), @vectors.thm("transp"), @vectors.thm("matrix_mul"), @vectors.thm("dot"), @cart.thm("LAMBDA_BETA")]))
  let t1884 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), thm_store.get("DOT_VECTORIZE")]))), t1878), t1882), t1883)
  thm_store.set("NORM_VECTORIZE_POW_2", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], pow((norm : (Cart[Real, Finite_prod[M, N]]) -> Real)((vectorize : (Cart[Cart[Real, N], M]) -> Cart[Real, Finite_prod[M, N]])(A)), 2) == (sum : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool))), (i : Num) => pow((norm : (Cart[Real, N]) -> Real)((op_dollar : (Cart[Cart[Real, N], M], Num) -> Cart[Real, N])(A, i)), 2))"), t1884))
}

///|
/// NORM_VECTORIZE_MUL_LE
fn step_156() -> Unit raise {
  let t1901 = @meson.meson_tac(@list.List([thm_store.get("COMPATIBLE_NORM_VECTORIZE"), thm_store.get("NORM_VECTORIZE_TRANSP"), @realax.thm("REAL_MUL_SYM")]))
  let t1900 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_SQUARE_ABS")), @real.thm("REAL_ABS_MUL"), @vectors.thm("REAL_ABS_NORM")]))
  let t1899 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_MUL"))]))
  let t1898 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1897 = @tactics.match_mp_tac(@iterate.thm("SUM_LE_NUMSEG"))
  let t1896 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("SUM_RMUL"))]))
  let t1895 = @simp.gen_rewrite_tac(fn(x1894 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1888 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1889 = @equal.rand_conv(x1888)
      fn(x1890 : @kernel.Term) -> @kernel.Thm raise {
        s1889(x1890)
      }
    })((fn(x1891 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1892 = @equal.land_conv(x1891)
      fn(x1893 : @kernel.Term) -> @kernel.Thm raise {
        s1892(x1893)
      }
    })(x1894))
  }, @list.List([thm_store.get("NORM_VECTORIZE_POW_2")]))
  let t1887 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_MUL_COMPONENT"), @real.thm("REAL_POW_MUL")]))
  let t1886 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_POW_2")), thm_store.get("NORM_VECTORIZE_POW_2")]))
  let t1885 = @simp.simp_tac(@list.List([@vectors.thm("NORM_LE_SQUARE"), @realax.thm("REAL_LE_MUL"), @vectors.thm("NORM_POS_LE")]))
  let t1902 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1885), t1886), t1887), t1895), t1896), t1897), t1898), @tactics.strip_tac), t1899), t1900), t1901)
  thm_store.set("NORM_VECTORIZE_MUL_LE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], P], ∀ B : Cart[Cart[Real, M], N], norm(vectorize(matrix_mul(A, B))) <= norm(vectorize(A)) * norm(vectorize(B))"), t1902))
}

///|
/// NORM_VECTORIZE_HADAMARD_LE
fn step_157() -> Unit raise {
  let t1923 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t1922 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t1921 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t1920 = @tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE"))
  let t1919 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@realax.thm("REAL_LE_TRANS")))
  let t1918 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_SQUARE")]))
  let t1917 = @simp.simp_tac(@list.List([@sets.thm("FINITE_PRODUCT_DEPENDENT"), @iterate.thm("FINITE_NUMSEG"), @sets.thm("FORALL_IN_GSPEC")]))
  let t1911 = @drule.part_match(fn(x1910 : @kernel.Term) -> @kernel.Term raise {
    @kernel.rand(@kernel.rand(x1910))
  }, @iterate.thm("SUM_MUL_BOUND"))
  let t1906 = @simp.simp_tac(@list.List([@iterate.thm("SUM_SUM_PRODUCT"), @iterate.thm("FINITE_NUMSEG")]))
  let t1905 = @simp.simp_tac(@list.List([@vectors.thm("transp"), @vectors.thm("matrix_mul"), thm_store.get("trace"), @cart.thm("LAMBDA_BETA")]))
  let t1904 = @simp.rewrite_tac(@list.List([thm_store.get("DOT_VECTORIZE"), @real.thm("REAL_POW_MUL"), @vectors.thm("NORM_POW_2")]))
  let t1903 = @simp.simp_tac(@list.List([@vectors.thm("NORM_LE_SQUARE"), @realax.thm("REAL_LE_MUL"), @vectors.thm("NORM_POS_LE")]))
  let t1924 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1903), t1904), t1905), t1906), fn(x1916 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x1915 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x1913 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x1912 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x1907 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s1908 = @tactics.mp_tac(x1907)
            fn(x1909 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s1908(x1909)
            }
          })(t1911(x1912))
        })(@kernel.rand(x1913))
      })((fn(x1914 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x1914.1
      })(x1915))
    })(x1916)(x1916)
  }), t1917), t1918), t1919), t1920), t1921), t1922), t1923)
  thm_store.set("NORM_VECTORIZE_HADAMARD_LE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], ∀ B : Cart[Cart[Real, N], M], (norm : (Cart[Real, Finite_prod[M, N]]) -> Real)((vectorize : (Cart[Cart[Real, N], M]) -> Cart[Real, Finite_prod[M, N]])((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], M])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], M], Num) -> Cart[Real, N])(A, i), j) * (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], M], Num) -> Cart[Real, N])(B, i), j))))) <= (norm : (Cart[Real, Finite_prod[M, N]]) -> Real)((vectorize : (Cart[Cart[Real, N], M]) -> Cart[Real, Finite_prod[M, N]])(A)) * (norm : (Cart[Real, Finite_prod[M, N]]) -> Real)((vectorize : (Cart[Cart[Real, N], M]) -> Cart[Real, Finite_prod[M, N]])(B))"), t1924))
}

///|
/// TRACE_COVARIANCE_POS_LE
fn step_158() -> Unit raise {
  let t1925 = @simp.simp_tac(@list.List([thm_store.get("POSITIVE_SEMIDEFINITE_COVARIANCE"), thm_store.get("TRACE_POSITIVE_SEMIDEFINITE")]))
  thm_store.set("TRACE_COVARIANCE_POS_LE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], N], real_of_num(0) <= trace(matrix_mul(transp(A), A))"), t1925))
}

///|
/// TRACE_COVARIANCE_EQ_0
fn step_159() -> Unit raise {
  let t1926 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("DOT_VECTORIZE")), @vectors.thm("DOT_EQ_0"), @vectors.thm("VECTORIZE_EQ_0")]))
  thm_store.set("TRACE_COVARIANCE_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], N], (trace(matrix_mul(transp(A), A)) == real_of_num(0)) == (A == mat(0))"), t1926))
}

///|
/// TRACE_COVARIANCE_POS_LT
fn step_160() -> Unit raise {
  let t1927 = @meson.meson_tac(@list.List([@realarith.thm("REAL_LT_LE"), thm_store.get("TRACE_COVARIANCE_POS_LE"), thm_store.get("TRACE_COVARIANCE_EQ_0")]))
  thm_store.set("TRACE_COVARIANCE_POS_LT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], N], (real_of_num(0) < trace(matrix_mul(transp(A), A))) == !(A == mat(0))"), t1927))
}

///|
/// TRACE_COVARIANCE_CAUCHY_SCHWARZ
fn step_161() -> Unit raise {
  let t1928 = @equal.gsym(@vectors.thm("vector_norm"))
  let t1929 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("DOT_VECTORIZE")), t1928, @vectors.thm("NORM_CAUCHY_SCHWARZ")]))
  thm_store.set("TRACE_COVARIANCE_CAUCHY_SCHWARZ", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], N], ∀ B : Cart[Cart[Real, M], N], trace(matrix_mul(transp(A), B)) <= sqrt(trace(matrix_mul(transp(A), A))) * sqrt(trace(matrix_mul(transp(B), B)))"), t1929))
}

///|
/// TRACE_COVARIANCE_CAUCHY_SCHWARZ_ABS
fn step_162() -> Unit raise {
  let t1930 = @equal.gsym(@vectors.thm("vector_norm"))
  let t1931 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("DOT_VECTORIZE")), t1930, @vectors.thm("NORM_CAUCHY_SCHWARZ_ABS")]))
  thm_store.set("TRACE_COVARIANCE_CAUCHY_SCHWARZ_ABS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], N], ∀ B : Cart[Cart[Real, M], N], abs(trace(matrix_mul(transp(A), B))) <= sqrt(trace(matrix_mul(transp(A), A))) * sqrt(trace(matrix_mul(transp(B), B)))"), t1931))
}

///|
/// TRACE_COVARIANCE_CAUCHY_SCHWARZ_SQUARE
fn step_163() -> Unit raise {
  let t1935 = @simp.rewrite_tac(@list.List([thm_store.get("TRACE_COVARIANCE_CAUCHY_SCHWARZ_ABS"), @real.thm("SQRT_MUL")]))
  let t1934 = @simp.simp_tac(@list.List([@real.thm("REAL_ABS_POS"), @realax.thm("REAL_LE_MUL"), thm_store.get("TRACE_COVARIANCE_POS_LE")]))
  let t1933 = @tactics.match_mp_tac(@real.thm("REAL_RSQRT_LE"))
  let t1932 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW2_ABS"))]))
  let t1936 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1932), t1933), t1934), t1935)
  thm_store.set("TRACE_COVARIANCE_CAUCHY_SCHWARZ_SQUARE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, M], N], ∀ B : Cart[Cart[Real, M], N], pow(trace(matrix_mul(transp(A), B)), 2) <= trace(matrix_mul(transp(A), A)) * trace(matrix_mul(transp(B), B))"), t1936))
}

///|
/// positive_definite
fn step_164() -> Unit raise {
  thm_store.set("positive_definite", @pair.new_definition(@term_syntax.parse_term("(positive_definite : (Cart[Cart[Real, N], N]) -> Bool)((A : Cart[Cart[Real, N], N])) == (symmetric_matrix(A) && (∀ x : Cart[Real, N], !(x == vec(0)) → real_of_num(0) < dot(x, matrix_vector_mul(A, x))))")))
}

///|
/// POSITIVE_DEFINITE_IMP_SYMMETRIC_MATRIX
fn step_165() -> Unit raise {
  let t1937 = @simp.simp_tac(@list.List([thm_store.get("positive_definite")]))
  thm_store.set("POSITIVE_DEFINITE_IMP_SYMMETRIC_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_definite(A) → symmetric_matrix(A)"), t1937))
}

///|
/// POSITIVE_DEFINITE_IMP_SYMMETRIC
fn step_166() -> Unit raise {
  let t1938 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("symmetric_matrix")), thm_store.get("POSITIVE_DEFINITE_IMP_SYMMETRIC_MATRIX")]))
  thm_store.set("POSITIVE_DEFINITE_IMP_SYMMETRIC", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_definite(A) → transp(A) == A"), t1938))
}

///|
/// POSITIVE_DEFINITE_POSITIVE_SEMIDEFINITE
fn step_167() -> Unit raise {
  let t1945 = @meson.meson_tac(@list.List([]))
  let t1944 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("HOMOGENEOUS_LINEAR_EQUATIONS_DET")), thm_store.get("INVERTIBLE_DET_NZ")]))
  let t1943 = @simp.asm_simp_tac(@list.List([thm_store.get("POSITIVE_SEMIDEFINITE_ZERO_FORM_EQ")]))
  let t1942 = @class.asm_cases_tac(@term_syntax.parse_term("positive_semidefinite((A : Cart[Cart[Real, N], N]))"))
  let t1941 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC"), @equal.gsym(thm_store.get("positive_semidefinite"))]))
  let t1940 = @simp.simp_tac(@list.List([@meson.meson(@list.List([]), @term_syntax.parse_term("(P : (Cart[Real, N]) -> Bool)((a : Cart[Real, N])) → (∀ x : Cart[Real, N], !(x == a) → P(x)) == (∀ x : Cart[Real, N], P(x))")), @vectors.thm("DOT_LZERO"), @realax.thm("REAL_LE_REFL")]))
  let t1939 = @class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) && (r : Bool)) == ((p → q) && (p → r))"))
  let t1946 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (real_of_num(0) <= x && !(x == real_of_num(0)))")), thm_store.get("positive_definite"), @theorems.thm("FORALL_AND_THM"), t1939]))), t1940), t1941), t1942), t1943), t1944), t1945)
  thm_store.set("POSITIVE_DEFINITE_POSITIVE_SEMIDEFINITE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_definite(A) == (positive_semidefinite(A) && invertible(A))"), t1946))
}

///|
/// POSITIVE_DEFINITE_SIMILAR_EQ
fn step_168() -> Unit raise {
  let t1949 = @meson.meson_tac(@list.List([thm_store.get("POSITIVE_SEMIDEFINITE_SIMILAR_EQ")]))
  let t1948 = @simp.rewrite_tac(@list.List([thm_store.get("INVERTIBLE_MATRIX_MUL"), @vectors.thm("INVERTIBLE_TRANSP")]))
  let t1947 = @simp.rewrite_tac(@list.List([thm_store.get("POSITIVE_DEFINITE_POSITIVE_SEMIDEFINITE")]))
  let t1950 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1947), t1948), t1949)
  thm_store.set("POSITIVE_DEFINITE_SIMILAR_EQ", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], positive_definite(matrix_mul(transp(B), matrix_mul(A, B))) == (invertible(B) && positive_definite(A))"), t1950))
}

///|
/// POSITIVE_DEFINITE_1_GEN
fn step_169() -> Unit raise {
  let t1964 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_COMPONENT"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")]))
  let t1960 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1)")
  let t1963 = @tactics.disch_then(fn(x1962 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1957 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1958 = @tactics.mp_tac(x1957)
      fn(x1959 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1958(x1959)
      }
    })(((x1961 : @kernel.Thm) => @bool.spec(t1960, x1961))(x1962))
  })
  let t1956 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([@real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_POW_2")]))])
  let t1955 = @tactics.repeat_tac(@tactics.strip_tac)
  let t1954 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * ((a : Real) * x) == a * pow(x, 2)"))]))
  let t1953 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("FORALL_1"), @vectors.thm("SUM_1"), @vectors.thm("dot"), @vectors.thm("VEC_COMPONENT")]))
  let t1952 = @simp.asm_simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @calc_num.thm("ARITH"), @vectors.thm("MATRIX_VECTOR_MUL_COMPONENT")]))
  let t1951 = @simp.rewrite_tac(@list.List([thm_store.get("positive_definite"), @vectors.thm("symmetric_matrix"), @vectors.thm("transp"), @cart.thm("CART_EQ"), @vectors.thm("dot")]))
  let t1965 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t1951), t1952), t1953), t1954), t1955), @tactics.eq_tac), t1956), t1963), t1964), @calc_rat.real_arith_tac)
  thm_store.set("POSITIVE_DEFINITE_1_GEN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 → (positive_definite : (Cart[Cart[Real, N], N]) -> Bool)(A) == (real_of_num(0) < (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, 1), 1))"), t1965))
}

///|
/// POSITIVE_DEFINITE_1
fn step_170() -> Unit raise {
  let t1966 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_1")]))
  let t1967 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(thm_store.get("POSITIVE_DEFINITE_1_GEN"))), t1966)
  thm_store.set("POSITIVE_DEFINITE_1", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, Unit], Unit], positive_definite(A) == (real_of_num(0) < op_dollar(op_dollar(A, 1), 1))"), t1967))
}

///|
/// POSITIVE_DEFINITE_IMP_INVERTIBLE
fn step_171() -> Unit raise {
  let t1968 = @simp.simp_tac(@list.List([thm_store.get("POSITIVE_DEFINITE_POSITIVE_SEMIDEFINITE")]))
  thm_store.set("POSITIVE_DEFINITE_IMP_INVERTIBLE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_definite(A) → invertible(A)"), t1968))
}

///|
/// POSITIVE_DEFINITE_IMP_POSITIVE_SEMIDEFINITE
fn step_172() -> Unit raise {
  let t1969 = @simp.simp_tac(@list.List([thm_store.get("POSITIVE_DEFINITE_POSITIVE_SEMIDEFINITE")]))
  thm_store.set("POSITIVE_DEFINITE_IMP_POSITIVE_SEMIDEFINITE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_definite(A) → positive_semidefinite(A)"), t1969))
}

///|
/// POSITIVE_SEMIDEFINITE_POSITIVE_DEFINITE_ADD
fn step_173() -> Unit raise {
  let t1970 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_ADD_RDISTRIB"), @vectors.thm("DOT_RADD"), @realarith.thm("REAL_LET_ADD")]))
  let t1971 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("positive_definite"), thm_store.get("positive_semidefinite"), @vectors.thm("SYMMETRIC_MATRIX_ADD")])), t1970)
  thm_store.set("POSITIVE_SEMIDEFINITE_POSITIVE_DEFINITE_ADD", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], positive_semidefinite(A) && positive_definite(B) → positive_definite(A + B)"), t1971))
}

///|
/// POSITIVE_DEFINITE_POSITIVE_SEMIDEFINITE_ADD
fn step_174() -> Unit raise {
  let t1972 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_ADD_RDISTRIB"), @vectors.thm("DOT_RADD"), @realarith.thm("REAL_LTE_ADD")]))
  let t1973 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("positive_definite"), thm_store.get("positive_semidefinite"), @vectors.thm("SYMMETRIC_MATRIX_ADD")])), t1972)
  thm_store.set("POSITIVE_DEFINITE_POSITIVE_SEMIDEFINITE_ADD", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], positive_definite(A) && positive_semidefinite(B) → positive_definite(A + B)"), t1973))
}

///|
/// POSITIVE_DEFINITE_ADD
fn step_175() -> Unit raise {
  let t1974 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_ADD_RDISTRIB"), @vectors.thm("DOT_RADD"), @realarith.thm("REAL_LT_ADD")]))
  let t1975 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("positive_definite"), @vectors.thm("SYMMETRIC_MATRIX_ADD")])), t1974)
  thm_store.set("POSITIVE_DEFINITE_ADD", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], positive_definite(A) && positive_definite(B) → positive_definite(A + B)"), t1975))
}

///|
/// POSITIVE_DEFINITE_CMUL
fn step_176() -> Unit raise {
  let t1976 = @simp.simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_LMUL"), @vectors.thm("DOT_RMUL"), @real.thm("REAL_LT_MUL")]))
  let t1977 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("positive_definite"), @vectors.thm("SYMMETRIC_MATRIX_CMUL")])), t1976)
  thm_store.set("POSITIVE_DEFINITE_CMUL", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ A : Cart[Cart[Real, N], N], positive_definite(A) && real_of_num(0) < c → positive_definite(op_pct_pct(c, A))"), t1977))
}

///|
/// NEARBY_POSITIVE_DEFINITE_MATRIX_GEN
fn step_177() -> Unit raise {
  let t1978 = @simp.simp_tac(@list.List([thm_store.get("POSITIVE_SEMIDEFINITE_POSITIVE_DEFINITE_ADD"), thm_store.get("POSITIVE_DEFINITE_CMUL")]))
  thm_store.set("NEARBY_POSITIVE_DEFINITE_MATRIX_GEN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], ∀ x : Real, positive_semidefinite(A) && positive_definite(B) && real_of_num(0) < x → positive_definite(A + op_pct_pct(x, B))"), t1978))
}

///|
/// POSITIVE_DEFINITE_TRANSP
fn step_178() -> Unit raise {
  let t1979 = @meson.meson_tac(@list.List([@vectors.thm("TRANSP_TRANSP")]))
  let t1980 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("positive_definite"), @vectors.thm("symmetric_matrix")])), t1979)
  thm_store.set("POSITIVE_DEFINITE_TRANSP", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_definite(transp(A)) == positive_definite(A)"), t1980))
}

///|
/// POSITIVE_DEFINITE_COVARIANCE
fn step_179() -> Unit raise {
  let t1981 = @simp.rewrite_tac(@list.List([thm_store.get("INVERTIBLE_MATRIX_MUL"), @vectors.thm("INVERTIBLE_TRANSP")]))
  let t1982 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("POSITIVE_DEFINITE_POSITIVE_SEMIDEFINITE"), thm_store.get("POSITIVE_SEMIDEFINITE_COVARIANCE")])), t1981)
  thm_store.set("POSITIVE_DEFINITE_COVARIANCE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_definite(matrix_mul(transp(A), A)) == invertible(A)"), t1982))
}

///|
/// POSITIVE_DEFINITE_SIMILAR
fn step_180() -> Unit raise {
  let t1983 = @simp.simp_tac(@list.List([thm_store.get("POSITIVE_DEFINITE_POSITIVE_SEMIDEFINITE"), thm_store.get("POSITIVE_SEMIDEFINITE_SIMILAR"), thm_store.get("INVERTIBLE_MATRIX_MUL"), @vectors.thm("INVERTIBLE_TRANSP")]))
  thm_store.set("POSITIVE_DEFINITE_SIMILAR", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], positive_definite(A) && invertible(B) → positive_definite(matrix_mul(transp(B), matrix_mul(A, B)))"), t1983))
}

///|
/// POSITIVE_DEFINITE_DIAGONAL_MATRIX
fn step_181() -> Unit raise {
  let t2010 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), @real.thm("REAL_LT_MUL"), @real.thm("REAL_LT_POW_2")]))
  let t2009 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2008 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), @class.thm("NOT_IMP"), @vectors.thm("VEC_COMPONENT")]))
  let t2005 = @simp.gen_rewrite_rule(fn(x2002 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2003 = @equal.rand_conv(x2002)
    fn(x2004 : @kernel.Term) -> @kernel.Thm raise {
      s2003(x2004)
    }
  }, @list.List([@cart.thm("CART_EQ")]))
  let t2007 = @tactics.first_x_assum(fn(x2006 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1999 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2000 = @tactics.mp_tac(x1999)
      fn(x2001 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2000(x2001)
      }
    })(t2005(x2006))
  })
  let t1998 = @simp.asm_simp_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG"), @realax.thm("REAL_LE_MUL"), @realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_LT_IMP_LE")]))
  let t1997 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * ((d : Real) * x) == d * (x * x)"))]))
  let t1996 = @tactics.match_mp_tac(@iterate.thm("SUM_POS_LT"))
  let t1995 = @simp.simp_tac(@list.List([@iterate.thm("SUM_DELTA")]))
  let t1994 = @tactics.conv_tac(@equal.rand_conv(@equal.once_depth_conv(@equal.sym_conv)))
  let t1993 = @simp.simp_tac(@list.List([@class.thm("COND_RATOR"), @class.thm("COND_RAND"), @calc_int.thm("REAL_MUL_LZERO")]))
  let t1992 = @simp.simp_tac(@list.List([@vectors.thm("matrix_vector_mul"), @cart.thm("LAMBDA_BETA"), @vectors.thm("dot")]))
  let t1989 = @simp.gen_rewrite_rule(fn(x1988 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1988
  }, @list.List([thm_store.get("DIAGONAL_MATRIX")]))
  let t1991 = @tactics.first_assum(fn(x1990 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x1985 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s1986 = @tactics.subst1_tac(x1985)
      fn(x1987 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s1986(x1987)
      }
    })(t1989(x1990))
  })
  let t1984 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2011 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("positive_definite"), thm_store.get("DIAGONAL_IMP_SYMMETRIC_MATRIX")])), t1984), t1991), t1992), t1993), t1994), t1995), t1996), t1997), t1998), t2007), t2008), t2009), t2010)
  thm_store.set("POSITIVE_DEFINITE_DIAGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ D : Cart[Cart[Real, N], N], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(D) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → real_of_num(0) < (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(D, i), i)) → (positive_definite : (Cart[Cart[Real, N], N]) -> Bool)(D)"), t2011))
}

///|
/// POSITIVE_DEFINITE_DIAGONAL_MATRIX_EQ
fn step_182() -> Unit raise {
  let t2022 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @vectors.thm("MATRIX_VECTOR_MUL_BASIS"), @vectors.thm("column"), @cart.thm("LAMBDA_BETA"), @vectors.thm("BASIS_NONZERO")]))
  let t2018 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])((i : Num))")
  let t2021 = @tactics.first_x_assum(fn(x2020 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2015 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2016 = @tactics.mp_tac(x2015)
      fn(x2017 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2016(x2017)
      }
    })(((x2019 : @kernel.Thm) => @bool.spec(t2018, x2019))(x2020))
  })
  let t2014 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2013 = @simp.rewrite_tac(@list.List([thm_store.get("positive_definite")]))
  let t2012 = @simp.asm_simp_tac(@list.List([thm_store.get("POSITIVE_DEFINITE_DIAGONAL_MATRIX")]))
  let t2023 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t2012), t2013), t2014), t2021), t2022)
  thm_store.set("POSITIVE_DEFINITE_DIAGONAL_MATRIX_EQ", @tactics.prove(@term_syntax.parse_term("∀ D : Cart[Cart[Real, N], N], (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(D) → (positive_definite : (Cart[Cart[Real, N], N]) -> Bool)(D) == (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → real_of_num(0) < (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(D, i), i))"), t2023))
}

///|
/// DIAGONAL_POSITIVE_DEFINITE
fn step_183() -> Unit raise {
  let t2032 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_BASIS"), @vectors.thm("column"), @vectors.thm("DOT_BASIS"), @cart.thm("LAMBDA_BETA"), @vectors.thm("BASIS_NONZERO")]))
  let t2028 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])((i : Num))")
  let t2031 = @tactics.first_x_assum(fn(x2030 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2025 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2026 = @tactics.mp_tac(x2025)
      fn(x2027 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2026(x2027)
      }
    })(((x2029 : @kernel.Thm) => @bool.spec(t2028, x2029))(x2030))
  })
  let t2024 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2033 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("positive_definite")])), t2024), t2031), t2032)
  thm_store.set("DIAGONAL_POSITIVE_DEFINITE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ i : Num, (positive_definite : (Cart[Cart[Real, N], N]) -> Bool)(A) && 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → real_of_num(0) < (op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(A, i), i)"), t2033))
}

///|
/// TRACE_POSITIVE_DEFINITE
fn step_184() -> Unit raise {
  let t2034 = @simp.simp_tac(@list.List([thm_store.get("trace"), @iterate.thm("SUM_POS_LT_ALL"), thm_store.get("DIAGONAL_POSITIVE_DEFINITE"), @iterate.thm("IN_NUMSEG"), @iterate.thm("FINITE_NUMSEG"), @iterate.thm("NUMSEG_EMPTY"), @arith.thm("NOT_LT"), @cart.thm("DIMINDEX_GE_1")]))
  thm_store.set("TRACE_POSITIVE_DEFINITE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], positive_definite(A) → real_of_num(0) < trace(A)"), t2034))
}

///|
/// POSITIVE_DEFINITE_MAT
fn step_185() -> Unit raise {
  let t2036 = @meson.meson_tac(@list.List([@arith.thm("LE_REFL"), @cart.thm("DIMINDEX_GE_1")]))
  let t2035 = @simp.simp_tac(@list.List([@vectors.thm("mat"), @cart.thm("LAMBDA_BETA"), @real.thm("REAL_OF_NUM_LT")]))
  let t2037 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("POSITIVE_DEFINITE_DIAGONAL_MATRIX_EQ"), thm_store.get("DIAGONAL_MATRIX_MAT")])), t2035), t2036)
  thm_store.set("POSITIVE_DEFINITE_MAT", @tactics.prove(@term_syntax.parse_term("∀ m : Num, (positive_definite : (Cart[Cart[Real, N], N]) -> Bool)((mat : (Num) -> Cart[Cart[Real, N], N])(m)) == (0 < m)"), t2037))
}

///|
/// POSITIVE_DEFINITE_ID
fn step_186() -> Unit raise {
  let t2038 = @simp.rewrite_tac(@list.List([thm_store.get("POSITIVE_DEFINITE_MAT"), @calc_num.thm("ARITH")]))
  thm_store.set("POSITIVE_DEFINITE_ID", @tactics.prove(@term_syntax.parse_term("(positive_definite : (Cart[Cart[Real, N], N]) -> Bool)((mat : (Num) -> Cart[Cart[Real, N], N])(1))"), t2038))
}

///|
/// POSITIVE_SEMIDEFINITE_MAT
fn step_187() -> Unit raise {
  let t2040 = @meson.meson_tac(@list.List([@arith.thm("LE_REFL"), @cart.thm("DIMINDEX_GE_1")]))
  let t2039 = @simp.simp_tac(@list.List([@vectors.thm("mat"), @cart.thm("LAMBDA_BETA"), @realarith.thm("REAL_POS")]))
  let t2041 = @tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("POSITIVE_SEMIDEFINITE_DIAGONAL_MATRIX_EQ"), thm_store.get("DIAGONAL_MATRIX_MAT")])), t2039), t2040)
  thm_store.set("POSITIVE_SEMIDEFINITE_MAT", @tactics.prove(@term_syntax.parse_term("∀ m : Num, (positive_semidefinite : (Cart[Cart[Real, N], N]) -> Bool)((mat : (Num) -> Cart[Cart[Real, N], N])(m))"), t2041))
}

///|
/// NEARBY_POSITIVE_DEFINITE_MATRIX
fn step_188() -> Unit raise {
  let t2042 = @simp.simp_tac(@list.List([thm_store.get("NEARBY_POSITIVE_DEFINITE_MATRIX_GEN"), thm_store.get("POSITIVE_DEFINITE_ID")]))
  thm_store.set("NEARBY_POSITIVE_DEFINITE_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ x : Real, positive_semidefinite(A) && real_of_num(0) < x → positive_definite(A + op_pct_pct(x, mat(1)))"), t2042))
}

///|
/// POSITIVE_SEMIDEFINITE_ANTISYM
fn step_189() -> Unit raise {
  let t2057 = @tactics.match_mp_tac(@theorems.thm("MONO_FORALL"))
  let t2056 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP"), @theorems.thm("AND_FORALL_THM")]))
  let t2055 = @tactics.disch_then(@tactics.conjuncts_then(fn(x2054 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2051 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2052 = @tactics.mp_tac(x2051)
      fn(x2053 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2052(x2053)
      }
    })(@bool.conjunct2(x2054))
  }))
  let t2050 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_LNEG"), @vectors.thm("DOT_RNEG"), @theorems.thm("IMP_IMP")]))
  let t2049 = @simp.rewrite_tac(@list.List([thm_store.get("positive_semidefinite")]))
  let t2048 = @tactics.repeat_tac(@tactics.pop_assum(fn(x2045 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2046 = @tactics.mp_tac(x2045)
    fn(x2047 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2046(x2047)
    }
  }))
  let t2044 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_EQ_0"), @equal.gsym(thm_store.get("POSITIVE_SEMIDEFINITE_ZERO_FORM_EQ"))]))
  let t2043 = @simp.asm_rewrite_tac(@list.List([thm_store.get("POSITIVE_SEMIDEFINITE_MAT"), @vectors.thm("MATRIX_NEG_0")]))
  let t2058 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac), @tactics.strip_tac), t2043), t2044), t2048), t2049), t2050), t2055), t2056), t2057), @calc_rat.real_arith_tac)
  thm_store.set("POSITIVE_SEMIDEFINITE_ANTISYM", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (positive_semidefinite(A) && positive_semidefinite(-A)) == (A == mat(0))"), t2058))
}

///|
/// LOEWNER_ORDER_ANTISYM
fn step_190() -> Unit raise {
  let t2067 = @tactics.conv_tac(@vectors.matrix_arith)
  let t2066 = @simp.gen_rewrite_tac(fn(x2063 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2064 = @equal.rand_conv(x2063)
    fn(x2065 : @kernel.Term) -> @kernel.Thm raise {
      s2064(x2065)
    }
  }, @list.List([@equal.gsym(thm_store.get("POSITIVE_SEMIDEFINITE_ANTISYM"))]))
  let t2062 = @simp.gen_rewrite_tac(fn(x2059 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2060 = @equal.rand_conv(x2059)
    fn(x2061 : @kernel.Term) -> @kernel.Thm raise {
      s2060(x2061)
    }
  }, @list.List([@equal.gsym(@vectors.thm("MATRIX_SUB_EQ"))]))
  let t2068 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2062), t2066), @tactics.ap_term_tac), @tactics.ap_term_tac), t2067)
  thm_store.set("LOEWNER_ORDER_ANTISYM", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ B : Cart[Cart[Real, N], N], (positive_semidefinite(A - B) && positive_semidefinite(B - A)) == (A == B)"), t2068))
}

///|
/// HADAMARD_INEQUALITY_ROW
fn step_191() -> Unit raise {
  let t2290 = @simp.simp_tac(@list.List([@vectors.thm("matrix_mul"), @vectors.thm("NORM_POW_2"), @vectors.thm("dot"), @cart.thm("LAMBDA_BETA"), @vectors.thm("dot")]))
  let t2289 = @simp.rewrite_tac(@list.List([@vectors.thm("transp"), @equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t2288 = @simp.expand_tac("B")
  let t2287 = @tactics.match_mp_tac(@products.thm("PRODUCT_EQ_NUMSEG"))
  let t2286 = @tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE"))
  let t2285 = @tactics.disch_then(fn(x2282 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2283 = @tactics.subst1_tac(x2282)
    fn(x2284 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2283(x2284)
    }
  })
  let t2281 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t2280 = @simp.simp_tac(@list.List([@vectors.thm("TRANSP_TRANSP"), @vectors.thm("row"), @cart.thm("LAMBDA_ETA"), @cart.thm("LAMBDA_BETA")]))
  let t2279 = @simp.expand_tac("B")
  let t2278 = @simp.simp_tac(@list.List([thm_store.get("DIAGONAL_MATRIX_MUL_EQ"), @sets.thm("pairwise"), @equal.gsym(@vectors.thm("ROW_TRANSP")), @iterate.thm("IN_NUMSEG")]))
  let t2272 = @drule.part_match(fn(x2271 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x2271))
  }, thm_store.get("DET_DIAGONAL"))
  let t2267 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("DET_MUL"))]))
  let t2266 = @simp.gen_rewrite_tac(fn(x2265 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2259 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2260 = @equal.land_conv(x2259)
      fn(x2261 : @kernel.Term) -> @kernel.Thm raise {
        s2260(x2261)
      }
    })((fn(x2262 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2263 = @equal.rand_conv(x2262)
      fn(x2264 : @kernel.Term) -> @kernel.Thm raise {
        s2263(x2264)
      }
    })(x2265))
  }, @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t2258 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @equal.gsym(@products.thm("PRODUCT_MUL_NUMSEG"))]))
  let t2257 = @simp.simp_tac(@list.List([@products.thm("PRODUCT_POS_LE_NUMSEG"), @vectors.thm("NORM_POS_LE"), @real.thm("REAL_LE_SQUARE_ABS")]))
  let t2256 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (y : Real) && abs((x : Real)) <= abs(y) → abs(x) <= y")))
  let t2254 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t2253 = @simp.expand_tac("a")
  let t2252 = @simp.asm_simp_tac(@list.List([]))
  let t2250 = @term_syntax.parse_term("norm((a : (Num) -> Cart[Real, N])((i : Num)))")
  let t2251 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t2250)
  let t2249 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t2248 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE"), @vectors.thm("row"), @cart.thm("LAMBDA_ETA")]))
  let t2255 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@products.thm("PRODUCT_LE_NUMSEG")), t2248), t2249), @tactics.strip_tac), t2251), t2252), t2253), t2254)])
  let t2246 = @term_syntax.parse_term("(product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (norm : (Cart[Real, N]) -> Real)((b : (Num) -> Cart[Real, N])(i)))")
  let t2247 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t2246)
  let t2244 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t2243 = @list.List([@tactics.all_tac, @simp.once_rewrite_tac(@list.List([@vectors.thm("ORTHOGONAL_SYM")]))])
  let t2240 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((m : Num) == (n : Num)) → n < m || m < n")))
  let t2242 = @tactics.first_assum(fn(x2241 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.disj_cases_tac(t2240(x2241))
  })
  let t2239 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("orthogonal"))]))
  let t2238 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t2237 = @tactics.conv_tac(@equal.sym_conv)
  let t2236 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_EQ_0"), @real.thm("REAL_DIV_RMUL")]))
  let t2235 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_RZERO"), @calc_int.thm("REAL_MUL_RZERO"), @class.thm("COND_ID")]))
  let t2234 = @class.asm_cases_tac(@term_syntax.parse_term("(b : (Num) -> Cart[Real, N])((j : Num)) == vec(0)"))
  let t2233 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LMUL")]))
  let t2232 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t2231 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ_NUMSEG"))
  let t2230 = @simp.simp_tac(@list.List([@vectors.thm("DOT_LSUM"), @iterate.thm("FINITE_NUMSEG")]))
  let t2229 = @list.List([@simp.asm_rewrite_tac(@list.List([@iterate.thm("SUM_DELTA"), @iterate.thm("IN_NUMSEG")])), @tactics.all_tac])
  let t2227 = @term_syntax.parse_term("sum(op_dot_dot(1, (i : Num) - 1), (k : Num) => if k == (j : Num) { dot((a : (Num) -> Cart[Real, N])(i), (b : (Num) -> Cart[Real, N])(j)) } else { real_of_num(0) })")
  let t2228 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t2227)
  let t2225 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_LE_SQUARE"), @vectors.thm("DOT_POS_LE")]))
  let t2224 = @tactics.match_mp_tac(@real.thm("REAL_LE_DIV"))
  let t2226 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) / (y : Real) * x == x * x / y"))])), t2224), t2225), @tactics.ap_term_tac])
  let t2223 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && x == (y : Real) → y <= real_of_num(2) * x")))
  let t2222 = @simp.rewrite_tac(@list.List([]))
  let t2221 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t2220 = @tactics.match_mp_tac(@iterate.thm("SUM_LE_NUMSEG"))
  let t2219 = @simp.simp_tac(@list.List([@vectors.thm("DOT_RSUM"), @iterate.thm("FINITE_NUMSEG"), @vectors.thm("DOT_RMUL"), @equal.gsym(@iterate.thm("SUM_LMUL"))]))
  let t2218 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + (b : Real) - (x : Real) <= a) == (b <= x)"))]))
  let t2217 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_LE"), @vectors.vector_arith(@term_syntax.parse_term("dot((x : Cart[Real, N]) - (y : Cart[Real, N]), x - y) == dot(x, x) + dot(y, y) - real_of_num(2) * dot(x, y)"))]))
  let t2213 = @term_syntax.parse_term("(i : Num)")
  let t2216 = @tactics.first_assum(fn(x2215 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2212 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2209 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s2210 = @tactics.subst1_tac(x2209)
        fn(x2211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2210(x2211)
        }
      })(@equal.sym(x2212))
    })(((x2214 : @kernel.Thm) => @bool.spec(t2213, x2214))(x2215))
  })
  let t2245 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), @tactics.strip_tac), t2216), t2217), t2218), t2219), t2220), t2221), @tactics.strip_tac), t2222), t2223), @tactics.conj_tac), t2226), t2228), @tactics.conj_tac), t2229), t2230), t2231), t2232), @tactics.strip_tac), t2233), t2234), t2235), @class.cond_cases_tac), t2236), t2237), t2238), @tactics.disj2_tac), t2239), t2242), t2243), t2244), @int.asm_arith_tac), @tactics.all_tac])
  let t2208 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((b : (Num) -> Cart[Real, N])(i)) <= (norm : (Cart[Real, N]) -> Real)((a : (Num) -> Cart[Real, N])(i))"), fn(x2205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2206 = @tactics.assume_tac(x2205)
    fn(x2207 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2206(x2207)
    }
  })
  let t2199 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t2198 = @list.List([@tactics.all_tac, @simp.once_rewrite_tac(@list.List([@vectors.thm("ORTHOGONAL_SYM")]))])
  let t2195 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((m : Num) == (n : Num)) → n < m || m < n")))
  let t2197 = @tactics.first_assum(fn(x2196 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.disj_cases_tac(t2195(x2196))
  })
  let t2194 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("orthogonal"))]))
  let t2193 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t2200 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t2193), @tactics.disj2_tac), t2194), t2197), t2198), t2199), @int.asm_arith_tac)
  let t2192 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_EQ_0"), @real.thm("REAL_DIV_RMUL")]))
  let t2191 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_RZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t2201 = @list.List([@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(b : (Num) -> Cart[Real, N])((m : Num)) == vec(0)")), t2191), t2192), t2200])
  let t2190 = @simp.asm_rewrite_tac(@list.List([]))
  let t2189 = @simp.asm_rewrite_tac(@list.List([]))
  let t2188 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t2202 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@iterate.thm("SUM_EQ_NUMSEG")), t2188), @tactics.strip_tac), t2189), @class.cond_cases_tac), t2190), t2201)
  let t2187 = @simp.asm_rewrite_tac(@list.List([]))
  let t2203 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("SUM_DELTA"), @iterate.thm("IN_NUMSEG")])), @class.cond_cases_tac), t2187), @int.asm_arith_tac), t2202])
  let t2185 = @term_syntax.parse_term("sum(op_dot_dot(1, (n : Num) - 1), (j : Num) => if j == (m : Num) { dot((a : (Num) -> Cart[Real, N])(n), (b : (Num) -> Cart[Real, N])(m)) } else { real_of_num(0) })")
  let t2186 = @tactics.trans_tac(@theorems.thm("EQ_TRANS"))(t2185)
  let t2184 = @simp.simp_tac(@list.List([@vectors.thm("DOT_LSUM"), @iterate.thm("FINITE_NUMSEG"), @vectors.thm("DOT_LMUL")]))
  let t2183 = @simp.rewrite_tac(@list.List([@vectors.thm("orthogonal"), @vectors.thm("DOT_LSUB"), @realarith.thm("REAL_SUB_0")]))
  let t2179 = @term_syntax.parse_term("(n : Num)")
  let t2182 = @tactics.first_x_assum(fn(x2181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2178 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2175 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s2176 = @tactics.subst1_tac(x2175)
        fn(x2177 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2176(x2177)
        }
      })(@equal.sym(x2178))
    })(((x2180 : @kernel.Thm) => @bool.spec(t2179, x2180))(x2181))
  })
  let t2174 = @tactics.x_gen_tac(@term_syntax.parse_term("(m : Num)"))
  let t2173 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t2172 = @simp.gen_rewrite_tac(fn(x2171 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2165 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2166 = @equal.land_conv(x2165)
      fn(x2167 : @kernel.Term) -> @kernel.Thm raise {
        s2166(x2167)
      }
    })((fn(x2168 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2169 = @equal.once_depth_conv(x2168)
      fn(x2170 : @kernel.Term) -> @kernel.Thm raise {
        s2169(x2170)
      }
    })(x2171))
  }, @list.List([@theorems.thm("RIGHT_IMP_FORALL_THM")]))
  let t2164 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t2163 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2162 = @tactics.match_mp_tac(@arith.thm("num_WF"))
  let t2161 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((j : Num) < (n : Num) && 1 <= n && n <= (N : Num) && 1 <= j && j <= N && !(n == j)) == ((1 <= n && n <= N) && 1 <= j && j <= N && j < n)"))]))
  let t2160 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t2159 = @simp.gen_rewrite_tac(fn(x2158 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2158
  }, @list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t2157 = @list.List([@meson.meson_tac(@list.List([@vectors.thm("ORTHOGONAL_SYM")])), @tactics.all_tac])
  let t2156 = @simp.rewrite_tac(@list.List([]))
  let t2155 = @tactics.match_mp_tac(@arith.thm("WLOG_LT"))
  let t2204 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")])), t2155), t2156), @tactics.conj_tac), t2157), t2159), t2160), t2161), t2162), t2163), t2164), t2172), t2173), @tactics.disch_tac), t2174), @tactics.strip_tac), t2182), t2183), t2184), t2186), @tactics.conj_tac), t2203), @tactics.all_tac])
  let t2154 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(i == j) → (orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool)((b : (Num) -> Cart[Real, N])(i), b(j))"), fn(x2151 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2152 = @tactics.assume_tac(x2151)
    fn(x2153 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2152(x2153)
    }
  })
  let t2147 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA")]))
  let t2146 = @simp.expand_tac("B")
  let t2145 = @simp.gen_rewrite_tac(fn(x2144 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2144
  }, @list.List([@cart.thm("CART_EQ")]))
  let t2143 = @tactics.match_mp_tac(@real.thm("REAL_EQ_IMP_LE"))
  let t2148 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2140 = @tactics.subst1_tac(x2139)
      fn(x2141 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2140(x2141)
      }
    })(@equal.sym(x2142))
  }), t2143), @tactics.ap_term_tac), @tactics.ap_term_tac), t2145), t2146), t2147)
  let t2136 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t2134 = @int.arith_rule(@term_syntax.parse_term("SUC((n : Num)) == (k : Num) → !(k <= n)"))
  let t2135 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_REFL"), @cart.thm("LAMBDA_BETA"), @equal.gsym(@vectors.thm("VECTOR_SUB")), t2134]))
  let t2133 = @class.asm_cases_tac(@term_syntax.parse_term("SUC((n : Num)) == (k : Num)"))
  let t2132 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA")]))
  let t2131 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t2130 = @simp.gen_rewrite_tac(fn(x2129 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2129
  }, @list.List([@cart.thm("CART_EQ")]))
  let t2137 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x2128 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2126 = @tactics.subst1_tac(x2125)
      fn(x2127 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2126(x2127)
      }
    })(@equal.sym(x2128))
  }), @tactics.ap_term_tac), t2130), t2131), t2132), @tactics.strip_tac), t2133), t2135), t2136), @int.asm_arith_tac)
  let t2124 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA")]))
  let t2123 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool)) && p → p && q")))
  let t2122 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num)"))
  let t2121 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t2120 = @tactics.match_mp_tac(@vectors.thm("SPAN_SUPERSET"))
  let t2119 = @tactics.match_mp_tac(@vectors.thm("SPAN_MUL"))
  let t2118 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t2117 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t2116 = @tactics.match_mp_tac(@vectors.thm("SPAN_VSUM"))
  let t2138 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("SPAN_NEG")), t2116), t2117), t2118), @tactics.strip_tac), t2119), t2120), t2121), t2122), t2123), t2124), @int.asm_arith_tac), t2137])
  let t2115 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("row"), @cart.thm("LAMBDA_ETA"), @int.arith_rule(@term_syntax.parse_term("1 <= SUC((n : Num))"))]))
  let t2112 = @term_syntax.parse_term("-vsum(op_dot_dot(1, SUC((n : Num)) - 1), (i : Num) => op_pct(dot((a : (Num) -> Cart[Real, N])(SUC(n)), (b : (Num) -> Cart[Real, N])(i)) / dot(b(i), b(i)), b(i)))")
  let t2113 = @term_syntax.parse_term("SUC((n : Num))")
  let t2114 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i <= (n : Num) { (b : (Num) -> Cart[Real, N])(i) } else { (a : (Num) -> Cart[Real, N])(i) })"), t2113, t2112]), thm_store.get("DET_ROW_SPAN")))
  let t2108 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= (k : Num)) → SUC(k) <= n")))
  let t2110 = @tactics.first_x_assum(fn(x2109 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2106 = @tactics.assume_tac(x2105)
      fn(x2107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2106(x2107)
      }
    })(t2108(x2109))
  })
  let t2104 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t2103 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2111 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))), t2103), t2104), @int.asm_arith_tac), t2110])
  let t2102 = @class.asm_cases_tac(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) <= (n : Num)"))
  let t2099 = @tactics.disch_then(fn(x2098 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2095 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2096 = @tactics.subst1_tac(x2095)
      fn(x2097 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2096(x2097)
      }
    })(@equal.sym(x2098))
  })
  let t2100 = @tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t2099)
  let t2094 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (n : Num) → !(n <= 0)"))]))
  let t2093 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t2101 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.ap_term_tac, @simp.expand_tac("a")), t2093), t2094), t2100])
  let t2149 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@nums.thm("num_INDUCTION")), @tactics.conj_tac), t2101), t2102), t2111), t2114), t2115), @tactics.ants_tac), t2138), t2148])
  let t2090 = @term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))")
  let t2150 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, det(lambda((i : Num) => if i <= n { (b : (Num) -> Cart[Real, N])(i) } else { (a : (Num) -> Cart[Real, N])(i) })) == det((A : Cart[Cart[Real, N], N]))"), fn(x2092 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2087 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2088 = @tactics.mp_tac(x2087)
      fn(x2089 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2088(x2089)
      }
    })(((x2091 : @kernel.Thm) => @bool.spec(t2090, x2091))(x2092))
  }), t2149), @tactics.all_tac])
  let t2085 = @term_syntax.parse_term("abs(det((B : Cart[Cart[Real, N], N])))")
  let t2086 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t2085)
  let t2084 = @simp.abbrev_tac(@term_syntax.parse_term("(B : Cart[Cart[Real, N], N]) == lambda((i : Num) => (b : (Num) -> Cart[Real, N])(i))"))
  let t2082 = @tactics.disch_then(fn(x2081 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x2081))
  })
  let t2080 = @simp.asm_simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), @int.arith_rule(@term_syntax.parse_term("1 <= (x : Num) && x <= (y : Num) - 1 → x < y"))]))
  let t2079 = @tactics.match_mp_tac(@vectors.thm("VSUM_EQ"))
  let t2078 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2077 = @simp.rewrite_tac(@list.List([@define.thm("admissible")]))
  let t2076 = @tactics.match_mp_tac(@define.thm("ADMISSIBLE_IMP_SUPERADMISSIBLE"))
  let t2075 = @simp.rewrite_tac(@list.List([@wf.thm("WF_num")]))
  let t2083 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(op_lt : (Num, Num) -> Bool)")), t2075), t2076), t2077), t2078), @tactics.ap_term_tac), t2079), t2080), t2082])
  let t2073 = @term_syntax.parse_term("∃ b : (Num) -> Cart[Real, N], ∀ j : Num, b(j) == (a : (Num) -> Cart[Real, N])(j) - vsum(op_dot_dot(1, j - 1), (i : Num) => op_pct(dot(a(j), b(i)) / dot(b(i), b(i)), b(i)))")
  let t2074 = (fn(x2072 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2069 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2070 = @tactics.mp_tac(x2069)
      fn(x2071 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2070(x2071)
      }
    })(@bool.disch_all(x2072))
  })(@define.instantiate_casewise_recursion(t2073))
  let t2291 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.abbrev_tac(@term_syntax.parse_term("(a : (Num) -> Cart[Real, N]) == ((i : Num) => op_dollar((A : Cart[Cart[Real, N], N]), i))"))), t2074), @tactics.ants_tac), t2083), t2084), t2086), @tactics.conj_tac), t2150), t2154), t2204), t2208), t2245), t2247), @tactics.conj_tac), t2255), t2256), t2257), t2258), t2266), t2267), fn(x2277 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x2276 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2274 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x2273 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x2268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s2269 = @tactics.mp_tac(x2268)
            fn(x2270 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s2269(x2270)
            }
          })(t2272(x2273))
        })(@equal.lhand(x2274))
      })((fn(x2275 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x2275.1
      })(x2276))
    })(x2277)(x2277)
  }), t2278), t2279), t2280), t2281), t2285), t2286), t2287), t2288), t2289), t2290)
  thm_store.set("HADAMARD_INEQUALITY_ROW", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], abs((det : (Cart[Cart[Real, N], N]) -> Real)(A)) <= (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (norm : (Cart[Real, N]) -> Real)((row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)))"), t2291))
}

///|
/// HADAMARD_INEQUALITY_COLUMN
fn step_192() -> Unit raise {
  let t2292 = @simp.simp_tac(@list.List([@equal.gsym(@vectors.thm("ROW_TRANSP")), thm_store.get("HADAMARD_INEQUALITY_ROW")]))
  let t2293 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))), t2292)
  thm_store.set("HADAMARD_INEQUALITY_COLUMN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], abs((det : (Cart[Cart[Real, N], N]) -> Real)(A)) <= (product : ((Num) -> Bool, (Num) -> Real) -> Real)(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (norm : (Cart[Real, N]) -> Real)((column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)))"), t2293))
}

///|
/// orthogonal_transformation
fn step_193() -> Unit raise {
  thm_store.set("orthogonal_transformation", @pair.new_definition(@term_syntax.parse_term("(orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)((f : (Cart[Real, N]) -> Cart[Real, N])) == (linear(f) && (∀ v : Cart[Real, N], ∀ w : Cart[Real, N], dot(f(v), f(w)) == dot(v, w)))")))
}

///|
/// ORTHOGONAL_TRANSFORMATION
fn step_194() -> Unit raise {
  let t2294 = @meson.meson_tac(@list.List([@vectors.thm("LINEAR_ADD")]))
  let t2295 = @tactics.then_tac(@simp.simp_tac(@list.List([@vectors.thm("DOT_NORM")])), t2294)
  let t2296 = @list.List([@meson.meson_tac(@list.List([@vectors.thm("vector_norm")])), t2295])
  let t2297 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("orthogonal_transformation")]))), @tactics.eq_tac), t2296)
  thm_store.set("ORTHOGONAL_TRANSFORMATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], orthogonal_transformation(f) == (linear(f) && (∀ v : Cart[Real, _], norm(f(v)) == norm(v)))"), t2297))
}

///|
/// ORTHOGONAL_ORTHOGONAL_TRANSFORMATION
fn step_195() -> Unit raise {
  let t2298 = @simp.simp_tac(@list.List([@vectors.thm("orthogonal"), thm_store.get("orthogonal_transformation")]))
  thm_store.set("ORTHOGONAL_ORTHOGONAL_TRANSFORMATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], orthogonal_transformation(f) → orthogonal(f(x), f(y)) == orthogonal(x, y)"), t2298))
}

///|
/// ORTHOGONAL_TRANSFORMATION_COMPOSE
fn step_196() -> Unit raise {
  let t2299 = @simp.simp_tac(@list.List([thm_store.get("orthogonal_transformation"), @vectors.thm("LINEAR_COMPOSE"), @trivia.thm("o_THM")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_COMPOSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], orthogonal_transformation(f) && orthogonal_transformation(g) → orthogonal_transformation(o(f, g))"), t2299))
}

///|
/// ORTHOGONAL_TRANSFORMATION_NEG
fn step_197() -> Unit raise {
  let t2300 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION"), @vectors.thm("LINEAR_COMPOSE_NEG_EQ"), @vectors.thm("NORM_NEG")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_NEG", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation((x : Cart[Real, N]) => -f(x)) == orthogonal_transformation(f)"), t2300))
}

///|
/// ORTHOGONAL_TRANSFORMATION_LINEAR
fn step_198() -> Unit raise {
  let t2301 = @simp.simp_tac(@list.List([thm_store.get("orthogonal_transformation")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_LINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → linear(f)"), t2301))
}

///|
/// ORTHOGONAL_TRANSFORMATION_INJECTIVE
fn step_199() -> Unit raise {
  let t2302 = @simp.simp_tac(@list.List([@vectors.thm("LINEAR_INJECTIVE_0"), thm_store.get("ORTHOGONAL_TRANSFORMATION"), @equal.gsym(@vectors.thm("NORM_EQ_0"))]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_INJECTIVE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], f(x) == f(y) → x == y)"), t2302))
}

///|
/// ORTHOGONAL_TRANSFORMATION_SURJECTIVE
fn step_200() -> Unit raise {
  let t2303 = @meson.meson_tac(@list.List([@vectors.thm("LINEAR_INJECTIVE_IMP_SURJECTIVE"), thm_store.get("ORTHOGONAL_TRANSFORMATION_INJECTIVE"), thm_store.get("orthogonal_transformation")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_SURJECTIVE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → (∀ y : Cart[Real, N], ∃ x : Cart[Real, N], f(x) == y)"), t2303))
}

///|
/// orthogonal_matrix
fn step_201() -> Unit raise {
  thm_store.set("orthogonal_matrix", @pair.new_definition(@term_syntax.parse_term("(orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)((Q : Cart[Cart[Real, N], N])) == (matrix_mul(transp(Q), Q) == mat(1) && matrix_mul(Q, transp(Q)) == mat(1))")))
}

///|
/// ORTHOGONAL_MATRIX
fn step_202() -> Unit raise {
  let t2304 = @meson.meson_tac(@list.List([@vectors.thm("MATRIX_LEFT_RIGHT_INVERSE"), thm_store.get("orthogonal_matrix")]))
  thm_store.set("ORTHOGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("orthogonal_matrix((Q : Cart[Cart[Real, N], N])) == (matrix_mul(transp(Q), Q) == mat(1))"), t2304))
}

///|
/// ORTHOGONAL_MATRIX_ALT
fn step_203() -> Unit raise {
  let t2305 = @meson.meson_tac(@list.List([@vectors.thm("MATRIX_LEFT_RIGHT_INVERSE"), thm_store.get("orthogonal_matrix")]))
  thm_store.set("ORTHOGONAL_MATRIX_ALT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], orthogonal_matrix(A) == (matrix_mul(A, transp(A)) == mat(1))"), t2305))
}

///|
/// ORTHOGONAL_MATRIX_TRANSP
fn step_204() -> Unit raise {
  let t2306 = @simp.rewrite_tac(@list.List([thm_store.get("orthogonal_matrix"), @vectors.thm("TRANSP_TRANSP"), @theorems.thm("CONJ_ACI")]))
  thm_store.set("ORTHOGONAL_MATRIX_TRANSP", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], orthogonal_matrix(transp(A)) == orthogonal_matrix(A)"), t2306))
}

///|
/// ORTHOGONAL_MATRIX_TRANSP_LMUL
fn step_205() -> Unit raise {
  let t2307 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX")]))
  thm_store.set("ORTHOGONAL_MATRIX_TRANSP_LMUL", @tactics.prove(@term_syntax.parse_term("∀ P : Cart[Cart[Real, N], N], orthogonal_matrix(P) → matrix_mul(transp(P), P) == mat(1)"), t2307))
}

///|
/// ORTHOGONAL_MATRIX_TRANSP_RMUL
fn step_206() -> Unit raise {
  let t2308 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_ALT")]))
  thm_store.set("ORTHOGONAL_MATRIX_TRANSP_RMUL", @tactics.prove(@term_syntax.parse_term("∀ P : Cart[Cart[Real, N], N], orthogonal_matrix(P) → matrix_mul(P, transp(P)) == mat(1)"), t2308))
}

///|
/// NORM_VECTORIZE_ORTHOGONAL_MATRIX_RMUL
fn step_207() -> Unit raise {
  let t2328 = @tactics.match_accept_tac(thm_store.get("TRACE_MUL_SYM"))
  let t2327 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_TRANSP_RMUL"), @vectors.thm("MATRIX_MUL_RID")]))
  let t2326 = @simp.gen_rewrite_tac(fn(x2325 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2321 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2315 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2316 = @equal.land_conv(x2315)
        fn(x2317 : @kernel.Term) -> @kernel.Thm raise {
          s2316(x2317)
        }
      })((fn(x2318 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2319 = @equal.rand_conv(x2318)
        fn(x2320 : @kernel.Term) -> @kernel.Thm raise {
          s2319(x2320)
        }
      })(x2321))
    })((fn(x2322 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2323 = @equal.land_conv(x2322)
      fn(x2324 : @kernel.Term) -> @kernel.Thm raise {
        s2323(x2324)
      }
    })(x2325))
  }, @list.List([@equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC"))]))
  let t2314 = @simp.once_rewrite_tac(@list.List([@vectors.thm("MATRIX_MUL_ASSOC")]))
  let t2313 = @simp.gen_rewrite_tac(fn(x2310 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2311 = @equal.land_conv(x2310)
    fn(x2312 : @kernel.Term) -> @kernel.Thm raise {
      s2311(x2312)
    }
  }, @list.List([thm_store.get("TRACE_MUL_SYM")]))
  let t2309 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ"), thm_store.get("DOT_VECTORIZE"), @vectors.thm("MATRIX_TRANSP_MUL")]))
  let t2329 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2309), t2313), t2314), t2326), t2327), t2328)
  thm_store.set("NORM_VECTORIZE_ORTHOGONAL_MATRIX_RMUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ P : Cart[Cart[Real, N], N], orthogonal_matrix(P) → norm(vectorize(matrix_mul(A, P))) == norm(vectorize(A))"), t2329))
}

///|
/// NORM_VECTORIZE_ORTHOGONAL_MATRIX_LMUL
fn step_208() -> Unit raise {
  let t2333 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_TRANSP")]))
  let t2332 = @tactics.match_mp_tac(thm_store.get("NORM_VECTORIZE_ORTHOGONAL_MATRIX_RMUL"))
  let t2331 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_TRANSP_MUL")]))
  let t2330 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("NORM_VECTORIZE_TRANSP"))]))
  let t2334 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2330), t2331), t2332), t2333)
  thm_store.set("NORM_VECTORIZE_ORTHOGONAL_MATRIX_LMUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ P : Cart[Cart[Real, N], N], orthogonal_matrix(P) → norm(vectorize(matrix_mul(P, A))) == norm(vectorize(A))"), t2334))
}

///|
/// ORTHOGONAL_MATRIX_ID
fn step_209() -> Unit raise {
  let t2335 = @simp.rewrite_tac(@list.List([thm_store.get("orthogonal_matrix"), @vectors.thm("TRANSP_MAT"), @vectors.thm("MATRIX_MUL_LID")]))
  thm_store.set("ORTHOGONAL_MATRIX_ID", @tactics.prove(@term_syntax.parse_term("(orthogonal_matrix : (Cart[Cart[Real, _], _]) -> Bool)((mat : (Num) -> Cart[Cart[Real, _], _])(1))"), t2335))
}

///|
/// ORTHOGONAL_MATRIX_MUL
fn step_210() -> Unit raise {
  let t2346 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("MATRIX_MUL_LID"), @vectors.thm("MATRIX_MUL_RID")]))
  let t2345 = @simp.gen_rewrite_tac(fn(x2344 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2338 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2339 = @equal.land_conv(x2338)
      fn(x2340 : @kernel.Term) -> @kernel.Thm raise {
        s2339(x2340)
      }
    })((fn(x2341 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2342 = @equal.rand_conv(x2341)
      fn(x2343 : @kernel.Term) -> @kernel.Thm raise {
        s2342(x2343)
      }
    })(x2344))
  }, @list.List([@vectors.thm("MATRIX_MUL_ASSOC")]))
  let t2337 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC"))]))
  let t2336 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2347 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("orthogonal_matrix"), @vectors.thm("MATRIX_TRANSP_MUL")])), t2336), t2337), t2345), t2346)
  thm_store.set("ORTHOGONAL_MATRIX_MUL", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, _], _], ∀ B : Cart[Cart[Real, _], _], orthogonal_matrix(A) && orthogonal_matrix(B) → orthogonal_matrix(matrix_mul(A, B))"), t2347))
}

///|
/// ORTHOGONAL_TRANSFORMATION_MATRIX
fn step_211() -> Unit raise {
  let t2376 = @simp.simp_tac(@list.List([@vectors.thm("DOT_MATRIX_PRODUCT"), @vectors.thm("MATRIX_MUL_LID")]))
  let t2375 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_MATRIX_VECTOR_MUL")]))
  let t2374 = @tactics.first_assum(fn(x2372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x2372
    @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@vectors.thm("MATRIX_WORKS"))(th_1))]))
  })
  let t2371 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2365 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2366 = @tactics.assume_tac(x2365)
    fn(x2367 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2366(x2367)
    }
  }, fn(x2368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2369 = @tactics.mp_tac(x2368)
    fn(x2370 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2369(x2370)
    }
  }))
  let t2377 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("orthogonal_matrix"), thm_store.get("ORTHOGONAL_TRANSFORMATION"), @vectors.thm("NORM_EQ")])), t2371), t2374), t2375), t2376)
  let t2364 = @simp.asm_simp_tac(@list.List([@vectors.thm("matrix_mul"), @vectors.thm("columnvector"), @vectors.thm("rowvector"), @vectors.thm("basis"), @cart.thm("LAMBDA_BETA"), @iterate.thm("SUM_DELTA"), @cart.thm("DIMINDEX_1"), @arith.thm("LE_REFL"), @vectors.thm("dot"), @iterate.thm("IN_NUMSEG"), @vectors.thm("mat"), @meson.meson(@list.List([@realax.thm("REAL_MUL_LID"), @calc_int.thm("REAL_MUL_LZERO"), @realarith.thm("REAL_MUL_RID"), @calc_int.thm("REAL_MUL_RZERO")]), @term_syntax.parse_term("(if (b : Bool) { real_of_num(1) } else { real_of_num(0) }) * (x : Real) == (if b { x } else { real_of_num(0) }) && x * (if b { real_of_num(1) } else { real_of_num(0) }) == (if b { x } else { real_of_num(0) })"))]))
  let t2363 = @simp.abbrev_tac(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N]) == matrix_mul(transp(matrix((f : (Cart[Real, N]) -> Cart[Real, N]))), matrix(f))"))
  let t2362 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_MATRIX_VECTOR_MUL")]))
  let t2361 = @tactics.first_assum(fn(x2359 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2359
    @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@vectors.thm("MATRIX_WORKS"))(th))]))
  })
  let t2354 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])((j : Num))")
  let t2355 = @list.List([@term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])((i : Num))"), t2354])
  let t2358 = @tactics.first_x_assum(fn(x2357 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2352 = @tactics.mp_tac(x2351)
      fn(x2353 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2352(x2353)
      }
    })(((x2356 : @kernel.Thm) => @bool.specl(t2355, x2356))(x2357))
  })
  let t2350 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t2349 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t2348 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t2378 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("orthogonal_transformation"), thm_store.get("ORTHOGONAL_MATRIX")])), @tactics.strip_tac), t2348), t2349), @tactics.strip_tac), t2350), @tactics.strip_tac), t2358), t2361), t2362), t2363), t2364), t2377])
  let t2379 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t2378)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) == (linear(f) && orthogonal_matrix(matrix(f)))"), t2379))
}

///|
/// ORTHOGONAL_MATRIX_TRANSFORMATION
fn step_212() -> Unit raise {
  let t2380 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_OF_MATRIX_VECTOR_MUL")]))
  let t2381 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_MATRIX"), @vectors.thm("MATRIX_VECTOR_MUL_LINEAR")])), t2380)
  thm_store.set("ORTHOGONAL_MATRIX_TRANSFORMATION", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], orthogonal_matrix(A) == orthogonal_transformation((x : Cart[Real, N]) => matrix_vector_mul(A, x))"), t2381))
}

///|
/// ORTHOGONAL_MATRIX_MATRIX
fn step_213() -> Unit raise {
  let t2382 = @simp.simp_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_MATRIX")]))
  thm_store.set("ORTHOGONAL_MATRIX_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → orthogonal_matrix(matrix(f))"), t2382))
}

///|
/// ORTHOGONAL_MATRIX_NORM_EQ
fn step_214() -> Unit raise {
  let t2383 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_TRANSFORMATION"), @vectors.thm("MATRIX_VECTOR_MUL_LINEAR"), thm_store.get("ORTHOGONAL_TRANSFORMATION")]))
  thm_store.set("ORTHOGONAL_MATRIX_NORM_EQ", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, _], _], orthogonal_matrix(A) == (∀ x : Cart[Real, _], norm(matrix_vector_mul(A, x)) == norm(x))"), t2383))
}

///|
/// ORTHOGONAL_MATRIX_NORM
fn step_215() -> Unit raise {
  let t2384 = @simp.simp_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_TRANSFORMATION"), thm_store.get("ORTHOGONAL_TRANSFORMATION")]))
  thm_store.set("ORTHOGONAL_MATRIX_NORM", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ x : Cart[Real, N], orthogonal_matrix(A) → norm(matrix_vector_mul(A, x)) == norm(x)"), t2384))
}

///|
/// DET_ORTHOGONAL_MATRIX
fn step_216() -> Unit raise {
  let t2397 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("DET_MUL")), thm_store.get("orthogonal_matrix"), thm_store.get("DET_I")]))
  let t2396 = @simp.gen_rewrite_tac(fn(x2395 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2391 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2385 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2386 = @equal.rand_conv(x2385)
        fn(x2387 : @kernel.Term) -> @kernel.Thm raise {
          s2386(x2387)
        }
      })((fn(x2388 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2389 = @equal.land_conv(x2388)
        fn(x2390 : @kernel.Term) -> @kernel.Thm raise {
          s2389(x2390)
        }
      })(x2391))
    })((fn(x2392 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2393 = @equal.rand_conv(x2392)
      fn(x2394 : @kernel.Term) -> @kernel.Thm raise {
        s2393(x2394)
      }
    })(x2395))
  }, @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t2398 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@calc_rat.real_ring(@term_syntax.parse_term("((x : Real) == real_of_num(1) || x == -real_of_num(1)) == (x * x == real_of_num(1))"))]))), t2396), t2397)
  thm_store.set("DET_ORTHOGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ Q : Cart[Cart[Real, _], _], orthogonal_matrix(Q) → det(Q) == real_of_num(1) || det(Q) == -real_of_num(1)"), t2398))
}

///|
/// ORTHOGONAL_MATRIX_IMP_INVERTIBLE
fn step_217() -> Unit raise {
  let t2402 = @drule.match_mp(thm_store.get("DET_ORTHOGONAL_MATRIX"))
  let t2404 = @tactics.disch_then(fn(x2403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2399 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2400 = @tactics.mp_tac(x2399)
      fn(x2401 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2400(x2401)
      }
    })(t2402(x2403))
  })
  let t2405 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("INVERTIBLE_DET_NZ")]))), t2404), @calc_rat.real_arith_tac)
  thm_store.set("ORTHOGONAL_MATRIX_IMP_INVERTIBLE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], orthogonal_matrix(A) → invertible(A)"), t2405))
}

///|
/// MATRIX_MUL_LTRANSP_DOT_COLUMN
fn step_218() -> Unit raise {
  let t2406 = @simp.simp_tac(@list.List([@vectors.thm("matrix_mul"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp"), @vectors.thm("dot"), @vectors.thm("column")]))
  thm_store.set("MATRIX_MUL_LTRANSP_DOT_COLUMN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], matrix_mul(transp(A), A) == lambda((i : Num) => lambda((j : Num) => dot(column(i, A), column(j, A))))"), t2406))
}

///|
/// MATRIX_MUL_RTRANSP_DOT_ROW
fn step_219() -> Unit raise {
  let t2407 = @simp.simp_tac(@list.List([@vectors.thm("matrix_mul"), @cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("transp"), @vectors.thm("dot"), @vectors.thm("row")]))
  thm_store.set("MATRIX_MUL_RTRANSP_DOT_ROW", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], M], matrix_mul(A, transp(A)) == lambda((i : Num) => lambda((j : Num) => dot(row(i, A), row(j, A))))"), t2407))
}

///|
/// ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS
fn step_220() -> Unit raise {
  let t2410 = @meson.meson_tac(@list.List([]))
  let t2409 = @simp.rewrite_tac(@list.List([@vectors.thm("orthogonal"), @vectors.thm("NORM_EQ_1")]))
  let t2408 = @simp.simp_tac(@list.List([thm_store.get("MATRIX_MUL_LTRANSP_DOT_COLUMN"), @cart.thm("CART_EQ"), @vectors.thm("mat"), @cart.thm("LAMBDA_BETA")]))
  let t2411 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX")])), t2408), t2409), t2410)
  thm_store.set("ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) == ((∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)) == real_of_num(1)) && (∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(i == j) → (orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool)((column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A), (column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(j, A))))"), t2411))
}

///|
/// ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS
fn step_221() -> Unit raise {
  let t2412 = @simp.simp_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS"), @vectors.thm("COLUMN_TRANSP")]))
  let t2413 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ORTHOGONAL_MATRIX_TRANSP"))])), t2412)
  thm_store.set("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) == ((∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)) == real_of_num(1)) && (∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && !(i == j) → (orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool)((row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A), (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(j, A))))"), t2413))
}

///|
/// ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_INDEXED
fn step_222() -> Unit raise {
  let t2420 = @meson.meson_tac(@list.List([]))
  let t2419 = @simp.rewrite_tac(@list.List([@vectors.thm("orthogonal")]))
  let t2418 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t2417 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ_SQUARE"), @realarith.thm("REAL_POS")]))
  let t2416 = @simp.simp_tac(@list.List([thm_store.get("MATRIX_MUL_RTRANSP_DOT_ROW"), @iterate.thm("IN_NUMSEG"), @cart.thm("LAMBDA_BETA")]))
  let t2415 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @sets.thm("pairwise"), @vectors.thm("MAT_COMPONENT")]))
  let t2414 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_ALT")]))
  let t2421 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2414), t2415), t2416), t2417), t2418), t2419), t2420)
  thm_store.set("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_INDEXED", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) == ((∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)) == real_of_num(1)) && (pairwise : ((Num, Num) -> Bool, (Num) -> Bool) -> Bool)((i : Num) => (j : Num) => (orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool)((row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A), (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(j, A)), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))))"), t2421))
}

///|
/// ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_PAIRWISE
fn step_223() -> Unit raise {
  let t2439 = @meson.asm_meson_tac(@list.List([@vectors.thm("ORTHOGONAL_REFL"), @vectors.norm_arith(@term_syntax.parse_term("!((norm : (Cart[Real, N]) -> Real)((vec : (Num) -> Cart[Real, N])(0)) == real_of_num(1))"))]))
  let t2438 = @simp.rewrite_tac(@list.List([@sets.thm("pairwise"), @iterate.thm("IN_NUMSEG")]))
  let t2437 = @simp.simp_tac(@list.List([@sets.thm("CARD_IMAGE_EQ_INJ"), @iterate.thm("FINITE_NUMSEG")]))
  let t2436 = @simp.gen_rewrite_tac(fn(x2435 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2431 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2425 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2426 = @equal.rand_conv(x2425)
        fn(x2427 : @kernel.Term) -> @kernel.Thm raise {
          s2426(x2427)
        }
      })((fn(x2428 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2429 = @equal.land_conv(x2428)
        fn(x2430 : @kernel.Term) -> @kernel.Thm raise {
          s2429(x2430)
        }
      })(x2431))
    })((fn(x2432 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2433 = @equal.rand_conv(x2432)
      fn(x2434 : @kernel.Term) -> @kernel.Thm raise {
        s2433(x2434)
      }
    })(x2435))
  }, @list.List([@equal.gsym(@iterate.thm("CARD_NUMSEG_1"))]))
  let t2424 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) == ((r : Bool) && (s : Bool))) → (p && q) == (r && p && s)")))
  let t2423 = @simp.rewrite_tac(@list.List([@sets.thm("PAIRWISE_IMAGE"), @equal.gsym(@iterate.thm("numseg"))]))
  let t2422 = @simp.once_rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE_GEN")]))
  let t2440 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("rows"), thm_store.get("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_INDEXED")])), @tactics.gen_tac), t2422), t2423), t2424), @tactics.disch_tac), t2436), t2437), t2438), t2439)
  thm_store.set("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_PAIRWISE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) == ((CARD : ((Cart[Real, N]) -> Bool) -> Num)((rows : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Bool)(A)) == (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)) == real_of_num(1)) && (pairwise : ((Cart[Real, N], Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool), (rows : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Bool)(A)))"), t2440))
}

///|
/// ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_SPAN
fn step_224() -> Unit raise {
  let t2456 = @meson.asm_meson_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("!((norm : (Cart[Real, N]) -> Real)((vec : (Num) -> Cart[Real, N])(0)) == real_of_num(1))"))]))
  let t2455 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("rows"), @sets.thm("IN_ELIM_THM")]))
  let t2454 = @tactics.match_mp_tac(@vectors.thm("PAIRWISE_ORTHOGONAL_INDEPENDENT"))
  let t2451 = @tactics.match_mp_tac(@vectors.thm("DIM_EQ_CARD"))
  let t2450 = @simp.rewrite_tac(@list.List([@vectors.thm("DIM_SPAN")]))
  let t2449 = @tactics.first_x_assum(fn(x2448 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2445 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2446 = @tactics.subst1_tac(x2445)
      fn(x2447 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2446(x2447)
      }
    })(@equal.sym(x2448))
  })
  let t2444 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DIM_UNIV"))]))
  let t2452 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conv_tac(@equal.sym_conv), t2444), t2449), t2450), t2451)
  let t2443 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DIM_UNIV"), @sets.thm("SUBSET_UNIV"), @arith.thm("LE_REFL")]))
  let t2442 = @tactics.match_mp_tac(@vectors.thm("CARD_GE_DIM_INDEPENDENT"))
  let t2453 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("SUBSET(UNIV, (s : (_) -> Bool)) → s == UNIV"))), t2442), t2443), t2452])
  let t2441 = @simp.asm_rewrite_tac(@list.List([]))
  let t2457 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_PAIRWISE")]))), @tactics.eq_tac), @tactics.strip_tac), t2441), t2453), t2454), t2455), t2456)
  thm_store.set("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_SPAN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) == ((span : ((Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((rows : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Bool)(A)) == (UNIV : (Cart[Real, N]) -> Bool) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)) == real_of_num(1)) && (pairwise : ((Cart[Real, N], Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool), (rows : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Bool)(A)))"), t2457))
}

///|
/// ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS_INDEXED
fn step_225() -> Unit raise {
  let t2459 = @simp.simp_tac(@list.List([@vectors.thm("ROW_TRANSP"), @vectors.thm("ROWS_TRANSP"), @sets.thm("pairwise"), @iterate.thm("IN_NUMSEG")]))
  let t2458 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_INDEXED")]))
  let t2460 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ORTHOGONAL_MATRIX_TRANSP"))])), t2458), t2459)
  thm_store.set("ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS_INDEXED", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) == ((∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)) == real_of_num(1)) && (pairwise : ((Num, Num) -> Bool, (Num) -> Bool) -> Bool)((i : Num) => (j : Num) => (orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool)((column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A), (column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(j, A)), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))))"), t2460))
}

///|
/// ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS_PAIRWISE
fn step_226() -> Unit raise {
  let t2462 = @simp.simp_tac(@list.List([@vectors.thm("ROW_TRANSP"), @vectors.thm("ROWS_TRANSP")]))
  let t2461 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_PAIRWISE")]))
  let t2463 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ORTHOGONAL_MATRIX_TRANSP"))])), t2461), t2462)
  thm_store.set("ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS_PAIRWISE", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) == ((CARD : ((Cart[Real, N]) -> Bool) -> Num)((columns : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Bool)(A)) == (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)) == real_of_num(1)) && (pairwise : ((Cart[Real, N], Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool), (columns : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Bool)(A)))"), t2463))
}

///|
/// ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS_SPAN
fn step_227() -> Unit raise {
  let t2465 = @simp.simp_tac(@list.List([@vectors.thm("ROW_TRANSP"), @vectors.thm("ROWS_TRANSP")]))
  let t2464 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS_SPAN")]))
  let t2466 = @tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ORTHOGONAL_MATRIX_TRANSP"))])), t2464), t2465)
  thm_store.set("ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS_SPAN", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) == ((span : ((Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((columns : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Bool)(A)) == (UNIV : (Cart[Real, N]) -> Bool) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((column : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, A)) == real_of_num(1)) && (pairwise : ((Cart[Real, N], Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool), (columns : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Bool)(A)))"), t2466))
}

///|
/// ORTHOGONAL_MATRIX_2
fn step_228() -> Unit raise {
  let t2469 = @tactics.conv_tac(@calc_rat.real_ring)
  let t2468 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t2467 = @simp.rewrite_tac(@list.List([@cart.thm("DIMINDEX_2"), @vectors.thm("FORALL_2"), @vectors.thm("SUM_2")]))
  let t2470 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("orthogonal_matrix"), @cart.thm("CART_EQ"), @vectors.thm("matrix_mul"), @cart.thm("LAMBDA_BETA"), @vectors.thm("TRANSP_COMPONENT"), @vectors.thm("MAT_COMPONENT")])), t2467), t2468), t2469)
  thm_store.set("ORTHOGONAL_MATRIX_2", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, 2], 2], orthogonal_matrix(A) == (pow(op_dollar(op_dollar(A, 1), 1), 2) + pow(op_dollar(op_dollar(A, 2), 1), 2) == real_of_num(1) && pow(op_dollar(op_dollar(A, 1), 2), 2) + pow(op_dollar(op_dollar(A, 2), 2), 2) == real_of_num(1) && op_dollar(op_dollar(A, 1), 1) * op_dollar(op_dollar(A, 1), 2) + op_dollar(op_dollar(A, 2), 1) * op_dollar(op_dollar(A, 2), 2) == real_of_num(0))"), t2470))
}

///|
/// ORTHOGONAL_MATRIX_2_ALT
fn step_229() -> Unit raise {
  let t2471 = @tactics.conv_tac(@calc_rat.real_ring)
  let t2472 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_2")])), t2471)
  thm_store.set("ORTHOGONAL_MATRIX_2_ALT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, 2], 2], orthogonal_matrix(A) == (pow(op_dollar(op_dollar(A, 1), 1), 2) + pow(op_dollar(op_dollar(A, 2), 1), 2) == real_of_num(1) && (op_dollar(op_dollar(A, 1), 1) == op_dollar(op_dollar(A, 2), 2) && op_dollar(op_dollar(A, 1), 2) == -op_dollar(op_dollar(A, 2), 1) || op_dollar(op_dollar(A, 1), 1) == -op_dollar(op_dollar(A, 2), 2) && op_dollar(op_dollar(A, 1), 2) == op_dollar(op_dollar(A, 2), 1)))"), t2472))
}

///|
/// ORTHOGONAL_MATRIX_INV
fn step_230() -> Unit raise {
  let t2473 = @meson.meson_tac(@list.List([thm_store.get("orthogonal_matrix"), @vectors.thm("MATRIX_INV_UNIQUE")]))
  thm_store.set("ORTHOGONAL_MATRIX_INV", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], orthogonal_matrix(A) → matrix_inv(A) == transp(A)"), t2473))
}

///|
/// ORTHOGONAL_MATRIX_INV_EQ
fn step_231() -> Unit raise {
  let t2482 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_TRANSP")]))
  let t2479 = @drule.match_mp(thm_store.get("ORTHOGONAL_MATRIX_INV"))
  let t2481 = @tactics.first_assum(fn(x2480 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2476 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2477 = @tactics.subst1_tac(x2476)
      fn(x2478 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2477(x2478)
      }
    })(t2479(x2480))
  })
  let t2475 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2474 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_INV_INV")]))
  let t2483 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : _, (f : (_) -> _)(f(x)) == x) && (∀ x : _, (P : (_) -> Bool)(x) → P(f(x))) → (∀ x : _, P(f(x)) == P(x))"))), t2474), t2475), t2481), t2482)
  thm_store.set("ORTHOGONAL_MATRIX_INV_EQ", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], orthogonal_matrix(matrix_inv(A)) == orthogonal_matrix(A)"), t2483))
}

///|
/// ORTHOGONAL_TRANSFORMATION_ORTHOGONAL_EIGENVECTORS
fn step_232() -> Unit raise {
  let t2503 = @tactics.conv_tac(@calc_rat.real_ring)
  let t2502 = @tactics.undisch_tac(@term_syntax.parse_term("!((a : Real) == (b : Real))"))
  let t2501 = @simp.asm_rewrite_tac(@list.List([]))
  let t2500 = @class.asm_cases_tac(@term_syntax.parse_term("dot((v : Cart[Real, N]), (w : Cart[Real, N])) == real_of_num(0)"))
  let t2499 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_RZERO")]))
  let t2498 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Cart[Real, N]) == vec(0)"))
  let t2497 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_LZERO")]))
  let t2496 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == vec(0)"))
  let t2495 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_EQ_0")]))
  let t2494 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @calc_rat.real_ring(@term_syntax.parse_term("((x : Real) * (y : Real) == y) == (x == real_of_num(1) || y == real_of_num(0))"))]))
  let t2493 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_LMUL"), @vectors.thm("DOT_RMUL"), @vectors.thm("orthogonal")]))
  let t2492 = @tactics.first_x_assum(fn(x2485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2485
    let t2490 = @term_syntax.parse_term("(w : Cart[Real, N])")
    let t2491 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(w : Cart[Real, N])"), t2490]), th))
    let t2488 = @term_syntax.parse_term("(w : Cart[Real, N])")
    let t2489 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(v : Cart[Real, N])"), t2488]), th))
    let t2487 = @term_syntax.parse_term("(v : Cart[Real, N])")
    @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(v : Cart[Real, N])"), t2487]), th)), t2489), t2491)
  })
  let t2484 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2504 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("orthogonal_transformation")])), t2484), t2492), t2493), t2494), t2495), t2496), t2497), t2498), t2499), t2500), t2501), t2502), t2503)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_ORTHOGONAL_EIGENVECTORS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ v : Cart[Real, N], ∀ w : Cart[Real, N], ∀ a : Real, ∀ b : Real, orthogonal_transformation(f) && f(v) == op_pct(a, v) && f(w) == op_pct(b, w) && !(a == b) → orthogonal(v, w)"), t2504))
}

///|
/// ORTHOGONAL_MATRIX_ORTHOGONAL_EIGENVECTORS
fn step_233() -> Unit raise {
  let t2505 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_TRANSFORMATION"), thm_store.get("ORTHOGONAL_TRANSFORMATION_ORTHOGONAL_EIGENVECTORS")]))
  thm_store.set("ORTHOGONAL_MATRIX_ORTHOGONAL_EIGENVECTORS", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ v : Cart[Real, N], ∀ w : Cart[Real, N], ∀ a : Real, ∀ b : Real, orthogonal_matrix(A) && matrix_vector_mul(A, v) == op_pct(a, v) && matrix_vector_mul(A, w) == op_pct(b, w) && !(a == b) → orthogonal(v, w)"), t2505))
}

///|
/// ORTHOGONAL_TRANSFORMATION_ID
fn step_234() -> Unit raise {
  let t2506 = @simp.rewrite_tac(@list.List([thm_store.get("orthogonal_transformation"), @vectors.thm("LINEAR_ID")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_ID", @tactics.prove(@term_syntax.parse_term("orthogonal_transformation((x : Cart[Real, _]) => x)"), t2506))
}

///|
/// ORTHOGONAL_TRANSFORMATION_I
fn step_235() -> Unit raise {
  let t2507 = @simp.rewrite_tac(@list.List([@trivia.thm("I_DEF"), thm_store.get("ORTHOGONAL_TRANSFORMATION_ID")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_I", @tactics.prove(@term_syntax.parse_term("(orthogonal_transformation : ((Cart[Real, _]) -> Cart[Real, _]) -> Bool)((I : (Cart[Real, _]) -> Cart[Real, _]))"), t2507))
}

///|
/// ORTHOGONAL_TRANSFORMATION_NEGATION
fn step_236() -> Unit raise {
  let t2508 = @simp.rewrite_tac(@list.List([thm_store.get("orthogonal_transformation"), @vectors.thm("LINEAR_NEGATION"), @vectors.thm("DOT_LNEG"), @vectors.thm("DOT_RNEG"), @calc_int.thm("REAL_NEG_NEG")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_NEGATION", @tactics.prove(@term_syntax.parse_term("(orthogonal_transformation : ((Cart[Real, _]) -> Cart[Real, _]) -> Bool)((op_minus_minus : (Cart[Real, _]) -> Cart[Real, _]))"), t2508))
}

///|
/// ORTHOGONAL_TRANSFORMATION_1_GEN
fn step_237() -> Unit raise {
  let t2541 = @tactics.conv_tac(@vectors.vector_arith)
  let t2540 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2539 = @simp.simp_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t2538 = @tactics.match_mp_tac(@theorems.thm("MONO_OR"))
  let t2537 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(abs((x : Real)) * real_of_num(1) == real_of_num(1)) == (x == real_of_num(1) || x == -real_of_num(1))"))]))
  let t2536 = @simp.simp_tac(@list.List([@vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL"), @cart.thm("DIMINDEX_1")]))
  let t2532 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1)")
  let t2535 = @tactics.disch_then(fn(x2534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2529 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2530 = @tactics.mp_tac(x2529)
      fn(x2531 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2530(x2531)
      }
    })(((x2533 : @kernel.Thm) => @bool.spec(t2532, x2533))(x2534))
  })
  let t2528 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_MUL")]))
  let t2527 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x2524 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2525 = @tactics.mp_tac(x2524)
    fn(x2526 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2525(x2526)
    }
  }))
  let t2523 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_1_GEN")]))
  let t2520 = @simp.gen_rewrite_rule(fn(x2519 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2519
  }, @list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION")]))
  let t2522 = @tactics.first_x_assum(fn(x2521 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2517 = @tactics.mp_tac(x2516)
      fn(x2518 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2517(x2518)
      }
    })(t2520(x2521))
  })
  let t2515 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_ID"), thm_store.get("ORTHOGONAL_TRANSFORMATION_NEG")]))
  let t2514 = @simp.gen_rewrite_tac((x2513 : (@kernel.Term) -> @kernel.Thm raise) => @lib.funpow(3, fn(x2510 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2511 = @equal.rand_conv(x2510)
    fn(x2512 : @kernel.Term) -> @kernel.Thm raise {
      s2511(x2512)
    }
  }, x2513), @list.List([@equal.gsym(@class.thm("ETA_AX"))]))
  let t2509 = @simp.rewrite_tac(@list.List([@trivia.thm("I_DEF")]))
  let t2542 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2509), t2514), @tactics.eq_tac), @tactics.strip_tac), t2515), t2522), t2523), t2527), t2528), t2535), t2536), t2537), t2538), t2539), t2540), t2541)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_1_GEN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 → (orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)(f) == (f == (I : (Cart[Real, N]) -> Cart[Real, N]) || f == (op_minus_minus : (Cart[Real, N]) -> Cart[Real, N]))"), t2542))
}

///|
/// ORTHOGONAL_MATRIX_1
fn step_238() -> Unit raise {
  let t2546 = @simp.rewrite_tac(@list.List([@trivia.thm("I_THM")]))
  let t2545 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_LID"), @vectors.thm("MATRIX_VECTOR_MUL_LNEG")]))
  let t2544 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_EQ"), @class.thm("FUN_EQ_THM")]))
  let t2543 = @simp.simp_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_1_GEN")]))
  let t2547 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_TRANSFORMATION")])), t2543), t2544), t2545), t2546)
  thm_store.set("ORTHOGONAL_MATRIX_1", @tactics.prove(@term_syntax.parse_term("∀ m : Cart[Cart[Real, N], N], (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 → (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(m) == (m == (mat : (Num) -> Cart[Cart[Real, N], N])(1) || m == -(mat : (Num) -> Cart[Cart[Real, N], N])(1))"), t2547))
}

///|
/// MATRIX_INV_ORTHOGONAL_LMUL
fn step_239() -> Unit raise {
  let t2561 = @simp.rewrite_rule(@list.List([@vectors.thm("symmetric_matrix")]))(@vectors.thm("SYMMETRIC_MATRIX_INV_RMUL"))
  let t2562 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@vectors.thm("symmetric_matrix")]))(@vectors.thm("SYMMETRIC_MATRIX_INV_LMUL")), t2561, @vectors.thm("MATRIX_INV_MUL_INNER"), @vectors.thm("MATRIX_INV_MUL_OUTER")]))
  let t2559 = @equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC"))
  let t2560 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_TRANSP_MUL")), t2559]))
  let t2558 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_MUL_RCANCEL"), thm_store.get("ORTHOGONAL_MATRIX_IMP_INVERTIBLE"), thm_store.get("ORTHOGONAL_MATRIX_TRANSP")]))
  let t2557 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_MUL_ASSOC")]))
  let t2556 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_MUL_LCANCEL"), thm_store.get("ORTHOGONAL_MATRIX_IMP_INVERTIBLE")]))
  let t2555 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@equal.gsym(thm_store.get("orthogonal_matrix"))])))
  let t2554 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("MATRIX_MUL_LID")]))
  let t2553 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("orthogonal_matrix")])))
  let t2552 = @simp.rewrite_tac(@list.List([@meson.meson(@list.List([@vectors.thm("MATRIX_MUL_ASSOC")]), @term_syntax.parse_term("matrix_mul((A : Cart[Cart[Real, M], N]), matrix_mul(transp((U : Cart[Cart[Real, M], _])), matrix_mul(U, (B : Cart[Cart[Real, P], M])))) == matrix_mul(A, matrix_mul(matrix_mul(transp(U), U), B))"))]))
  let t2551 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_INV"), @vectors.thm("TRANSP_TRANSP")]))
  let t2550 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_TRANSP_MUL"), @equal.gsym(@vectors.thm("MATRIX_MUL_ASSOC"))]))
  let t2549 = @simp.rewrite_tac(@list.List([@vectors.thm("symmetric_matrix")]))
  let t2548 = @tactics.match_mp_tac(@vectors.thm("MATRIX_INV_UNIQUE_STRONG"))
  let t2563 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2548), t2549), t2550), t2551), t2552), t2553), t2554), t2555), t2556), t2557), t2558), t2560), t2562)
  thm_store.set("MATRIX_INV_ORTHOGONAL_LMUL", @tactics.prove(@term_syntax.parse_term("∀ U : Cart[Cart[Real, N], N], ∀ A : Cart[Cart[Real, M], N], orthogonal_matrix(U) → matrix_inv(matrix_mul(U, A)) == matrix_mul(matrix_inv(A), matrix_inv(U))"), t2563))
}

///|
/// MATRIX_INV_ORTHOGONAL_RMUL
fn step_240() -> Unit raise {
  let t2565 = @simp.simp_tac(@list.List([@vectors.thm("TRANSP_MATRIX_INV"), @vectors.thm("MATRIX_TRANSP_MUL"), thm_store.get("MATRIX_INV_ORTHOGONAL_LMUL")]))
  let t2564 = @equal.gsym(thm_store.get("ORTHOGONAL_MATRIX_TRANSP"))
  let t2566 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("TRANSP_EQ")), t2564])), t2565)
  thm_store.set("MATRIX_INV_ORTHOGONAL_RMUL", @tactics.prove(@term_syntax.parse_term("∀ U : Cart[Cart[Real, M], M], ∀ A : Cart[Cart[Real, M], N], orthogonal_matrix(U) → matrix_inv(matrix_mul(A, U)) == matrix_mul(matrix_inv(U), matrix_inv(A))"), t2566))
}

///|
/// ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT_LEFT
fn step_241() -> Unit raise {
  let t2584 = @simp.asm_rewrite_tac(@list.List([]))
  let t2583 = @tactics.first_assum(fn(x2581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x2581
    @simp.rewrite_tac(@list.List([@drule.match_mp(@vectors.thm("ADJOINT_WORKS"))(th_1)]))
  })
  let t2580 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ")]))
  let t2585 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION")]))), t2580), t2583), t2584)
  let t2579 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_EQ_LDOT")]))
  let t2578 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t2577 = @tactics.first_assum(fn(x2575 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x2575
    @simp.rewrite_tac(@list.List([@drule.match_mp(@vectors.thm("ADJOINT_WORKS"))(th)]))
  })
  let t2574 = @simp.asm_rewrite_tac(@list.List([]))
  let t2573 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x2567 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2568 = @tactics.assume_tac(x2567)
    fn(x2569 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2568(x2569)
    }
  }, fn(x2570 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2571 = @tactics.mp_tac(x2570)
    fn(x2572 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2571(x2572)
    }
  }))
  let t2586 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("orthogonal_transformation")])), t2573), t2574), t2577), t2578), t2579), t2585])
  let t2587 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("I_THM"), @trivia.thm("o_THM")]))), @tactics.eq_tac), t2586)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT_LEFT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) == (linear(f) && o(adjoint(f), f) == I)"), t2587))
}

///|
/// ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT_RIGHT
fn step_242() -> Unit raise {
  let t2588 = @meson.meson_tac(@list.List([@vectors.thm("ADJOINT_LINEAR"), @vectors.thm("LINEAR_INVERSE_LEFT")]))
  let t2589 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT_LEFT")]))), t2588)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) == (linear(f) && o(f, adjoint(f)) == I)"), t2589))
}

///|
/// ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT
fn step_243() -> Unit raise {
  let t2590 = @meson.meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT_LEFT"), thm_store.get("ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT_RIGHT")]))
  thm_store.set("ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) == (linear(f) && o(adjoint(f), f) == I && o(f, adjoint(f)) == I)"), t2590))
}

///|
/// ORTHOGONAL_TRANSFORMATION_ADJOINT
fn step_244() -> Unit raise {
  let t2592 = @meson.meson_tac(@list.List([@vectors.thm("ADJOINT_LINEAR"), @vectors.thm("LINEAR_INVERSE_LEFT")]))
  let t2591 = @simp.simp_tac(@list.List([@vectors.thm("ADJOINT_ADJOINT"), @vectors.thm("ADJOINT_LINEAR")]))
  let t2593 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_EQ_ADJOINT_LEFT")])), t2591), t2592)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_ADJOINT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → orthogonal_transformation(adjoint(f))"), t2593))
}

///|
/// ORTHOGONAL_TRANSFORMATION_ADJOINT_EQ
fn step_245() -> Unit raise {
  let t2594 = @meson.meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_ADJOINT"), @vectors.thm("ADJOINT_LINEAR"), @vectors.thm("ADJOINT_ADJOINT")]))
  orthogonal_transformation_adjoint_eq_c.set((@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) → orthogonal_transformation(adjoint(f)) == orthogonal_transformation(f)"), t2594))
}

///|
let orthogonal_transformation_adjoint_eq_c : @lib.Cell[(@kernel.Term, @tactics.Tactic)] = @lib.Cell::new("ORTHOGONAL_TRANSFORMATION_ADJOINT_EQ")

///|
/// `ORTHOGONAL_TRANSFORMATION_ADJOINT_EQ`
pub fn orthogonal_transformation_adjoint_eq() -> (@kernel.Term, @tactics.Tactic) {
  orthogonal_transformation_adjoint_eq_c.get()
}

///|
/// ONORM_ORTHOGONAL_TRANSFORMATION
fn step_246() -> Unit raise {
  let t2607 = @simp.simp_tac(@list.List([@vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")]))
  let t2603 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1)")
  let t2606 = @tactics.disch_then(fn(x2605 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2600 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2601 = @tactics.mp_tac(x2600)
      fn(x2602 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2601(x2602)
      }
    })(((x2604 : @kernel.Thm) => @bool.spec(t2603, x2604))(x2605))
  })
  let t2599 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([]))])
  let t2598 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)"))
  let t2597 = @simp.rewrite_tac(@list.List([@sets.thm("FORALL_IN_GSPEC")]))
  let t2596 = @tactics.match_mp_tac(@sets.thm("SUP_UNIQUE"))
  let t2595 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2608 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION"), @vectors.thm("onorm")])), t2595), t2596), t2597), t2598), @tactics.eq_tac), t2599), t2606), t2607)
  thm_store.set("ONORM_ORTHOGONAL_TRANSFORMATION", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → onorm(f) == real_of_num(1)"), t2608))
}

///|
/// ONORM_ORTHOGONAL_MATRIX
fn step_247() -> Unit raise {
  let t2609 = @simp.rewrite_tac(@list.List([thm_store.get("ONORM_ORTHOGONAL_TRANSFORMATION")]))
  let t2610 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_TRANSFORMATION")])), t2609)
  thm_store.set("ONORM_ORTHOGONAL_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], orthogonal_matrix(A) → onorm((x : Cart[Real, N]) => matrix_vector_mul(A, x)) == real_of_num(1)"), t2610))
}

///|
/// SCALING_LINEAR
fn step_248() -> Unit raise {
  let t2630 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_LADD"), @vectors.thm("DOT_RADD"), @vectors.thm("DOT_LMUL"), @vectors.thm("DOT_RMUL")]))
  let t2629 = @simp.rewrite_tac(@list.List([@vectors.thm("linear"), @vectors.thm("VECTOR_EQ")]))
  let t2627 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_NORM_SUB"), @equal.gsym(@vectors.thm("dist"))]))
  let t2626 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_RZERO")]))
  let t2625 = @simp.rewrite_tac(@list.List([@vectors.thm("dist")]))
  let t2621 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, M])(0)")
  let t2622 = @list.List([@term_syntax.parse_term("(v : Cart[Real, M])"), t2621])
  let t2618 = @term_syntax.parse_term("(v : Cart[Real, M])")
  let t2628 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x2624 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2620 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s2616 = @tactics.mp_tac(x2615)
        fn(x2617 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s2616(x2617)
        }
      })(((x2619 : @kernel.Thm) => @bool.gen(t2618, x2619))(x2620))
    })(((x2623 : @kernel.Thm) => @bool.specl(t2622, x2623))(x2624))
  }), t2625), t2626), @tactics.disch_tac), t2627), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t2614 = @tactics.subgoal_then(@term_syntax.parse_term("∀ v : Cart[Real, M], ∀ w : Cart[Real, M], dot((f : (Cart[Real, M]) -> Cart[Real, N])(v), f(w)) == pow((c : Real), 2) * dot(v, w)"), fn(x2611 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2612 = @tactics.assume_tac(x2611)
    fn(x2613 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2612(x2613)
    }
  })
  let t2631 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2614), t2628), t2629), t2630), @calc_rat.real_arith_tac)
  thm_store.set("SCALING_LINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ c : Real, f(vec(0)) == vec(0) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], distance((f(x), f(y))) == c * distance((x, y))) → linear(f)"), t2631))
}

///|
/// ISOMETRY_LINEAR
fn step_249() -> Unit raise {
  let t2632 = @meson.meson_tac(@list.List([thm_store.get("SCALING_LINEAR"), @realax.thm("REAL_MUL_LID")]))
  thm_store.set("ISOMETRY_LINEAR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], f(vec(0)) == vec(0) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], distance((f(x), f(y))) == distance((x, y))) → linear(f)"), t2632))
}

///|
/// ISOMETRY_IMP_AFFINITY
fn step_250() -> Unit raise {
  let t2637 = @simp.asm_rewrite_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("distance(((x : Cart[Real, N]) - (a : Cart[Real, N]), (y : Cart[Real, N]) - a)) == distance((x, y))"))]))
  let t2636 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_REFL")]))
  let t2635 = @tactics.match_mp_tac(thm_store.get("ISOMETRY_LINEAR"))
  let t2634 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(a : Cart[Real, N]) + ((x : Cart[Real, N]) - a) == x"))]))
  let t2633 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, M]) => (f : (Cart[Real, M]) -> Cart[Real, N])(x) - f(vec(0))"))
  let t2638 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2633), t2634), t2635), t2636), t2637)
  thm_store.set("ISOMETRY_IMP_AFFINITY", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], distance((f(x), f(y))) == distance((x, y))) → (∃ h : (Cart[Real, M]) -> Cart[Real, N], linear(h) && (∀ x : Cart[Real, M], f(x) == f(vec(0)) + h(x)))"), t2638))
}

///|
/// ORTHOGONALITY_PRESERVING_IMP_SCALING
fn step_251() -> Unit raise {
  let t2700 = @equal.gsym(@vectors.thm("NORM_POW_2"))
  let t2701 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @equal.gsym(@vectors.thm("dot")), t2700]))
  let t2699 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_POW_MUL"), @iterate.thm("SUM_RMUL"), @real.thm("REAL_POW2_ABS")]))
  let t2698 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t2697 = @tactics.disch_then(fn(x2694 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2695 = @tactics.subst1_tac(x2694)
    fn(x2696 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2695(x2696)
    }
  })
  let t2693 = @simp.asm_simp_tac(@list.List([@vectors.thm("ORTHOGONAL_BASIS_BASIS")]))
  let t2692 = @simp.rewrite_tac(@list.List([@sets.thm("pairwise"), @iterate.thm("IN_NUMSEG"), @vectors.thm("ORTHOGONAL_MUL"), @iterate.thm("FINITE_NUMSEG")]))
  let t2686 = @drule.part_match(fn(x2685 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x2685))
  }, @vectors.thm("NORM_VSUM_PYTHAGOREAN"))
  let t2681 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_VSUM"), @iterate.thm("FINITE_NUMSEG"), @trivia.thm("o_DEF"), @vectors.thm("LINEAR_CMUL")]))
  let t2680 = @simp.gen_rewrite_tac(fn(x2679 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2675 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x2671 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x2665 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2666 = @equal.land_conv(x2665)
          fn(x2667 : @kernel.Term) -> @kernel.Thm raise {
            s2666(x2667)
          }
        })((fn(x2668 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s2669 = @equal.land_conv(x2668)
          fn(x2670 : @kernel.Term) -> @kernel.Thm raise {
            s2669(x2670)
          }
        })(x2671))
      })((fn(x2672 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s2673 = @equal.rand_conv(x2672)
        fn(x2674 : @kernel.Term) -> @kernel.Thm raise {
          s2673(x2674)
        }
      })(x2675))
    })((fn(x2676 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2677 = @equal.rand_conv(x2676)
      fn(x2678 : @kernel.Term) -> @kernel.Thm raise {
        s2677(x2678)
      }
    })(x2679))
  }, @list.List([@equal.gsym(@vectors.thm("BASIS_EXPANSION"))]))
  let t2664 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("NORM_POW_2"))]))
  let t2663 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, M])"))
  let t2662 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_EQ_SQUARE"), @vectors.thm("NORM_POS_LE"), @realax.thm("REAL_LE_MUL")]))
  let t2661 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)"))
  let t2702 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t2661), @tactics.strip_tac), t2662), t2663), t2664), t2680), t2681), fn(x2691 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x2690 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2688 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x2687 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x2682 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s2683 = @tactics.mp_tac(x2682)
            fn(x2684 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s2683(x2684)
            }
          })(t2686(x2687))
        })(@equal.lhand(x2688))
      })((fn(x2689 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x2689.1
      })(x2690))
    })(x2691)(x2691)
  }), t2692), t2693), t2697), t2698), t2699), t2701)
  let t2660 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POW_2"), @equal.gsym(@vectors.thm("NORM_EQ"))]))
  let t2659 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("NORM_POW_2")), @realarith.thm("REAL_SUB_0"), @vectors.thm("NORM_BASIS")]))
  let t2658 = @simp.asm_simp_tac(@list.List([@vectors.thm("orthogonal"), @vectors.thm("LINEAR_ADD"), @vectors.thm("LINEAR_SUB"), @vectors.vector_arith(@term_syntax.parse_term("dot((x : Cart[Real, M]) + (y : Cart[Real, M]), x - y) == dot(x, x) - dot(y, y)"))]))
  let t2653 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, M])((i : Num)) - (basis : (Num) -> Cart[Real, M])((j : Num))")
  let t2654 = @list.List([@term_syntax.parse_term("(basis : (Num) -> Cart[Real, M])((i : Num)) + (basis : (Num) -> Cart[Real, M])((j : Num))"), t2653])
  let t2657 = @tactics.first_x_assum(fn(x2656 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2650 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2651 = @tactics.mp_tac(x2650)
      fn(x2652 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2651(x2652)
      }
    })(((x2655 : @kernel.Thm) => @bool.ispecl(t2654, x2655))(x2656))
  })
  let t2649 = @simp.asm_rewrite_tac(@list.List([]))
  let t2648 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t2646 = @term_syntax.parse_term("(j : Num)")
  let t2647 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t2646]))
  let t2644 = @simp.rewrite_tac(@list.List([@arith.thm("LE_REFL"), @cart.thm("DIMINDEX_GE_1")]))
  let t2645 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("1")), t2644), @tactics.all_tac])
  let t2643 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t2703 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : _, (A : (_) -> Bool)((f : (_) -> _)(x))) && (∃ x : _, (P : (_) -> Bool)(x)) && (∀ i : _, ∀ j : _, P(i) && P(j) → f(i) == f(j)) → (∃ c : _, A(c) && (∀ x : _, P(x) → f(x) == c))"))), t2643), @tactics.conj_tac), t2645), t2647), @tactics.strip_tac), t2648), t2649), t2657), t2658), t2659), t2660), t2702])
  let t2642 = @tactics.subgoal_then(@term_syntax.parse_term("∃ c : Real, real_of_num(0) <= c && (∀ i : Num, 1 <= i && i <= (dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) → (norm : (Cart[Real, N]) -> Real)((f : (Cart[Real, M]) -> Cart[Real, N])((basis : (Num) -> Cart[Real, M])(i))) == c)"), fn(x2639 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2640 = @tactics.mp_tac(x2639)
    fn(x2641 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2640(x2641)
    }
  })
  let t2704 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2642), t2703)
  thm_store.set("ORTHOGONALITY_PRESERVING_IMP_SCALING", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], orthogonal(x, y) → orthogonal(f(x), f(y))) → (∃ c : Real, real_of_num(0) <= c && (∀ x : Cart[Real, M], norm(f(x)) == c * norm(x)))"), t2704))
}

///|
/// ORTHOGONALITY_PRESERVING_EQ_SIMILARITY_ALT, ORTHOGONALITY_PRESERVING_EQ_SIMILARITY
fn step_252() -> Unit raise {
  let t2723 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @realax.thm("REAL_MUL_LID")]))
  let t2722 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_abs"), @realax.thm("REAL_MUL_ASSOC")]))
  let t2721 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), @vectors.thm("VECTOR_MUL_LID"), @real.thm("REAL_ABS_INV")]))
  let t2720 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_COMPOSE_CMUL"), @vectors.thm("NORM_MUL"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t2719 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION"), @class.thm("FUN_EQ_THM")]))
  let t2724 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => op_pct(inv((c : Real)), (f : (Cart[Real, N]) -> Cart[Real, N])(x))"))), t2719), t2720), t2721), t2722), t2723)
  let t2718 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), thm_store.get("ORTHOGONAL_TRANSFORMATION_ID")]))
  let t2717 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => x"))
  let t2725 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@calc_int.thm("REAL_MUL_LZERO"), @class.thm("FUN_EQ_THM"), @vectors.thm("NORM_EQ_0")])), @tactics.disch_tac), t2717), t2718), t2724])
  let t2716 = @class.asm_cases_tac(@term_syntax.parse_term("(c : Real) == real_of_num(0)"))
  let t2715 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)"))
  let t2714 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2712 = @drule.match_mp(thm_store.get("ORTHOGONALITY_PRESERVING_IMP_SCALING"))
  let t2726 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.first_assum(fn(x2713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2709 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2710 = @tactics.mp_tac(x2709)
      fn(x2711 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2710(x2711)
      }
    })(t2712(x2713))
  })), t2714), t2715), t2716), t2725)
  let t2708 = @simp.asm_simp_tac(@list.List([@vectors.thm("ORTHOGONAL_MUL"), thm_store.get("ORTHOGONAL_ORTHOGONAL_TRANSFORMATION")]))
  let t2727 = @tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR"), @vectors.thm("LINEAR_COMPOSE_CMUL")]))), t2708)
  let t2728 = @list.List([@meson.asm_meson_tac(@list.List([])), t2727, t2726])
  let t2707 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2706 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((q : Bool) → (r : Bool)) && (r → (p : Bool)) && (p → q) → p == q && p == r")))
  let t2729 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.thm("AND_FORALL_THM")])), @tactics.gen_tac), t2706), t2707), t2728)
  let t2730 = (@term_syntax.parse_term("(∀ f : (Cart[Real, N]) -> Cart[Real, N], (linear(f) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], orthogonal(x, y) → orthogonal(f(x), f(y)))) == (∃ c : Real, ∃ g : (Cart[Real, N]) -> Cart[Real, N], real_of_num(0) <= c && orthogonal_transformation(g) && f == ((z : Cart[Real, N]) => op_pct(c, g(z))))) && (∀ f : (Cart[Real, N]) -> Cart[Real, N], (linear(f) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], orthogonal(x, y) → orthogonal(f(x), f(y)))) == (∃ c : Real, ∃ g : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(g) && f == ((z : Cart[Real, N]) => op_pct(c, g(z)))))"), t2729)
  let (orthogonality_preserving_eq_similarity_alt, orthogonality_preserving_eq_similarity) = @bool.conj_pair((fn(x2705 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x2705.0, x2705.1)
  })(t2730))
  thm_store.set("ORTHOGONALITY_PRESERVING_EQ_SIMILARITY_ALT", orthogonality_preserving_eq_similarity_alt)
  thm_store.set("ORTHOGONALITY_PRESERVING_EQ_SIMILARITY", orthogonality_preserving_eq_similarity)
}

///|
/// ORTHOGONAL_TRANSFORMATION_ISOMETRY
fn step_253() -> Unit raise {
  let t2742 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t2737 = @term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(0)")
  let t2738 = @list.List([@term_syntax.parse_term("(x : Cart[Real, N])"), t2737])
  let t2741 = @tactics.first_x_assum(fn(x2740 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2734 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2735 = @tactics.mp_tac(x2734)
      fn(x2736 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2735(x2736)
      }
    })(((x2739 : @kernel.Thm) => @bool.specl(t2738, x2739))(x2740))
  })
  let t2733 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t2732 = @simp.asm_simp_tac(@list.List([thm_store.get("ISOMETRY_LINEAR")]))
  let t2731 = @list.List([@meson.meson_tac(@list.List([@vectors.thm("LINEAR_0"), @vectors.thm("LINEAR_SUB"), @vectors.thm("dist")])), @tactics.strip_tac])
  let t2743 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION")]))), @tactics.eq_tac), t2731), t2732), t2733), t2741), t2742)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_ISOMETRY", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) == (f(vec(0)) == vec(0) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], distance((f(x), f(y))) == distance((x, y))))"), t2743))
}

///|
/// ISOMETRY_SPHERE_EXTEND
fn step_254() -> Unit raise {
  let t2757 = @tactics.conv_tac(@calc_rat.real_ring)
  let t2756 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_SYM")]))
  let t2755 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LSUB"), @vectors.thm("DOT_RSUB"), @vectors.thm("DOT_LMUL"), @vectors.thm("DOT_RMUL")]))
  let t2754 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_EQ"), @vectors.thm("NORM_EQ_1")]))
  let t2753 = @simp.asm_rewrite_tac(@list.List([]))
  let t2752 = @tactics.replicate_tac(4, @tactics.disch_then(@tactics.conjuncts_then2(fn(x2746 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2747 = @tactics.assume_tac(x2746)
    fn(x2748 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2747(x2748)
    }
  }, fn(x2749 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2750 = @tactics.mp_tac(x2749)
    fn(x2751 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2750(x2751)
    }
  })))
  let t2744 = @term_syntax.parse_term("(b : Real) == norm((y : Cart[Real, N]))")
  let t2745 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(a : Real) == norm((x : Cart[Real, N]))"), t2744]))
  let t2758 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2745), t2752), t2753), t2754), t2755), t2756), t2757)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ y : Cart[Real, N], ∀ x' : Cart[Real, N], ∀ y' : Cart[Real, N], ∀ x0 : Cart[Real, N], ∀ y0 : Cart[Real, N], ∀ x0' : Cart[Real, N], ∀ y0' : Cart[Real, N], x == op_pct(norm(x), x0) && y == op_pct(norm(y), y0) && x' == op_pct(norm(x), x0') && y' == op_pct(norm(y), y0') && norm(x0) == real_of_num(1) && norm(x0') == real_of_num(1) && norm(y0) == real_of_num(1) && norm(y0') == real_of_num(1) && norm(x0' - y0') == norm(x0 - y0) → norm(x' - y') == norm(x - y)"), t2758)
  let t2786 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @real.thm("REAL_MUL_RINV"), @vectors.thm("NORM_EQ_0")]))
  let t2785 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("VECTOR_MUL_ASSOC"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t2784 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t2783 = @tactics.repeat_tac(@tactics.conj_tac)
  let t2782 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("dist")), @vectors.thm("VECTOR_MUL_LID")]))
  let t2781 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @real.thm("REAL_MUL_RINV"), @vectors.thm("NORM_EQ_0")]))
  let t2780 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("VECTOR_MUL_ASSOC"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t2776 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])(op_pct(inv(norm((y : Cart[Real, N]))), y))")
  let t2777 = @term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])(op_pct(inv(norm((x : Cart[Real, N]))), x))")
  let t2778 = @term_syntax.parse_term("op_pct(inv(norm((y : Cart[Real, N]))), y)")
  let t2779 = @tactics.map_every(fn(x2773 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2774 = @tactics.exists_tac(x2773)
    fn(x2775 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2774(x2775)
    }
  }, @list.List([@term_syntax.parse_term("op_pct(inv(norm((x : Cart[Real, N]))), x)"), t2778, t2777, t2776]))
  let t2772 = @tactics.match_mp_tac(lemma)
  let t2771 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @vectors.thm("NORM_EQ_0")]))
  let t2770 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t2769 = @tactics.try_tac(@tactics.first_x_assum(@tactics.match_mp_tac))
  let t2768 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_REFL"), @real.thm("REAL_LT_IMP_NZ"), @vectors.thm("NORM_EQ_0")]))
  let t2767 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_EQ_RDIV_EQ")), @vectors.thm("NORM_POS_LT")]))
  let t2766 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t2765 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("VECTOR_SUB_LZERO"), @vectors.thm("VECTOR_SUB_RZERO"), @vectors.thm("NORM_NEG"), @vectors.thm("NORM_MUL"), @vectors.thm("REAL_ABS_NORM")]))
  let t2764 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t2763 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2762 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([@vectors.thm("NORM_0"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(1) == real_of_num(0))"))]))])
  let t2761 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_MUL_LID"), @real.thm("REAL_INV_1")]))
  let t2760 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_ISOMETRY")]))
  let t2759 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => if x == vec(0) { vec(0) } else { op_pct(norm(x), (f : (Cart[Real, N]) -> Cart[Real, N])(op_pct(inv(norm(x)), x))) }"))
  let t2787 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2759), t2760), t2761), @tactics.conj_tac), t2762), t2763), t2764), t2765), t2766), t2767), t2768), t2769), t2770), t2771), t2772), t2779), t2780), t2781), t2782), t2783), t2784), t2785), t2786)
  thm_store.set("ISOMETRY_SPHERE_EXTEND", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], (∀ x : Cart[Real, N], norm(x) == real_of_num(1) → norm(f(x)) == real_of_num(1)) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], norm(x) == real_of_num(1) && norm(y) == real_of_num(1) → distance((f(x), f(y))) == distance((x, y))) → (∃ g : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(g) && (∀ x : Cart[Real, N], norm(x) == real_of_num(1) → g(x) == f(x)))"), t2787))
}

///|
/// ORTHOGONAL_TRANSFORMATION_INVERSE_o
fn step_255() -> Unit raise {
  let t2814 = @simp.asm_rewrite_tac(@list.List([]))
  let t2813 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")])))
  let t2812 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION")])), @tactics.all_tac])
  let t2811 = @tactics.exists_tac(@term_syntax.parse_term("norm((f : (Cart[Real, N]) -> Cart[Real, N])((g : (Cart[Real, N]) -> Cart[Real, N])((v : Cart[Real, N]))))"))
  let t2810 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t2809 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Cart[Real, N])"))
  let t2808 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION")]))
  let t2807 = @simp.asm_rewrite_tac(@list.List([]))
  let t2806 = @simp.asm_rewrite_tac(@list.List([]))
  let t2804 = @term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])")
  let t2805 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t2804]), @vectors.thm("LINEAR_INVERSE_LEFT")))
  let t2803 = @tactics.x_gen_tac(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"))
  let t2802 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t2801 = @simp.asm_rewrite_tac(@list.List([]))
  let t2800 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), @vectors.thm("LINEAR_INJECTIVE_LEFT_INVERSE")))
  let t2797 = @drule.match_mp(thm_store.get("ORTHOGONAL_TRANSFORMATION_INJECTIVE"))
  let t2799 = @tactics.first_assum(fn(x2798 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2794 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2795 = @tactics.assume_tac(x2794)
      fn(x2796 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2795(x2796)
      }
    })(t2797(x2798))
  })
  let t2791 = @drule.match_mp(thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR"))
  let t2793 = @tactics.first_assum(fn(x2792 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2788 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2789 = @tactics.assume_tac(x2788)
      fn(x2790 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2789(x2790)
      }
    })(t2791(x2792))
  })
  let t2815 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2793), t2799), t2800), t2801), t2802), t2803), @tactics.strip_tac), t2805), t2806), @tactics.disch_tac), t2807), t2808), t2809), t2810), t2811), @tactics.conj_tac), t2812), t2813), t2814)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_INVERSE_o", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → (∃ g : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(g) && o(g, f) == I && o(f, g) == I)"), t2815))
}

///|
/// ORTHOGONAL_TRANSFORMATION_INVERSE
fn step_256() -> Unit raise {
  let t2821 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))
  let t2819 = @drule.match_mp(thm_store.get("ORTHOGONAL_TRANSFORMATION_INVERSE_o"))
  let t2822 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x2820 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2816 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2817 = @tactics.mp_tac(x2816)
      fn(x2818 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2817(x2818)
      }
    })(t2819(x2820))
  })), t2821)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_INVERSE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → (∃ g : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(g) && (∀ x : Cart[Real, N], g(f(x)) == x) && (∀ y : Cart[Real, N], f(g(y)) == y))"), t2822))
}

///|
/// ONORM_COMPOSE_ORTHOGONAL_TRANSFORMATION_LEFT
fn step_257() -> Unit raise {
  let t2823 = @simp.simp_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION"), @vectors.thm("onorm"), @trivia.thm("o_DEF")]))
  thm_store.set("ONORM_COMPOSE_ORTHOGONAL_TRANSFORMATION_LEFT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], orthogonal_transformation(f) → onorm(o(f, g)) == onorm(g)"), t2823))
}

///|
/// ONORM_COMPOSE_ORTHOGONAL_TRANSFORMATION_RIGHT
fn step_258() -> Unit raise {
  let t2838 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t2837 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2836 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION")]))
  let t2835 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), @trivia.thm("I_THM")]))
  let t2834 = @tactics.pop_assum(fn(x2831 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2832 = @tactics.mp_tac(x2831)
    fn(x2833 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2832(x2833)
    }
  })
  let t2828 = @drule.match_mp(thm_store.get("ORTHOGONAL_TRANSFORMATION_INVERSE_o"))
  let t2830 = @tactics.first_assum(fn(x2829 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2825 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2826 = @tactics.mp_tac(x2825)
      fn(x2827 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2826(x2827)
      }
    })(t2828(x2829))
  })
  let t2824 = @simp.rewrite_tac(@list.List([@vectors.thm("onorm"), @trivia.thm("o_DEF")]))
  let t2839 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2824), t2830), t2834), t2835), t2836), t2837), @tactics.ap_term_tac), t2838)
  thm_store.set("ONORM_COMPOSE_ORTHOGONAL_TRANSFORMATION_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ g : (Cart[Real, _]) -> Cart[Real, _], orthogonal_transformation(g) → onorm(o(f, g)) == onorm(f)"), t2839))
}

///|
/// SQNORM_LE_MAX_EIGENVECTOR_SPAN
fn step_259() -> Unit raise {
  let t2907 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_POW2_ABS"), @real.thm("REAL_LE_POW_2")]))
  let t2906 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t2905 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_MUL")]))
  let t2904 = @simp.gen_rewrite_tac(fn(x2903 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x2897 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2898 = @equal.land_conv(x2897)
      fn(x2899 : @kernel.Term) -> @kernel.Thm raise {
        s2898(x2899)
      }
    })((fn(x2900 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s2901 = @equal.once_depth_conv(x2900)
      fn(x2902 : @kernel.Term) -> @kernel.Thm raise {
        s2901(x2902)
      }
    })(x2903))
  }, @list.List([@vectors.thm("NORM_MUL")]))
  let t2896 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t2895 = @simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@realax.thm("REAL_MUL_SYM")]))(@vectors.thm("VECTOR_MUL_ASSOC"))]))
  let t2894 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t2893 = @simp.asm_rewrite_tac(@list.List([]))
  let t2892 = @tactics.match_mp_tac(@iterate.thm("SUM_LE"))
  let t2891 = @simp.rewrite_tac(@list.List([@equal.gsym(@iterate.thm("SUM_LMUL"))]))
  let t2889 = @tactics.disch_then(fn(x2886 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2887 = @tactics.subst1_tac(x2886)
    fn(x2888 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2887(x2888)
    }
  })
  let t2885 = @meson.asm_meson_tac(@list.List([]))
  let t2884 = @simp.rewrite_tac(@list.List([@sets.thm("pairwise"), @vectors.thm("ORTHOGONAL_MUL")]))
  let t2890 = @tactics.repeat_tac(@tactics.thenl(@tactics.ants_tac, @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("pairwise")]))), t2884), t2885), t2889])))
  let t2883 = @simp.asm_rewrite_tac(@list.List([]))
  let t2875 = @drule.part_match(fn(x2874 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x2874))
  }, @vectors.thm("NORM_VSUM_PYTHAGOREAN"))
  let t2865 = @drule.part_match(fn(x2864 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x2864))
  }, @vectors.thm("NORM_VSUM_PYTHAGOREAN"))
  let t2860 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_VSUM"), @trivia.thm("o_DEF"), @vectors.thm("LINEAR_CMUL")]))
  let t2859 = @tactics.disch_then(fn(x2858 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2855 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2856 = @tactics.subst1_tac(x2855)
      fn(x2857 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2856(x2857)
      }
    })(@equal.sym(x2858))
  })
  let t2854 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : (Cart[Real, N]) -> Real)"))
  let t2853 = @simp.asm_simp_tac(@list.List([@vectors.thm("SPAN_FINITE"), @sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t2850 = @drule.match_mp(@vectors.thm("PAIRWISE_ORTHOGONAL_IMP_FINITE"))
  let t2852 = @tactics.first_assum(fn(x2851 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2847 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2848 = @tactics.assume_tac(x2847)
      fn(x2849 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2848(x2849)
      }
    })(t2850(x2851))
  })
  let t2846 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x2840 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2841 = @tactics.assume_tac(x2840)
    fn(x2842 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2841(x2842)
    }
  }, fn(x2843 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2844 = @tactics.mp_tac(x2843)
    fn(x2845 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2844(x2845)
    }
  })))
  let t2908 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2846), t2852), t2853), t2854), t2859), t2860), fn(x2870 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x2869 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2867 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x2866 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x2861 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s2862 = @tactics.mp_tac(x2861)
            fn(x2863 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s2862(x2863)
            }
          })(t2865(x2866))
        })(@equal.lhand(x2867))
      })((fn(x2868 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x2868.1
      })(x2869))
    })(x2870)(x2870)
  }), fn(x2882 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x2881 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x2879 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x2878 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x2877 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x2876 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x2871 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
                let s2872 = @tactics.mp_tac(x2871)
                fn(x2873 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                  s2872(x2873)
                }
              })(t2875(x2876))
            })(@kernel.rand(x2877))
          })(@kernel.rand(x2878))
        })(@kernel.rand(x2879))
      })((fn(x2880 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x2880.1
      })(x2881))
    })(x2882)(x2882)
  }), t2883), t2890), t2891), t2892), t2893), t2894), @tactics.disch_tac), t2895), t2896), t2904), t2905), t2906), t2907)
  thm_store.set("SQNORM_LE_MAX_EIGENVECTOR_SPAN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ b : (Cart[Real, N]) -> Bool, ∀ c : (Cart[Real, N]) -> Real, ∀ x : Cart[Real, N], ∀ l : Real, linear(f) && pairwise(orthogonal, b) && (∀ x : Cart[Real, N], IN(x, b) → f(x) == op_pct(c(x), x) && pow(c(x), 2) <= l) && IN(x, span(b)) → pow(norm(f(x)), 2) <= l * pow(norm(x), 2)"), t2908))
}

///|
/// NORM_LE_MAX_EIGENVECTOR_SPAN
fn step_260() -> Unit raise {
  let t2935 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_SQUARE_ABS")), @real.thm("REAL_ABS_ABS")]))
  let t2934 = @simp.asm_rewrite_tac(@list.List([]))
  let t2933 = @simp.asm_rewrite_tac(@list.List([]))
  let t2929 = @term_syntax.parse_term("(y : Cart[Real, N])")
  let t2932 = @tactics.first_x_assum(fn(x2931 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2926 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2927 = @tactics.mp_tac(x2926)
      fn(x2928 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2927(x2928)
      }
    })(((x2930 : @kernel.Thm) => @bool.spec(t2929, x2930))(x2931))
  })
  let t2925 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t2924 = @simp.asm_rewrite_tac(@list.List([]))
  let t2922 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Real)")
  let t2923 = @tactics.map_every(fn(x2919 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2920 = @tactics.exists_tac(x2919)
    fn(x2921 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2920(x2921)
    }
  }, @list.List([@term_syntax.parse_term("(b : (Cart[Real, N]) -> Bool)"), t2922]))
  let t2918 = @tactics.match_mp_tac(thm_store.get("SQNORM_LE_MAX_EIGENVECTOR_SPAN"))
  let t2916 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_MUL"), @equal.gsym(@vectors.thm("NORM_POW_2"))]))
  let t2915 = @meson.asm_meson_tac(@list.List([@real.thm("REAL_ABS_POS"), @realax.thm("REAL_LE_TRANS"), @sets.thm("MEMBER_NOT_EMPTY")]))
  let t2914 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LE")]))
  let t2917 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realax.thm("REAL_LE_MUL")), t2914), t2915), t2916])
  let t2913 = @simp.gen_rewrite_tac(fn(x2912 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x2912
  }, @list.List([@vectors.thm("NORM_LE_SQUARE")]))
  let t2910 = @meson.meson_tac(@list.List([@vectors.thm("LINEAR_0"), @vectors.thm("NORM_0"), @calc_int.thm("REAL_MUL_RZERO"), @realax.thm("REAL_LE_REFL")]))
  let t2911 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("SPAN_EMPTY"), @sets.thm("IN_SING")])), t2910), @tactics.strip_tac])
  let t2909 = @class.asm_cases_tac(@term_syntax.parse_term("(b : (Cart[Real, N]) -> Bool) == {}"))
  let t2936 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2909), t2911), t2913), @tactics.conj_tac), t2917), t2918), t2923), t2924), t2925), @tactics.disch_tac), t2932), t2933), @tactics.strip_tac), t2934), t2935), @calc_rat.asm_real_arith_tac)
  thm_store.set("NORM_LE_MAX_EIGENVECTOR_SPAN", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ b : (Cart[Real, N]) -> Bool, ∀ c : (Cart[Real, N]) -> Real, ∀ x : Cart[Real, N], ∀ l : Real, linear(f) && pairwise(orthogonal, b) && (∀ x : Cart[Real, N], IN(x, b) → f(x) == op_pct(c(x), x) && abs(c(x)) <= l) && IN(x, span(b)) → norm(f(x)) <= l * norm(x)"), t2936))
}

///|
/// ONORM_EQ_MAX_EIGENVECTOR
fn step_261() -> Unit raise {
  let t2966 = @simp.asm_simp_tac(@list.List([@vectors.thm("ONORM"), @vectors.thm("NORM_MUL"), @realax.thm("REAL_LE_REFL")]))
  let t2964 = @term_syntax.parse_term("norm((f : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])))")
  let t2965 = @tactics.trans_tac(@realax.thm("REAL_LE_TRANS"))(t2964)
  let t2963 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t2962 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_POS_LT")]))
  let t2961 = @tactics.exists_tac(@term_syntax.parse_term("norm((x : Cart[Real, N]))"))
  let t2960 = @tactics.match_mp_tac(@real.thm("REAL_LE_RCANCEL_IMP"))
  let t2959 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t2958 = @simp.asm_simp_tac(@list.List([@sets.thm("SIMPLE_IMAGE"), @sets.thm("IMAGE_EQ_EMPTY"), @sets.thm("FORALL_IN_IMAGE")]))
  let t2967 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("REAL_SUP_LE")), t2958), t2959), @tactics.disch_tac), t2960), t2961), t2962), @tactics.conj_tac), t2963), t2965), t2966)
  let t2957 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_LE_REFL")]))
  let t2956 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t2955 = @simp.rewrite_tac(@list.List([@sets.thm("EXISTS_IN_IMAGE")]))
  let t2954 = @simp.asm_simp_tac(@list.List([@sets.thm("REAL_LE_SUP_FINITE"), @sets.thm("SIMPLE_IMAGE"), @sets.thm("FINITE_IMAGE"), @sets.thm("IMAGE_EQ_EMPTY"), @vectors.thm("PAIRWISE_ORTHOGONAL_IMP_FINITE")]))
  let t2953 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t2952 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t2950 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Real)")
  let t2951 = @tactics.map_every(fn(x2947 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2948 = @tactics.exists_tac(x2947)
    fn(x2949 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2948(x2949)
    }
  }, @list.List([@term_syntax.parse_term("(b : (Cart[Real, N]) -> Bool)"), t2950]))
  let t2946 = @tactics.match_mp_tac(thm_store.get("NORM_LE_MAX_EIGENVECTOR_SPAN"))
  let t2968 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("ONORM_LE_EQ")])), @tactics.gen_tac), t2946), t2951), t2952), t2953), @tactics.disch_tac), t2954), t2955), t2956), t2957), t2967])
  let t2944 = @tactics.then_tac(@tactics.strip_tac, @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM"))])))
  let t2943 = @simp.rewrite_tac(@list.List([@vectors.thm("VEC_EQ"), @sets.thm("IN_SING"), @calc_num.thm("ARITH_EQ")]))
  let t2942 = @tactics.exists_tac(@term_syntax.parse_term("(vec : (Num) -> Cart[Real, N])(1)"))
  let t2939 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("(s : (_) -> Bool) == UNIV → (∃ x : _, !IN(x, s)) → (P : Bool)")))
  let t2941 = @tactics.first_x_assum(fn(x2940 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t2939(x2940))
  })
  let t2938 = @tactics.repeat_tac(@tactics.strip_tac)
  let t2945 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@vectors.thm("SPAN_EMPTY")])), t2938), t2941), t2942), t2943), t2944])
  let t2937 = @class.asm_cases_tac(@term_syntax.parse_term("(b : (Cart[Real, N]) -> Bool) == {}"))
  let t2969 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t2937), t2945), @tactics.conj_tac), t2968)
  thm_store.set("ONORM_EQ_MAX_EIGENVECTOR", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ b : (Cart[Real, N]) -> Bool, ∀ c : (Cart[Real, N]) -> Real, linear(f) && pairwise(orthogonal, b) && span(b) == UNIV && !IN(vec(0), b) && (∀ x : Cart[Real, N], IN(x, b) → f(x) == op_pct(c(x), x)) → onorm(f) == sup({abs(c((x : Cart[Real, N]))) | IN(x, b)})"), t2969))
}

///|
/// ONORM_ORTHOGONAL_MATRIX_MUL_LEFT
fn step_262() -> Unit raise {
  let t2976 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ORTHOGONAL_MATRIX_TRANSFORMATION"))]))
  let t2975 = @tactics.match_mp_tac(thm_store.get("ONORM_COMPOSE_ORTHOGONAL_TRANSFORMATION_LEFT"))
  let t2974 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("MATRIX_VECTOR_MUL_ASSOC")])), @tactics.all_tac])
  let t2973 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, N]) => matrix_vector_mul(matrix_mul((P : Cart[Cart[Real, N], N]), (A : Cart[Cart[Real, N], N])), x)) == o((x : Cart[Real, N]) => matrix_vector_mul(P, x), (x : Cart[Real, N]) => matrix_vector_mul(A, x))"), fn(x2970 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2971 = @tactics.subst1_tac(x2970)
    fn(x2972 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2971(x2972)
    }
  })
  let t2977 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2973), t2974), t2975), t2976)
  thm_store.set("ONORM_ORTHOGONAL_MATRIX_MUL_LEFT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ P : Cart[Cart[Real, N], N], orthogonal_matrix(P) → onorm((x : Cart[Real, N]) => matrix_vector_mul(matrix_mul(P, A), x)) == onorm((x : Cart[Real, N]) => matrix_vector_mul(A, x))"), t2977))
}

///|
/// ONORM_ORTHOGONAL_MATRIX_MUL_RIGHT
fn step_263() -> Unit raise {
  let t2984 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ORTHOGONAL_MATRIX_TRANSFORMATION"))]))
  let t2983 = @tactics.match_mp_tac(thm_store.get("ONORM_COMPOSE_ORTHOGONAL_TRANSFORMATION_RIGHT"))
  let t2982 = @list.List([@simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("MATRIX_VECTOR_MUL_ASSOC")])), @tactics.all_tac])
  let t2981 = @tactics.subgoal_then(@term_syntax.parse_term("((x : Cart[Real, N]) => matrix_vector_mul(matrix_mul((A : Cart[Cart[Real, N], N]), (P : Cart[Cart[Real, N], N])), x)) == o((x : Cart[Real, N]) => matrix_vector_mul(A, x), (x : Cart[Real, N]) => matrix_vector_mul(P, x))"), fn(x2978 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s2979 = @tactics.subst1_tac(x2978)
    fn(x2980 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s2979(x2980)
    }
  })
  let t2985 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2981), t2982), t2983), t2984)
  thm_store.set("ONORM_ORTHOGONAL_MATRIX_MUL_RIGHT", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ P : Cart[Cart[Real, N], N], orthogonal_matrix(P) → onorm((x : Cart[Real, N]) => matrix_vector_mul(matrix_mul(A, P), x)) == onorm((x : Cart[Real, N]) => matrix_vector_mul(A, x))"), t2985))
}

///|
/// ONORM_DIAGONALIZED_MATRIX
fn step_264() -> Unit raise {
  let t2992 = @simp.asm_simp_tac(@list.List([thm_store.get("ONORM_DIAGONAL_MATRIX")]))
  let t2991 = @simp.asm_simp_tac(@list.List([thm_store.get("ONORM_ORTHOGONAL_MATRIX_MUL_LEFT"), thm_store.get("ORTHOGONAL_MATRIX_TRANSP"), thm_store.get("ONORM_ORTHOGONAL_MATRIX_MUL_RIGHT")]))
  let t2990 = @tactics.first_x_assum(fn(x2989 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x2986 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s2987 = @tactics.subst1_tac(x2986)
      fn(x2988 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s2987(x2988)
      }
    })(@equal.sym(x2989))
  })
  let t2993 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2990), t2991), t2992)
  thm_store.set("ONORM_DIAGONALIZED_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ D : Cart[Cart[Real, N], N], ∀ P : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(P) && (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(D) && (matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((transp : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(P), (matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(D, P)) == A → (onorm : ((Cart[Real, N]) -> Cart[Real, N]) -> Real)((x : Cart[Real, N]) => (matrix_vector_mul : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Cart[Real, N])(A, x)) == sup({abs((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(D, (i : Num)), i)) | 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))})"), t2993))
}

///|
/// ONORM_DIAGONALIZED_COVARIANCE_MATRIX
fn step_265() -> Unit raise {
  let t2999 = @meson.asm_meson_tac(@list.List([]))
  let t2998 = @tactics.match_mp_tac(thm_store.get("ONORM_DIAGONALIZED_MATRIX"))
  let t2997 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("ONORM_COVARIANCE"))]))
  let t2996 = @simp.simp_tac(@list.List([@vectors.thm("ONORM_POS_LE"), @vectors.thm("MATRIX_VECTOR_MUL_LINEAR")]))
  let t2995 = @tactics.match_mp_tac(@real.thm("SQRT_UNIQUE"))
  let t2994 = @tactics.conv_tac(@equal.sym_conv)
  let t3000 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t2994), t2995), t2996), t2997), t2998), t2999)
  thm_store.set("ONORM_DIAGONALIZED_COVARIANCE_MATRIX", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, N], N], ∀ D : Cart[Cart[Real, N], N], ∀ P : Cart[Cart[Real, N], N], (orthogonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(P) && (diagonal_matrix : (Cart[Cart[Real, N], N]) -> Bool)(D) && (matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((transp : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(P), (matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(D, P)) == (matrix_mul : (Cart[Cart[Real, N], N], Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((transp : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A), A) → (onorm : ((Cart[Real, N]) -> Cart[Real, N]) -> Real)((x : Cart[Real, N]) => (matrix_vector_mul : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Cart[Real, N])(A, x)) == sqrt(sup({abs((op_dollar : (Cart[Real, N], Num) -> Real)((op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(D, (i : Num)), i)) | 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))}))"), t3000))
}

///|
/// ORTHOGONAL_MATRIX_EXISTS_BASIS
fn step_266() -> Unit raise {
  let t3044 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t3043 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t3042 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("pairwise"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG")])), @tactics.all_tac])
  let t3041 = @tactics.subgoal_then(@term_syntax.parse_term("orthogonal((f : (Num) -> Cart[Real, N])((i : Num)), f((j : Num)))"), fn(x3038 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3039 = @tactics.mp_tac(x3038)
    fn(x3040 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3039(x3040)
    }
  })
  let t3037 = @term_syntax.parse_term("(j : Num)")
  let t3045 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t3037])), @tactics.strip_tac), t3041), t3042), t3043), @tactics.binop_tac), t3044)
  let t3035 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG")]))
  let t3036 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))), t3035])
  let t3034 = @tactics.exists_tac(@term_syntax.parse_term("norm((f : (Num) -> Cart[Real, N])((i : Num)))"))
  let t3033 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t3032 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3046 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)")), t3032), t3033), t3034), @tactics.conj_tac), t3036), t3045])
  let t3031 = @simp.simp_tac(@list.List([@vectors.thm("column"), @cart.thm("LAMBDA_BETA")]))
  let t3030 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS")]))
  let t3029 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG"), @realarith.thm("REAL_MUL_RID"), @arith.thm("LE_REFL"), @cart.thm("DIMINDEX_GE_1")]))
  let t3028 = @simp.simp_tac(@list.List([@calc_int.thm("REAL_MUL_RZERO"), @iterate.thm("SUM_DELTA")]))
  let t3027 = @simp.once_rewrite_tac(@list.List([@class.thm("COND_RAND")]))
  let t3026 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("matrix_vector_mul"), @vectors.thm("BASIS_COMPONENT"), @iterate.thm("IN_NUMSEG")]))
  let t3025 = @tactics.exists_tac(@term_syntax.parse_term("(lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => (op_dollar : (Cart[Real, N], Num) -> Real)((f : (Num) -> Cart[Real, N])(j), i)))"))
  let t3023 = @tactics.conjuncts_then2(fn(x3013 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3014 = @tactics.assume_tac(x3013)
    fn(x3015 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3014(x3015)
    }
  }, @tactics.conjuncts_then2(fn(x3019 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3016 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3017 = @tactics.assume_tac(x3016)
      fn(x3018 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3017(x3018)
      }
    })(@equal.sym(x3019))
  }, fn(x3020 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3021 = @tactics.assume_tac(x3020)
    fn(x3022 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3021(x3022)
    }
  }))
  let t3024 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f : (Num) -> Cart[Real, N])"))(t3023))
  let t3012 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool) → (c : Bool)) == (c || !a || !b)"))]))
  let t3011 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t3009 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t3010 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"), t3009]), @misc.thm("FINITE_INDEX_NUMSEG_SPECIAL")))
  let t3008 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"))(@tactics.strip_assume_tac))
  let t3007 = @simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE")]))
  let t3004 = @drule.match_mp(@vectors.thm("VECTOR_IN_ORTHONORMAL_BASIS"))
  let t3006 = @tactics.first_assum(fn(x3005 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3001 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3002 = @tactics.mp_tac(x3001)
      fn(x3003 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3002(x3003)
      }
    })(t3004(x3005))
  })
  let t3047 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3006), t3007), t3008), t3010), t3011), t3012), t3024), t3025), t3026), t3027), t3028), t3029), t3030), t3031), @tactics.conj_tac), t3046)
  thm_store.set("ORTHOGONAL_MATRIX_EXISTS_BASIS", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], norm(a) == real_of_num(1) → (∃ A : Cart[Cart[Real, N], N], orthogonal_matrix(A) && matrix_vector_mul(A, basis(1)) == a)"), t3047))
}

///|
/// ORTHOGONAL_TRANSFORMATION_EXISTS_1
fn step_267() -> Unit raise {
  let t3060 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_ASSOC"), @vectors.thm("MATRIX_VECTOR_MUL_LID")]))
  let t3059 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("ORTHOGONAL_MATRIX")])))
  let t3058 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_VECTOR_MUL_ASSOC"))]))
  let t3057 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_MUL"), thm_store.get("ORTHOGONAL_MATRIX_TRANSP")]))
  let t3056 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_MATRIX"), @vectors.thm("MATRIX_VECTOR_MUL_LINEAR"), @vectors.thm("MATRIX_OF_MATRIX_VECTOR_MUL")]))
  let t3055 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => matrix_vector_mul(matrix_mul((B : Cart[Cart[Real, N], N]), transp((A : Cart[Cart[Real, N], N]))), x)"))
  let t3054 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Cart[Cart[Real, N], N])"))(fn(x3053 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x3053))
  }))
  let t3052 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"))(fn(x3051 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.strip_assume_tac(@equal.gsym(x3051))
  }))
  let t3050 = @simp.asm_rewrite_tac(@list.List([]))
  let t3049 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(a : Cart[Real, N])"), thm_store.get("ORTHOGONAL_MATRIX_EXISTS_BASIS")))
  let t3048 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(b : Cart[Real, N])"), thm_store.get("ORTHOGONAL_MATRIX_EXISTS_BASIS")))
  let t3061 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3048), t3049), t3050), t3052), t3054), t3055), t3056), t3057), t3058), @tactics.ap_term_tac), t3059), t3060)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_EXISTS_1", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], norm(a) == real_of_num(1) && norm(b) == real_of_num(1) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && f(a) == b)"), t3061))
}

///|
/// ORTHOGONAL_TRANSFORMATION_EXISTS
fn step_268() -> Unit raise {
  let t3090 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_INV_EQ_0"), @vectors.thm("NORM_EQ_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3089 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct((a : Real), (x : Cart[Real, N])) == op_pct(a, (y : Cart[Real, N]))) == (op_pct(a, x - y) == vec(0))"))]))
  let t3086 = @drule.match_mp(thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR"))
  let t3084 = @drule.match_mp(@vectors.thm("LINEAR_CMUL"))
  let t3088 = @tactics.first_assum(fn(x3087 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3085 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3081 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s3082 = @tactics.assume_tac(x3081)
        fn(x3083 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3082(x3083)
        }
      })(t3084(x3085))
    })(t3086(x3087))
  })
  let t3080 = @simp.asm_rewrite_tac(@list.List([]))
  let t3079 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3073 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3074 = @tactics.assume_tac(x3073)
    fn(x3075 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3074(x3075)
    }
  }, fn(x3076 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3077 = @tactics.mp_tac(x3076)
    fn(x3078 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3077(x3078)
    }
  }))
  let t3072 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))
  let t3071 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3070 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_EQ_0"), @realax.thm("REAL_MUL_LINV")]))
  let t3069 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t3067 = @term_syntax.parse_term("op_pct(inv(norm((b : Cart[Real, N]))), b)")
  let t3068 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("op_pct(inv(norm((a : Cart[Real, N]))), a)"), t3067]), thm_store.get("ORTHOGONAL_TRANSFORMATION_EXISTS_1")))
  let t3066 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("NORM_0"), @vectors.thm("NORM_EQ_0")])), @tactics.all_tac])
  let t3065 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Cart[Real, N]) == vec(0)"))
  let t3064 = @list.List([@meson.meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_ID")])), @tactics.all_tac])
  let t3063 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_0"), @vectors.thm("NORM_EQ_0")]))
  let t3062 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, N]) == vec(0)"))
  let t3091 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3062), t3063), t3064), t3065), t3066), @tactics.disch_tac), t3068), t3069), t3070), t3071), t3072), t3079), t3080), t3088), t3089), t3090)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], norm(a) == norm(b) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && f(a) == b)"), t3091))
}

///|
/// ORTHOGONAL_TRANSFORMATION_INTO_SUBSPACE
fn step_269() -> Unit raise {
  let t3250 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3249 = @tactics.match_mp_tac(@iterate.thm("SUM_EQ"))
  let t3248 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL")]))
  let t3251 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.disch_then(fn(x3245 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3246 = @tactics.subst1_tac(x3245)
    fn(x3247 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3246(x3247)
    }
  })), t3248), t3249), t3250)
  let t3244 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3243 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t3242 = @tactics.repeat_tac(@tactics.disj2_tac)
  let t3241 = @simp.rewrite_tac(@list.List([@vectors.thm("ORTHOGONAL_MUL")]))
  let t3252 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3241), t3242), t3243), t3244), t3251])
  let t3240 = @simp.asm_simp_tac(@list.List([@sets.thm("pairwise"), @vectors.thm("ORTHOGONAL_CLAUSES"), @sets.thm("FINITE_UNION")]))
  let t3239 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("pairwise")])))
  let t3232 = @drule.part_match(fn(x3231 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x3231))
  }, @vectors.thm("NORM_VSUM_PYTHAGOREAN"))
  let t3222 = @drule.part_match(fn(x3221 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x3221))
  }, @vectors.thm("NORM_VSUM_PYTHAGOREAN"))
  let t3217 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_CMUL")]))
  let t3216 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @vectors.thm("NORM_EQ_SQUARE"), @vectors.thm("NORM_POS_LE"), @equal.gsym(@vectors.thm("NORM_POW_2"))]))
  let t3215 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_VSUM"), @sets.thm("FINITE_UNION")]))
  let t3214 = @tactics.disch_then(fn(x3213 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3210 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3211 = @tactics.subst1_tac(x3210)
      fn(x3212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3211(x3212)
      }
    })(@equal.sym(x3213))
  })
  let t3208 = @term_syntax.parse_term("(u : (Cart[Real, N]) -> Real)")
  let t3209 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(z : Cart[Real, N])"), t3208]))
  let t3207 = @simp.asm_simp_tac(@list.List([@vectors.thm("SPAN_FINITE"), @sets.thm("FINITE_UNION"), @sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3206 = @tactics.undisch_then(@term_syntax.parse_term("span(UNION((b : (Cart[Real, N]) -> Bool), (b' : (Cart[Real, N]) -> Bool))) == UNIV"), fn(x3205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3202 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3203 = @tactics.subst1_tac(x3202)
      fn(x3204 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3203(x3204)
      }
    })(@equal.sym(x3205))
  })
  let t3201 = @tactics.subgoal_then(@term_syntax.parse_term("∀ v : Cart[Real, N], IN(v, UNIV) → norm((f : (Cart[Real, N]) -> Cart[Real, N])(v)) == norm(v)"), fn(x3199 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x3199
    @meson.asm_meson_tac(@list.List([th, @sets.thm("IN_UNIV")]))
  })
  let t3196 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3195 = @tactics.match_mp_tac(@vectors.thm("SPAN_MONO"))
  let t3194 = @simp.rewrite_tac(@list.List([@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("span((c : (Cart[Real, N]) -> Bool)) == (t : (Cart[Real, N]) -> Bool)")))]))
  let t3193 = @simp.asm_simp_tac(@list.List([@equal.gsym(@vectors.thm("SPAN_LINEAR_IMAGE"))]))
  let t3197 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.sym(@kernel.assume_rule(@term_syntax.parse_term("span((b : (Cart[Real, N]) -> Bool)) == (s : (Cart[Real, N]) -> Bool)")))])), t3193), t3194), t3195), t3196)
  let t3198 = @list.List([@simp.asm_rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION")])), t3197])
  let t3192 = @simp.asm_rewrite_tac(@list.List([]))
  let t3191 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))
  let t3190 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3189 = @simp.asm_rewrite_tac(@list.List([]))
  let t3187 = @term_syntax.parse_term("UNION((b : (Cart[Real, N]) -> Bool), (b' : (Cart[Real, N]) -> Bool))")
  let t3188 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(fb : (Cart[Real, N]) -> Cart[Real, N])"), t3187]), @vectors.thm("LINEAR_INDEPENDENT_EXTEND")))
  let t3183 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t3182 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("FORALL_IN_IMAGE")]))
  let t3181 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => if IN(x, (b : (Cart[Real, N]) -> Bool)) { (f : (Cart[Real, N]) -> Cart[Real, N])(x) } else { (g : (Cart[Real, N]) -> Cart[Real, N])(x) }"))
  let t3184 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"))(@tactics.strip_assume_tac)), t3181), t3182), t3183)
  let t3180 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_UNION"), @sets.thm("SUBSET_UNIV")]))
  let t3179 = @tactics.match_mp_tac(@vectors.thm("INDEPENDENT_SPAN_BOUND"))
  let t3178 = @tactics.match_mp_tac(@meson.meson(@list.List([@arith.thm("LE_ANTISYM")]), @term_syntax.parse_term("(FINITE((s : (_) -> Bool)) && CARD(s) <= CARD((t : (_) -> Bool))) && FINITE(t) && CARD(t) <= CARD(s) → CARD(s) == CARD(t)")))
  let t3177 = @simp.gen_rewrite_tac(fn(x3176 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x3170 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3171 = @equal.land_conv(x3170)
      fn(x3172 : @kernel.Term) -> @kernel.Thm raise {
        s3171(x3172)
      }
    })((fn(x3173 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s3174 = @equal.rand_conv(x3173)
      fn(x3175 : @kernel.Term) -> @kernel.Thm raise {
        s3174(x3175)
      }
    })(x3176))
  }, @list.List([@sets.thm("UNION_COMM")]))
  let t3168 = @tactics.disch_then(fn(x3167 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3164 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3165 = @tactics.subst1_tac(x3164)
      fn(x3166 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3165(x3166)
      }
    })(@equal.sym(x3167))
  })
  let t3169 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t3168])
  let t3158 = @drule.part_match(fn(x3157 : @kernel.Term) -> @kernel.Term raise {
    @equal.rhs(@kernel.rand(x3157))
  }, @sets.thm("CARD_UNION"))
  let t3152 = @tactics.disch_then(fn(x3149 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3150 = @tactics.subst1_tac(x3149)
    fn(x3151 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3150(x3151)
    }
  })
  let t3153 = @list.List([@meson.asm_meson_tac(@list.List([])), t3152])
  let t3142 = @drule.part_match(fn(x3141 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3141))
  }, @sets.thm("CARD_IMAGE_INJ"))
  let t3137 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("(a : Num) + (b : Num) == (c : Num) → a <= c - b")))
  let t3135 = @tactics.disch_then(fn(x3132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3133 = @tactics.subst1_tac(x3132)
    fn(x3134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3133(x3134)
    }
  })
  let t3136 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), t3135])
  let t3131 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_UNION")]))
  let t3125 = @drule.part_match(fn(x3124 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3124))
  }, @sets.thm("CARD_DIFF"))
  let t3185 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_simp_tac(@list.List([@sets.thm("FINITE_UNION"), @sets.thm("FINITE_DIFF")])), fn(x3130 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3127 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3126 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s3122 = @tactics.mp_tac(x3121)
            fn(x3123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s3122(x3123)
            }
          })(t3125(x3126))
        })(@kernel.rand(x3127))
      })((fn(x3128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x3128.1
      })(x3129))
    })(x3130)(x3130)
  }), t3131), @tactics.ants_tac), t3136), t3137), fn(x3148 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3147 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3145 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3144 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3143 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x3138 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
              let s3139 = @tactics.mp_tac(x3138)
              fn(x3140 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s3139(x3140)
              }
            })(t3142(x3143))
          })(@kernel.rand(x3144))
        })(@equal.lhs(x3145))
      })((fn(x3146 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x3146.1
      })(x3147))
    })(x3148)(x3148)
  }), @tactics.ants_tac), t3153), fn(x3163 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3162 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3160 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3159 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3154 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s3155 = @tactics.mp_tac(x3154)
            fn(x3156 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s3155(x3156)
            }
          })(t3158(x3159))
        })(@equal.lhs(x3160))
      })((fn(x3161 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x3161.1
      })(x3162))
    })(x3163)(x3163)
  }), @tactics.ants_tac), t3169), t3177), t3178), @tactics.conj_tac), t3179), t3180), t3184])
  let t3119 = @term_syntax.parse_term("DIFF(UNION((c : (Cart[Real, N]) -> Bool), (c' : (Cart[Real, N]) -> Bool)), IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (b : (Cart[Real, N]) -> Bool)))")
  let t3120 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(b' : (Cart[Real, N]) -> Bool)"), t3119]), @sets.thm("CARD_LE_INJ")))
  let t3118 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))
  let t3117 = @simp.asm_rewrite_tac(@list.List([@theorems.thm("LEFT_IMP_EXISTS_THM"), @sets.thm("INJECTIVE_ON_ALT")]))
  let t3116 = @term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)")
  let t3186 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(b : (Cart[Real, N]) -> Bool)"), t3116]), @sets.thm("CARD_LE_INJ"))), t3117), t3118), @tactics.strip_tac), t3120), @tactics.ants_tac), t3185), @tactics.all_tac])
  let t3114 = @tactics.x_choose_then(@term_syntax.parse_term("(fb : (Cart[Real, N]) -> Cart[Real, N])"))(@tactics.strip_assume_tac)
  let t3115 = @tactics.subgoal_then(@term_syntax.parse_term("∃ f : (Cart[Real, N]) -> Cart[Real, N], (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], IN(x, UNION((b : (Cart[Real, N]) -> Bool), (b' : (Cart[Real, N]) -> Bool))) && IN(y, UNION(b, b')) → (f(x) == f(y)) == (x == y)) && SUBSET(IMAGE(f, b), (c : (Cart[Real, N]) -> Bool)) && SUBSET(IMAGE(f, UNION(b, b')), UNION(c, (c' : (Cart[Real, N]) -> Bool)))"), t3114)
  let t3112 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("FINITE_UNION")])), @tactics.strip_tac)
  let t3113 = @list.List([@simp.asm_simp_tac(@list.List([@vectors.thm("PAIRWISE_ORTHOGONAL_IMP_FINITE")])), t3112])
  let t3111 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE(UNION((b : (Cart[Real, N]) -> Bool), (b' : (Cart[Real, N]) -> Bool))) && FINITE(UNION((c : (Cart[Real, N]) -> Bool), (c' : (Cart[Real, N]) -> Bool)))"), fn(x3108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3109 = @tactics.mp_tac(x3108)
    fn(x3110 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3109(x3110)
    }
  })
  let t3106 = @meson.asm_meson_tac(@list.List([@vectors.norm_arith(@term_syntax.parse_term("!((norm : (Cart[Real, N]) -> Real)((vec : (Num) -> Cart[Real, N])(0)) == real_of_num(1))"))]))
  let t3105 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNION")]))
  let t3107 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.match_mp_tac(@vectors.thm("PAIRWISE_ORTHOGONAL_INDEPENDENT"))), t3105), t3106), @tactics.all_tac])
  let t3104 = @tactics.subgoal_then(@term_syntax.parse_term("independent(UNION((b : (Cart[Real, N]) -> Bool), (b' : (Cart[Real, N]) -> Bool))) && independent(UNION((c : (Cart[Real, N]) -> Bool), (c' : (Cart[Real, N]) -> Bool)))"), @tactics.strip_assume_tac)
  let t3103 = @tactics.x_gen_tac(@term_syntax.parse_term("(c' : (Cart[Real, N]) -> Bool)"))
  let t3102 = @tactics.x_gen_tac(@term_syntax.parse_term("(b' : (Cart[Real, N]) -> Bool)"))
  let t3101 = @simp.asm_rewrite_tac(@list.List([@sets.thm("UNION_UNIV"), @vectors.thm("SPAN_UNIV"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t3099 = @term_syntax.parse_term("(UNIV : (Cart[Real, N]) -> Bool)")
  let t3100 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(b : (Cart[Real, N]) -> Bool)"), t3099]), @vectors.thm("ORTHONORMAL_EXTENSION")))
  let t3097 = @term_syntax.parse_term("(UNIV : (Cart[Real, N]) -> Bool)")
  let t3098 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"), t3097]), @vectors.thm("ORTHONORMAL_EXTENSION")))
  let t3096 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : (Cart[Real, N]) -> Bool)"))(@tactics.strip_assume_tac))
  let t3095 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(b : (Cart[Real, N]) -> Bool)"))(@tactics.strip_assume_tac))
  let t3094 = @simp.asm_rewrite_tac(@list.List([@sets.thm("HAS_SIZE")]))
  let t3093 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"), @vectors.thm("ORTHONORMAL_BASIS_SUBSPACE")))
  let t3092 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"), @vectors.thm("ORTHONORMAL_BASIS_SUBSPACE")))
  let t3253 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3092), t3093), t3094), t3095), t3096), t3098), t3100), t3101), t3102), @tactics.strip_tac), t3103), @tactics.strip_tac), t3104), t3107), t3111), t3113), t3115), t3186), t3188), t3189), t3190), t3191), @tactics.strip_tac), t3192), @tactics.conj_tac), t3198), t3201), t3206), t3207), t3209), t3214), t3215), t3216), t3217), fn(x3227 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3226 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3224 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3223 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3218 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s3219 = @tactics.mp_tac(x3218)
            fn(x3220 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s3219(x3220)
            }
          })(t3222(x3223))
        })(@kernel.rand(x3224))
      })((fn(x3225 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x3225.1
      })(x3226))
    })(x3227)(x3227)
  }), fn(x3238 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3237 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3235 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3234 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3233 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x3228 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
              let s3229 = @tactics.mp_tac(x3228)
              fn(x3230 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s3229(x3230)
              }
            })(t3232(x3233))
          })(@equal.lhand(x3234))
        })(@kernel.rand(x3235))
      })((fn(x3236 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x3236.1
      })(x3237))
    })(x3238)(x3238)
  }), t3239), t3240), @tactics.ants_tac), t3252)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_INTO_SUBSPACE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, subspace(s) && subspace(t) && dim(s) <= dim(t) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && SUBSET(IMAGE(f, s), t))"), t3253))
}

///|
/// ORTHOGONAL_TRANSFORMATION_ONTO_SUBSPACE
fn step_270() -> Unit raise {
  let t3276 = @simp.asm_simp_tac(@list.List([@vectors.thm("SPAN_OF_SUBSPACE")]))
  let t3277 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("SPAN_LINEAR_IMAGE"), thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR")])), t3276)
  let t3275 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_REFL"), thm_store.get("orthogonal_transformation"), thm_store.get("ORTHOGONAL_TRANSFORMATION_INJECTIVE")]))
  let t3269 = @drule.part_match(fn(x3268 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3268))
  }, @vectors.thm("DIM_INJECTIVE_LINEAR_IMAGE"))
  let t3264 = @simp.asm_rewrite_tac(@list.List([]))
  let t3278 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("DIM_EQ_SPAN")), t3264), fn(x3274 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3273 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3271 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3270 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s3266 = @tactics.mp_tac(x3265)
            fn(x3267 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s3266(x3267)
            }
          })(t3269(x3270))
        })(@kernel.rand(x3271))
      })((fn(x3272 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x3272.1
      })(x3273))
    })(x3274)(x3274)
  }), t3275), t3277])
  let t3263 = @tactics.subgoal_then(@term_syntax.parse_term("span(IMAGE((f : (Cart[Real, N]) -> Cart[Real, N]), (s : (Cart[Real, N]) -> Bool))) == span((t : (Cart[Real, N]) -> Bool))"), fn(x3260 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3261 = @tactics.mp_tac(x3260)
    fn(x3262 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3261(x3262)
    }
  })
  let t3259 = @simp.asm_rewrite_tac(@list.List([]))
  let t3258 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))
  let t3257 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3256 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_REFL")]))
  let t3254 = @term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)")
  let t3255 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"), t3254]), thm_store.get("ORTHOGONAL_TRANSFORMATION_INTO_SUBSPACE")))
  let t3279 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3255), t3256), t3257), t3258), @tactics.strip_tac), t3259), t3263), t3278)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_ONTO_SUBSPACE", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ t : (Cart[Real, N]) -> Bool, subspace(s) && subspace(t) && dim(s) == dim(t) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && IMAGE(f, s) == t)"), t3279))
}

///|
/// rotation_matrix
fn step_271() -> Unit raise {
  thm_store.set("rotation_matrix", @pair.new_definition(@term_syntax.parse_term("(rotation_matrix : (Cart[Cart[Real, _], _]) -> Bool)((Q : Cart[Cart[Real, _], _])) == (orthogonal_matrix(Q) && det(Q) == real_of_num(1))")))
}

///|
/// rotoinversion_matrix
fn step_272() -> Unit raise {
  thm_store.set("rotoinversion_matrix", @pair.new_definition(@term_syntax.parse_term("(rotoinversion_matrix : (Cart[Cart[Real, _], _]) -> Bool)((Q : Cart[Cart[Real, _], _])) == (orthogonal_matrix(Q) && det(Q) == -real_of_num(1))")))
}

///|
/// ORTHOGONAL_ROTATION_OR_ROTOINVERSION
fn step_273() -> Unit raise {
  let t3280 = @meson.meson_tac(@list.List([thm_store.get("rotation_matrix"), thm_store.get("rotoinversion_matrix"), thm_store.get("DET_ORTHOGONAL_MATRIX")]))
  thm_store.set("ORTHOGONAL_ROTATION_OR_ROTOINVERSION", @tactics.prove(@term_syntax.parse_term("∀ Q : Cart[Cart[Real, _], _], orthogonal_matrix(Q) == (rotation_matrix(Q) || rotoinversion_matrix(Q))"), t3280))
}

///|
/// ROTATION_MATRIX_1
fn step_274() -> Unit raise {
  let t3292 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3291 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DET_NEG"), @real.thm("REAL_POW_ONE"), thm_store.get("DET_I")]))
  let t3290 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3284 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3285 = @tactics.assume_tac(x3284)
    fn(x3286 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3285(x3286)
    }
  }, fn(x3287 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3288 = @tactics.mp_tac(x3287)
    fn(x3289 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3288(x3289)
    }
  }))
  let t3283 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DET_I")]))
  let t3282 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Cart[Cart[Real, N], N]) == mat(1)"))
  let t3281 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_1"), thm_store.get("rotation_matrix")]))
  let t3293 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3281), t3282), t3283), t3290), t3291), t3292)
  thm_store.set("ROTATION_MATRIX_1", @tactics.prove(@term_syntax.parse_term("∀ m : Cart[Cart[Real, N], N], (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 → (rotation_matrix : (Cart[Cart[Real, N], N]) -> Bool)(m) == (m == (mat : (Num) -> Cart[Cart[Real, N], N])(1))"), t3293))
}

///|
/// ROTOINVERSION_MATRIX_1
fn step_275() -> Unit raise {
  let t3306 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3305 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DET_I")]))
  let t3304 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3298 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3299 = @tactics.assume_tac(x3298)
    fn(x3300 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3299(x3300)
    }
  }, fn(x3301 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3302 = @tactics.mp_tac(x3301)
    fn(x3303 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3302(x3303)
    }
  }))
  let t3297 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t3296 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DET_NEG"), thm_store.get("DET_I"), @real.thm("REAL_POW_ONE")]))
  let t3295 = @class.asm_cases_tac(@term_syntax.parse_term("(m : Cart[Cart[Real, N], N]) == -mat(1)"))
  let t3294 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_1"), thm_store.get("rotoinversion_matrix")]))
  let t3307 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3294), t3295), t3296), t3297), t3304), t3305), t3306)
  thm_store.set("ROTOINVERSION_MATRIX_1", @tactics.prove(@term_syntax.parse_term("∀ m : Cart[Cart[Real, N], N], (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 → (rotoinversion_matrix : (Cart[Cart[Real, N], N]) -> Bool)(m) == (m == -(mat : (Num) -> Cart[Cart[Real, N], N])(1))"), t3307))
}

///|
/// ROTATION_MATRIX_2
fn step_276() -> Unit raise {
  let t3308 = @tactics.conv_tac(@calc_rat.real_ring)
  let t3309 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("rotation_matrix"), thm_store.get("ORTHOGONAL_MATRIX_2"), thm_store.get("DET_2")])), t3308)
  thm_store.set("ROTATION_MATRIX_2", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, 2], 2], rotation_matrix(A) == (pow(op_dollar(op_dollar(A, 1), 1), 2) + pow(op_dollar(op_dollar(A, 2), 1), 2) == real_of_num(1) && op_dollar(op_dollar(A, 1), 1) == op_dollar(op_dollar(A, 2), 2) && op_dollar(op_dollar(A, 1), 2) == -op_dollar(op_dollar(A, 2), 1))"), t3309))
}

///|
/// ROTATION_MATRIX_EXISTS_BASIS
fn step_277() -> Unit raise {
  let t3365 = @meson.asm_meson_tac(@list.List([@vectors.thm("ORTHOGONAL_LNEG"), @vectors.thm("ORTHOGONAL_RNEG"), @vectors.thm("NORM_NEG")]))
  let t3366 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_ORTHONORMAL_ROWS")])), t3365)
  let t3367 = @list.List([@simp.simp_tac(@list.List([@vectors.thm("row"), @cart.thm("LAMBDA_BETA"), @cart.thm("LAMBDA_ETA"), @vectors.thm("VECTOR_MUL_LID"), @vectors.thm("VECTOR_MUL_LNEG")])), t3366])
  let t3364 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) { (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(-real_of_num(1), (op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((B : Cart[Cart[Real, N], N]), i)) } else { (op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])(B, i) })) == (if i == (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) { -(row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, B) } else { (row : (Num, Cart[Cart[Real, N], N]) -> Cart[Real, N])(i, B) })"), fn(x3361 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3362 = @tactics.assume_tac(x3361)
    fn(x3363 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3362(x3363)
    }
  })
  let t3359 = @term_syntax.parse_term("(B : Cart[Cart[Real, N], N])")
  let t3360 = @tactics.spec_tac(@term_syntax.parse_term("transp((A : Cart[Cart[Real, N], N]))"), t3359)
  let t3356 = @simp.gen_rewrite_rule(fn(x3355 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3355
  }, @list.List([@equal.gsym(thm_store.get("ORTHOGONAL_MATRIX_TRANSP"))]))
  let t3358 = @tactics.first_x_assum(fn(x3357 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3352 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3353 = @tactics.mp_tac(x3352)
      fn(x3354 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3353(x3354)
      }
    })(t3356(x3357))
  })
  let t3348 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("2 <= (n : Num) → !(1 == n)")), @cart.thm("LAMBDA_BETA")]))
  let t3347 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * (if (p : Bool) { real_of_num(1) } else { real_of_num(0) }) == (if p { x } else { real_of_num(0) })"))]))
  let t3346 = @simp.simp_tac(@list.List([@vectors.thm("matrix_vector_mul"), @cart.thm("LAMBDA_BETA"), @cart.thm("CART_EQ"), @vectors.thm("transp"), @vectors.thm("BASIS_COMPONENT")]))
  let t3349 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x3345 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3342 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3343 = @tactics.subst1_tac(x3342)
      fn(x3344 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3343(x3344)
      }
    })(@equal.sym(x3345))
  }), t3346), t3347), t3348)
  let t3341 = @meson.meson_tac(@list.List([]))
  let t3340 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA")]))
  let t3339 = @simp.gen_rewrite_tac(fn(x3336 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3337 = @equal.rand_conv(x3336)
    fn(x3338 : @kernel.Term) -> @kernel.Thm raise {
      s3337(x3338)
    }
  }, @list.List([@equal.gsym(thm_store.get("DET_TRANSP"))]))
  let t3335 = @tactics.disch_then(fn(x3334 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3333 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s3331 = @tactics.subst1_tac(x3330)
        fn(x3332 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3331(x3332)
        }
      })(@equal.sym(x3333))
    })(@bool.conjunct2(x3334))
  })
  let t3327 = @simp.gen_rewrite_rule(fn(x3326 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3326
  }, @list.List([thm_store.get("rotoinversion_matrix")]))
  let t3329 = @tactics.first_x_assum(fn(x3328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3324 = @tactics.mp_tac(x3323)
      fn(x3325 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3324(x3325)
      }
    })(t3327(x3328))
  })
  let t3322 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == -real_of_num(1) → -real_of_num(1) * x == real_of_num(1)")))
  let t3350 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("DET_ROW_MUL"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")])), t3322), t3329), t3335), t3339), @tactics.ap_term_tac), t3340), t3341)
  let t3351 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_TRANSP")])), t3350, t3349])
  let t3321 = @tactics.repeat_tac(@tactics.conj_tac)
  let t3320 = @simp.rewrite_tac(@list.List([thm_store.get("rotation_matrix"), thm_store.get("DET_TRANSP")]))
  let t3319 = @tactics.exists_tac(@term_syntax.parse_term("(transp : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => if i == (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) { (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(-real_of_num(1), (op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((transp : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])((A : Cart[Cart[Real, N], N])), i)) } else { (op_dollar : (Cart[Cart[Real, N], N], Num) -> Cart[Real, N])((transp : (Cart[Cart[Real, N], N]) -> Cart[Cart[Real, N], N])(A), i) }))"))
  let t3318 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t3315 = @simp.gen_rewrite_rule(fn(x3314 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3314
  }, @list.List([thm_store.get("ORTHOGONAL_ROTATION_OR_ROTOINVERSION")]))
  let t3317 = @tactics.first_assum(fn(x3316 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.disj_cases_tac(t3315(x3316))
  })
  let t3310 = @drule.match_mp(thm_store.get("ORTHOGONAL_MATRIX_EXISTS_BASIS"))
  let t3311 = @tactics.x_choose_then(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"))(@tactics.strip_assume_tac)
  let t3313 = @tactics.first_x_assum(fn(x3312 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t3311(t3310(x3312))
  })
  let t3368 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3313), t3317), t3318), t3319), t3320), t3321), t3351), t3358), t3360), @tactics.gen_tac), t3364), t3367)
  thm_store.set("ROTATION_MATRIX_EXISTS_BASIS", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], 2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (norm : (Cart[Real, N]) -> Real)(a) == real_of_num(1) → (∃ A : Cart[Cart[Real, N], N], (rotation_matrix : (Cart[Cart[Real, N], N]) -> Bool)(A) && (matrix_vector_mul : (Cart[Cart[Real, N], N], Cart[Real, N]) -> Cart[Real, N])(A, (basis : (Num) -> Cart[Real, N])(1)) == a)"), t3368))
}

///|
/// ROTATION_EXISTS_1
fn step_278() -> Unit raise {
  let t3389 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_ASSOC"), @vectors.thm("MATRIX_VECTOR_MUL_LID")]))
  let t3388 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("ORTHOGONAL_MATRIX")])))
  let t3387 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_VECTOR_MUL_ASSOC")), @realax.thm("REAL_MUL_LID")]))
  let t3386 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX_MUL"), thm_store.get("ORTHOGONAL_MATRIX_TRANSP")]))
  let t3385 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_MATRIX"), @vectors.thm("MATRIX_VECTOR_MUL_LINEAR"), @vectors.thm("MATRIX_OF_MATRIX_VECTOR_MUL"), thm_store.get("DET_MUL"), thm_store.get("DET_TRANSP")]))
  let t3384 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => matrix_vector_mul(matrix_mul((B : Cart[Cart[Real, N], N]), transp((A : Cart[Cart[Real, N], N]))), x)"))
  let t3382 = @tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x3381 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3379 = @tactics.assume_tac(x3378)
      fn(x3380 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3379(x3380)
      }
    })(@equal.sym(x3381))
  })
  let t3383 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(B : Cart[Cart[Real, N], N])"))(t3382))
  let t3376 = @tactics.conjuncts_then2(@tactics.strip_assume_tac, fn(x3375 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3372 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3373 = @tactics.assume_tac(x3372)
      fn(x3374 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3373(x3374)
      }
    })(@equal.sym(x3375))
  })
  let t3377 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(A : Cart[Cart[Real, N], N])"))(t3376))
  let t3371 = @simp.asm_rewrite_tac(@list.List([thm_store.get("rotation_matrix")]))
  let t3370 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(a : Cart[Real, N])"), thm_store.get("ROTATION_MATRIX_EXISTS_BASIS")))
  let t3369 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(b : Cart[Real, N])"), thm_store.get("ROTATION_MATRIX_EXISTS_BASIS")))
  let t3390 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3369), t3370), t3371), t3377), t3383), t3384), t3385), t3386), t3387), @tactics.ap_term_tac), t3388), t3389)
  thm_store.set("ROTATION_EXISTS_1", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], 2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (norm : (Cart[Real, N]) -> Real)(a) == real_of_num(1) && (norm : (Cart[Real, N]) -> Real)(b) == real_of_num(1) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], (orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)(f) && (det : (Cart[Cart[Real, N], N]) -> Real)((matrix : ((Cart[Real, N]) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])(f)) == real_of_num(1) && f(a) == b)"), t3390))
}

///|
/// ROTATION_EXISTS
fn step_279() -> Unit raise {
  let t3419 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @real.thm("REAL_INV_EQ_0"), @vectors.thm("NORM_EQ_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3418 = @simp.asm_rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(op_pct((a : Real), (x : Cart[Real, N])) == op_pct(a, (y : Cart[Real, N]))) == (op_pct(a, x - y) == vec(0))"))]))
  let t3415 = @drule.match_mp(thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR"))
  let t3413 = @drule.match_mp(@vectors.thm("LINEAR_CMUL"))
  let t3417 = @tactics.first_assum(fn(x3416 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3414 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3410 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s3411 = @tactics.assume_tac(x3410)
        fn(x3412 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3411(x3412)
        }
      })(t3413(x3414))
    })(t3415(x3416))
  })
  let t3409 = @simp.asm_rewrite_tac(@list.List([]))
  let t3408 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3402 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3403 = @tactics.assume_tac(x3402)
    fn(x3404 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3403(x3404)
    }
  }, fn(x3405 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3406 = @tactics.mp_tac(x3405)
    fn(x3407 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3406(x3407)
    }
  }))
  let t3401 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))
  let t3400 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3399 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_EQ_0"), @realax.thm("REAL_MUL_LINV")]))
  let t3398 = @simp.rewrite_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t3396 = @term_syntax.parse_term("op_pct(inv(norm((b : Cart[Real, N]))), b)")
  let t3397 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("op_pct(inv(norm((a : Cart[Real, N]))), a)"), t3396]), thm_store.get("ROTATION_EXISTS_1")))
  let t3395 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_ID"), @vectors.thm("MATRIX_ID"), thm_store.get("DET_I"), @vectors.thm("NORM_0"), @vectors.thm("NORM_EQ_0")])), @tactics.all_tac])
  let t3394 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Cart[Real, N]) == vec(0)"))
  let t3393 = @list.List([@meson.meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_ID"), @vectors.thm("MATRIX_ID"), thm_store.get("DET_I")])), @tactics.all_tac])
  let t3392 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_0"), @vectors.thm("NORM_EQ_0")]))
  let t3391 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, N]) == vec(0)"))
  let t3420 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3391), t3392), t3393), t3394), t3395), @tactics.disch_tac), t3397), t3398), t3399), t3400), t3401), t3408), t3409), t3417), t3418), t3419)
  thm_store.set("ROTATION_EXISTS", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], 2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && (norm : (Cart[Real, N]) -> Real)(a) == (norm : (Cart[Real, N]) -> Real)(b) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], (orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)(f) && (det : (Cart[Cart[Real, N], N]) -> Real)((matrix : ((Cart[Real, N]) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])(f)) == real_of_num(1) && f(a) == b)"), t3420))
}

///|
/// ROTATION_RIGHTWARD_LINE
fn step_280() -> Unit raise {
  let t3431 = @simp.asm_rewrite_tac(@list.List([@cart.thm("DIMINDEX_GE_1")]))
  let t3430 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("!((n : Num) == 1) && 1 <= n → 2 <= n")))
  let t3429 = @simp.rewrite_tac(@list.List([@vectors.thm("REAL_ABS_NORM"), @realarith.thm("REAL_MUL_RID")]))
  let t3428 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_BASIS"), @arith.thm("LE_REFL"), @cart.thm("DIMINDEX_GE_1")]))
  let t3426 = @tactics.match_mp_tac(thm_store.get("ROTATION_EXISTS"))
  let t3427 = @list.List([@tactics.match_mp_tac(thm_store.get("ORTHOGONAL_TRANSFORMATION_EXISTS")), t3426])
  let t3425 = @simp.asm_rewrite_tac(@list.List([]))
  let t3424 = @class.asm_cases_tac(@term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1"))
  let t3423 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(2 <= (n : Num)) == (1 <= n && !(n == 1))")), @cart.thm("DIMINDEX_GE_1")]))
  let t3422 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("BASIS_COMPONENT"), @arith.thm("LE_REFL"), @cart.thm("DIMINDEX_GE_1"), @realarith.thm("REAL_MUL_RID"), @vectors.thm("NORM_POS_LE"), @arith.thm("LT_IMP_LE"), @arith.thm("LTE_ANTISYM")]))
  let t3421 = @tactics.exists_tac(@term_syntax.parse_term("norm((a : Cart[Real, N]))"))
  let t3432 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3421), t3422), t3423), t3424), t3425), t3427), t3428), t3429), t3430), t3431)
  thm_store.set("ROTATION_RIGHTWARD_LINE", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (∃ b : Real, ∃ f : (Cart[Real, N]) -> Cart[Real, N], (orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)(f) && (2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)((matrix : ((Cart[Real, N]) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])(f)) == real_of_num(1)) && f((op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(b, (basis : (Num) -> Cart[Real, N])(k))) == a && real_of_num(0) <= b)"), t3432))
}

///|
/// EULER_ROTATION_THEOREM
fn step_281() -> Unit raise {
  let t3445 = @tactics.conv_tac(@calc_rat.real_ring)
  let t3444 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_3"), @vectors.thm("MAT_COMPONENT"), @cart.thm("DIMINDEX_3"), @cart.thm("LAMBDA_BETA"), @calc_num.thm("ARITH"), @vectors.thm("MATRIX_SUB_COMPONENT"), @vectors.thm("MAT_COMPONENT"), @vectors.thm("SUM_3"), @vectors.thm("matrix_mul"), @vectors.thm("transp"), @vectors.thm("matrix_vector_mul")]))
  let t3443 = @simp.rewrite_tac(@list.List([thm_store.get("rotation_matrix"), thm_store.get("orthogonal_matrix"), thm_store.get("DET_3")]))
  let t3442 = @tactics.pop_assum(fn(x3439 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3440 = @tactics.mp_tac(x3439)
    fn(x3441 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3440(x3441)
    }
  })
  let t3438 = @tactics.disch_then(fn(x3435 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3436 = @tactics.subst1_tac(x3435)
    fn(x3437 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3436(x3437)
    }
  })
  let t3434 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_SUB_RDISTRIB"), @vectors.thm("VECTOR_SUB_EQ"), @vectors.thm("MATRIX_VECTOR_MUL_LID")]))
  let t3433 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(A : Cart[Cart[Real, 3], 3]) - mat(1)"), thm_store.get("HOMOGENEOUS_LINEAR_EQUATIONS_DET")))
  let t3446 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3433), t3434), t3438), t3442), t3443), t3444), t3445)
  thm_store.set("EULER_ROTATION_THEOREM", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, 3], 3], rotation_matrix(A) → (∃ v : Cart[Real, 3], !(v == vec(0)) && matrix_vector_mul(A, v) == v)"), t3446))
}

///|
/// EULER_ROTOINVERSION_THEOREM
fn step_282() -> Unit raise {
  let t3460 = @tactics.conv_tac(@calc_rat.real_ring)
  let t3459 = @simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @vectors.thm("FORALL_3"), @vectors.thm("MAT_COMPONENT"), @cart.thm("DIMINDEX_3"), @cart.thm("LAMBDA_BETA"), @calc_num.thm("ARITH"), @vectors.thm("MATRIX_ADD_COMPONENT"), @vectors.thm("MAT_COMPONENT"), @vectors.thm("SUM_3"), @vectors.thm("matrix_mul"), @vectors.thm("transp"), @vectors.thm("matrix_vector_mul")]))
  let t3458 = @simp.rewrite_tac(@list.List([thm_store.get("rotoinversion_matrix"), thm_store.get("orthogonal_matrix"), thm_store.get("DET_3")]))
  let t3457 = @tactics.pop_assum(fn(x3454 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3455 = @tactics.mp_tac(x3454)
    fn(x3456 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3455(x3456)
    }
  })
  let t3453 = @tactics.disch_then(fn(x3450 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3451 = @tactics.subst1_tac(x3450)
    fn(x3452 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3451(x3452)
    }
  })
  let t3449 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_VECTOR_MUL_ADD_RDISTRIB"), @vectors.thm("MATRIX_VECTOR_MUL_LID")]))
  let t3448 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(A : Cart[Cart[Real, 3], 3]) + mat(1)"), thm_store.get("HOMOGENEOUS_LINEAR_EQUATIONS_DET")))
  let t3447 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) == -(v : Cart[Real, N])) == (a + v == vec(0))"))]))
  let t3461 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3447), t3448), t3449), t3453), t3457), t3458), t3459), t3460)
  thm_store.set("EULER_ROTOINVERSION_THEOREM", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Cart[Real, 3], 3], rotoinversion_matrix(A) → (∃ v : Cart[Real, 3], !(v == vec(0)) && matrix_vector_mul(A, v) == -v)"), t3461))
}

///|
/// ROTATION_LOWDIM_HORIZONTAL
fn step_283() -> Unit raise {
  let t3499 = @simp.asm_rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @vectors.thm("NORM_EQ_0")]))
  let t3500 = @tactics.then_tac(@simp.asm_simp_tac(@list.List([@vectors.thm("DOT_BASIS"), @arith.thm("LE_REFL"), @cart.thm("DIMINDEX_GE_1"), @vectors.thm("DOT_RMUL")])), t3499)
  let t3498 = @simp.asm_simp_tac(@list.List([@vectors.thm("SPAN_SUPERSET"), @sets.thm("IN_ELIM_THM")]))
  let t3495 = @simp.gen_rewrite_rule(fn(x3494 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3494
  }, @list.List([@sets.thm("SUBSET")]))
  let t3497 = @tactics.first_x_assum(fn(x3496 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3491 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3492 = @tactics.mp_tac(x3491)
      fn(x3493 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3492(x3493)
      }
    })(t3495(x3496))
  })
  let t3490 = @simp.once_rewrite_tac(@list.List([@vectors.thm("DOT_SYM")]))
  let t3489 = @simp.asm_rewrite_tac(@list.List([]))
  let t3501 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("orthogonal_transformation")]))), t3489), t3490), t3497), t3498), t3500])
  let t3488 = @tactics.subgoal_then(@term_syntax.parse_term("dot((f : (Cart[Real, N]) -> Cart[Real, N])((x : Cart[Real, N])), f((a : Cart[Real, N]))) == real_of_num(0)"), fn(x3485 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3486 = @tactics.mp_tac(x3485)
    fn(x3487 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3486(x3487)
    }
  })
  let t3484 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t3483 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t3482 = @tactics.x_gen_tac(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))
  let t3481 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3480 = @simp.rewrite_tac(@list.List([@vectors.thm("REAL_ABS_NORM"), @realarith.thm("REAL_MUL_RID")]))
  let t3479 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @vectors.thm("NORM_BASIS"), @arith.thm("LE_REFL"), @cart.thm("DIMINDEX_GE_1")]))
  let t3477 = @term_syntax.parse_term("(op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])((norm : (Cart[Real, N]) -> Real)((a : Cart[Real, N])), (basis : (Num) -> Cart[Real, N])((dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))")
  let t3478 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(a : Cart[Real, N])"), t3477]), thm_store.get("ROTATION_EXISTS")))
  let t3473 = @drule.match_mp(@vectors.thm("LOWDIM_SUBSET_HYPERPLANE"))
  let t3474 = @tactics.x_choose_then(@term_syntax.parse_term("(a : Cart[Real, N])"))(@tactics.strip_assume_tac)
  let t3476 = @tactics.first_x_assum(fn(x3475 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    t3474(t3473(x3475))
  })
  let t3472 = @tactics.subgoal_then(@term_syntax.parse_term("2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), fn(x3469 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3470 = @tactics.assume_tac(x3469)
    fn(x3471 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3470(x3471)
    }
  })
  let t3467 = @simp.simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @vectors.thm("VEC_COMPONENT"), @arith.thm("LE_REFL"), @cart.thm("DIMINDEX_GE_1")]))
  let t3464 = @drule.match_mp(@sets.set_rule(@term_syntax.parse_term("SUBSET((s : (_) -> Bool), {(a : _)}) → IN(a, (t : (_) -> Bool)) → SUBSET(IMAGE((x : _) => x, s), t)")))
  let t3466 = @tactics.first_x_assum(fn(x3465 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t3464(x3465))
  })
  let t3463 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_ID"), @vectors.thm("MATRIX_ID"), thm_store.get("DET_I")]))
  let t3462 = @tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => x"))
  let t3468 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@vectors.thm("DIM_EQ_0")]))), @tactics.disch_tac), t3462), t3463), t3466), t3467), @tactics.disch_tac])
  let t3502 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("dim((s : (Cart[Real, N]) -> Bool)) == 0"))), t3468), t3472), @list.List([@int.asm_arith_tac, @tactics.all_tac])), t3476), t3478), t3479), t3480), t3481), t3482), @tactics.strip_tac), t3483), t3484), @tactics.disch_tac), t3488), t3501)
  thm_store.set("ROTATION_LOWDIM_HORIZONTAL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (dim : ((Cart[Real, N]) -> Bool) -> Num)(s) < (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], (orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)(f) && (det : (Cart[Cart[Real, N], N]) -> Real)((matrix : ((Cart[Real, N]) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])(f)) == real_of_num(1) && (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((IMAGE : ((Cart[Real, N]) -> Cart[Real, N], (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(f, s), {(z : Cart[Real, N]) | (op_dollar : (Cart[Real, N], Num) -> Real)(z, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == real_of_num(0)}))"), t3502))
}

///|
/// ORTHOGONAL_TRANSFORMATION_LOWDIM_HORIZONTAL
fn step_284() -> Unit raise {
  let t3509 = @simp.simp_tac(@list.List([]))
  let t3508 = @tactics.match_mp_tac(@theorems.thm("MONO_EXISTS"))
  let t3506 = @drule.match_mp(thm_store.get("ROTATION_LOWDIM_HORIZONTAL"))
  let t3510 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x3507 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3503 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3504 = @tactics.mp_tac(x3503)
      fn(x3505 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3504(x3505)
      }
    })(t3506(x3507))
  })), t3508), t3509)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_LOWDIM_HORIZONTAL", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, (dim : ((Cart[Real, N]) -> Bool) -> Num)(s) < (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], (orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)(f) && (SUBSET : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((IMAGE : ((Cart[Real, N]) -> Cart[Real, N], (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)(f, s), {(z : Cart[Real, N]) | (op_dollar : (Cart[Real, N], Num) -> Real)(z, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))) == real_of_num(0)}))"), t3510))
}

///|
/// ORTHOGONAL_TRANSFORMATION_BETWEEN_ORTHOGONAL_SETS
fn step_285() -> Unit raise {
  let t3666 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t3665 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3664 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(INTER(IMAGE((w : (_) -> _), (t : (_) -> Bool)), IMAGE((v : (_) -> _), (s : (_) -> Bool))) == {}) == (∀ i : _, ∀ j : _, IN(i, s) && IN(j, t) → !(v(i) == w(j)))"))]))
  let t3661 = @simp.gen_rewrite_rule(fn(x3660 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3660
  }, @list.List([@sets.thm("DISJOINT")]))
  let t3663 = @tactics.first_x_assum(fn(x3662 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3657 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3658 = @tactics.mp_tac(x3657)
      fn(x3659 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3658(x3659)
      }
    })(t3661(x3662))
  })
  let t3655 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) <= (n : Num)) → n + 1 <= x && n < x"))]))
  let t3654 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) <= (n : Num)) → n + 1 <= x"))])), @tactics.all_tac])
  let t3656 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])), @tactics.conj_tac), t3654), t3655])
  let t3653 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3652 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNION"), @sets.thm("IN_IMAGE"), @iterate.thm("IN_NUMSEG")]))
  let t3647 = @term_syntax.parse_term("(w : (Num) -> Cart[Real, N])((i : Num))")
  let t3650 = @tactics.disch_then(fn(x3649 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3644 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3645 = @tactics.mp_tac(x3644)
      fn(x3646 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3645(x3646)
      }
    })(((x3648 : @kernel.Thm) => @bool.spec(t3647, x3648))(x3649))
  })
  let t3641 = @term_syntax.parse_term("(v : (Num) -> Cart[Real, N])((i : Num))")
  let t3651 = @list.List([@tactics.disch_then(fn(x3643 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3638 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3639 = @tactics.mp_tac(x3638)
      fn(x3640 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3639(x3640)
      }
    })(((x3642 : @kernel.Thm) => @bool.spec(t3641, x3642))(x3643))
  }), t3650])
  let t3634 = @term_syntax.parse_term("(w : (Num) -> Cart[Real, N])((j : Num))")
  let t3637 = @tactics.disch_then(fn(x3636 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3631 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3632 = @tactics.mp_tac(x3631)
      fn(x3633 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3632(x3633)
      }
    })(((x3635 : @kernel.Thm) => @bool.spec(t3634, x3635))(x3636))
  })
  let t3630 = @simp.once_rewrite_tac(@list.List([@theorems.thm("SWAP_FORALL_THM")]))
  let t3629 = @simp.rewrite_tac(@list.List([@sets.thm("pairwise")]))
  let t3628 = @tactics.undisch_tac(@term_syntax.parse_term("(pairwise : ((Cart[Real, N], Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool) -> Bool)((orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool), (UNION : ((Cart[Real, N]) -> Bool, (Cart[Real, N]) -> Bool, Cart[Real, N]) -> Bool)((IMAGE : ((Num) -> Cart[Real, N], (Num) -> Bool, Cart[Real, N]) -> Bool)((v : (Num) -> Cart[Real, N]), op_dot_dot(1, (n : Num))), (IMAGE : ((Num) -> Cart[Real, N], (Num) -> Bool, Cart[Real, N]) -> Bool)((w : (Num) -> Cart[Real, N]), op_dot_dot(n + 1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))))))"))
  let t3627 = @simp.asm_rewrite_tac(@list.List([]))
  let t3626 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) <= (n : Num)"))
  let t3625 = @list.List([@tactics.then_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_simp_tac(@list.List([]))), @int.asm_arith_tac), @tactics.all_tac])
  let t3624 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t3623 = @class.asm_cases_tac(@term_syntax.parse_term("(j : Num) <= (n : Num)"))
  let t3621 = @term_syntax.parse_term("(j : Num)")
  let t3622 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : Num)"), t3621]))
  let t3620 = @list.List([@meson.meson_tac(@list.List([@vectors.thm("ORTHOGONAL_SYM")])), @tactics.all_tac])
  let t3619 = @simp.rewrite_tac(@list.List([]))
  let t3618 = @tactics.match_mp_tac(@arith.thm("WLOG_LT"))
  let t3617 = @simp.rewrite_tac(@list.List([@sets.thm("pairwise")]))
  let t3616 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((i : Num) <= (n : Num)) → n + 1 <= i"))]))])
  let t3615 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("FORALL_IN_IMAGE"), @iterate.thm("IN_NUMSEG")])))
  let t3614 = @simp.simp_tac(@list.List([]))
  let t3613 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => if i <= (n : Num) { (v : (Num) -> Cart[Real, N])(i) } else { (w : (Num) -> Cart[Real, N])(i) }"))
  let t3612 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && !(r : Bool) → !(q : Bool)) == (p && q → r)"))]))
  let t3611 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t3610 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) → (r : Bool)) == (p && !r → !q)"))]))
  let t3609 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) + 1 <= (x : Num)) == (n < x)")), @theorems.thm("CONJ_ASSOC")]))
  let t3608 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x3602 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3603 = @tactics.subst_all_tac(x3602)
    fn(x3604 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3603(x3604)
    }
  }, fn(x3605 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3606 = @tactics.mp_tac(x3605)
    fn(x3607 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3606(x3607)
    }
  }))
  let t3601 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : (Num) -> Cart[Real, N])"))
  let t3600 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC")), @theorems.thm("LEFT_IMP_EXISTS_THM"), @iterate.thm("IN_NUMSEG")]))
  let t3599 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC"), @sets.set_rule(@term_syntax.parse_term("((∀ x : _, IN(x, (s : (_) -> Bool)) → IN((f : (_) -> _)(x), (t : (_) -> Bool))) && (∀ y : _, IN(y, t) → (∃ x : _, IN(x, s) && f(x) == y))) == (t == IMAGE(f, s))"))]))
  let t3597 = @simp.rewrite_tac(@list.List([@iterate.thm("CARD_NUMSEG"), @vectors.thm("DIM_UNIV")]))
  let t3596 = @simp.asm_simp_tac(@list.List([@sets.thm("FINITE_UNION"), @theorems.thm("IMP_CONJ"), @sets.thm("FINITE_IMAGE"), @sets.thm("CARD_UNION"), @sets.set_rule(@term_syntax.parse_term("(INTER((t : (_) -> Bool), (s : (_) -> Bool)) == {}) == DISJOINT(s, t)"))]))
  let t3594 = @meson.asm_meson_tac(@list.List([@vectors.thm("NORM_0"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(1) == real_of_num(0))"))]))
  let t3593 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @sets.set_rule(@term_syntax.parse_term("!IN((x : _), (s : (_) -> Bool)) == (∀ y : _, IN(y, s) → !(y == x))"))]))
  let t3592 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_UNION"), @class.thm("DE_MORGAN_THM"), @iterate.thm("IN_NUMSEG")]))
  let t3595 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("PAIRWISE_ORTHOGONAL_INDEPENDENT")), t3592), t3593), t3594), @tactics.all_tac])
  let t3591 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t3589 = @term_syntax.parse_term("UNION(IMAGE((v : (Num) -> Cart[Real, N]), op_dot_dot(1, (n : Num))), (t : (Cart[Real, N]) -> Bool))")
  let t3590 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(UNIV : (Cart[Real, N]) -> Bool)"), t3589]), @vectors.thm("BASIS_CARD_EQ_DIM")))
  let t3598 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG")])), t3590), t3591), @tactics.ants_tac), t3595), t3596), @tactics.disch_tac), @tactics.disch_tac), t3597), @int.arith_tac), @tactics.all_tac])
  let t3587 = @term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)")
  let t3588 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("op_dot_dot((n : Num) + 1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))"), t3587]), @sets.thm("CARD_EQ_BIJECTION")))
  let t3586 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(t : (Cart[Real, N]) -> Bool)"))(@tactics.strip_assume_tac))
  let t3585 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FORALL_IN_IMAGE"), @iterate.thm("IN_NUMSEG"), @sets.thm("UNION_UNIV"), @vectors.thm("SPAN_UNIV")]))
  let t3582 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@vectors.thm("ORTHONORMAL_EXTENSION")))
  let t3579 = @term_syntax.parse_term("(UNIV : (Cart[Real, N]) -> Bool)")
  let t3584 = @tactics.first_assum(fn(x3583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3581 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3576 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s3577 = @tactics.mp_tac(x3576)
        fn(x3578 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3577(x3578)
        }
      })(((x3580 : @kernel.Thm) => @bool.spec(t3579, x3580))(x3581))
    })(t3582(x3583))
  })
  let t3574 = @simp.asm_simp_tac(@list.List([]))
  let t3573 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("pairwise"), @iterate.thm("IN_NUMSEG"), @vectors.thm("orthogonal")])))
  let t3571 = @equal.gsym(@vectors.thm("NORM_EQ_SQUARE"))
  let t3572 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LID"), @equal.gsym(@vectors.thm("dot")), t3571]))
  let t3570 = @simp.simp_tac(@list.List([@iterate.thm("IN_NUMSEG"), @vectors.thm("orthogonal"), @vectors.thm("dot"), @cart.thm("LAMBDA_BETA"), @vectors.thm("NORM_EQ_SQUARE")]))
  let t3569 = @simp.simp_tac(@list.List([@class.thm("COND_RATOR"), @class.thm("COND_RAND"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VSUM_DELTA")]))
  let t3568 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @cart.thm("LAMBDA_ETA"), @vectors.thm("BASIS_COMPONENT"), @iterate.thm("IN_NUMSEG")]))
  let t3567 = @simp.rewrite_tac(@list.List([@vectors.thm("matrix"), @vectors.thm("column"), thm_store.get("ORTHOGONAL_MATRIX_ORTHONORMAL_COLUMNS")]))
  let t3565 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3564 = @simp.rewrite_tac(@list.List([@vectors.thm("linear"), @vectors.thm("VECTOR_ADD_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT")]))
  let t3563 = @simp.rewrite_tac(@list.List([@iterate.thm("FINITE_NUMSEG"), @iterate.thm("IN_NUMSEG")]))
  let t3566 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("LINEAR_COMPOSE_VSUM")), t3563), t3564), t3565), @vectors.vector_arith_tac), @tactics.all_tac])
  let t3562 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_MATRIX")]))
  let t3561 = @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@arith.thm("LE_TRANS")]))])
  let t3560 = @simp.asm_simp_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t3559 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LID"), @vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VSUM_DELTA")]))
  let t3558 = @simp.simp_tac(@list.List([@vectors.thm("BASIS_COMPONENT"), @iterate.thm("IN_NUMSEG"), @class.thm("COND_RATOR"), @class.thm("COND_RAND")]))
  let t3575 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => (vsum : ((Num) -> Bool, (Num) -> Cart[Real, N]) -> Cart[Real, N])(op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))), (i : Num) => (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])((op_dollar : (Cart[Real, N], Num) -> Real)(x, i), (w : (Num) -> Cart[Real, N])(i)))")), t3558), t3559), t3560), @tactics.conj_tac), t3561), t3562), @tactics.conj_tac), t3566), t3567), t3568), t3569), t3570), t3572), t3573), t3574)])
  let t3557 = @tactics.subgoal_then(@term_syntax.parse_term("∃ w : (Num) -> Cart[Real, N], (pairwise : ((Num, Num) -> Bool, (Num) -> Bool) -> Bool)((i : Num) => (j : Num) => (orthogonal : (Cart[Real, N], Cart[Real, N]) -> Bool)(w(i), w(j)), op_dot_dot(1, (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)))) && (∀ i : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (norm : (Cart[Real, N]) -> Real)(w(i)) == real_of_num(1)) && (∀ i : Num, 1 <= i && i <= (n : Num) → w(i) == (v : (Num) -> Cart[Real, N])(i))"), @tactics.strip_assume_tac)
  let t3555 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics.disch_tac)
  let t3554 = @meson.asm_meson_tac(@list.List([]))
  let t3553 = @simp.asm_rewrite_tac(@list.List([@iterate.thm("CARD_NUMSEG_1"), @iterate.thm("IN_NUMSEG"), @iterate.thm("FINITE_NUMSEG")]))
  let t3547 = @drule.part_match(fn(x3546 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3546))
  }, @sets.thm("CARD_IMAGE_INJ"))
  let t3556 = @list.List([@tactics.then_tac(@tactics.then_tac(fn(x3552 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3551 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3549 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3548 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3543 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s3544 = @tactics.mp_tac(x3543)
            fn(x3545 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s3544(x3545)
            }
          })(t3547(x3548))
        })(@equal.lhs(x3549))
      })((fn(x3550 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x3550.1
      })(x3551))
    })(x3552)(x3552)
  }, t3553), t3554), t3555])
  let t3542 = @tactics.subgoal_then(@term_syntax.parse_term("CARD(IMAGE((v : (Num) -> Cart[Real, N]), op_dot_dot(1, (n : Num)))) == n"), fn(x3539 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3540 = @tactics.assume_tac(x3539)
    fn(x3541 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3540(x3541)
    }
  })
  let t3538 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("ORTHOGONAL_REFL"), @vectors.thm("NORM_0"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(1) == real_of_num(0))"))])), @tactics.all_tac])
  let t3537 = @tactics.subgoal_then(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, 1 <= i && i <= (n : Num) && 1 <= j && j <= n && !(i == j) → !((v : (Num) -> Cart[Real, N])(i) == v(j))"), fn(x3534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3535 = @tactics.assume_tac(x3534)
    fn(x3536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3535(x3536)
    }
  })
  let t3530 = @drule.match_mp(@vectors.thm("INDEPENDENT_BOUND"))
  let t3532 = @tactics.disch_then(fn(x3531 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3529 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3526 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s3527 = @tactics.mp_tac(x3526)
        fn(x3528 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s3527(x3528)
        }
      })(@bool.conjunct2(x3529))
    })(t3530(x3531))
  })
  let t3525 = @meson.asm_meson_tac(@list.List([@vectors.thm("NORM_0"), @calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(1) == real_of_num(0))"))]))
  let t3533 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")])), t3525), t3532])
  let t3524 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("!IN((a : _), IMAGE((f : (_) -> _), (s : (_) -> Bool))) == (∀ x : _, IN(x, s) → !(f(x) == a))"))]))
  let t3521 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@vectors.thm("PAIRWISE_ORTHOGONAL_INDEPENDENT")))
  let t3523 = @tactics.first_assum(fn(x3522 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3518 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3519 = @tactics.mp_tac(x3518)
      fn(x3520 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3519(x3520)
      }
    })(t3521(x3522))
  })
  let t3516 = @simp.asm_simp_tac(@list.List([@sets.thm("pairwise"), @iterate.thm("IN_NUMSEG")]))
  let t3517 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("PAIRWISE_IMAGE")])), t3516), @tactics.all_tac])
  let t3515 = @tactics.subgoal_then(@term_syntax.parse_term("pairwise(orthogonal, IMAGE((v : (Num) -> Cart[Real, N]), op_dot_dot(1, (n : Num))))"), fn(x3512 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3513 = @tactics.assume_tac(x3512)
    fn(x3514 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3513(x3514)
    }
  })
  let t3511 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3667 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("pairwise"), @iterate.thm("IN_NUMSEG"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))])), t3511), t3515), t3517), t3523), t3524), @tactics.ants_tac), t3533), t3537), t3538), t3542), t3556), t3557), t3575), t3584), t3585), t3586), t3588), @tactics.ants_tac), t3598), t3599), t3600), t3601), t3608), t3609), t3610), t3611), @tactics.strip_tac), t3612), t3613), t3614), t3615), @tactics.conj_tac), t3616), t3617), t3618), t3619), @tactics.conj_tac), t3620), t3622), @tactics.disch_tac), t3623), t3624), t3625), t3626), t3627), @tactics.strip_tac), t3628), t3629), t3630), t3637), t3651), t3652), t3653), t3656), t3663), t3664), t3665), t3666), @int.asm_arith_tac)
  let lemma1 = @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Cart[Real, N], ∀ n : Num, pairwise((i : Num) => (j : Num) => orthogonal(v(i), v(j)), op_dot_dot(1, n)) && (∀ i : Num, 1 <= i && i <= n → norm(v(i)) == real_of_num(1)) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && (∀ i : Num, 1 <= i && i <= n → f(basis(i)) == v(i)))"), t3667)
  let t3742 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_MUL_RINV"), @vectors.thm("NORM_EQ_0"), @vectors.thm("VECTOR_MUL_LID")]))
  let t3741 = @simp.asm_simp_tac(@list.List([@vectors.thm("LINEAR_CMUL"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t3740 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("orthogonal_transformation")])))
  let t3737 = @drule.match_mp(@meson.meson(@list.List([]), @term_syntax.parse_term("(∀ x : _, (f' : (_) -> _)((f : (_) -> _)(x)) == x) → f((x : _)) == (y : _) → f'(y) == x")))
  let t3739 = @list.List([@tactics.then_tac(@tactics.ap_term_tac, @tactics.first_x_assum(fn(x3738 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t3737(x3738))
  })), @tactics.all_tac])
  let t3736 = @tactics.exists_tac(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])(op_pct(norm((w : (Num) -> Cart[Real, N])((n : (Num) -> Num)((i : Num)))), basis(i)))"))
  let t3735 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t3734 = @simp.rewrite_tac(@list.List([@trivia.thm("o_THM")]))
  let t3733 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t3732 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_COMPOSE"), @iterate.thm("IN_NUMSEG")]))
  let t3731 = @tactics.exists_tac(@term_syntax.parse_term("o((g : (Cart[Real, N]) -> Cart[Real, N]), (f' : (Cart[Real, N]) -> Cart[Real, N]))"))
  let t3730 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f' : (Cart[Real, N]) -> Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t3729 = @simp.asm_rewrite_tac(@list.List([]))
  let t3728 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), thm_store.get("ORTHOGONAL_TRANSFORMATION_INVERSE")))
  let t3727 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(g : (Cart[Real, N]) -> Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t3726 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t3725 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_LMUL"), @vectors.thm("DOT_RMUL"), @realarith.thm("REAL_ENTIRE"), @sets.thm("FORALL_IN_IMAGE")]))
  let t3724 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("pairwise"), @vectors.thm("orthogonal"), @iterate.thm("IN_NUMSEG")])))
  let t3723 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @realax.thm("REAL_MUL_LINV"), @vectors.thm("NORM_EQ_0"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM"), @sets.thm("pairwise"), @vectors.thm("orthogonal"), @iterate.thm("IN_NUMSEG")]))
  let t3721 = @term_syntax.parse_term("CARD((k : (Num) -> Bool))")
  let t3722 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => op_pct(inv(norm((v : (Num) -> Cart[Real, N])((n : (Num) -> Num)(i)))), v(n(i)))"), t3721]), lemma1))
  let t3719 = @term_syntax.parse_term("CARD((k : (Num) -> Bool))")
  let t3720 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(i : Num) => op_pct(inv(norm((w : (Num) -> Cart[Real, N])((n : (Num) -> Num)(i)))), w(n(i)))"), t3719]), lemma1))
  let t3718 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("PAIRWISE_IMAGE"), @sets.thm("FORALL_IN_IMAGE"), @iterate.thm("IN_NUMSEG")])))
  let t3717 = @tactics.disch_then(fn(x3711 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x3711
    let t3716 = @tactics.assume_tac(th)
    @tactics.then_tac(@tactics.disch_then(fn(x3713 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3714 = @tactics.subst_all_tac(x3713)
      fn(x3715 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3714(x3715)
      }
    }), t3716)
  })
  let t3710 = @simp.gen_rewrite_tac(fn(x3709 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3709
  }, @list.List([@theorems.thm("IMP_CONJ")]))
  let t3708 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t3707 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : (Num) -> Num)"))(fn(x3704 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3705 = @tactics.mp_tac(x3704)
    fn(x3706 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3705(x3706)
    }
  }))
  let t3703 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) && (r : Bool) → (s : Bool)) == (p && q && !s → !r)"))]))
  let t3700 = @simp.gen_rewrite_rule(fn(x3699 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3699
  }, @list.List([@iterate.thm("FINITE_INDEX_NUMSEG")]))
  let t3702 = @tactics.disch_then(fn(x3701 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3696 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3697 = @tactics.mp_tac(x3696)
      fn(x3698 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3697(x3698)
      }
    })(t3700(x3701))
  })
  let t3694 = @meson.asm_meson_tac(@list.List([@vectors.thm("ORTHOGONAL_REFL")]))
  let t3693 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("pairwise")])))
  let t3692 = @tactics.match_mp_tac(@sets.thm("FINITE_IMAGE_INJ_EQ"))
  let t3691 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t3688 = @drule.match_mp(@vectors.thm("INDEPENDENT_IMP_FINITE"))
  let t3690 = @tactics.disch_then(fn(x3689 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3685 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3686 = @tactics.mp_tac(x3685)
      fn(x3687 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3686(x3687)
      }
    })(t3688(x3689))
  })
  let t3684 = @list.List([@tactics.asm_tac(@sets.set_tac)(@list.List([])), @tactics.all_tac])
  let t3681 = @drule.match_mp(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@vectors.thm("PAIRWISE_ORTHOGONAL_INDEPENDENT")))
  let t3683 = @tactics.first_assum(fn(x3682 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3678 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3679 = @tactics.mp_tac(x3678)
      fn(x3680 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3679(x3680)
      }
    })(t3681(x3682))
  })
  let t3676 = @simp.asm_simp_tac(@list.List([@sets.thm("pairwise")]))
  let t3675 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([@sets.thm("pairwise")])))
  let t3677 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("PAIRWISE_IMAGE")])), t3675), t3676), @tactics.all_tac])
  let t3695 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("pairwise(orthogonal, IMAGE((v : (Num) -> Cart[Real, N]), (k : (Num) -> Bool)))"), fn(x3672 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3673 = @tactics.assume_tac(x3672)
    fn(x3674 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3673(x3674)
    }
  }), t3677), t3683), @tactics.ants_tac), t3684), t3690), t3691), t3692), t3693), t3694), @tactics.all_tac])
  let t3671 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE((k : (Num) -> Bool))"), fn(x3668 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3669 = @tactics.mp_tac(x3668)
    fn(x3670 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3669(x3670)
    }
  })
  let t3743 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3671), t3695), t3702), t3703), t3707), t3708), t3710), t3717), t3718), t3720), t3722), t3723), t3724), t3725), t3726), t3727), t3728), t3729), t3730), t3731), t3732), t3733), @tactics.disch_tac), t3734), t3735), t3736), @tactics.conj_tac), t3739), t3740), t3741), t3742)
  let lemma2 = @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Cart[Real, N], ∀ w : (Num) -> Cart[Real, N], ∀ k : (Num) -> Bool, pairwise((i : Num) => (j : Num) => orthogonal(v(i), v(j)), k) && pairwise((i : Num) => (j : Num) => orthogonal(w(i), w(j)), k) && (∀ i : Num, IN(i, k) → norm(v(i)) == norm(w(i))) && (∀ i : Num, IN(i, k) → !(v(i) == vec(0)) && !(w(i) == vec(0))) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && (∀ i : Num, IN(i, k) → f(v(i)) == w(i)))"), t3743)
  let t3756 = @meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_0"), @vectors.thm("NORM_EQ_0")]))
  let t3755 = @simp.asm_simp_tac(@list.List([]))
  let t3754 = @class.asm_cases_tac(@term_syntax.parse_term("(v : (Num) -> Cart[Real, N])((i : Num)) == vec(0)"))
  let t3753 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t3752 = @simp.simp_tac(@list.List([thm_store.get("orthogonal_transformation")]))
  let t3757 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("MONO_EXISTS")), t3752), @tactics.gen_tac), @tactics.strip_tac), t3753), @tactics.disch_tac), t3754), t3755), t3756)
  let t3751 = @sets.set_tac(@list.List([]))
  let t3750 = @simp.asm_rewrite_tac(@list.List([]))
  let t3749 = @tactics.exists_tac(@term_syntax.parse_term("(k : (Num) -> Bool)"))
  let t3748 = @tactics.match_mp_tac(@sets.thm("PAIRWISE_MONO"))
  let t3758 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.all_tac, @meson.asm_meson_tac(@list.List([@vectors.thm("NORM_EQ_0")]))])), @tactics.conj_tac), t3748), t3749), t3750), t3751), t3757])
  let t3747 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("CONJ_ASSOC")]))
  let t3744 = @term_syntax.parse_term("{(i : Num) | IN(i, (k : (Num) -> Bool)) && !((v : (Num) -> Cart[Real, N])(i) == vec(0))}")
  let t3745 = @term_syntax.parse_term("(w : (Num) -> Cart[Real, N])")
  let t3746 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : (Num) -> Cart[Real, N])"), t3745, t3744]), lemma2))
  let t3759 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3746), t3747), @tactics.ants_tac), t3758)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_BETWEEN_ORTHOGONAL_SETS", @tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Cart[Real, N], ∀ w : (Num) -> Cart[Real, N], ∀ k : (Num) -> Bool, pairwise((i : Num) => (j : Num) => orthogonal(v(i), v(j)), k) && pairwise((i : Num) => (j : Num) => orthogonal(w(i), w(j)), k) && (∀ i : Num, IN(i, k) → norm(v(i)) == norm(w(i))) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && (∀ i : Num, IN(i, k) → f(v(i)) == w(i)))"), t3759))
}

///|
/// reflect_along
fn step_286() -> Unit raise {
  thm_store.set("reflect_along", @pair.new_definition(@term_syntax.parse_term("(reflect_along : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((v : Cart[Real, N]), (x : Cart[Real, N])) == x - op_pct(real_of_num(2) * (dot(x, v) / dot(v, v)), v)")))
}

///|
/// REFLECT_ALONG_ADD
fn step_287() -> Unit raise {
  let t3761 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LADD")]))
  let t3760 = @simp.rewrite_tac(@list.List([thm_store.get("reflect_along"), @vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - op_pct((a : Real), (v : Cart[Real, N])) + ((y : Cart[Real, N]) - op_pct((b : Real), v)) == x + y - op_pct(a + b, v)"))]))
  let t3762 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3760), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3761), @calc_rat.real_arith_tac)
  thm_store.set("REFLECT_ALONG_ADD", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], reflect_along(v, x + y) == reflect_along(v, x) + reflect_along(v, y)"), t3762))
}

///|
/// REFLECT_ALONG_MUL
fn step_288() -> Unit raise {
  let t3763 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_LDISTRIB"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t3764 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("reflect_along"), @vectors.thm("DOT_LMUL"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * ((a : Real) * (x : Real) / (y : Real)) == a * (real_of_num(2) * (x / y))"))])), t3763)
  thm_store.set("REFLECT_ALONG_MUL", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ a : Real, ∀ x : Cart[Real, N], reflect_along(v, op_pct(a, x)) == op_pct(a, reflect_along(v, x))"), t3764))
}

///|
/// LINEAR_REFLECT_ALONG
fn step_289() -> Unit raise {
  let t3765 = @simp.rewrite_tac(@list.List([@vectors.thm("linear"), thm_store.get("REFLECT_ALONG_ADD"), thm_store.get("REFLECT_ALONG_MUL")]))
  thm_store.set("LINEAR_REFLECT_ALONG", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], linear(reflect_along(v))"), t3765))
}

///|
/// REFLECT_ALONG_0
fn step_290() -> Unit raise {
  let t3766 = @bool.spec_all(thm_store.get("LINEAR_REFLECT_ALONG"))
  let t3767 = @simp.rewrite_tac(@list.List([@drule.match_mp(@vectors.thm("LINEAR_0"))(t3766)]))
  thm_store.set("REFLECT_ALONG_0", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], reflect_along(v, vec(0)) == vec(0)"), t3767))
}

///|
/// REFLECT_ALONG_NEG
fn step_291() -> Unit raise {
  let t3768 = @meson.meson_tac(@list.List([thm_store.get("LINEAR_REFLECT_ALONG"), @vectors.thm("LINEAR_NEG")]))
  thm_store.set("REFLECT_ALONG_NEG", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ x : Cart[Real, N], reflect_along(v, -x) == -reflect_along(v, x)"), t3768))
}

///|
/// REFLECT_ALONG_REFL
fn step_292() -> Unit raise {
  let t3771 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_REFL"), @vectors.thm("DOT_EQ_0")]))
  let t3770 = @simp.rewrite_tac(@list.List([thm_store.get("reflect_along")]))
  let t3769 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_NEG_0"), thm_store.get("REFLECT_ALONG_0")]))
  let t3772 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == vec(0)"))), t3769), t3770), t3771), @vectors.vector_arith_tac)
  thm_store.set("REFLECT_ALONG_REFL", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], reflect_along(v, v) == -v"), t3772))
}

///|
/// REFLECT_ALONG_INVOLUTION
fn step_293() -> Unit raise {
  let t3774 = @tactics.conv_tac(@calc_rat.real_field)
  let t3773 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LMUL"), @equal.gsym(@vectors.thm("DOT_EQ_0"))]))
  let t3775 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("reflect_along"), @vectors.thm("DOT_LSUB"), @vectors.thm("VECTOR_MUL_EQ_0"), @vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) - op_pct((a : Real), (v : Cart[Real, N])) - op_pct((b : Real), v) == x) == (op_pct(a + b, v) == vec(0))"))])), t3773), t3774)
  thm_store.set("REFLECT_ALONG_INVOLUTION", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ x : Cart[Real, N], reflect_along(v, reflect_along(v, x)) == x"), t3775))
}

///|
/// REFLECT_ALONG_GALOIS
fn step_294() -> Unit raise {
  let t3776 = @meson.meson_tac(@list.List([thm_store.get("REFLECT_ALONG_INVOLUTION")]))
  thm_store.set("REFLECT_ALONG_GALOIS", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ p : Cart[Real, N], ∀ q : Cart[Real, N], (reflect_along(v, p) == q) == (p == reflect_along(v, q))"), t3776))
}

///|
/// REFLECT_ALONG_EQ_0
fn step_295() -> Unit raise {
  let t3777 = @meson.meson_tac(@list.List([thm_store.get("REFLECT_ALONG_0"), thm_store.get("REFLECT_ALONG_INVOLUTION")]))
  thm_store.set("REFLECT_ALONG_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ x : Cart[Real, N], (reflect_along(v, x) == vec(0)) == (x == vec(0))"), t3777))
}

///|
/// ORTHOGONAL_TRANSFORMATION_REFLECT_ALONG
fn step_296() -> Unit raise {
  let t3795 = @tactics.conv_tac(@calc_rat.real_field)
  let t3792 = @simp.gen_rewrite_rule(fn(x3789 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3790 = @equal.rand_conv(x3789)
    fn(x3791 : @kernel.Term) -> @kernel.Thm raise {
      s3790(x3791)
    }
  }, @list.List([@equal.gsym(@vectors.thm("DOT_EQ_0"))]))
  let t3794 = @tactics.first_x_assum(fn(x3793 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3786 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3787 = @tactics.mp_tac(x3786)
      fn(x3788 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3787(x3788)
      }
    })(t3792(x3793))
  })
  let t3785 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Cart[Real, N])"))
  let t3784 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LMUL"), @vectors.thm("DOT_RMUL")]))
  let t3783 = @simp.rewrite_tac(@list.List([thm_store.get("reflect_along"), @vectors.vector_arith(@term_syntax.parse_term("dot((a : Cart[Real, N]) - (b : Cart[Real, N]), a - b) == dot(a, a) + dot(b, b) - real_of_num(2) * dot(a, b)"))]))
  let t3782 = @simp.rewrite_tac(@list.List([thm_store.get("LINEAR_REFLECT_ALONG"), @vectors.thm("NORM_EQ")]))
  let t3796 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION")])), t3782), t3783), t3784), t3785), t3794), t3795)
  let t3781 = @simp.asm_rewrite_tac(@list.List([thm_store.get("reflect_along"), @vectors.thm("VECTOR_MUL_RZERO"), @vectors.thm("VECTOR_SUB_RZERO"), thm_store.get("ORTHOGONAL_TRANSFORMATION_ID")]))
  let t3797 = @list.List([@tactics.then_tac(@simp.gen_rewrite_tac(fn(x3778 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3779 = @equal.rand_conv(x3778)
    fn(x3780 : @kernel.Term) -> @kernel.Thm raise {
      s3779(x3780)
    }
  }, @list.List([@equal.gsym(@class.thm("ETA_AX"))])), t3781), t3796])
  let t3798 = @tactics.thenl(@tactics.then_tac(@tactics.gen_tac, @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == vec(0)"))), t3797)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_REFLECT_ALONG", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], orthogonal_transformation(reflect_along(v))"), t3798))
}

///|
/// REFLECT_ALONG_EQ_SELF
fn step_297() -> Unit raise {
  let t3813 = @tactics.conv_tac(@calc_rat.real_field)
  let t3810 = @simp.gen_rewrite_rule(fn(x3807 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3808 = @equal.rand_conv(x3807)
    fn(x3809 : @kernel.Term) -> @kernel.Thm raise {
      s3808(x3809)
    }
  }, @list.List([@equal.gsym(@vectors.thm("DOT_EQ_0"))]))
  let t3812 = @tactics.first_x_assum(fn(x3811 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3804 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3805 = @tactics.mp_tac(x3804)
      fn(x3806 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3805(x3806)
      }
    })(t3810(x3811))
  })
  let t3803 = @simp.asm_simp_tac(@list.List([@vectors.thm("DOT_LZERO"), @vectors.thm("DOT_SYM")]))
  let t3802 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == vec(0)"))
  let t3801 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0")]))
  let t3800 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((x : Cart[Real, N]) - (a : Cart[Real, N]) == x) == (a == vec(0))"))]))
  let t3799 = @simp.rewrite_tac(@list.List([thm_store.get("reflect_along"), @vectors.thm("orthogonal")]))
  let t3814 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3799), t3800), t3801), t3802), t3803), t3812), t3813)
  thm_store.set("REFLECT_ALONG_EQ_SELF", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ x : Cart[Real, N], (reflect_along(v, x) == x) == orthogonal(v, x)"), t3814))
}

///|
/// REFLECT_ALONG_ZERO
fn step_298() -> Unit raise {
  let t3815 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("I_THM"), thm_store.get("REFLECT_ALONG_EQ_SELF"), @vectors.thm("ORTHOGONAL_0")]))
  thm_store.set("REFLECT_ALONG_ZERO", @tactics.prove(@term_syntax.parse_term("(reflect_along : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((vec : (Num) -> Cart[Real, N])(0)) == (I : (Cart[Real, N]) -> Cart[Real, N])"), t3815))
}

///|
/// REFLECT_ALONG_LINEAR_IMAGE
fn step_299() -> Unit raise {
  let t3816 = @simp.simp_tac(@list.List([@vectors.thm("PRESERVES_NORM_PRESERVES_DOT"), @vectors.thm("LINEAR_SUB"), @vectors.thm("LINEAR_CMUL")]))
  let t3817 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("reflect_along")])), t3816)
  thm_store.set("REFLECT_ALONG_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], ∀ v : Cart[Real, M], ∀ x : Cart[Real, M], linear(f) && (∀ x : Cart[Real, M], norm(f(x)) == norm(x)) → reflect_along(f(v), f(x)) == f(reflect_along(v, x))"), t3817))
}

///|
/// Multivariate/determinants.ml:4124
fn step_300() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("REFLECT_ALONG_LINEAR_IMAGE")]))
}

///|
/// REFLECT_ALONG_SCALE
fn step_301() -> Unit raise {
  let t3836 = @tactics.conv_tac(@calc_rat.real_field)
  let t3835 = @tactics.pop_assum(fn(x3832 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3833 = @tactics.mp_tac(x3832)
    fn(x3834 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3833(x3834)
    }
  })
  let t3829 = @simp.gen_rewrite_rule(fn(x3826 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3827 = @equal.rand_conv(x3826)
    fn(x3828 : @kernel.Term) -> @kernel.Thm raise {
      s3827(x3828)
    }
  }, @list.List([@equal.gsym(@vectors.thm("DOT_EQ_0"))]))
  let t3831 = @tactics.first_x_assum(fn(x3830 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3823 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3824 = @tactics.mp_tac(x3823)
      fn(x3825 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3824(x3825)
      }
    })(t3829(x3830))
  })
  let t3822 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_LMUL")]))
  let t3821 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_RMUL")]))
  let t3820 = @simp.rewrite_tac(@list.List([thm_store.get("reflect_along"), @vectors.thm("VECTOR_MUL_ASSOC")]))
  let t3819 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_RZERO"), thm_store.get("REFLECT_ALONG_ZERO")]))
  let t3818 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == vec(0)"))
  let t3837 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3818), t3819), t3820), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t3821), t3822), t3831), t3835), t3836)
  thm_store.set("REFLECT_ALONG_SCALE", @tactics.prove(@term_syntax.parse_term("∀ c : Real, ∀ v : Cart[Real, N], ∀ x : Cart[Real, N], !(c == real_of_num(0)) → reflect_along(op_pct(c, v), x) == reflect_along(v, x)"), t3837))
}

///|
/// REFLECT_ALONG_NEGATION
fn step_302() -> Unit raise {
  let t3839 = @tactics.match_mp_tac(thm_store.get("REFLECT_ALONG_SCALE"))
  let t3838 = @tactics.repeat_tac(@tactics.gen_tac)
  let t3840 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @vectors.thm("VECTOR_NEG_MINUS1")])), t3838), t3839), @calc_rat.real_arith_tac)
  thm_store.set("REFLECT_ALONG_NEGATION", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], reflect_along(-v) == reflect_along(v)"), t3840))
}

///|
/// REFLECT_ALONG_1D
fn step_303() -> Unit raise {
  let t3844 = @tactics.conv_tac(@calc_rat.real_field)
  let t3843 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_NEG_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("VECTOR_SUB_COMPONENT"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t3842 = @simp.rewrite_tac(@list.List([@vectors.thm("VEC_COMPONENT"), @class.thm("COND_RATOR"), @class.thm("COND_RAND")]))
  let t3841 = @simp.asm_simp_tac(@list.List([thm_store.get("reflect_along"), @vectors.thm("dot"), @vectors.thm("SUM_1"), @cart.thm("CART_EQ"), @vectors.thm("FORALL_1")]))
  let t3845 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3841), t3842), t3843), t3844)
  thm_store.set("REFLECT_ALONG_1D", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ x : Cart[Real, N], (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) == 1 → (reflect_along : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(v, x) == (if v == (vec : (Num) -> Cart[Real, N])(0) { x } else { -x })"), t3845))
}

///|
/// REFLECT_ALONG_BASIS
fn step_304() -> Unit raise {
  let t3846 = @simp.simp_tac(@list.List([thm_store.get("reflect_along"), @vectors.thm("DOT_BASIS"), @vectors.thm("BASIS_COMPONENT"), @real.thm("REAL_DIV_1")]))
  thm_store.set("REFLECT_ALONG_BASIS", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (reflect_along : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((basis : (Num) -> Cart[Real, N])(k), x) == x - (op_pct : (Real, Cart[Real, N]) -> Cart[Real, N])(real_of_num(2) * (op_dollar : (Cart[Real, N], Num) -> Real)(x, k), (basis : (Num) -> Cart[Real, N])(k))"), t3846))
}

///|
/// MATRIX_REFLECT_ALONG_BASIS
fn step_305() -> Unit raise {
  let t3852 = @tactics.repeat_tac(@tactics.then_tac(@class.cond_cases_tac, @simp.asm_rewrite_tac(@list.List([]))))
  let t3851 = @simp.asm_rewrite_tac(@list.List([]))
  let t3850 = @class.asm_cases_tac(@term_syntax.parse_term("(i : Num) == (j : Num)"))
  let t3849 = @tactics.x_gen_tac(@term_syntax.parse_term("(j : Num)"))
  let t3848 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t3847 = @tactics.x_gen_tac(@term_syntax.parse_term("(k : Num)"))
  let t3853 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@cart.thm("CART_EQ"), @cart.thm("LAMBDA_BETA"), @vectors.thm("matrix"), thm_store.get("REFLECT_ALONG_BASIS"), @vectors.thm("VECTOR_SUB_COMPONENT"), @vectors.thm("BASIS_COMPONENT"), @vectors.thm("VECTOR_MUL_COMPONENT")])), t3847), @tactics.strip_tac), t3848), @tactics.strip_tac), t3849), @tactics.strip_tac), t3850), t3851), t3852), @calc_rat.asm_real_arith_tac)
  thm_store.set("MATRIX_REFLECT_ALONG_BASIS", @tactics.prove(@term_syntax.parse_term("∀ k : Num, 1 <= k && k <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (matrix : ((Cart[Real, N]) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((reflect_along : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((basis : (Num) -> Cart[Real, N])(k))) == (lambda : ((Num) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])((i : Num) => (lambda : ((Num) -> Real) -> Cart[Real, N])((j : Num) => if i == k && j == k { -real_of_num(1) } else { if i == j { real_of_num(1) } else { real_of_num(0) } }))"), t3853))
}

///|
/// ROTOINVERSION_MATRIX_REFLECT_ALONG
fn step_306() -> Unit raise {
  let t3920 = @simp.asm_rewrite_tac(@list.List([]))
  let t3919 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3918 = @simp.rewrite_tac(@list.List([@iterate.thm("IN_NUMSEG")]))
  let t3917 = @tactics.match_mp_tac(@products.thm("PRODUCT_EQ_1"))
  let t3916 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("(x : Real) == real_of_num(1) → (a : Real) * x == a")))
  let t3915 = @simp.simp_tac(@list.List([@products.thm("PRODUCT_CLAUSES_LEFT"), @cart.thm("DIMINDEX_GE_1")]))
  let t3914 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t3912 = @simp.simp_tac(@list.List([@cart.thm("LAMBDA_BETA"), @int.arith_rule(@term_syntax.parse_term("(j : Num) < (i : Num) → !(i == j) && !(i == 1 && j == 1)"))]))
  let t3911 = @simp.simp_tac(@list.List([thm_store.get("MATRIX_REFLECT_ALONG_BASIS"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")]))
  let t3905 = @drule.part_match(fn(x3904 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x3904))
  }, thm_store.get("DET_UPPERTRIANGULAR"))
  let t3900 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("DET_ORTHOGONAL_MATRIX"), thm_store.get("ORTHOGONAL_TRANSFORMATION_MATRIX")])), @tactics.all_tac])
  let t3899 = @tactics.match_mp_tac(@calc_rat.real_ring(@term_syntax.parse_term("((x : Real) == real_of_num(1) || x == -real_of_num(1)) && (y : Real) == (a : Real) → x * (y * x) == a")))
  let t3921 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("DET_MUL"), thm_store.get("DET_TRANSP")])), t3899), @tactics.conj_tac), t3900), fn(x3910 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x3909 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x3907 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x3906 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x3901 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
            let s3902 = @tactics.mp_tac(x3901)
            fn(x3903 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s3902(x3903)
            }
          })(t3905(x3906))
        })(@equal.lhand(x3907))
      })((fn(x3908 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x3908.1
      })(x3909))
    })(x3910)(x3910)
  }), t3911), t3912), t3914), t3915), t3916), t3917), t3918), t3919), @class.cond_cases_tac), t3920), @int.asm_arith_tac)
  let t3896 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("ORTHOGONAL_TRANSFORMATION"))]))
  let t3895 = @tactics.match_mp_tac(thm_store.get("REFLECT_ALONG_LINEAR_IMAGE"))
  let t3894 = @tactics.conv_tac(@equal.sym_conv)
  let t3893 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_WORKS"), thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR")]))
  let t3897 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("MATRIX_VECTOR_MUL_ASSOC"))])), t3893), @tactics.ap_term_tac), t3894), t3895), t3896)
  let t3898 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("ORTHOGONAL_MATRIX"), @vectors.thm("MATRIX_VECTOR_MUL_LID"), thm_store.get("ORTHOGONAL_TRANSFORMATION_MATRIX")])), t3897])
  let t3892 = @tactics.exists_tac(@term_syntax.parse_term("matrix_vector_mul(matrix_mul(transp(matrix((f : (Cart[Real, N]) -> Cart[Real, N]))), matrix(f)), reflect_along((v : Cart[Real, N]), (x : Cart[Real, N])))"))
  let t3891 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t3890 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Cart[Real, N])"))
  let t3889 = @simp.asm_simp_tac(@list.List([@vectors.thm("MATRIX_WORKS"), thm_store.get("LINEAR_REFLECT_ALONG"), thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR")]))
  let t3888 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_EQ"), @equal.gsym(@vectors.thm("MATRIX_VECTOR_MUL_ASSOC"))]))
  let t3922 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.undisch_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])((v : Cart[Real, N])) == basis(1)"), fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  }), t3888), t3889), t3890), t3891), t3892), @tactics.conj_tac), t3898), t3921])
  let t3886 = @tactics.subgoal_then(@term_syntax.parse_term("matrix(reflect_along((v : Cart[Real, N]))) == matrix_mul(transp(matrix((f : (Cart[Real, N]) -> Cart[Real, N]))), matrix_mul(matrix(reflect_along(f(v))), matrix(f)))"), fn(x3883 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3884 = @tactics.subst1_tac(x3883)
    fn(x3885 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3884(x3885)
    }
  })
  let t3882 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"))(@tactics.strip_assume_tac))
  let t3881 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_BASIS"), @cart.thm("DIMINDEX_GE_1"), @arith.thm("LE_REFL")]))
  let t3879 = @term_syntax.parse_term("(basis : (Num) -> Cart[Real, N])(1)")
  let t3880 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(v : Cart[Real, N])"), t3879]), thm_store.get("ORTHOGONAL_TRANSFORMATION_EXISTS")))
  let t3878 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_0"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ")]))
  let t3877 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == vec(0)"))
  let t3876 = @tactics.x_gen_tac(@term_syntax.parse_term("(v : Cart[Real, N])"))
  let t3870 = @term_syntax.parse_term("(v : Cart[Real, N])")
  let t3871 = @tactics.spec_tac(@term_syntax.parse_term("(w : Cart[Real, N])"), t3870)
  let t3872 = @tactics.then_tac(@tactics.pop_assum_list(fn(_ : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  }), t3871)
  let t3868 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("NORM_EQ_0")]))
  let t3867 = @tactics.match_mp_tac(@realax.thm("REAL_MUL_LINV"))
  let t3866 = @simp.simp_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM")]))
  let t3873 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("w"), t3866), t3867), t3868), t3872])
  let t3874 = @tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("norm((w : Cart[Real, N])) == real_of_num(1)"), fn(x3863 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3864 = @tactics.mp_tac(x3863)
    fn(x3865 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3864(x3865)
    }
  }), t3873)
  let t3862 = @simp.asm_simp_tac(@list.List([thm_store.get("REFLECT_ALONG_SCALE"), @real.thm("REAL_INV_EQ_0"), @vectors.thm("NORM_EQ_0")]))
  let t3861 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t3875 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("w"), t3861), t3862), t3874])
  let t3860 = @tactics.subgoal_then(@term_syntax.parse_term("reflect_along((v : Cart[Real, N])) == reflect_along((w : Cart[Real, N]))"), fn(x3857 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s3858 = @tactics.subst1_tac(x3857)
    fn(x3859 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s3858(x3859)
    }
  })
  let t3856 = @simp.abbrev_tac(@term_syntax.parse_term("(w : Cart[Real, N]) == op_pct(inv(norm((v : Cart[Real, N]))), v)"))
  let t3855 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_MATRIX"), thm_store.get("ORTHOGONAL_TRANSFORMATION_REFLECT_ALONG")])), @tactics.all_tac])
  let t3854 = @simp.rewrite_tac(@list.List([thm_store.get("rotoinversion_matrix")]))
  let t3923 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3854), @tactics.conj_tac), t3855), t3856), t3860), t3875), t3876), t3877), t3878), @tactics.disch_tac), t3880), t3881), t3882), t3886), t3922)
  thm_store.set("ROTOINVERSION_MATRIX_REFLECT_ALONG", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], !(v == vec(0)) → rotoinversion_matrix(matrix(reflect_along(v)))"), t3923))
}

///|
/// DET_MATRIX_REFLECT_ALONG
fn step_307() -> Unit raise {
  let t3932 = @simp.simp_tac(@list.List([thm_store.get("rotoinversion_matrix")]))
  let t3929 = @drule.match_mp(thm_store.get("ROTOINVERSION_MATRIX_REFLECT_ALONG"))
  let t3931 = @tactics.first_assum(fn(x3930 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3926 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3927 = @tactics.mp_tac(x3926)
      fn(x3928 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3927(x3928)
      }
    })(t3929(x3930))
  })
  let t3925 = @simp.rewrite_tac(@list.List([@vectors.thm("MATRIX_I"), thm_store.get("DET_I")]))
  let t3924 = @simp.asm_rewrite_tac(@list.List([thm_store.get("REFLECT_ALONG_ZERO")]))
  let t3933 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @class.cond_cases_tac), t3924), t3925), t3931), t3932)
  thm_store.set("DET_MATRIX_REFLECT_ALONG", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], det(matrix(reflect_along(v))) == (if v == vec(0) { real_of_num(1) } else { -real_of_num(1) })"), t3933))
}

///|
/// REFLECT_ALONG_BASIS_COMPONENT
fn step_308() -> Unit raise {
  let t3936 = @simp.asm_rewrite_tac(@list.List([]))
  let t3935 = @tactics.repeat_tac(@tactics.strip_tac)
  let t3934 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_MUL_COMPONENT"), @vectors.thm("BASIS_COMPONENT")]))
  let t3937 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("REFLECT_ALONG_BASIS"), @vectors.thm("VECTOR_SUB_COMPONENT")])), t3934), t3935), @class.cond_cases_tac), t3936), @calc_rat.real_arith_tac)
  thm_store.set("REFLECT_ALONG_BASIS_COMPONENT", @tactics.prove(@term_syntax.parse_term("∀ x : Cart[Real, N], ∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (op_dollar : (Cart[Real, N], Num) -> Real)((reflect_along : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((basis : (Num) -> Cart[Real, N])(i), x), j) == (if j == i { -(op_dollar : (Cart[Real, N], Num) -> Real)(x, j) } else { (op_dollar : (Cart[Real, N], Num) -> Real)(x, j) })"), t3937))
}

///|
/// REFLECT_BASIS_ALONG_BASIS
fn step_309() -> Unit raise {
  let t3939 = @meson.asm_meson_tac(@list.List([@calc_int.thm("REAL_NEG_0")]))
  let t3938 = @simp.asm_simp_tac(@list.List([@cart.thm("CART_EQ"), thm_store.get("REFLECT_ALONG_BASIS_COMPONENT"), @vectors.thm("BASIS_COMPONENT"), @vectors.thm("VECTOR_NEG_COMPONENT")]))
  let t3940 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @class.cond_cases_tac), t3938), t3939)
  thm_store.set("REFLECT_BASIS_ALONG_BASIS", @tactics.prove(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, 1 <= i && i <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) && 1 <= j && j <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (reflect_along : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((basis : (Num) -> Cart[Real, N])(i), (basis : (Num) -> Cart[Real, N])(j)) == (if i == j { -(basis : (Num) -> Cart[Real, N])(j) } else { (basis : (Num) -> Cart[Real, N])(j) })"), t3940))
}

///|
/// NORM_REFLECT_ALONG
fn step_310() -> Unit raise {
  let t3941 = @meson.meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION"), thm_store.get("ORTHOGONAL_TRANSFORMATION_REFLECT_ALONG")]))
  thm_store.set("NORM_REFLECT_ALONG", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ x : Cart[Real, N], norm(reflect_along(v, x)) == norm(x)"), t3941))
}

///|
/// REFLECT_ALONG_EQ
fn step_311() -> Unit raise {
  let t3942 = @meson.meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_INJECTIVE"), thm_store.get("ORTHOGONAL_TRANSFORMATION_REFLECT_ALONG")]))
  thm_store.set("REFLECT_ALONG_EQ", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ x : Cart[Real, N], ∀ y : Cart[Real, N], (reflect_along(v, x) == reflect_along(v, y)) == (x == y)"), t3942))
}

///|
/// REFLECT_ALONG_SURJECTIVE
fn step_312() -> Unit raise {
  let t3943 = @meson.meson_tac(@list.List([thm_store.get("REFLECT_ALONG_INVOLUTION")]))
  thm_store.set("REFLECT_ALONG_SURJECTIVE", @tactics.prove(@term_syntax.parse_term("∀ v : Cart[Real, N], ∀ y : Cart[Real, N], ∃ x : Cart[Real, N], reflect_along(v, x) == y"), t3943))
}

///|
/// REFLECT_ALONG_SWITCH
fn step_313() -> Unit raise {
  let t3950 = @simp.rewrite_tac(@list.List([@vectors.thm("DOT_SYM")]))
  let t3949 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("DOT_RSUB"), @equal.gsym(@vectors.thm("NORM_POW_2")), @vectors.thm("DOT_LSUB")]))
  let t3948 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_RSUB")), @vectors.thm("DOT_EQ_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3947 = @tactics.match_mp_tac(@calc_rat.real_field(@term_syntax.parse_term("!((d : Real) == real_of_num(0)) && (x : Real) + (y : Real) == real_of_num(0) && y - x == d → real_of_num(1) + real_of_num(2) * (x * inv(d)) == real_of_num(0) && real_of_num(1) - real_of_num(2) * (y * inv(d)) == real_of_num(0)")))
  let t3946 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3945 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) - op_pct((c : Real), (b : Cart[Real, N]) - a) == b) == (op_pct(real_of_num(1) + c, b - a) == vec(0)) && (b - op_pct(c, b - a) == a) == (op_pct(real_of_num(1) - c, b - a) == vec(0))"))]))
  let t3944 = @simp.simp_tac(@list.List([thm_store.get("reflect_along"), @vectors.thm("DOT_RSUB")]))
  let t3951 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t3944), t3945), t3946), t3947), t3948), t3949), t3950), @calc_rat.real_arith_tac)
  thm_store.set("REFLECT_ALONG_SWITCH", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ∀ b : Cart[Real, N], norm(a) == norm(b) && !(a == b) → reflect_along(b - a, a) == b && reflect_along(b - a, b) == a"), t3951))
}

///|
/// ROTOINVERSION_EXISTS_GEN
fn step_314() -> Unit raise {
  let t3961 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("(x : Cart[Real, N]) - op_pct(real_of_num(0), (y : Cart[Real, N])) == x"))]))
  let t3960 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t3959 = @simp.simp_tac(@list.List([thm_store.get("reflect_along"), @vectors.thm("DOT_RSUB")]))
  let t3962 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@vectors.thm("DOT_SYM")]))(@vectors.thm("orthogonal"))])), t3959), t3960), t3961)
  let t3958 = @simp.asm_simp_tac(@list.List([@vectors.thm("SUBSPACE_SUB"), @vectors.thm("SUBSPACE_MUL")]))
  let t3957 = @simp.rewrite_tac(@list.List([thm_store.get("reflect_along")]))
  let t3956 = @simp.rewrite_tac(@list.List([thm_store.get("REFLECT_ALONG_INVOLUTION")]))
  let t3963 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.set_rule(@term_syntax.parse_term("(∀ x : _, (f : (_) -> _)(f(x)) == x) && (∀ x : _, IN(x, (s : (_) -> Bool)) → IN(f(x), s)) → IMAGE(f, s) == s"))), t3956), t3957), t3958), t3962])
  let t3955 = @simp.asm_simp_tac(@list.List([thm_store.get("REFLECT_ALONG_SWITCH")]))
  let t3954 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DET_MATRIX_REFLECT_ALONG"), @vectors.thm("VECTOR_SUB_EQ")]))
  let t3953 = @simp.rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_REFLECT_ALONG")]))
  let t3952 = @tactics.exists_tac(@term_syntax.parse_term("reflect_along((b : Cart[Real, N]) - (a : Cart[Real, N]))"))
  let t3964 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3952), t3953), t3954), t3955), @tactics.conj_tac), t3963)
  thm_store.set("ROTOINVERSION_EXISTS_GEN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ a : Cart[Real, N], ∀ b : Cart[Real, N], subspace(s) && IN(a, s) && IN(b, s) && !(a == b) && norm(a) == norm(b) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && IMAGE(f, s) == s && (∀ x : Cart[Real, N], orthogonal(a, x) && orthogonal(b, x) → f(x) == x) && det(matrix(f)) == -real_of_num(1) && f(a) == b && f(b) == a)"), t3964))
}

///|
/// ORTHOGONAL_TRANSFORMATION_EXISTS_GEN
fn step_315() -> Unit raise {
  let t3970 = @meson.meson_tac(@list.List([]))
  let t3969 = @simp.asm_rewrite_tac(@list.List([]))
  let t3967 = @term_syntax.parse_term("(b : Cart[Real, N])")
  let t3968 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t3971 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(s : (Cart[Real, N]) -> Bool)"), t3968, t3967]), thm_store.get("ROTOINVERSION_EXISTS_GEN"))), t3969), t3970)
  let t3966 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_ID"), @sets.thm("IMAGE_ID")]))
  let t3972 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : Cart[Real, N]) => x")), t3966), t3971])
  let t3965 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, N]) == (a : Cart[Real, N])"))
  let t3973 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3965), t3972)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_EXISTS_GEN", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, N]) -> Bool, ∀ a : Cart[Real, N], ∀ b : Cart[Real, N], subspace(s) && IN(a, s) && IN(b, s) && norm(a) == norm(b) → (∃ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) && IMAGE(f, s) == s && (∀ x : Cart[Real, N], orthogonal(a, x) && orthogonal(b, x) → f(x) == x) && f(a) == b && f(b) == a)"), t3973))
}

///|
/// ORTHOGONAL_TRANSFORMATION_GENERATED_BY_REFLECTIONS
fn step_316() -> Unit raise {
  let t4043 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM"), thm_store.get("REFLECT_ALONG_INVOLUTION")]))
  let t4039 = @term_syntax.parse_term("(o : ((Cart[Real, N]) -> Cart[Real, N], (Cart[Real, N]) -> Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((reflect_along : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((v : Cart[Real, N])))")
  let t4042 = @tactics.first_x_assum(fn(x4041 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4036 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s4037 = @tactics.mp_tac(x4036)
      fn(x4038 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s4037(x4038)
      }
    })(((x4040 : @kernel.Thm) => @equal.ap_term(t4039, x4040))(x4041))
  })
  let t4035 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_SUB_EQ")]))
  let t4034 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t4033 = @simp.asm_rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_EQ_0")]))
  let t4032 = @simp.expand_tac("v")
  let t4031 = @simp.asm_rewrite_tac(@list.List([@lists.thm("ALL"), @lists.thm("LENGTH"), @arith.thm("LE_SUC"), @vectors.thm("VECTOR_SUB_EQ"), @lists.thm("ITLIST")]))
  let t4030 = @tactics.exists_tac(@term_syntax.parse_term("CONS((v : Cart[Real, N]), (l : List[Cart[Real, N]]))"))
  let t4044 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(l : List[Cart[Real, N]])"))(@tactics.strip_assume_tac)), t4030), t4031), t4032), t4033), t4034), t4035), t4042), t4043)
  let t4029 = @simp.rewrite_tac(@list.List([@vectors.thm("midpoint")]))
  let t4028 = @simp.expand_tac("v")
  let t4026 = @simp.asm_simp_tac(@list.List([@vectors.thm("DIST_MIDPOINT"), thm_store.get("REFLECT_ALONG_REFL")]))
  let t4027 = @list.List([@tactics.ap_term_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("REFLECT_ALONG_ADD")])), t4026)])
  let t4025 = @tactics.exists_tac(@term_syntax.parse_term("reflect_along((v : Cart[Real, N]), midpoint(((f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])), a)) + v)"))
  let t4024 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t4023 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @trivia.thm("o_THM")]))
  let t4022 = @tactics.match_mp_tac(@vectors.thm("SPAN_SUPERSET"))
  let t4021 = @simp.asm_simp_tac(@list.List([@vectors.thm("SUBSPACE_LINEAR_FIXED_POINTS"), @vectors.thm("SPAN_OF_SUBSPACE"), thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR"), @sets.thm("IN_ELIM_THM")]))
  let t4020 = @tactics.exists_tac(@term_syntax.parse_term("(a : Cart[Real, N])"))
  let t4018 = @meson.asm_meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_ISOMETRY")]))
  let t4017 = @simp.simp_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @trivia.thm("o_THM")]))
  let t4019 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("SPAN_MONO")), t4017), t4018), @tactics.all_tac])
  let t4015 = @simp.rewrite_tac(@list.List([@vectors.thm("VECTOR_MUL_LZERO"), @vectors.thm("VECTOR_SUB_RZERO")]))
  let t4014 = @simp.simp_tac(@list.List([@vectors.thm("DOT_RMUL"), @realax.thm("real_div"), @calc_int.thm("REAL_MUL_LZERO"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t4013 = @simp.rewrite_tac(@list.List([@equal.gsym(@vectors.thm("DOT_RSUB")), thm_store.get("reflect_along")]))
  let t4012 = @simp.expand_tac("v")
  let t4011 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @calc_int.thm("REAL_MUL_RZERO")]))
  let t4010 = @tactics.rule_assum_tac(@simp.rewrite_rule(@list.List([thm_store.get("orthogonal_transformation")])))
  let t4009 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((y : Real) + (aa : Real) - real_of_num(2) * (a : Real) == y + (bb : Real) - real_of_num(2) * (b : Real)) == (a - b == inv(real_of_num(2)) * (aa - bb))"))]))
  let t4008 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("dot((y : Cart[Real, N]) - (b : Cart[Real, N]), y - b) == dot(y, y) + dot(b, b) - real_of_num(2) * dot(y, b)"))]))
  let t4016 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("NORM_EQ_SQUARE"), @vectors.thm("NORM_POS_LE"), @vectors.thm("NORM_POW_2")])), t4008), t4009), t4010), t4011), t4012), t4013), t4014), t4015), @tactics.all_tac])
  let t4007 = @tactics.subgoal_then(@term_syntax.parse_term("∀ y : Cart[Real, N], distance((y, (f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])))) == distance((y, a)) → reflect_along((v : Cart[Real, N]), y) == y"), fn(x4004 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4005 = @tactics.assume_tac(x4004)
    fn(x4006 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4005(x4006)
    }
  })
  let t4003 = @simp.rewrite_tac(@list.List([@sets.thm("PSUBSET_ALT")]))
  let t4002 = @tactics.match_mp_tac(@vectors.thm("DIM_PSUBSET"))
  let t4000 = @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("(a : Num) <= (d : Num) + SUC((n : Num)) → d < (d' : Num) → a <= d' + n")))
  let t4045 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(fn(x4001 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.match_mp_tac(t4000(x4001))
  }), t4002), t4003), t4007), t4016), @tactics.conj_tac), t4019), t4020), t4021), t4022), t4023), t4024), t4025), @tactics.conj_tac), t4027), t4028), t4029), @vectors.vector_arith_tac), t4044])
  let t3999 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_REFLECT_ALONG"), thm_store.get("ORTHOGONAL_TRANSFORMATION_COMPOSE")]))
  let t3995 = @term_syntax.parse_term("o(reflect_along((v : Cart[Real, N])), (f : (Cart[Real, N]) -> Cart[Real, N]))")
  let t3998 = @tactics.first_x_assum(fn(x3997 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3992 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3993 = @tactics.mp_tac(x3992)
      fn(x3994 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3993(x3994)
      }
    })(((x3996 : @kernel.Thm) => @bool.spec(t3995, x3996))(x3997))
  })
  let t3991 = @simp.abbrev_tac(@term_syntax.parse_term("(v : Cart[Real, N]) == op_pct(inv(real_of_num(2)), (f : (Cart[Real, N]) -> Cart[Real, N])((a : Cart[Real, N])) - a)"))
  let t3988 = @term_syntax.parse_term("(a : Cart[Real, N])")
  let t3990 = @tactics.disch_then((x3989 : @kernel.Thm) => @tactics.x_choose_tac(t3988, x3989))
  let t3984 = @simp.gen_rewrite_rule(fn(x3983 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x3983
  }, @list.List([@class.thm("NOT_FORALL_THM")]))
  let t3986 = @tactics.first_x_assum(fn(x3985 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x3980 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s3981 = @tactics.mp_tac(x3980)
      fn(x3982 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s3981(x3982)
      }
    })(t3984(x3985))
  })
  let t3979 = @simp.asm_rewrite_tac(@list.List([@lists.thm("ITLIST"), @class.thm("FUN_EQ_THM"), @trivia.thm("I_THM"), @lists.thm("ALL"), @lists.thm("LENGTH"), @arith.thm("LE_0")]))
  let t3987 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(NIL : List[Cart[Real, N]])")), t3979), t3986])
  let t3978 = @class.asm_cases_tac(@term_syntax.parse_term("∀ x : Cart[Real, N], (f : (Cart[Real, N]) -> Cart[Real, N])(x) == x"))
  let t4046 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t3978), t3987), t3990), t3991), t3998), t3999), @tactics.ants_tac), t4045)
  let t3977 = @simp.simp_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("I_THM"), @lists.thm("ALL")]))
  let t3976 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_UNIV"), @sets.thm("IN_ELIM_THM")]))
  let t3975 = @simp.simp_tac(@list.List([@vectors.thm("SPAN_OF_SUBSPACE"), @vectors.thm("SUBSPACE_LINEAR_FIXED_POINTS"), @theorems.thm("IMP_CONJ")]))
  let t3974 = @simp.simp_tac(@list.List([@vectors.thm("DIM_SUBSET_UNIV"), @int.arith_rule(@term_syntax.parse_term("(a : Num) <= (b : Num) → (b <= a) == (a == b)")), @lists.thm("ITLIST"), @vectors.thm("DIM_EQ_FULL"), thm_store.get("orthogonal_transformation")]))
  let t4047 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@bool.conjunct1(@arith.thm("LE")), @lists.thm("LENGTH_EQ_NIL"), @arith.thm("ADD_CLAUSES"), @theorems.thm("UNWIND_THM2")])), t3974), t3975), t3976), t3977), t4046])
  let t4048 = @tactics.thenl(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@theorems.thm("SWAP_FORALL_THM"))])), @nums.induct_tac), t4047)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_GENERATED_BY_REFLECTIONS", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ n : Num, (orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)(f) && (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) <= (dim : ((Cart[Real, N]) -> Bool) -> Num)({(x : Cart[Real, N]) | f(x) == x}) + n → (∃ l : List[Cart[Real, N]], (LENGTH : (List[Cart[Real, N]]) -> Num)(l) <= n && (ALL : ((Cart[Real, N]) -> Bool, List[Cart[Real, N]]) -> Bool)((v : Cart[Real, N]) => !(v == (vec : (Num) -> Cart[Real, N])(0)), l) && f == (ITLIST : ((Cart[Real, N], (Cart[Real, N]) -> Cart[Real, N], Cart[Real, N]) -> Cart[Real, N], List[Cart[Real, N]], (Cart[Real, N]) -> Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((v : Cart[Real, N]) => (h : (Cart[Real, N]) -> Cart[Real, N]) => (o : ((Cart[Real, N]) -> Cart[Real, N], (Cart[Real, N]) -> Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])((reflect_along : (Cart[Real, N], Cart[Real, N]) -> Cart[Real, N])(v), h), l, (I : (Cart[Real, N]) -> Cart[Real, N])))"), t4048))
}

///|
/// ORTHOGONAL_TRANSFORMATION_REFLECT_INDUCT
fn step_317() -> Unit raise {
  let t4067 = @simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_COMPOSE"), thm_store.get("ORTHOGONAL_TRANSFORMATION_REFLECT_ALONG")]))
  let t4066 = @simp.asm_rewrite_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_I")]))
  let t4065 = @simp.rewrite_tac(@list.List([@lists.thm("ALL"), @lists.thm("ITLIST")]))
  let t4064 = @tactics.match_mp_tac(@ind_types.thm("list_INDUCT"))
  let t4062 = @term_syntax.parse_term("(l : List[Cart[Real, N]])")
  let t4063 = @tactics.spec_tac(@term_syntax.parse_term("(l : List[Cart[Real, N]])"), t4062)
  let t4061 = @tactics.undisch_then(@term_syntax.parse_term("(LENGTH : (List[Cart[Real, N]]) -> Num)((l : List[Cart[Real, N]])) <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))"), fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t4059 = @tactics.undisch_tac(@term_syntax.parse_term("ALL((v : Cart[Real, N]) => !(v == vec(0)), (l : List[Cart[Real, N]]))"))
  let t4058 = @tactics.first_x_assum(fn(x4055 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4056 = @tactics.subst1_tac(x4055)
    fn(x4057 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4056(x4057)
    }
  })
  let t4054 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(p : Bool) && (q : Bool) → p → q")))
  let t4053 = @tactics.undisch_tac(@term_syntax.parse_term("orthogonal_transformation((f : (Cart[Real, N]) -> Cart[Real, N]))"))
  let t4052 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(l : List[Cart[Real, N]])"))(@tactics.strip_assume_tac))
  let t4051 = @simp.asm_rewrite_tac(@list.List([@simp.once_rewrite_rule(@list.List([@arith.thm("ADD_SYM")]))(@arith.thm("LE_ADD"))]))
  let t4049 = @term_syntax.parse_term("(dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool))")
  let t4050 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(f : (Cart[Real, N]) -> Cart[Real, N])"), t4049]), thm_store.get("ORTHOGONAL_TRANSFORMATION_GENERATED_BY_REFLECTIONS")))
  let t4068 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4050), t4051), t4052), t4053), t4054), t4058), t4059), t4061), t4063), t4064), t4065), t4066), t4067)
  thm_store.set("ORTHOGONAL_TRANSFORMATION_REFLECT_INDUCT", @tactics.prove(@term_syntax.parse_term("∀ P : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool, P(I) && (∀ f : (Cart[Real, N]) -> Cart[Real, N], ∀ a : Cart[Real, N], orthogonal_transformation(f) && !(a == vec(0)) && P(f) → P(o(reflect_along(a), f))) → (∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → P(f))"), t4068))
}

///|
/// `SCALING_THEOREMS`
pub fn scaling_theorems(x4069 : @kernel.Term) -> @kernel.Thm raise {
  let v = x4069
  let th1 = @bool.undisch(@bool.eq_imp_rule(@bool.ispec(v, @vectors.thm("NORM_POS_LT"))).1)
  let t = @kernel.rand(@kernel.concl(th1))
  @lib.end_itlist(@bool.conj, @lib.map(fn(x4074 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x4072 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x4070 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) {
        fn(x4071 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.mp(x4070, x4071)
        }
      })(x4072)(th1)
    })(((x4073 : @kernel.Thm) => @bool.spec(t, x4073))(x4074))
  }, @vectors.scaling_theorems().val))
}

///|
/// `TRANSLATION_INVARIANTS`
pub fn translation_invariants(x4075 : @kernel.Term) -> @kernel.Thm raise {
  let x = x4075
  @lib.end_itlist(@bool.conj, @lib.mapfilter((x4076 : @kernel.Thm) => @bool.ispec(x, x4076), @vectors.invariant_under_translation().val))
}

///|
/// `USABLE_CONCLUSION`
pub fn usable_conclusion(x4077 : @kernel.Term, x4078 : @list.List[@kernel.Thm], x4079 : @kernel.Thm) -> @kernel.Thm raise {
  let f = x4077
  let ths = x4078
  let th = x4079
  let t4080 = @bool.ispec(f, th)
  let ith = @simp.pure_rewrite_rule(@list.List([@theorems.thm("RIGHT_FORALL_IMP_THM")]))(t4080)
  let bod = @kernel.concl(ith)
  let cjs = @basics.conjuncts(@basics.dest_imp(bod).0)
  let ths_1 = @lib.map(fn(x4081 : @kernel.Term) -> @kernel.Thm raise {
    let t = x4081
    @lib.find(fn(x4082 : @kernel.Thm) -> Bool {
      let th_1 = x4082
      @basics.aconv(@kernel.concl(th_1), t)
    }, ths)
  }, cjs)
  @bool.gen_all(@bool.mp(ith, @lib.end_itlist(@bool.conj, ths_1)))
}

///|
/// LINEAR_INVARIANTS
fn step_318() -> Unit raise {
  let t4086 = @meson.meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_SURJECTIVE"), thm_store.get("ORTHOGONAL_TRANSFORMATION_INJECTIVE"), thm_store.get("ORTHOGONAL_TRANSFORMATION"), @vectors.thm("LINEAR_SURJECTIVE_IFF_INJECTIVE")]))
  let t4084 = @equal.gsym(@vectors.thm("NORM_EQ_0"))
  let t4085 = @simp.simp_tac(@list.List([@equal.gsym(@vectors.thm("LINEAR_SUB")), t4084]))
  let t4087 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_EQ"))])), t4085), t4086]))
  let t4088 = (@term_syntax.parse_term("(∀ f : (Cart[Real, M]) -> Cart[Real, N], linear(f) && (∀ x : Cart[Real, M], norm(f(x)) == norm(x)) → (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y)) && (∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) && (∀ x : Cart[Real, N], norm(f(x)) == norm(x)) → (∀ y : Cart[Real, N], ∃ x : Cart[Real, N], f(x) == y)) && (∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], f(x) == f(y) → x == y) → (∀ y : Cart[Real, N], ∃ x : Cart[Real, N], f(x) == y)) && (∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) && (∀ y : Cart[Real, N], ∃ x : Cart[Real, N], f(x) == y) → (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], f(x) == f(y) → x == y))"), t4087)
  let sths = @bool.conjuncts_rule((fn(x4083 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x4083.0, x4083.1)
  })(t4088))
  linear_invariants_c.set(fn(x4089 : @kernel.Term) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) {
    let f = x4089
    fn(x4090 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let ths = x4090
      let ths_p = ths.concat(@lib.mapfilter((x4091 : @kernel.Thm) => usable_conclusion(f, ths, x4091), sths))
      @lib.end_itlist(@bool.conj, @lib.mapfilter((x4092 : @kernel.Thm) => usable_conclusion(f, ths_p, x4092), @vectors.invariant_under_linear().val))
    }
  })
}

///|
let linear_invariants_c : @lib.Cell[(@kernel.Term) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise] = @lib.Cell::new("LINEAR_INVARIANTS")

///|
/// `LINEAR_INVARIANTS`
pub fn linear_invariants(x : @kernel.Term) -> ((@list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
  (linear_invariants_c.get())(x)
}

///|
let geom_origin_conv_c : @lib.Cell[(@list.List[String]) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("GEOM_ORIGIN_CONV")

///|
/// `GEOM_ORIGIN_CONV`
pub fn geom_origin_conv(x : @list.List[String]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (geom_origin_conv_c.get())(x)
}

///|
let geom_translate_conv_c : @lib.Cell[(@list.List[String]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("GEOM_TRANSLATE_CONV")

///|
/// `GEOM_TRANSLATE_CONV`
pub fn geom_translate_conv(x : @list.List[String]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (geom_translate_conv_c.get())(x)
}

///|
/// GEOM_ORIGIN_CONV, GEOM_TRANSLATE_CONV
fn step_319() -> Unit raise {
  let t4095 = @simp.rewrite_tac(@list.List([@vectors.vector_arith(@term_syntax.parse_term("((a : Cart[Real, N]) + (y : Cart[Real, N]) == (x : Cart[Real, N])) == (y == x - a)")), @theorems.thm("EXISTS_REFL")]))
  let t4094 = @simp.rewrite_tac(@list.List([@sets.thm("SURJECTIVE_IMAGE")]))
  let t4093 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(UNIV == IMAGE((f : (_) -> _), UNIV)) == (∀ y : _, ∃ x : _, f(x) == y)"))]))
  let t4096 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES"), @vectors.thm("VECTOR_ADD_RID"), @lists.thm("MAP")])), t4093), t4094), t4095)
  let pth = @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], a == a + vec(0) && {} == IMAGE((x : Cart[Real, N]) => a + x, {}) && {} == IMAGE(IMAGE((x : Cart[Real, N]) => a + x), {}) && UNIV == IMAGE((x : Cart[Real, N]) => a + x, UNIV) && UNIV == IMAGE(IMAGE((x : Cart[Real, N]) => a + x), UNIV) && NIL == MAP((x : Cart[Real, N]) => a + x, NIL)"), t4096)
  let t4098 = @tactics.exists_tac(@term_syntax.parse_term("(y : Cart[Real, N]) - (a : Cart[Real, N])"))
  let t4097 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t4099 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@vectors.thm("QUANTIFY_SURJECTION_HIGHER_THM"))), t4097), t4098), @vectors.vector_arith_tac)
  let qth = @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], ((∀ P : (Cart[Real, N]) -> Bool, (∀ x : Cart[Real, N], P(x)) == (∀ x : Cart[Real, N], P(a + x))) && (∀ P : (Cart[Real, N]) -> Bool, (∃ x : Cart[Real, N], P(x)) == (∃ x : Cart[Real, N], P(a + x))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∀ s : (Cart[Real, N]) -> Bool, Q(s)) == (∀ s : (Cart[Real, N]) -> Bool, Q(IMAGE((x : Cart[Real, N]) => a + x, s)))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∃ s : (Cart[Real, N]) -> Bool, Q(s)) == (∃ s : (Cart[Real, N]) -> Bool, Q(IMAGE((x : Cart[Real, N]) => a + x, s)))) && (∀ Q : (((Cart[Real, N]) -> Bool) -> Bool) -> Bool, (∀ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(s)) == (∀ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(IMAGE(IMAGE((x : Cart[Real, N]) => a + x), s)))) && (∀ Q : (((Cart[Real, N]) -> Bool) -> Bool) -> Bool, (∃ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(s)) == (∃ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(IMAGE(IMAGE((x : Cart[Real, N]) => a + x), s)))) && (∀ P : ((Cart[Real, Unit]) -> Cart[Real, N]) -> Bool, (∀ g : (Cart[Real, Unit]) -> Cart[Real, N], P(g)) == (∀ g : (Cart[Real, Unit]) -> Cart[Real, N], P(o((x : Cart[Real, N]) => a + x, g)))) && (∀ P : ((Cart[Real, Unit]) -> Cart[Real, N]) -> Bool, (∃ g : (Cart[Real, Unit]) -> Cart[Real, N], P(g)) == (∃ g : (Cart[Real, Unit]) -> Cart[Real, N], P(o((x : Cart[Real, N]) => a + x, g)))) && (∀ P : ((Num) -> Cart[Real, N]) -> Bool, (∀ g : (Num) -> Cart[Real, N], P(g)) == (∀ g : (Num) -> Cart[Real, N], P(o((x : Cart[Real, N]) => a + x, g)))) && (∀ P : ((Num) -> Cart[Real, N]) -> Bool, (∃ g : (Num) -> Cart[Real, N], P(g)) == (∃ g : (Num) -> Cart[Real, N], P(o((x : Cart[Real, N]) => a + x, g)))) && (∀ Q : (List[Cart[Real, N]]) -> Bool, (∀ l : List[Cart[Real, N]], Q(l)) == (∀ l : List[Cart[Real, N]], Q(MAP((x : Cart[Real, N]) => a + x, l)))) && (∀ Q : (List[Cart[Real, N]]) -> Bool, (∃ l : List[Cart[Real, N]], Q(l)) == (∃ l : List[Cart[Real, N]], Q(MAP((x : Cart[Real, N]) => a + x, l))))) && (∀ P : (Cart[Real, N]) -> Bool, {(x : Cart[Real, N]) | P(x)} == IMAGE((x : Cart[Real, N]) => a + x, {(x : Cart[Real, N]) | P(a + x)})) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, {(s : (Cart[Real, N]) -> Bool) | Q(s)} == IMAGE(IMAGE((x : Cart[Real, N]) => a + x), {(s : (Cart[Real, N]) -> Bool) | Q(IMAGE((x : Cart[Real, N]) => a + x, s))})) && (∀ R : (List[Cart[Real, N]]) -> Bool, {(l : List[Cart[Real, N]]) | R(l)} == IMAGE(MAP((x : Cart[Real, N]) => a + x), {(l : List[Cart[Real, N]]) | R(MAP((x : Cart[Real, N]) => a + x, l))}))"), t4099)
  let geom_origin_conv : (@list.List[String]) -> ((@kernel.Term) -> @kernel.Thm raise) raise = fn(x4100 : @list.List[String]) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let avoid = x4100
    fn(x4101 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x4101
      let (x, tm0) = @basics.dest_forall(tm)
      let th0 = @bool.ispec(x, pth)
      let x_p = @basics.genvar(@kernel.type_of(x))
      let ith = @bool.ispec(x_p, qth)
      let th1 = @vectors.partial_expand_quants_conv(avoid, @kernel.assume_rule(@kernel.concl(ith)))(tm0)
      let th2 = @equal.conv_rule(@equal.rand_conv(@equal.subs_conv(@bool.conjuncts_rule(th0))), th1)
      let th3 = @kernel.inst_rule(@list.List([(x, x_p)]), @bool.prove_hyp(ith, th2))
      let ths = translation_invariants(x)
      let thr = @kernel.refl(x)
      let th4 = @simp.gen_rewrite_rule(fn(x4108 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4102 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4103 = @equal.rand_conv(x4102)
          fn(x4104 : @kernel.Term) -> @kernel.Thm raise {
            s4103(x4104)
          }
        })((fn(x4105 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4106 = @equal.redepth_conv(x4105)
          fn(x4107 : @kernel.Term) -> @kernel.Thm raise {
            s4106(x4107)
          }
        })(x4108))
      }, @list.List([@theorems.thm("BETA_THM"), @bool.add_assum(@kernel.concl(thr), ths)]))(th3)
      let th5 = @drule.mk_forall_rule(x, @bool.prove_hyp(thr, th4))
      @simp.gen_rewrite_rule(fn(x4115 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4109 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4110 = @equal.rand_conv(x4109)
          fn(x4111 : @kernel.Term) -> @kernel.Thm raise {
            s4110(x4111)
          }
        })((fn(x4112 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4113 = @equal.try_conv(x4112)
          fn(x4114 : @kernel.Term) -> @kernel.Thm raise {
            s4113(x4114)
          }
        })(x4115))
      }, @list.List([@theorems.thm("FORALL_SIMP")]))(th5)
    }
  }
  let geom_translate_conv : (@list.List[String]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise = fn(x4116 : @list.List[String]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) {
    let avoid_1 = x4116
    fn(x4117 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let a = x4117
      fn(x4118 : @kernel.Term) -> @kernel.Thm raise {
        let tm_1 = x4118
        let cth = @bool.conjunct2(@bool.ispec(a, pth))
        let vth = @bool.ispec(a, qth)
        let th1_1 = @vectors.partial_expand_quants_conv(avoid_1, @kernel.assume_rule(@kernel.concl(vth)))(tm_1)
        let th2_1 = @equal.conv_rule(@equal.rand_conv(@equal.subs_conv(@bool.conjuncts_rule(cth))), th1_1)
        let th3_1 = @bool.prove_hyp(vth, th2_1)
        let ths_1 = translation_invariants(a)
        let thr_1 = @kernel.refl(a)
        let th4_1 = @simp.gen_rewrite_rule(fn(x4125 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          (fn(x4119 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s4120 = @equal.rand_conv(x4119)
            fn(x4121 : @kernel.Term) -> @kernel.Thm raise {
              s4120(x4121)
            }
          })((fn(x4122 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            let s4123 = @equal.redepth_conv(x4122)
            fn(x4124 : @kernel.Term) -> @kernel.Thm raise {
              s4123(x4124)
            }
          })(x4125))
        }, @list.List([@theorems.thm("BETA_THM"), @bool.add_assum(@kernel.concl(thr_1), ths_1)]))(th3_1)
        @bool.prove_hyp(thr_1, th4_1)
      }
    }
  }
  let (geom_origin_conv_1, geom_translate_conv_1) = (geom_origin_conv, geom_translate_conv)
  geom_origin_conv_c.set(geom_origin_conv_1)
  geom_translate_conv_c.set(geom_translate_conv_1)
}

///|
/// `GEN_GEOM_ORIGIN_TAC`
pub fn gen_geom_origin_tac(x4126 : @kernel.Term, x4127 : @list.List[String], x4128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let x = x4126
  let avoid = x4127
  let (asl, w) as gl = x4128
  let (avs, _) = @basics.strip_forall(w)
  let t4132 = @kernel.freesl(@lib.map(fn(x4131 : (String, @kernel.Thm)) -> @kernel.Term {
    (fn(x4129 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x4129)
    })((fn(x4130 : (String, @kernel.Thm)) -> @kernel.Thm {
      x4130.1
    })(x4131))
  }, asl))
  let avs_p = @lib.subtract(@kernel.frees(w), t4132)
  let t4137 = @tactics.conv_tac(geom_origin_conv(avoid))
  let t4136 = @tactics.spec_tac(x, x)
  let t4135 = @tactics.map_every(fn(x4133 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let t = x4133
    @tactics.spec_tac(t, t)
  }, @lib.rev(@lib.subtract(avs.concat(avs_p), @list.List([x]))))
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, avs), t4135), t4136), t4137)(gl)
}

///|
/// `GEOM_ORIGIN_TAC`
pub fn geom_origin_tac(x4138 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise) {
  let x = x4138
  (x4140 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => gen_geom_origin_tac(x, @list.List([]), x4140)
}

///|
/// `GEOM_TRANSLATE_TAC`
pub fn geom_translate_tac(x4141 : @list.List[String], x4142 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let avoid = x4141
  let (asl, w) = x4142
  let (a, bod) = @basics.dest_forall(w)
  let n = Int::to_int64(@lib.length(@basics.strip_forall(bod).0))
  let t4148 = @simp.rewrite_tac(@list.List([]))
  let t4146 = @equal.land_conv(geom_translate_conv(avoid)(a))
  let t4147 = @tactics.conv_tac(@lib.funpow(@lib.int64_to_int(n), fn(x4143 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s4144 = @equal.binder_conv(x4143)
    fn(x4145 : @kernel.Term) -> @kernel.Thm raise {
      s4144(x4145)
    }
  }, t4146))
  @tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(a), t4147), t4148)((asl, w))
}

///|
/// EXISTS_GENVAR_RULE
fn step_320() -> Unit {
  fn rule(x4149 : @list.List[@kernel.Term], x4150 : @kernel.Thm) -> @kernel.Thm raise {
    let vs = x4149
    let th = x4150
    match vs {
      Empty => th
      More(v, tail=ovs) => {
        let (x, bod) = @basics.dest_exists(@kernel.concl(th))
        let th1 = rule(ovs, @kernel.assume_rule(bod))
        let th2 = @bool.simple_choose(x, @bool.simple_exists(x, th1))
        @bool.prove_hyp(th, @equal.conv_rule(@equal.gen_alpha_conv(v), th2))
      }
    }
  }
  exists_genvar_rule_c.set(fn(x4151 : @kernel.Thm) -> @kernel.Thm raise {
    let th_1 = x4151
    rule(@lib.map(fn(x4154 : @kernel.Term) -> @kernel.Term {
      (fn(x4152 : @kernel.HolType) -> @kernel.Term {
        @basics.genvar(x4152)
      })((fn(x4153 : @kernel.Term) -> @kernel.HolType {
        @kernel.type_of(x4153)
      })(x4154))
    }, @basics.strip_exists(@kernel.concl(th_1)).0), th_1)
  })
}

///|
let exists_genvar_rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("EXISTS_GENVAR_RULE")

///|
/// `EXISTS_GENVAR_RULE`
pub fn exists_genvar_rule(x : @kernel.Thm) -> @kernel.Thm raise {
  (exists_genvar_rule_c.get())(x)
}

///|
/// GEOM_BASIS_MULTIPLE_RULE
fn step_321() -> Unit raise {
  let t4170 = @simp.asm_rewrite_tac(@list.List([]))
  let t4171 = @tactics.then_tac(@tactics.match_mp_tac(@vectors.thm("QUANTIFY_SURJECTION_HIGHER_THM")), t4170)
  let t4169 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SURJECTIVE_IMAGE")]))
  let t4168 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(UNIV == IMAGE((f : (_) -> _), UNIV)) == (∀ y : _, ∃ x : _, f(x) == y)"))]))
  let t4167 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_0")])), @tactics.all_tac])
  let t4164 = @drule.match_mp(thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR"))
  let t4166 = @tactics.first_assum(fn(x4165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4161 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s4162 = @tactics.assume_tac(x4161)
      fn(x4163 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s4162(x4163)
      }
    })(t4164(x4165))
  })
  let t4172 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES"), @lists.thm("MAP")])), t4166), @tactics.conj_tac), t4167), t4168), t4169), t4171])
  let t4158 = @drule.match_mp(thm_store.get("ORTHOGONAL_TRANSFORMATION_SURJECTIVE"))
  let t4160 = @tactics.first_assum(fn(x4159 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4155 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s4156 = @tactics.assume_tac(x4155)
      fn(x4157 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s4156(x4157)
      }
    })(t4158(x4159))
  })
  let t4173 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t4160), @tactics.conj_tac), t4172)
  let pth = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], orthogonal_transformation(f) → (vec(0) == f(vec(0)) && {} == IMAGE(f, {}) && {} == IMAGE(IMAGE(f), {}) && UNIV == IMAGE(f, UNIV) && UNIV == IMAGE(IMAGE(f), UNIV) && NIL == MAP(f, NIL)) && ((∀ P : (Cart[Real, N]) -> Bool, (∀ x : Cart[Real, N], P(x)) == (∀ x : Cart[Real, N], P(f(x)))) && (∀ P : (Cart[Real, N]) -> Bool, (∃ x : Cart[Real, N], P(x)) == (∃ x : Cart[Real, N], P(f(x)))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∀ s : (Cart[Real, N]) -> Bool, Q(s)) == (∀ s : (Cart[Real, N]) -> Bool, Q(IMAGE(f, s)))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∃ s : (Cart[Real, N]) -> Bool, Q(s)) == (∃ s : (Cart[Real, N]) -> Bool, Q(IMAGE(f, s)))) && (∀ Q : (((Cart[Real, N]) -> Bool) -> Bool) -> Bool, (∀ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(s)) == (∀ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(IMAGE(IMAGE(f), s)))) && (∀ Q : (((Cart[Real, N]) -> Bool) -> Bool) -> Bool, (∃ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(s)) == (∃ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(IMAGE(IMAGE(f), s)))) && (∀ P : ((Cart[Real, Unit]) -> Cart[Real, N]) -> Bool, (∀ g : (Cart[Real, Unit]) -> Cart[Real, N], P(g)) == (∀ g : (Cart[Real, Unit]) -> Cart[Real, N], P(o(f, g)))) && (∀ P : ((Cart[Real, Unit]) -> Cart[Real, N]) -> Bool, (∃ g : (Cart[Real, Unit]) -> Cart[Real, N], P(g)) == (∃ g : (Cart[Real, Unit]) -> Cart[Real, N], P(o(f, g)))) && (∀ P : ((Num) -> Cart[Real, N]) -> Bool, (∀ g : (Num) -> Cart[Real, N], P(g)) == (∀ g : (Num) -> Cart[Real, N], P(o(f, g)))) && (∀ P : ((Num) -> Cart[Real, N]) -> Bool, (∃ g : (Num) -> Cart[Real, N], P(g)) == (∃ g : (Num) -> Cart[Real, N], P(o(f, g)))) && (∀ Q : (List[Cart[Real, N]]) -> Bool, (∀ l : List[Cart[Real, N]], Q(l)) == (∀ l : List[Cart[Real, N]], Q(MAP(f, l)))) && (∀ Q : (List[Cart[Real, N]]) -> Bool, (∃ l : List[Cart[Real, N]], Q(l)) == (∃ l : List[Cart[Real, N]], Q(MAP(f, l))))) && (∀ P : (Cart[Real, N]) -> Bool, {(x : Cart[Real, N]) | P(x)} == IMAGE(f, {(x : Cart[Real, N]) | P(f(x))})) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, {(s : (Cart[Real, N]) -> Bool) | Q(s)} == IMAGE(IMAGE(f), {(s : (Cart[Real, N]) -> Bool) | Q(IMAGE(f, s))})) && (∀ R : (List[Cart[Real, N]]) -> Bool, {(l : List[Cart[Real, N]]) | R(l)} == IMAGE(MAP(f), {(l : List[Cart[Real, N]]) | R(MAP(f, l))}))"), t4173)
  let t4176 = @meson.asm_meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION")]))
  let t4177 = @meson.asm_meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_SURJECTIVE")]))
  let t4178 = @meson.asm_meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_INJECTIVE")]))
  let t4179 = @list.List([@simp.asm_simp_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_LINEAR")])), t4178, t4177, t4176])
  let t4175 = @tactics.repeat_tac(@tactics.conj_tac)
  let t4174 = @simp.asm_rewrite_tac(@list.List([]))
  let t4180 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), t4174), t4175), t4179)
  let oth = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, N]) -> Cart[Real, N], (orthogonal_transformation : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)(f) && (2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)((matrix : ((Cart[Real, N]) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])(f)) == real_of_num(1)) → (linear : ((Cart[Real, N]) -> Cart[Real, N]) -> Bool)(f) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], f(x) == f(y) → x == y) && (∀ y : Cart[Real, N], ∃ x : Cart[Real, N], f(x) == y) && (∀ x : Cart[Real, N], (norm : (Cart[Real, N]) -> Real)(f(x)) == (norm : (Cart[Real, N]) -> Real)(x)) && (2 <= (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (det : (Cart[Cart[Real, N], N]) -> Real)((matrix : ((Cart[Real, N]) -> Cart[Real, N]) -> Cart[Cart[Real, N], N])(f)) == real_of_num(1))"), t4180)
  let arithconv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@simp.rewrite_conv(@list.List([@cart.thm("DIMINDEX_1"), @cart.thm("DIMINDEX_2"), @cart.thm("DIMINDEX_3"), @int.arith_rule(@term_syntax.parse_term("1 <= 1")), @cart.thm("DIMINDEX_GE_1")])), @calc_num.num_reduce_conv)
  geom_basis_multiple_rule_c.set(fn(x4181 : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let k = x4181
    fn(x4182 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x4182
      let (x, bod) = @basics.dest_forall(tm)
      let th0 = @bool.ispecl(@list.List([x, @nums.mk_small_numeral(k)]), thm_store.get("ROTATION_RIGHTWARD_LINE"))
      let th1 = exists_genvar_rule(@bool.mp(th0, @bool.eqt_elim(arithconv(@equal.lhand(@kernel.concl(th0))))))
      match @basics.strip_exists(@kernel.concl(th1)) {
        (More(a, tail=More(f, tail=Empty)), tm1) => {
          let (th_orth, th2) = @bool.conj_pair(@kernel.assume_rule(tm1))
          let (th_det, th2a) = @bool.conj_pair(th2)
          let (th_works, th_zero) = @bool.conj_pair(th2a)
          let (thc, thq) = @bool.conj_pair(@bool.prove_hyp(th2, @bool.undisch(@bool.ispec(f, pth))))
          let t4184 = @vectors.expand_quants_conv(@kernel.assume_rule(@kernel.concl(thq)))(bod)
          let t4183 = @bool.conjuncts_rule(thc)
          let th3 = @equal.conv_rule(@equal.rand_conv(@equal.subs_conv(t4183.prepend(@equal.gsym(th_works)))), t4184)
          let th4 = @bool.prove_hyp(thq, th3)
          let t4185 = @bool.conj(th_orth, th_det)
          let thps = @bool.conjuncts_rule(@drule.match_mp(oth)(t4185))
          let th5 = linear_invariants(f)(thps)
          let th6 = @bool.prove_hyp(th_orth, @simp.gen_rewrite_rule(fn(x4192 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
            (fn(x4186 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s4187 = @equal.rand_conv(x4186)
              fn(x4188 : @kernel.Term) -> @kernel.Thm raise {
                s4187(x4188)
              }
            })((fn(x4189 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
              let s4190 = @equal.redepth_conv(x4189)
              fn(x4191 : @kernel.Term) -> @kernel.Thm raise {
                s4190(x4191)
              }
            })(x4192))
          }, @list.List([@theorems.thm("BETA_THM"), th5]))(th4))
          let t4193 = @kernel.rand(@kernel.concl(th6))
          let ntm = @bool.mk_forall(a, @bool.mk_imp(@kernel.concl(th_zero), t4193))
          let th7 = @bool.mp(@bool.spec(a, @kernel.assume_rule(ntm)), th_zero)
          let th8 = @bool.disch(ntm, @kernel.eq_mp(@equal.sym(th6), th7))
          if (@lib.intersect(@kernel.frees(@kernel.concl(th8)), @list.List([a, f])) == @list.List([])) {
            let th9 = @bool.prove_hyp(th1, @lib.itlist(@bool.simple_choose, @list.List([a, f]), th8))
            let th10 = @bool.disch(ntm, @bool.gen(x, @bool.undisch(th9)))
            let t4194 = @kernel.dest_var(a).1
            let t4195 = @kernel.mk_var(@kernel.dest_var(x).0, t4194)
            let a_p = @kernel.variant(@kernel.frees(@kernel.concl(th10)), t4195)
            @equal.conv_rule(@equal.land_conv(@equal.gen_alpha_conv(a_p)), th10)
          } else {
            let t4196 = @kernel.rand(@kernel.concl(th6))
            let mtm = @bool.list_mk_forall(@list.List([a, f]), @bool.mk_imp(@lib.hd(@kernel.hyp(th8)), t4196))
            let t4197 = @bool.undisch(@bool.specl(@list.List([a, f]), @kernel.assume_rule(mtm)))
            let th9_1 = @kernel.eq_mp(@equal.sym(th6), t4197)
            let th10_1 = @lib.itlist(@bool.simple_choose, @list.List([a, f]), @bool.disch(mtm, th9_1))
            let th11 = @bool.gen(x, @bool.prove_hyp(th1, th10_1))
            @drule.match_mp(@theorems.thm("MONO_FORALL"))(th11)
          }
        }
        _ => raise @lib.MatchFailure("tscript.ml:4614")
      }
    }
  })
}

///|
let geom_basis_multiple_rule_c : @lib.Cell[(Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("GEOM_BASIS_MULTIPLE_RULE")

///|
/// `GEOM_BASIS_MULTIPLE_RULE`
pub fn geom_basis_multiple_rule(x : Int64) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (geom_basis_multiple_rule_c.get())(x)
}

///|
/// `GEOM_BASIS_MULTIPLE_TAC`
pub fn geom_basis_multiple_tac(x4198 : Int64, x4199 : @kernel.Term, x4200 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let k = x4198
  let l = x4199
  let (asl, w) as gl = x4200
  let (avs, _) = @basics.strip_forall(w)
  let t4204 = @kernel.freesl(@lib.map(fn(x4203 : (String, @kernel.Thm)) -> @kernel.Term {
    (fn(x4201 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x4201)
    })((fn(x4202 : (String, @kernel.Thm)) -> @kernel.Thm {
      x4202.1
    })(x4203))
  }, asl))
  let avs_p = @lib.subtract(@kernel.frees(w), t4204)
  let t4209 = geom_basis_multiple_rule(k)
  let t4208 = @tactics.spec_tac(l, l)
  let t4207 = @tactics.map_every(fn(x4205 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let t = x4205
    @tactics.spec_tac(t, t)
  }, @lib.rev(@lib.subtract(avs.concat(avs_p), @list.List([l]))))
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, avs), t4207), t4208), fn(x4213 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x4212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4210 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(t4209(x4210))
      })((fn(x4211 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x4211.1
      })(x4212))
    })(x4213)(x4213)
  })(gl)
}

///|
/// GEOM_TRANSFORM_TAC
fn step_322() -> Unit raise {
  let t4214 = @meson.meson_tac(@list.List([@vectors.thm("LINEAR_0")]))
  let t4215 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES")])), t4214)
  let cth0 = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], linear(f) → vec(0) == f(vec(0)) && {} == IMAGE(f, {}) && {} == IMAGE(IMAGE(f), {})"), t4215)
  let t4216 = @simp.rewrite_tac(@list.List([@sets.thm("SURJECTIVE_IMAGE")]))
  let t4217 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(UNIV == IMAGE((f : (_) -> _), UNIV)) == (∀ y : _, ∃ x : _, f(x) == y)"))])), t4216)
  let cth1 = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], (∀ y : Cart[Real, N], ∃ x : Cart[Real, M], f(x) == y) → UNIV == IMAGE(f, UNIV) && UNIV == IMAGE(IMAGE(f), UNIV)"), t4217)
  let t4221 = @meson.meson_tac(@list.List([thm_store.get("ORTHOGONAL_TRANSFORMATION_SURJECTIVE"), thm_store.get("ORTHOGONAL_TRANSFORMATION_INJECTIVE"), thm_store.get("ORTHOGONAL_TRANSFORMATION"), @vectors.thm("LINEAR_SURJECTIVE_IFF_INJECTIVE")]))
  let t4219 = @equal.gsym(@vectors.thm("NORM_EQ_0"))
  let t4220 = @simp.simp_tac(@list.List([@equal.gsym(@vectors.thm("LINEAR_SUB")), t4219]))
  let t4222 = @tactics.thenl(@tactics.conj_tac, @list.List([@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@equal.gsym(@vectors.thm("VECTOR_SUB_EQ"))])), t4220), t4221]))
  let t4223 = (@term_syntax.parse_term("(∀ f : (Cart[Real, M]) -> Cart[Real, N], linear(f) && (∀ x : Cart[Real, M], norm(f(x)) == norm(x)) → (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y)) && (∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) && (∀ x : Cart[Real, N], norm(f(x)) == norm(x)) → (∀ y : Cart[Real, N], ∃ x : Cart[Real, N], f(x) == y)) && (∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) && (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], f(x) == f(y) → x == y) → (∀ y : Cart[Real, N], ∃ x : Cart[Real, N], f(x) == y)) && (∀ f : (Cart[Real, N]) -> Cart[Real, N], linear(f) && (∀ y : Cart[Real, N], ∃ x : Cart[Real, N], f(x) == y) → (∀ x : Cart[Real, N], ∀ y : Cart[Real, N], f(x) == f(y) → x == y))"), t4222)
  let sths = @bool.conjuncts_rule((fn(x4218 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x4218.0, x4218.1)
  })(t4223))
  let t4225 = @sets.set_tac(@list.List([]))
  let t4226 = (@term_syntax.parse_term("(∀ f : (_) -> _, ∀ s : (_) -> Bool, ∀ P : (_) -> Bool, (∀ y : _, IN(y, IMAGE(f, s)) → P(y)) == (∀ x : _, IN(x, s) → P(f(x)))) && (∀ f : (_) -> _, ∀ s : ((_) -> Bool) -> Bool, ∀ P : ((_) -> Bool) -> Bool, (∀ u : (_) -> Bool, IN(u, IMAGE(IMAGE(f), s)) → P(u)) == (∀ t : (_) -> Bool, IN(t, s) → P(IMAGE(f, t)))) && (∀ f : (_) -> _, ∀ s : (_) -> Bool, ∀ P : (_) -> Bool, (∃ y : _, IN(y, IMAGE(f, s)) && P(y)) == (∃ x : _, IN(x, s) && P(f(x)))) && (∀ f : (_) -> _, ∀ s : ((_) -> Bool) -> Bool, ∀ P : ((_) -> Bool) -> Bool, (∃ u : (_) -> Bool, IN(u, IMAGE(IMAGE(f), s)) && P(u)) == (∃ t : (_) -> Bool, IN(t, s) && P(IMAGE(f, t))))"), t4225)
  let aths = @bool.conjuncts_rule((fn(x4224 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x4224.0, x4224.1)
  })(t4226))
  geom_transform_tac_c.set(fn(x4227 : @list.List[String]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let avoid = x4227
    fn(x4228 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      let (_, w) as gl = x4228
      let (f, wff) = @basics.dest_forall(w)
      let (vs, bod) = @basics.strip_forall(wff)
      let (ant, _) = @basics.dest_imp(bod)
      let hths = @bool.conjuncts_rule(@kernel.assume_rule(ant))
      let fths = hths.concat(@lib.mapfilter((x4229 : @kernel.Thm) => usable_conclusion(f, hths, x4229), sths))
      let cths = @lib.mapfilter((x4230 : @kernel.Thm) => usable_conclusion(f, fths, x4230), @list.List([cth0, cth1]))
      let vconv : (@kernel.Term) -> @kernel.Thm raise = try {
        let vth = usable_conclusion(f, fths, @vectors.thm("QUANTIFY_SURJECTION_HIGHER_THM"))
        let t4232 = @vectors.partial_expand_quants_conv(avoid, @kernel.assume_rule(@kernel.concl(vth)))
        fn(x4233 : @kernel.Term) -> @kernel.Thm raise {
          ((x4231 : @kernel.Thm) => @bool.prove_hyp(vth, x4231))(t4232(x4233))
        }
      } catch {
        Failure(_) => @equal.all_conv
        e => raise e
      }
      let bths = linear_invariants(f)(fths)
      let t4264 = @simp.rewrite_tac(@list.List([]))
      let t4263 = @simp.gen_rewrite_tac(fn(x4262 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4256 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4257 = @equal.land_conv(x4256)
          fn(x4258 : @kernel.Term) -> @kernel.Thm raise {
            s4257(x4258)
          }
        })((fn(x4259 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4260 = @equal.redepth_conv(x4259)
          fn(x4261 : @kernel.Term) -> @kernel.Thm raise {
            s4260(x4261)
          }
        })(x4262))
      }, @list.List([bths]))
      let t4255 = @simp.rewrite_tac(@lib.mapfilter(fn(x4254 : @kernel.Thm) -> @kernel.Thm raise {
        ((x4252 : @kernel.Thm) => @bool.add_assum(ant, x4252))(((x4253 : @kernel.Thm) => @bool.ispec(f, x4253))(x4254))
      }, aths))
      let t4251 = @simp.rewrite_tac(@list.List([]))
      let t4250 = @simp.gen_rewrite_tac(fn(x4249 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4243 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4244 = @equal.land_conv(x4243)
          fn(x4245 : @kernel.Term) -> @kernel.Thm raise {
            s4244(x4245)
          }
        })((fn(x4246 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4247 = @equal.redepth_conv(x4246)
          fn(x4248 : @kernel.Term) -> @kernel.Thm raise {
            s4247(x4248)
          }
        })(x4249))
      }, @list.List([bths]))
      let t4242 = @tactics.conv_tac(@equal.land_conv(vconv))
      let t4241 = @simp.gen_rewrite_tac(fn(x4240 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4234 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4235 = @equal.land_conv(x4234)
          fn(x4236 : @kernel.Term) -> @kernel.Thm raise {
            s4235(x4236)
          }
        })((fn(x4237 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4238 = @equal.once_depth_conv(x4237)
          fn(x4239 : @kernel.Term) -> @kernel.Thm raise {
            s4238(x4239)
          }
        })(x4240))
      }, cths)
      @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, vs.prepend(f)), @tactics.disch_tac), t4241), t4242), t4250), t4251), t4255), t4263), t4264)(gl)
    }
  })
}

///|
let geom_transform_tac_c : @lib.Cell[(@list.List[String]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise) raise] = @lib.Cell::new("GEOM_TRANSFORM_TAC")

///|
/// `GEOM_TRANSFORM_TAC`
pub fn geom_transform_tac(x : @list.List[String]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise) raise {
  (geom_transform_tac_c.get())(x)
}

///|
/// GEOM_NORMALIZE_RULE
fn step_323() -> Unit raise {
  let t4270 = @simp.asm_simp_tac(@list.List([@vectors.thm("VECTOR_MUL_ASSOC"), @vectors.thm("NORM_EQ_0"), @real.thm("REAL_MUL_RINV"), @vectors.thm("VECTOR_MUL_LID")]))
  let t4269 = @tactics.exists_tac(@term_syntax.parse_term("op_pct(inv(norm((a : Cart[Real, N]))), (y : Cart[Real, N]))"))
  let t4268 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Cart[Real, N])"))
  let t4267 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SURJECTIVE_IMAGE")]))
  let t4266 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(UNIV == IMAGE((f : (_) -> _), UNIV)) == (∀ y : _, ∃ x : _, f(x) == y)"))]))
  let t4265 = @simp.simp_tac(@list.List([@vectors.thm("NORM_EQ_0"), @real.thm("REAL_MUL_RINV"), @vectors.thm("VECTOR_MUL_LID")]))
  let t4271 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES"), @vectors.thm("VECTOR_MUL_ASSOC"), @vectors.thm("VECTOR_MUL_RZERO"), @lists.thm("MAP")])), t4265), @tactics.gen_tac), @tactics.disch_tac), t4266), t4267), t4268), t4269), t4270)
  let pth = @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], !(a == vec(0)) → (vec : (Num) -> Cart[Real, _])(0) == (op_pct : (Real, Cart[Real, _]) -> Cart[Real, _])(norm(a), (vec : (Num) -> Cart[Real, _])(0)) && a == op_pct(norm(a), op_pct(inv(norm(a)), a)) && {} == IMAGE((x : Cart[Real, _]) => op_pct(norm(a), x), {}) && {} == IMAGE(IMAGE((x : Cart[Real, _]) => op_pct(norm(a), x)), {}) && UNIV == IMAGE((x : Cart[Real, N]) => op_pct(norm(a), x), UNIV) && UNIV == IMAGE(IMAGE((x : Cart[Real, N]) => op_pct(norm(a), x)), UNIV) && NIL == MAP((x : Cart[Real, _]) => op_pct(norm(a), x), NIL)"), t4271)
  let t4277 = @simp.asm_simp_tac(@list.List([@vectors.thm("SURJECTIVE_SCALING"), @vectors.thm("NORM_EQ_0")]))
  let t4276 = @tactics.disch_then(@tactics.match_mp_tac)
  let t4275 = @simp.asm_rewrite_tac(@list.List([]))
  let t4273 = @term_syntax.parse_type("C")
  let t4274 = @kernel.inst_type(@list.List([(@term_syntax.parse_type("Cart[Real, 1]"), t4273)]), @vectors.thm("QUANTIFY_SURJECTION_HIGHER_THM"))
  let t4278 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(x : Cart[Real, N]) => op_pct(norm((a : Cart[Real, N])), x)"), t4274)), t4275), t4276), t4277)
  let t4279 = @list.List([@meson.asm_meson_tac(@list.List([@vectors.thm("NORM_EQ_0"), @calc_rat.real_field(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) → x * (inv(x) * (a : Real)) == a"))])), t4278])
  let t4272 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) && (c : Bool) && (d : Bool) → (a && b && c) && d")))
  let t4280 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t4272), @tactics.conj_tac), t4279)
  let qth = @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, N], !(a == vec(0)) → ((∀ P : (Real) -> Bool, (∀ r : Real, P(r)) == (∀ r : Real, P(norm(a) * r))) && (∀ P : (Real) -> Bool, (∃ r : Real, P(r)) == (∃ r : Real, P(norm(a) * r))) && (∀ P : (Cart[Real, N]) -> Bool, (∀ x : Cart[Real, N], P(x)) == (∀ x : Cart[Real, N], P(op_pct(norm(a), x)))) && (∀ P : (Cart[Real, N]) -> Bool, (∃ x : Cart[Real, N], P(x)) == (∃ x : Cart[Real, N], P(op_pct(norm(a), x)))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∀ s : (Cart[Real, N]) -> Bool, Q(s)) == (∀ s : (Cart[Real, N]) -> Bool, Q(IMAGE((x : Cart[Real, N]) => op_pct(norm(a), x), s)))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∃ s : (Cart[Real, N]) -> Bool, Q(s)) == (∃ s : (Cart[Real, N]) -> Bool, Q(IMAGE((x : Cart[Real, N]) => op_pct(norm(a), x), s)))) && (∀ Q : (((Cart[Real, N]) -> Bool) -> Bool) -> Bool, (∀ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(s)) == (∀ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(IMAGE(IMAGE((x : Cart[Real, N]) => op_pct(norm(a), x)), s)))) && (∀ Q : (((Cart[Real, N]) -> Bool) -> Bool) -> Bool, (∃ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(s)) == (∃ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(IMAGE(IMAGE((x : Cart[Real, N]) => op_pct(norm(a), x)), s)))) && (∀ P : ((Cart[Real, Unit]) -> Cart[Real, N]) -> Bool, (∀ g : (Cart[Real, Unit]) -> Cart[Real, N], P(g)) == (∀ g : (Cart[Real, Unit]) -> Cart[Real, N], P(o((x : Cart[Real, N]) => op_pct(norm(a), x), g)))) && (∀ P : ((Cart[Real, Unit]) -> Cart[Real, N]) -> Bool, (∃ g : (Cart[Real, Unit]) -> Cart[Real, N], P(g)) == (∃ g : (Cart[Real, Unit]) -> Cart[Real, N], P(o((x : Cart[Real, N]) => op_pct(norm(a), x), g)))) && (∀ P : ((Num) -> Cart[Real, N]) -> Bool, (∀ g : (Num) -> Cart[Real, N], P(g)) == (∀ g : (Num) -> Cart[Real, N], P(o((x : Cart[Real, N]) => op_pct(norm(a), x), g)))) && (∀ P : ((Num) -> Cart[Real, N]) -> Bool, (∃ g : (Num) -> Cart[Real, N], P(g)) == (∃ g : (Num) -> Cart[Real, N], P(o((x : Cart[Real, N]) => op_pct(norm(a), x), g)))) && (∀ Q : (List[Cart[Real, N]]) -> Bool, (∀ l : List[Cart[Real, N]], Q(l)) == (∀ l : List[Cart[Real, N]], Q(MAP((x : Cart[Real, N]) => op_pct(norm(a), x), l)))) && (∀ Q : (List[Cart[Real, N]]) -> Bool, (∃ l : List[Cart[Real, N]], Q(l)) == (∃ l : List[Cart[Real, N]], Q(MAP((x : Cart[Real, N]) => op_pct(norm(a), x), l))))) && (∀ P : (Cart[Real, N]) -> Bool, {(x : Cart[Real, N]) | P(x)} == IMAGE((x : Cart[Real, N]) => op_pct(norm(a), x), {(x : Cart[Real, N]) | P(op_pct(norm(a), x))})) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, {(s : (Cart[Real, N]) -> Bool) | Q(s)} == IMAGE(IMAGE((x : Cart[Real, N]) => op_pct(norm(a), x)), {(s : (Cart[Real, N]) -> Bool) | Q(IMAGE((x : Cart[Real, N]) => op_pct(norm(a), x), s))})) && (∀ R : (List[Cart[Real, N]]) -> Bool, {(l : List[Cart[Real, N]]) | R(l)} == IMAGE(MAP((x : Cart[Real, N]) => op_pct(norm(a), x)), {(l : List[Cart[Real, N]]) | R(MAP((x : Cart[Real, N]) => op_pct(norm(a), x), l))}))"), t4280)
  let t4284 = @simp.asm_simp_tac(@list.List([@vectors.thm("NORM_MUL"), @real.thm("REAL_ABS_INV"), @vectors.thm("REAL_ABS_NORM"), @realax.thm("REAL_MUL_LINV"), @vectors.thm("NORM_EQ_0")]))
  let t4283 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t4282 = @simp.asm_simp_tac(@list.List([]))
  let t4281 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Cart[Real, N]) == vec(0)"))
  let t4285 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t4281), t4282), t4283), t4284)
  let lth = @tactics.prove(@term_syntax.parse_term("(∀ b : Cart[Real, N], !(b == vec(0)) → (P : (Cart[Real, N]) -> Bool)(b) == (Q : (Cart[Real, N]) -> Bool)(op_pct(inv(norm(b)), b))) → P(vec(0)) && (∀ b : Cart[Real, N], norm(b) == real_of_num(1) → Q(b)) → (∀ b : Cart[Real, N], P(b))"), t4285)
  geom_normalize_rule_c.set(fn(x4286 : @list.List[String]) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let avoid = x4286
    fn(x4287 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x4287
      let (x, tm0) = @basics.dest_forall(tm)
      let cth = @bool.undisch(@bool.ispec(x, pth))
      let vth = @bool.undisch(@bool.ispec(x, qth))
      let th1 = @simp.once_rewrite_conv(@list.List([cth]))(tm0)
      let th2 = @equal.conv_rule(@equal.rand_conv(@vectors.partial_expand_quants_conv(avoid, vth)), th1)
      let th3 = scaling_theorems(x)
      let th3_p = @lib.end_itlist(@bool.conj, @lib.map(fn(x4288 : @kernel.Thm) -> @kernel.Thm raise {
        let th = x4288
        let (avs, _) = @basics.strip_forall(@kernel.concl(th))
        let gvs = @lib.map(fn(x4291 : @kernel.Term) -> @kernel.Term {
          (fn(x4289 : @kernel.HolType) -> @kernel.Term {
            @basics.genvar(x4289)
          })((fn(x4290 : @kernel.Term) -> @kernel.HolType {
            @kernel.type_of(x4290)
          })(x4291))
        }, avs)
        @bool.genl(gvs, @bool.specl(gvs, th))
      }, @bool.conjuncts_rule(th3)))
      let th4 = @simp.gen_rewrite_rule(fn(x4298 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4292 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4293 = @equal.rand_conv(x4292)
          fn(x4294 : @kernel.Term) -> @kernel.Thm raise {
            s4293(x4294)
          }
        })((fn(x4295 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4296 = @equal.redepth_conv(x4295)
          fn(x4297 : @kernel.Term) -> @kernel.Thm raise {
            s4296(x4297)
          }
        })(x4298))
      }, @list.List([@theorems.thm("BETA_THM"), th3_p]))(th2)
      let t4299 = @bool.gen(x, @bool.disch_all(th4))
      @drule.match_mp(lth)(t4299)
    }
  })
}

///|
let geom_normalize_rule_c : @lib.Cell[(@list.List[String]) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("GEOM_NORMALIZE_RULE")

///|
/// `GEOM_NORMALIZE_RULE`
pub fn geom_normalize_rule(x : @list.List[String]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (geom_normalize_rule_c.get())(x)
}

///|
/// `GEN_GEOM_NORMALIZE_TAC`
pub fn gen_geom_normalize_tac(x4300 : @kernel.Term, x4301 : @list.List[String], x4302 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let x = x4300
  let avoid = x4301
  let (asl, w) as gl = x4302
  let (avs, _) = @basics.strip_forall(w)
  let t4306 = @kernel.freesl(@lib.map(fn(x4305 : (String, @kernel.Thm)) -> @kernel.Term {
    (fn(x4303 : @kernel.Thm) -> @kernel.Term {
      @kernel.concl(x4303)
    })((fn(x4304 : (String, @kernel.Thm)) -> @kernel.Thm {
      x4304.1
    })(x4305))
  }, asl))
  let avs_p = @lib.subtract(@kernel.frees(w), t4306)
  let t4311 = geom_normalize_rule(avoid)
  let t4310 = @tactics.spec_tac(x, x)
  let t4309 = @tactics.map_every(fn(x4307 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let t = x4307
    @tactics.spec_tac(t, t)
  }, @lib.rev(@lib.subtract(avs.concat(avs_p), @list.List([x]))))
  @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, avs), t4309), t4310), fn(x4315 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x4314 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x4312 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        @tactics.match_mp_tac(t4311(x4312))
      })((fn(x4313 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x4313.1
      })(x4314))
    })(x4315)(x4315)
  })(gl)
}

///|
/// `GEOM_NORMALIZE_TAC`
pub fn geom_normalize_tac(x4316 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise) {
  let x = x4316
  (x4318 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => gen_geom_normalize_tac(x, @list.List([]), x4318)
}

///|
/// COLLINEAR_TRANSLATION_EQ
fn step_324() -> Unit raise {
  let t4320 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@vectors.thm("collinear")])), (x4319 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => geom_translate_tac(@list.List(["u"]), x4319))
  thm_store.set("COLLINEAR_TRANSLATION_EQ", @tactics.prove(@term_syntax.parse_term("∀ a : Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, collinear(IMAGE((x : Cart[Real, _]) => a + x, s)) == collinear(s)"), t4320))
}

///|
/// Multivariate/determinants.ml:4827
fn step_325() -> Unit {
  @vectors.add_translation_invariants(@list.List([thm_store.get("COLLINEAR_TRANSLATION_EQ")]))
}

///|
/// COLLINEAR_TRANSLATION
fn step_326() -> Unit raise {
  let t4321 = @simp.rewrite_tac(@list.List([thm_store.get("COLLINEAR_TRANSLATION_EQ")]))
  thm_store.set("COLLINEAR_TRANSLATION", @tactics.prove(@term_syntax.parse_term("∀ s : (Cart[Real, _]) -> Bool, ∀ a : Cart[Real, _], collinear(s) → collinear(IMAGE((x : Cart[Real, _]) => a + x, s))"), t4321))
}

///|
/// COLLINEAR_LINEAR_IMAGE
fn step_327() -> Unit raise {
  let t4330 = @meson.asm_meson_tac(@list.List([@vectors.thm("LINEAR_SUB"), @vectors.thm("LINEAR_CMUL")]))
  let t4329 = @simp.rewrite_tac(@list.List([@vectors.thm("collinear"), @theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM"), @sets.thm("FORALL_IN_IMAGE")]))
  let t4328 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x4322 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4323 = @tactics.mp_tac(x4322)
    fn(x4324 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4323(x4324)
    }
  }, fn(x4325 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4326 = @tactics.assume_tac(x4325)
    fn(x4327 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4326(x4327)
    }
  }))
  let t4331 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t4328), t4329), t4330)
  thm_store.set("COLLINEAR_LINEAR_IMAGE", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, collinear(s) && linear(f) → collinear(IMAGE(f, s))"), t4331))
}

///|
/// COLLINEAR_LINEAR_IMAGE_EQ
fn step_328() -> Unit raise {
  let t4332 = @tactics.match_accept_tac(@vectors.linear_invariant_rule(thm_store.get("COLLINEAR_LINEAR_IMAGE")))
  thm_store.set("COLLINEAR_LINEAR_IMAGE_EQ", @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, _]) -> Cart[Real, _], ∀ s : (Cart[Real, _]) -> Bool, linear(f) && (∀ x : Cart[Real, _], ∀ y : Cart[Real, _], f(x) == f(y) → x == y) → collinear(IMAGE(f, s)) == collinear(s)"), t4332))
}

///|
/// Multivariate/determinants.ml:4844
fn step_329() -> Unit raise {
  @vectors.add_linear_invariants(@list.List([thm_store.get("COLLINEAR_LINEAR_IMAGE_EQ")]))
}

///|
/// GEOM_DROP_DIMENSION_RULE
fn step_330() -> Unit raise {
  let t4333 = @meson.meson_tac(@list.List([@vectors.thm("PRESERVES_NORM_INJECTIVE")]))
  let oth = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], linear(f) && (∀ x : Cart[Real, M], norm(f(x)) == norm(x)) → linear(f) && (∀ x : Cart[Real, M], ∀ y : Cart[Real, M], f(x) == f(y) → x == y) && (∀ x : Cart[Real, M], norm(f(x)) == norm(x))"), t4333)
  let t4334 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES"), @lists.thm("MAP"), @equal.gsym(@vectors.thm("LINEAR_0"))]))
  let cth = @tactics.prove(@term_syntax.parse_term("linear((f : (Cart[Real, M]) -> Cart[Real, N])) → vec(0) == f(vec(0)) && {} == IMAGE(f, {}) && {} == IMAGE(IMAGE(f), {}) && NIL == MAP(f, NIL)"), t4334)
  geom_drop_dimension_rule_c.set(fn(x4335 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) {
    let dth = x4335
    fn(x4336 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x4336
      let ath = @bool.gen_all(th)
      let eth = @drule.match_mp(@vectors.thm("ISOMETRY_UNIV_UNIV"))(dth)
      let avoid = @basics.variables(@kernel.concl(th))
      let (f, bod) = @basics.dest_exists(@kernel.concl(eth))
      let fimage = @basics.list_mk_icomb("IMAGE", @list.List([f]))
      let fmap = @basics.list_mk_icomb("MAP", @list.List([f]))
      let fcompose = @basics.list_mk_icomb("o", @list.List([f]))
      let fimage2 = @basics.list_mk_icomb("IMAGE", @list.List([fimage]))
      let (lin, _) = @bool.conj_pair(@kernel.assume_rule(bod))
      let olduniv = @kernel.rand(@kernel.rand(@kernel.concl(dth)))
      let newuniv = @kernel.rand(@equal.lhand(@kernel.concl(dth)))
      let oldty = @basics.dest_fun_ty(@kernel.type_of(olduniv)).0
      let newty = @basics.dest_fun_ty(@kernel.type_of(newuniv)).0
      let newvar : (@kernel.Term) -> @kernel.Term raise = fn(x4337 : @kernel.Term) -> @kernel.Term raise {
        let v = x4337
        let (n, t) = @kernel.dest_var(v)
        @kernel.variant(avoid, @kernel.mk_var(n, @basics.tysubst(@list.List([(newty, oldty)]), t)))
      }
      let newterm : (@kernel.Term) -> @kernel.Term raise = fn(x4338 : @kernel.Term) -> @kernel.Term raise {
        let v_1 = x4338
        try {
          let v_p = newvar(v_1)
          @lib.tryfind(fn(x4339 : @kernel.Term) -> @kernel.Term raise {
            let f_1 = x4339
            @kernel.mk_comb(f_1, v_p)
          }, @list.List([f, fimage, fmap, fcompose, fimage2]))
        } catch {
          Failure(_) => v_1
          e => raise e
        }
      }
      let specrule : (@kernel.Thm) -> @kernel.Thm raise = fn(x4340 : @kernel.Thm) -> @kernel.Thm raise {
        let th_1 = x4340
        let v_2 = @basics.dest_forall(@kernel.concl(th_1)).0
        @bool.spec(newterm(v_2), th_1)
      }
      let sth = @equal.subs(@bool.conjuncts_rule(@drule.match_mp(cth)(lin)), ath)
      let t4341 = @lib.repeat(specrule, sth)
      let fth = @equal.subs(@list.List([@equal.sym(@drule.match_mp(@vectors.thm("LINEAR_0"))(lin))]), t4341)
      let t4342 = @kernel.assume_rule(bod)
      let thps = @bool.conjuncts_rule(@drule.match_mp(oth)(t4342))
      let th5 = linear_invariants(f)(thps)
      let th6 = @simp.gen_rewrite_rule(fn(x4343 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s4344 = @equal.redepth_conv(x4343)
        fn(x4345 : @kernel.Term) -> @kernel.Thm raise {
          s4344(x4345)
        }
      }, @list.List([th5]))(fth)
      let th7 = @bool.prove_hyp(eth, @bool.simple_choose(f, th6))
      @bool.genl(@lib.map(newvar, @basics.strip_forall(@kernel.concl(ath)).0), th7)
    }
  })
}

///|
let geom_drop_dimension_rule_c : @lib.Cell[(@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise] = @lib.Cell::new("GEOM_DROP_DIMENSION_RULE")

///|
/// `GEOM_DROP_DIMENSION_RULE`
pub fn geom_drop_dimension_rule(x : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  (geom_drop_dimension_rule_c.get())(x)
}

///|
/// GEOM_EQUAL_DIMENSION_RULE
fn step_331() -> Unit raise {
  let t4352 = @tactics.first_assum(fn(x4349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4350 = @tactics.accept_tac(x4349)
    fn(x4351 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4350(x4351)
    }
  })
  let t4348 = @simp.rewrite_tac(@list.List([@vectors.thm("SUBSPACE_UNIV"), @vectors.thm("DIM_UNIV")]))
  let t4347 = @tactics.match_mp_tac(@vectors.thm("ISOMETRY_UNIV_SUBSPACE"))
  let t4346 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t4353 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(∀ y : _, ∃ x : _, (f : (_) -> _)(x) == y) == (IMAGE(f, UNIV) == UNIV)"))])), @tactics.disch_tac), t4346), t4347), t4348), t4352)
  let bth = @tactics.prove(@term_syntax.parse_term("(dimindex : ((M) -> Bool) -> Num)((UNIV : (M) -> Bool)) == (dimindex : ((N) -> Bool) -> Num)((UNIV : (N) -> Bool)) → (∃ f : (Cart[Real, M]) -> Cart[Real, N], ((linear : ((Cart[Real, M]) -> Cart[Real, N]) -> Bool)(f) && (∀ y : Cart[Real, N], ∃ x : Cart[Real, M], f(x) == y)) && (∀ x : Cart[Real, M], (norm : (Cart[Real, N]) -> Real)(f(x)) == (norm : (Cart[Real, M]) -> Real)(x)))"), t4353)
  let t4357 = @meson.meson_tac(@list.List([@vectors.thm("LINEAR_0")]))
  let t4356 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_CLAUSES"), @lists.thm("MAP")]))
  let t4355 = @simp.rewrite_tac(@list.List([@vectors.thm("QUANTIFY_SURJECTION_HIGHER_THM")]))
  let t4354 = @tactics.match_mp_tac(@theorems.thm("MONO_AND"))
  let t4358 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.simp_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("(UNIV == IMAGE((f : (_) -> _), UNIV)) == (∀ y : _, ∃ x : _, f(x) == y)")), @sets.thm("SURJECTIVE_IMAGE")]))), t4354), t4355), t4356), t4357)
  let pth = @tactics.prove(@term_syntax.parse_term("∀ f : (Cart[Real, M]) -> Cart[Real, N], linear(f) && (∀ y : Cart[Real, N], ∃ x : Cart[Real, M], f(x) == y) → (vec(0) == f(vec(0)) && {} == IMAGE(f, {}) && {} == IMAGE(IMAGE(f), {}) && UNIV == IMAGE(f, UNIV) && UNIV == IMAGE(IMAGE(f), UNIV) && NIL == MAP(f, NIL)) && ((∀ P : (Cart[Real, N]) -> Bool, (∀ x : Cart[Real, N], P(x)) == (∀ x : Cart[Real, M], P(f(x)))) && (∀ P : (Cart[Real, N]) -> Bool, (∃ x : Cart[Real, N], P(x)) == (∃ x : Cart[Real, M], P(f(x)))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∀ s : (Cart[Real, N]) -> Bool, Q(s)) == (∀ s : (Cart[Real, M]) -> Bool, Q(IMAGE(f, s)))) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, (∃ s : (Cart[Real, N]) -> Bool, Q(s)) == (∃ s : (Cart[Real, M]) -> Bool, Q(IMAGE(f, s)))) && (∀ Q : (((Cart[Real, N]) -> Bool) -> Bool) -> Bool, (∀ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(s)) == (∀ s : ((Cart[Real, M]) -> Bool) -> Bool, Q(IMAGE(IMAGE(f), s)))) && (∀ Q : (((Cart[Real, N]) -> Bool) -> Bool) -> Bool, (∃ s : ((Cart[Real, N]) -> Bool) -> Bool, Q(s)) == (∃ s : ((Cart[Real, M]) -> Bool) -> Bool, Q(IMAGE(IMAGE(f), s)))) && (∀ P : ((Cart[Real, Unit]) -> Cart[Real, N]) -> Bool, (∀ g : (Cart[Real, Unit]) -> Cart[Real, N], P(g)) == (∀ g : (Cart[Real, Unit]) -> Cart[Real, M], P(o(f, g)))) && (∀ P : ((Cart[Real, Unit]) -> Cart[Real, N]) -> Bool, (∃ g : (Cart[Real, Unit]) -> Cart[Real, N], P(g)) == (∃ g : (Cart[Real, Unit]) -> Cart[Real, M], P(o(f, g)))) && (∀ P : ((Num) -> Cart[Real, N]) -> Bool, (∀ g : (Num) -> Cart[Real, N], P(g)) == (∀ g : (Num) -> Cart[Real, M], P(o(f, g)))) && (∀ P : ((Num) -> Cart[Real, N]) -> Bool, (∃ g : (Num) -> Cart[Real, N], P(g)) == (∃ g : (Num) -> Cart[Real, M], P(o(f, g)))) && (∀ Q : (List[Cart[Real, N]]) -> Bool, (∀ l : List[Cart[Real, N]], Q(l)) == (∀ l : List[Cart[Real, M]], Q(MAP(f, l)))) && (∀ Q : (List[Cart[Real, N]]) -> Bool, (∃ l : List[Cart[Real, N]], Q(l)) == (∃ l : List[Cart[Real, M]], Q(MAP(f, l))))) && (∀ P : (Cart[Real, N]) -> Bool, {(x : Cart[Real, N]) | P(x)} == IMAGE(f, {(x : Cart[Real, M]) | P(f(x))})) && (∀ Q : ((Cart[Real, N]) -> Bool) -> Bool, {(s : (Cart[Real, N]) -> Bool) | Q(s)} == IMAGE(IMAGE(f), {(s : (Cart[Real, M]) -> Bool) | Q(IMAGE(f, s))})) && (∀ R : (List[Cart[Real, N]]) -> Bool, {(l : List[Cart[Real, N]]) | R(l)} == IMAGE(MAP(f), {(l : List[Cart[Real, M]]) | R(MAP(f, l))}))"), t4358)
  geom_equal_dimension_rule_c.set(fn(x4359 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) {
    let dth = x4359
    fn(x4360 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x4360
      let eth = exists_genvar_rule(@drule.match_mp(bth)(dth))
      let (f, bod) = @basics.dest_exists(@kernel.concl(eth))
      let (lsth, neth) = @bool.conj_pair(@kernel.assume_rule(bod))
      let (cth, qth) = @bool.conj_pair(@drule.match_mp(pth)(lsth))
      let t4361 = @equal.subs_conv(@bool.conjuncts_rule(cth))
      let th1 = @equal.conv_rule(@equal.thenc(@vectors.expand_quants_conv(qth), t4361), th)
      let t4362 = @bool.conjuncts_rule(lsth).prepend(neth)
      let ith = linear_invariants(f)(t4362)
      let th2 = @simp.gen_rewrite_rule(fn(x4369 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x4363 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4364 = @equal.rand_conv(x4363)
          fn(x4365 : @kernel.Term) -> @kernel.Thm raise {
            s4364(x4365)
          }
        })((fn(x4366 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s4367 = @equal.redepth_conv(x4366)
          fn(x4368 : @kernel.Term) -> @kernel.Thm raise {
            s4367(x4368)
          }
        })(x4369))
      }, @list.List([@theorems.thm("BETA_THM"), ith]))(th1)
      let th3 = @bool.gen(f, @bool.disch(bod, th2))
      @bool.mp(@equal.conv_rule(@simp.rewr_conv(@theorems.thm("LEFT_FORALL_IMP_THM")), th3), eth)
    }
  })
}

///|
let geom_equal_dimension_rule_c : @lib.Cell[(@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise] = @lib.Cell::new("GEOM_EQUAL_DIMENSION_RULE")

///|
/// `GEOM_EQUAL_DIMENSION_RULE`
pub fn geom_equal_dimension_rule(x : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  (geom_equal_dimension_rule_c.get())(x)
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
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
  step_126()
  step_127()
  step_128()
  step_129()
  step_130()
  step_131()
  step_132()
  step_133()
  step_134()
  step_135()
  step_136()
  step_137()
  step_138()
  step_139()
  step_140()
  step_141()
  step_142()
  step_143()
  step_144()
  step_145()
  step_146()
  step_147()
  step_148()
  step_149()
  step_150()
  step_151()
  step_152()
  step_153()
  step_154()
  step_155()
  step_156()
  step_157()
  step_158()
  step_159()
  step_160()
  step_161()
  step_162()
  step_163()
  step_164()
  step_165()
  step_166()
  step_167()
  step_168()
  step_169()
  step_170()
  step_171()
  step_172()
  step_173()
  step_174()
  step_175()
  step_176()
  step_177()
  step_178()
  step_179()
  step_180()
  step_181()
  step_182()
  step_183()
  step_184()
  step_185()
  step_186()
  step_187()
  step_188()
  step_189()
  step_190()
  step_191()
  step_192()
  step_193()
  step_194()
  step_195()
  step_196()
  step_197()
  step_198()
  step_199()
  step_200()
  step_201()
  step_202()
  step_203()
  step_204()
  step_205()
  step_206()
  step_207()
  step_208()
  step_209()
  step_210()
  step_211()
  step_212()
  step_213()
  step_214()
  step_215()
  step_216()
  step_217()
  step_218()
  step_219()
  step_220()
  step_221()
  step_222()
  step_223()
  step_224()
  step_225()
  step_226()
  step_227()
  step_228()
  step_229()
  step_230()
  step_231()
  step_232()
  step_233()
  step_234()
  step_235()
  step_236()
  step_237()
  step_238()
  step_239()
  step_240()
  step_241()
  step_242()
  step_243()
  step_244()
  step_245()
  step_246()
  step_247()
  step_248()
  step_249()
  step_250()
  step_251()
  step_252()
  step_253()
  step_254()
  step_255()
  step_256()
  step_257()
  step_258()
  step_259()
  step_260()
  step_261()
  step_262()
  step_263()
  step_264()
  step_265()
  step_266()
  step_267()
  step_268()
  step_269()
  step_270()
  step_271()
  step_272()
  step_273()
  step_274()
  step_275()
  step_276()
  step_277()
  step_278()
  step_279()
  step_280()
  step_281()
  step_282()
  step_283()
  step_284()
  step_285()
  step_286()
  step_287()
  step_288()
  step_289()
  step_290()
  step_291()
  step_292()
  step_293()
  step_294()
  step_295()
  step_296()
  step_297()
  step_298()
  step_299()
  step_300()
  step_301()
  step_302()
  step_303()
  step_304()
  step_305()
  step_306()
  step_307()
  step_308()
  step_309()
  step_310()
  step_311()
  step_312()
  step_313()
  step_314()
  step_315()
  step_316()
  step_317()
  step_318()
  step_319()
  step_320()
  step_321()
  step_322()
  step_323()
  step_324()
  step_325()
  step_326()
  step_327()
  step_328()
  step_329()
  step_330()
  step_331()
}
