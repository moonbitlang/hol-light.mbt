// Translated from upstream Examples/polylog.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/polylog")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// FACTOR_1X4_LEMMA
fn step_1() -> Unit raise {
  let t5 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow"), @realax.thm("REAL_MUL_ASSOC"), @analysis.thm("REAL_MUL_RID")]))
  let t4 = @tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("SUC(SUC(SUC(SUC(0))))"))))
  let t3 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_SUB_REFL"), @analysis.thm("REAL_MUL_LZERO"), @realax.thm("REAL_ADD_LID")]))
  let t2 = @simp.simp_tac(@list.List([@simp.rewrite_rule(@list.List([@realarith.thm("REAL_POW_2")]))(@real.thm("SQRT_POW_2")), @analysis.thm("REAL_POS")]))
  let t1 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * ((x : Real) * x * real_of_num(1)) + ((a : Real) - x * (s : Real) * (x * s) + real_of_num(1) * real_of_num(1)) == (real_of_num(2) - s * s) * (x * x) + (real_of_num(1) + a)"))]))
  let t6 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + ((b : Real) + (c : Real))) * (a - b + c) == real_of_num(2) * (a * c) + (a * a - b * b + c * c)"))])), t1), t2), t3), t4), t5)
  thm_store.set("FACTOR_1X4_LEMMA", @tactics.prove(@term_syntax.parse_term("∀ x : Real, (x * x + (x * sqrt(real_of_num(2)) + real_of_num(1))) * (x * x - x * sqrt(real_of_num(2)) + real_of_num(1)) == real_of_num(1) + pow(x, 4)"), t6))
}

///|
/// MAGIC_DERIVATIVE
fn step_2() -> Unit raise {
  let t190 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t189 = @simp.rewrite_tac(@list.List([@realax.thm("real_pow")]))
  let t188 = @tactics.conv_tac(@equal.top_depth_conv(@calc_num.num_conv))
  let t187 = @simp.asm_simp_tac(@list.List([@analysis.thm("REAL_MUL_RINV")]))
  let t186 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x12 : Real) * (((p1 : Real) + (p2 : Real)) * ((m1 : Real) - (m2 : Real))) * (((m' : Real) * real_of_num(2) + (p' : Real) * real_of_num(2)) * (other : Real)) == -real_of_num(2) * (x12 * (other * ((p2 + p1) * ((m2 - m1) * m') + (m2 - m1) * ((p2 + p1) * p'))))"))]))
  let t185 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @class.thm("DE_MORGAN_THM")]))
  let t184 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t183 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, real_of_num(1) - pow(x, 2) == (real_of_num(1) + x) * (real_of_num(1) - x)"), fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x181
    @simp.rewrite_tac(@list.List([th_3]))
  })
  let t180 = @tactics.undisch_tac(@term_syntax.parse_term("!(real_of_num(1) - pow((x : Real), 2) == real_of_num(0))"))
  let t179 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @class.thm("DE_MORGAN_THM")]))
  let t177 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t176 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t178 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("2 * 2")))), t176), t177), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t175 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, real_of_num(1) - pow(x, 4) == (real_of_num(1) + pow(x, 2)) * (real_of_num(1) - pow(x, 2))"), fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x173
    @simp.rewrite_tac(@list.List([th_2]))
  })
  let t172 = @tactics.undisch_tac(@term_syntax.parse_term("!(real_of_num(1) - pow((x : Real), 4) == real_of_num(0))"))
  let t171 = @simp.asm_simp_tac(@list.List([@analysis.thm("REAL_MUL_RINV"), @realax.thm("REAL_MUL_LID")]))
  let t170 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(p : Real) * (m : Real) * ((x : Real) + inv(p) * (y : Real)) == m * (x * p) + p * inv(p) * (m * y)"))]))
  let t169 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + ((b : Real) + ((c1 : Real) * ((c2 : Real) * (x : Real)) + (x * (d : Real) - x * (e : Real)))) == a + b + x * (c1 * c2 + (d - e))"))]))
  let t167 = @term_syntax.parse_term("real_of_num(1)")
  let t168 = @tactics.subst1_tac(@bool.specl(@list.List([@term_syntax.parse_term("pow((x : Real), 4)"), t167]), @realax.thm("REAL_ADD_SYM")))
  let t166 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t164 = @equal.gsym(@bool.conjunct2(@realax.thm("real_pow")))
  let t165 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), t164]))
  let t163 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @class.thm("DE_MORGAN_THM")]))
  let t161 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t160 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t162 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("4 * 2")))), t160), t161), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t159 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, real_of_num(1) - pow(x, 8) == (real_of_num(1) + pow(x, 4)) * (real_of_num(1) - pow(x, 4))"), fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x157
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t156 = @simp.simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_DIV_LMUL")]))
  let t154 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_POS"), @calc_num.thm("ARITH_EQ")]))
  let t153 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT2"))
  let t152 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("pow(real_of_num(1), 2)"))))
  let t151 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW2_ABS"))]))
  let t150 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t149 = @simp.rewrite_tac(@list.List([@calc_num.thm("ARITH_EQ"), @realarith.thm("REAL_POW_2"), @analysis.thm("REAL_LE_SQUARE")]))
  let t148 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT2"))
  let t147 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t146 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("pow(real_of_num(1), 4)"))))
  let t145 = @tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("2 * 4"))))
  let t155 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < real_of_num(1) → !(real_of_num(1) - x == real_of_num(0))"))), t145), t146), t147), t148), t149), t150), t151), t152), t153), t154), @tactics.all_tac])
  let t144 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → a && b")))
  let t143 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) - pow((x : Real), 8)"))
  let t142 = @tactics.match_mp_tac(@real.thm("REAL_EQ_LCANCEL_IMP"))
  let t141 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(i4 : Real) * (real_of_num(2) * ((s : Real) * (real_of_num(1) - (x2 : Real)))) + ((other : Real) + real_of_num(2) * (s * ((real_of_num(1) + x2) * i4))) == real_of_num(4) * (s * i4) + other"))]))
  let t140 = @simp.asm_simp_tac(@list.List([@analysis.thm("REAL_MUL_RINV"), @realax.thm("REAL_MUL_LID")]))
  let t138 = @simp.simp_tac(@list.List([@real.thm("REAL_POW_EQ_0"), @calc_num.thm("ARITH_EQ")]))
  let t135 = @drule.match_mp(@analysis.thm("REAL_LT_IMP_NZ"))
  let t137 = @tactics.disch_then(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x132 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s133 = @tactics.mp_tac(x132)
      fn(x134 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s133(x134)
      }
    })(t135(x136))
  })
  let t131 = @tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < pow((x : Real) - real_of_num(1), 2)"))
  let t139 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.conj_tac, @list.List([@tactics.undisch_tac(@term_syntax.parse_term("real_of_num(0) < pow((x : Real) + real_of_num(1), 2)")), t131])), t137), t138), @tactics.all_tac])
  let t130 = @tactics.subgoal_then(@term_syntax.parse_term("!((x : Real) + real_of_num(1) == real_of_num(0)) && !(x - real_of_num(1) == real_of_num(0))"), @tactics.strip_assume_tac)
  let t129 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_INV_MUL")), thm_store.get("FACTOR_1X4_LEMMA")]))
  let t127 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_AC")]))
  let t126 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((x : Real) - (y : Real) + (z : Real)) + a * (x + (y + z)) == real_of_num(2) * (a * (x + z))"))]))
  let t125 = @simp.asm_simp_tac(@list.List([@analysis.thm("REAL_MUL_RINV"), @realax.thm("REAL_MUL_LID"), @analysis.thm("REAL_MUL_RID")]))
  let t123 = @term_syntax.parse_term("(p : Real) * ((n : Real) * ((x : Real) * ((y : Real) * ((z : Real) * ((p' : Real) * (n' : Real)))))) == p * p' * (n * n' * (x * (y * z)))")
  let t124 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t123)]))
  let t122 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t121 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + ((b : Real) + (x : Real) * (other : Real)) == x * (other + (c : Real))) == (a + b == x * c)"))]))
  let t120 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @analysis.thm("REAL_MUL_RINV")]))
  let t119 = @simp.gen_rewrite_tac(fn(x116 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s117 = @equal.land_conv(x116)
    fn(x118 : @kernel.Term) -> @kernel.Thm raise {
      s117(x118)
    }
  }, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * (y : Real) * ((a : Real) + ((b : Real) + (c : Real))) == x * a * y + (y * b * x + x * (y * c))"))]))
  let t115 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE"), @class.thm("DE_MORGAN_THM")]))
  let t113 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @analysis.thm("REAL_LE_SQUARE")]))
  let t112 = @tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("2 + 2"))))
  let t111 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → !(real_of_num(1) + x == real_of_num(0))")))
  let t114 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("FACTOR_1X4_LEMMA")])), t111), t112), t113), @tactics.all_tac])
  let t110 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(a : Bool) && (!a → (b : Bool)) → !a && b")))
  let t109 = @tactics.exists_tac(@term_syntax.parse_term("((x : Real) * x + (x * sqrt(real_of_num(2)) + real_of_num(1))) * (x * x - x * sqrt(real_of_num(2)) + real_of_num(1))"))
  let t128 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(@real.thm("REAL_EQ_LCANCEL_IMP"))), t109), t110), @tactics.conj_tac), t114), t115), @tactics.strip_tac), t119), t120), t121), t122), t124), t125), t126), t127), @tactics.all_tac])
  let t108 = @tactics.subgoal_then(@term_syntax.parse_term("∀ other : Real, inv((x : Real) * x + (x * sqrt(real_of_num(2)) + real_of_num(1))) * sqrt(real_of_num(2)) + (inv(x * x - x * sqrt(real_of_num(2)) + real_of_num(1)) * sqrt(real_of_num(2)) + other) == other + real_of_num(2) * (sqrt(real_of_num(2)) * ((real_of_num(1) + x * x) * (inv(x * x + (x * sqrt(real_of_num(2)) + real_of_num(1))) * inv(x * x - x * sqrt(real_of_num(2)) + real_of_num(1)))))"), fn(x106 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x106
    @simp.once_rewrite_tac(@list.List([th]))
  })
  let t105 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @realax.thm("REAL_MUL_LID")]))
  let t104 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("FACTOR_1X4_LEMMA")), @realarith.thm("REAL_ENTIRE"), @class.thm("DE_MORGAN_THM")]))
  let t103 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_POW"), @calc_num.thm("ARITH")]))
  let t102 = @simp.gen_rewrite_tac(fn(x101 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x95 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s96 = @equal.land_conv(x95)
      fn(x97 : @kernel.Term) -> @kernel.Thm raise {
        s96(x97)
      }
    })((fn(x98 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s99 = @equal.once_depth_conv(x98)
      fn(x100 : @kernel.Term) -> @kernel.Thm raise {
        s99(x100)
      }
    })(x101))
  }, @list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t92 = @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → !(real_of_num(1) + x == real_of_num(0))")))
  let t94 = @tactics.disch_then(fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s90 = @tactics.mp_tac(x89)
      fn(x91 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s90(x91)
      }
    })(t92(x93))
  })
  let t88 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pow((x : Real), 2)"), @analysis.thm("REAL_LE_SQUARE")))
  let t87 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(p' : Real) * ((n : Real) * (real_of_num(2) * ((s2 : Real) * ((aa : Real) * ((n' : Real) * n'))))) == n' * n * (p' * n' * (real_of_num(2) * (s2 * aa)))"))]))
  let t86 = @simp.simp_tac(@list.List([@analysis.thm("REAL_MUL_RINV"), @realax.thm("REAL_OF_NUM_EQ"), @calc_num.thm("ARITH_EQ"), @realax.thm("REAL_MUL_LID")]))
  let t85 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("inv((x : Real)) * ((y : Real) * ((z : Real) * x)) == x * inv(x) * (y * z)"))]))
  let t84 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_MUL"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t83 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) - (x : Real) * (a : Real) + x * x == x * x - x * a + real_of_num(1)"))]))
  let t82 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + (x : Real) * (a : Real) + x * x == x * x + (x * a + real_of_num(1))"))]))
  let t81 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_sub"))]))
  let t80 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_RNEG")]))
  let t79 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + (x : Real) * ((a : Real) + (b : Real)) == real_of_num(1) + x * a + x * b"))]))
  let t78 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_MUL_LNEG")]))
  let t77 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) + real_of_num(2) * (x : Real) == real_of_num(2) * (real_of_num(1) + x)"))]))
  let t76 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_ADD_LDISTRIB"))]))
  let t75 = @simp.simp_tac(@list.List([@simp.rewrite_rule(@list.List([@realarith.thm("REAL_POW_2")]))(@real.thm("SQRT_POW_2")), @analysis.thm("REAL_POS")]))
  let t74 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + ((x : Real) * (s : Real) - real_of_num(1)) * (x * s - real_of_num(1)) == real_of_num(2) + (real_of_num(2) * (x * -s) + s * s * (x * x))"))]))
  let t73 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(1) + ((x : Real) * (s : Real) + real_of_num(1)) * (x * s + real_of_num(1)) == real_of_num(2) + (real_of_num(2) * (x * s) + s * s * (x * x))"))]))
  let t71 = @term_syntax.parse_term("(a : Real) * ((b : Real) * ((c : Real) * ((d : Real) * ((e : Real) * (inv(a) * (f : Real)))))) == a * inv(a) * (b * (c * (d * (e * f))))")
  let t72 = @simp.rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t71)]))
  let t70 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_INV_MUL"), @real.thm("REAL_INV_INV"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t69 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(s : Real) * ((x : Real) * x) + (s - real_of_num(2) * x * (x * s)) == s * (real_of_num(1) - x * x)"))]))
  let t68 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @analysis.thm("REAL_MUL_RID")]))
  let t67 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + (b : Real)) * ((x : Real) - (y : Real) + (z : Real)) - (a - b) * (x + (y + z)) == real_of_num(2) * (b * x + (b * z - a * y))"))]))
  let t66 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_1")]))
  let t65 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_MUL_RZERO"), @analysis.thm("REAL_MUL_LZERO"), @realax.thm("REAL_MUL_LID"), @analysis.thm("REAL_MUL_RID"), @analysis.thm("REAL_SUB_RZERO"), @analysis.thm("REAL_SUB_LZERO"), @analysis.thm("REAL_SUB_REFL"), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID")]))
  let t64 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t57 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1)"))
  let t56 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @analysis.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_ENTIRE")]))
  let t58 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (real_of_num(0) <= x && !(x == real_of_num(0)))"))])), t56), t57), @calc_rat.real_arith_tac)
  let t55 = @tactics.undisch_tac(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1)"))
  let t54 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @analysis.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_ENTIRE")]))
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (real_of_num(0) <= x && !(x == real_of_num(0)))"))])), t54), t55), @calc_rat.real_arith_tac)
  let t53 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LE_REFL"), @realax.thm("REAL_MUL_LID")]))
  let t52 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @realarith.thm("REAL_ENTIRE"), @class.thm("DE_MORGAN_THM")]))
  let t51 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t49 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @analysis.thm("REAL_LE_SQUARE")]))
  let t48 = @tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("2 + 2"))))
  let t47 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) < real_of_num(1) + x")))
  let t46 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), thm_store.get("FACTOR_1X4_LEMMA")]))
  let t45 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t44 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @real.thm("REAL_DIV_LMUL")]))
  let t42 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_POW_2")]))
  let t41 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (real_of_num(0) <= x && !(x == real_of_num(0)))")), @real.thm("REAL_POW_EQ_0")]))
  let t43 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_LT_INV_EQ"), @equal.gsym(@realarith.thm("REAL_POW_2"))])), t41), t42), @tactics.all_tac])
  let t50 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@real.thm("REAL_LT_MUL")), @tactics.conj_tac), t43), t44), t45), t46), t47), t48), t49), @tactics.all_tac])
  let t40 = @tactics.exists_tac(@term_syntax.parse_term("inv((pow((x : Real), 2) - x * sqrt(real_of_num(2)) + real_of_num(1)) * (pow(x, 2) - x * sqrt(real_of_num(2)) + real_of_num(1))) * ((pow(x, 2) - x * sqrt(real_of_num(2)) + real_of_num(1)) * (pow(x, 2) - x * sqrt(real_of_num(2)) + real_of_num(1)) * ((pow(x, 2) + (x * sqrt(real_of_num(2)) + real_of_num(1))) / (pow(x, 2) - x * sqrt(real_of_num(2)) + real_of_num(1))))"))
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.match_mp_tac(@analysis.thm("REAL_LTE_TRANS"))), t40), @tactics.conj_tac), t50), t51), t52), t53)
  let t39 = @simp.simp_tac(@list.List([@realarith.thm("REAL_POW_2"), @realarith.thm("REAL_ENTIRE"), @class.thm("DE_MORGAN_THM")]))
  let t36 = @drule.match_mp(@analysis.thm("REAL_LT_IMP_NZ"))
  let t38 = @tactics.disch_then(fn(x37 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s34 = @tactics.mp_tac(x33)
      fn(x35 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s34(x35)
      }
    })(t36(x37))
  })
  let t32 = @simp.once_rewrite_tac(@list.List([@equal.gsym(thm_store.get("FACTOR_1X4_LEMMA"))]))
  let t61 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x31 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x25 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s26 = @equal.land_conv(x25)
      fn(x27 : @kernel.Term) -> @kernel.Thm raise {
        s26(x27)
      }
    })((fn(x28 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s29 = @equal.rand_conv(x28)
      fn(x30 : @kernel.Term) -> @kernel.Thm raise {
        s29(x30)
      }
    })(x31))
  }, @list.List([@realax.thm("REAL_ADD_SYM")])), t32), t38), t39)
  let t24 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @analysis.thm("REAL_LE_SQUARE")]))
  let t23 = @tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("2 + 2"))))
  let t62 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → real_of_num(0) < x + real_of_num(1)"))), t23), t24), t61, t60, t59, t58])
  let t22 = @tactics.repeat_tac(@tactics.conj_tac)
  let t21 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (c : Bool)) && (a && c → (b : Bool)) && (d : Bool) && (e : Bool) → e && d && b && a && c")))
  let t63 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))])), t21), t22), t62), @tactics.all_tac])
  let t20 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool) == (c : Bool)) → (a → b) → c")))
  let t19 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t10 = @term_syntax.parse_term("(x : Real)")
  let t191 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x18 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x15 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x14 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x13 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              (fn(x7 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
                let s8 = @tactics.mp_tac(x7)
                fn(x9 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                  s8(x9)
                }
              })(((x11 : @kernel.Thm) => @bool.spec(t10, x11))(x12))
            })(@transc.diff_conv(x13))
          })(@equal.lhand(x14))
        })(@kernel.rator(x15))
      })((fn(x16 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x16.1
      })(x17))
    })(x18)(x18)
  }), t19), t20), @tactics.conj_tac), t63), @tactics.strip_tac), t64), t65), @tactics.ap_thm_tac), @tactics.ap_term_tac), t66), t67), t68), t69), t70), t72), t73), t74), t75), t76), t77), t78), t79), t80), t81), t82), t83), t84), t85), t86), t87), t88), t94), t102), t103), t104), @tactics.strip_tac), t105), t108), t128), t129), t130), t139), t140), t141), t142), t143), t144), @tactics.conj_tac), t155), t156), t159), t162), t163), @tactics.strip_tac), t165), t166), t168), t169), t170), t171), t172), t175), t178), t179), @tactics.strip_tac), t180), t183), t184), t185), @tactics.strip_tac), t186), t187), t188), t189), t190), @calc_rat.real_arith_tac)
  thm_store.set("MAGIC_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → diffl((x : Real) => ln(pow(x - real_of_num(1), 2)) + (ln(pow(x + real_of_num(1), 2)) + (ln((pow(x, 2) + (x * sqrt(real_of_num(2)) + real_of_num(1))) / (pow(x, 2) - x * sqrt(real_of_num(2)) + real_of_num(1))) + (real_of_num(2) * atn(x * sqrt(real_of_num(2)) + real_of_num(1)) + (real_of_num(2) * atn(x * sqrt(real_of_num(2)) - real_of_num(1)) + (real_of_num(2) * atn(pow(x, 2)) - ln(pow(x, 4) + real_of_num(1))))))), (real_of_num(4) * sqrt(real_of_num(2)) - real_of_num(8) * pow(x, 3) - real_of_num(4) * (sqrt(real_of_num(2)) * pow(x, 4)) - real_of_num(8) * pow(x, 5)) / (real_of_num(1) - pow(x, 8)), x)"), t191))
}

///|
/// POLYLOG_CONVERGES
fn step_3() -> Unit raise {
  let t214 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t213 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT2"))
  let t212 = @tactics.subst1_tac(@equal.sym(@bool.spec(@term_syntax.parse_term("(a : Num)"), @real.thm("REAL_POW_ONE"))))
  let t211 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POW"), @real.thm("REAL_ABS_ABS")]))
  let t210 = @tactics.match_mp_tac(@analysis.thm("GP"))
  let t209 = @tactics.match_mp_tac(@analysis.thm("SER_CMUL"))
  let t208 = @tactics.exists_tac(@term_syntax.parse_term("pow(abs((x : Real)), (b : Num)) * inv(real_of_num(1) - pow(abs(x), (a : Num)))"))
  let t207 = @simp.rewrite_tac(@list.List([@analysis.thm("summable")]))
  let t206 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t205 = @simp.once_rewrite_tac(@list.List([@arith.thm("ADD_SYM")]))
  let t203 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_LE_1"), @realax.thm("REAL_OF_NUM_LE"), @int.arith_rule(@term_syntax.parse_term("!((b : Num) == 0) → 1 <= (a : Num) + b"))]))
  let t202 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t201 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t200 = @simp.gen_rewrite_tac(fn(x197 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s198 = @equal.rand_conv(x197)
    fn(x199 : @kernel.Term) -> @kernel.Thm raise {
      s198(x199)
    }
  }, @list.List([@equal.gsym(@analysis.thm("REAL_MUL_RID"))]))
  let t196 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t195 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_DIV"), @equal.gsym(@real.thm("REAL_ABS_POW")), @calc_int.thm("REAL_ABS_NUM")]))
  let t194 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t204 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t194), @tactics.disch_tac), t195), t196), t200), t201), t202), t203), @tactics.all_tac])
  let t193 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => pow(abs((x : Real)), (a : Num) * n + (b : Num))"))
  let t192 = @tactics.match_mp_tac(@analysis.thm("SER_COMPAR"))
  let t215 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t192), t193), @tactics.conj_tac), t204), t205), t206), t207), t208), t209), t210), t211), t212), t213), t214)
  thm_store.set("POLYLOG_CONVERGES", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ x : Real, !(a == 0) && !(b == 0) && abs(x) < real_of_num(1) → summable((n : Num) => pow(x, a * n + b) / real_of_num(a * n + b))"), t215))
}

///|
/// POLYLOG_DERIVATIVE
fn step_4() -> Unit raise {
  let t485 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t484 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT2"))
  let t483 = @tactics.subst1_tac(@equal.sym(@bool.spec(@term_syntax.parse_term("(a : Num)"), @real.thm("REAL_POW_ONE"))))
  let t482 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_ABS"), @real.thm("REAL_ABS_POW")]))
  let t481 = @tactics.match_mp_tac(@analysis.thm("GP"))
  let t480 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(1) - abs(pow((z : Real), (a : Num))))"))
  let t479 = @simp.rewrite_tac(@list.List([@analysis.thm("summable")]))
  let t477 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_LE_1"), @realax.thm("REAL_OF_NUM_LE"), @int.arith_rule(@term_syntax.parse_term("!((b : Num) == 0) → 1 <= (a : Num) + b"))]))
  let t476 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t475 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t474 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t473 = @simp.gen_rewrite_tac(fn(x470 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s471 = @equal.rand_conv(x470)
    fn(x472 : @kernel.Term) -> @kernel.Thm raise {
      s471(x472)
    }
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t469 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @equal.gsym(@real.thm("REAL_ABS_POW")), @calc_int.thm("REAL_ABS_NUM")]))
  let t468 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t478 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t468), @tactics.disch_tac), t469), t473), t474), t475), t476), t477), @tactics.all_tac])
  let t467 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => pow(abs(pow((z : Real), (a : Num))), n)"))
  let t466 = @tactics.match_mp_tac(@analysis.thm("SER_COMPAR"))
  let t465 = @simp.once_rewrite_tac(@list.List([@arith.thm("ADD_SYM")]))
  let t464 = @tactics.match_mp_tac(@analysis.thm("SUMMABLE_SUM"))
  let t463 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t462 = @simp.gen_rewrite_tac(fn(x461 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x455 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s456 = @equal.land_conv(x455)
      fn(x457 : @kernel.Term) -> @kernel.Thm raise {
        s456(x457)
      }
    })((fn(x458 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s459 = @equal.once_depth_conv(x458)
      fn(x460 : @kernel.Term) -> @kernel.Thm raise {
        s459(x460)
      }
    })(x461))
  }, @list.List([@realax.thm("REAL_MUL_SYM")]))
  let t454 = @tactics.match_mp_tac(@analysis.thm("SER_CMUL"))
  let t453 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @realax.thm("real_div"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t452 = @simp.once_rewrite_tac(@list.List([@arith.thm("ADD_SYM")]))
  let t451 = @tactics.match_mp_tac(@equal.gsym(@analysis.thm("SUM_UNIQ")))
  let t450 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Real)"))
  let t449 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Real, abs(z) < real_of_num(1) → suminf((n : Num) => pow(z, (a : Num) * n + (b : Num)) / real_of_num(a * n + b)) == pow(z, b) * suminf((n : Num) => inv(real_of_num(a * n + b)) * pow(pow(z, a), n))"), fn(x447 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x447
    @simp.asm_simp_tac(@list.List([th_2]))
  })
  let t446 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs((h : Real)) < real_of_num(1) - abs((x : Real))")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t445 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real) + (h : Real)) < real_of_num(1)"), fn(x442 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s443 = @tactics.assume_tac(x442)
    fn(x444 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s443(x444)
    }
  })
  let t441 = @simp.asm_rewrite_tac(@list.List([]))
  let t440 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (a' : Real) && real_of_num(0) < (b : Real) → abs(a - a') < b")))
  let t439 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Real)"))
  let t438 = @simp.asm_rewrite_tac(@list.List([@analysis.thm("REAL_SUB_LT"), @analysis.thm("REAL_SUB_RZERO")]))
  let t437 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) - abs((x : Real))"))
  let t436 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t435 = @simp.rewrite_tac(@list.List([@analysis.thm("LIM")]))
  let t434 = @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@analysis.thm("LIM_TRANSFORM")))
  let t433 = @simp.rewrite_tac(@list.List([@analysis.thm("diffl")]))
  let t432 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    @tactics.all_tac
  })
  let t430 = @simp.simp_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t428 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW")), @analysis.thm("GP")]))
  let t427 = @tactics.match_mp_tac(@analysis.thm("SER_CMUL"))
  let t426 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @realax.thm("real_div")]))
  let t425 = @simp.once_rewrite_tac(@list.List([@arith.thm("ADD_SYM")]))
  let t429 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.thm("SUM_UNIQ")), t425), t426), t427), t428), @tactics.all_tac])
  let t424 = @tactics.subgoal_then(@term_syntax.parse_term("pow((x : Real), (b : Num) - 1) / (real_of_num(1) - pow(x, (a : Num))) == suminf((n : Num) => pow(x, a * n + (b - 1)))"), fn(x423 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x420 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s421 = @tactics.subst1_tac(x420)
      fn(x422 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s421(x422)
      }
    })(@equal.sym(x423))
  })
  let t417 = @drule.match_mp(@analysis.thm("SUM_UNIQ"))
  let t419 = @tactics.disch_then(fn(x418 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x414 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s415 = @tactics.mp_tac(x414)
      fn(x416 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s415(x416)
      }
    })(t417(x418))
  })
  let t412 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_DIV_REFL"), @analysis.thm("REAL_MUL_RID"), @realax.thm("REAL_OF_NUM_EQ"), @int.arith_rule(@term_syntax.parse_term("!((b : Num) == 0) → !((a : Num) + b == 0)"))]))
  let t411 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @realax.thm("REAL_OF_NUM_MUL"), @realax.thm("REAL_OF_NUM_ADD")]))
  let t410 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((xa1 : Real) * ((x : Real) * ((xb1 : Real) * ((n : Real) * ((i : Real) * (xan1 : Real)))))) + (b : Real) * (xb1 * (i * (x * (xa1 * xan1)))) == x * (xa1 * (xan1 * (xb1 * ((a * n + b) * i))))"))]))
  let t409 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t407 = @tactics.undisch_tac(@term_syntax.parse_term("!((b : Num) == 0)"))
  let t408 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.thm("real_pow")))])), @tactics.ap_term_tac), t407), @int.arith_tac), @tactics.all_tac])
  let t406 = @tactics.subgoal_then(@term_syntax.parse_term("pow((x : Real), (b : Num)) == x * pow(x, b - 1)"), fn(x403 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s404 = @tactics.subst1_tac(x403)
    fn(x405 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s404(x405)
    }
  })
  let t401 = @tactics.undisch_tac(@term_syntax.parse_term("!((a : Num) == 0)"))
  let t402 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.thm("real_pow")))])), @tactics.ap_term_tac), t401), @int.arith_tac), @tactics.all_tac])
  let t400 = @tactics.subgoal_then(@term_syntax.parse_term("pow((x : Real), (a : Num)) == x * pow(x, a - 1)"), fn(x397 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s398 = @tactics.subst1_tac(x397)
    fn(x399 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s398(x399)
    }
  })
  let t396 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_POW")]))
  let t394 = @tactics.undisch_tac(@term_syntax.parse_term("!((n : Num) == 0)"))
  let t395 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.thm("real_pow")))])), @tactics.ap_term_tac), t394), @int.arith_tac), @tactics.all_tac])
  let t393 = @tactics.subgoal_then(@term_syntax.parse_term("pow(pow((x : Real), (a : Num)), (n : Num)) == pow(x, a) * pow(pow(x, a), n - 1)"), fn(x390 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s391 = @tactics.subst1_tac(x390)
    fn(x392 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s391(x392)
    }
  })
  let t389 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t387 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_DIV_LMUL"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t386 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LID"), @equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @analysis.thm("REAL_MUL_RID")]))
  let t385 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @analysis.thm("REAL_MUL_LZERO"), @analysis.thm("REAL_MUL_RZERO")]))
  let t388 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("SUB_0"), @realax.thm("real_pow"), @arith.thm("MULT_CLAUSES"), @arith.thm("ADD_CLAUSES")])), t385), t386), t387), @tactics.all_tac])
  let t384 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) == 0"))
  let t413 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)")), t384), t388), t389), t393), t395), t396), t400), t402), t406), t408), t409), t410), t411), t412), @tactics.all_tac])
  let t383 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, real_of_num((a : Num)) * (pow((x : Real), a - 1) * pow(x, (b : Num))) * (real_of_num(n) / real_of_num(a * n + b) * pow(pow(x, a), n - 1)) + real_of_num(b) * pow(x, b - 1) * (inv(real_of_num(a * n + b)) * pow(pow(x, a), n)) == pow(x, a * n + (b - 1))"), fn(x381 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x381
    @simp.rewrite_tac(@list.List([th_1]))
  })
  let t380 = @simp.rewrite_tac(@list.List([]))
  let t377 = @drule.match_mp(@analysis.thm("SER_ADD"))
  let t379 = @tactics.disch_then(fn(x378 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x374 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s375 = @tactics.mp_tac(x374)
      fn(x376 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s375(x376)
      }
    })(t377(x378))
  })
  let t373 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b && a → c)"))]))
  let t369 = @term_syntax.parse_term("real_of_num((b : Num)) * pow((x : Real), b - 1)")
  let t372 = @tactics.disch_then(fn(x371 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x366 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s367 = @tactics.mp_tac(x366)
      fn(x368 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s367(x368)
      }
    })(((x370 : @kernel.Thm) => @bool.spec(t369, x370))(x371))
  })
  let t363 = @drule.match_mp(@analysis.thm("SER_CMUL"))
  let t365 = @tactics.disch_then(fn(x364 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x360 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s361 = @tactics.mp_tac(x360)
      fn(x362 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s361(x362)
      }
    })(t363(x364))
  })
  let t357 = @drule.match_mp(@analysis.thm("SUMMABLE_SUM"))
  let t359 = @tactics.disch_then(fn(x358 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x354 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s355 = @tactics.mp_tac(x354)
      fn(x356 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s355(x356)
      }
    })(t357(x358))
  })
  let t353 = @tactics.disch_then(fn(x350 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let th = x350
    let t352 = @tactics.mp_tac(th)
    @tactics.then_tac(@tactics.assume_tac(th), t352)
  })
  let t348 = @simp.asm_simp_tac(@list.List([@analysis.thm("GP"), @real.thm("REAL_ABS_ABS")]))
  let t347 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(1) - abs(pow((x : Real), (a : Num))))"))
  let t346 = @simp.rewrite_tac(@list.List([@analysis.thm("summable")]))
  let t344 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_INV_LE_1"), @realax.thm("REAL_OF_NUM_LE"), @int.arith_rule(@term_syntax.parse_term("!((b : Num) == 0) → 1 <= (a : Num) + b"))]))
  let t343 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t342 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t341 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t340 = @simp.gen_rewrite_tac(fn(x337 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s338 = @equal.rand_conv(x337)
    fn(x339 : @kernel.Term) -> @kernel.Thm raise {
      s338(x339)
    }
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t336 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @equal.gsym(@real.thm("REAL_ABS_POW")), @calc_int.thm("REAL_ABS_NUM")]))
  let t335 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t345 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t335), @tactics.disch_tac), t336), t340), t341), t342), t343), t344), @tactics.all_tac])
  let t334 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => pow(abs(pow((x : Real), (a : Num))), n)"))
  let t349 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.thm("SER_COMPAR")), t334), @tactics.conj_tac), t345), t346), t347), t348), @tactics.all_tac])
  let t333 = @tactics.subgoal_then(@term_syntax.parse_term("summable((n : Num) => inv(real_of_num((a : Num) * n + (b : Num))) * pow(pow((x : Real), a), n))"), fn(x330 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s331 = @tactics.mp_tac(x330)
    fn(x332 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s331(x332)
    }
  })
  let t326 = @term_syntax.parse_term("real_of_num((a : Num)) * (pow((x : Real), a - 1) * pow(x, (b : Num)))")
  let t329 = @tactics.disch_then(fn(x328 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x323 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s324 = @tactics.mp_tac(x323)
      fn(x325 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s324(x325)
      }
    })(((x327 : @kernel.Thm) => @bool.spec(t326, x327))(x328))
  })
  let t320 = @drule.match_mp(@analysis.thm("SER_CMUL"))
  let t322 = @tactics.disch_then(fn(x321 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x317 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s318 = @tactics.mp_tac(x317)
      fn(x319 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s318(x319)
      }
    })(t320(x321))
  })
  let t316 = @simp.rewrite_tac(@list.List([@arith.thm("ADD1")]))
  let t315 = @simp.rewrite_tac(@list.List([@arith.thm("ADD_SUB")]))
  let t314 = @tactics.conv_tac(@equal.land_conv(@equal.once_depth_conv(@equal.alpha_conv(@term_syntax.parse_term("(n : Num)")))))
  let t313 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t312 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @analysis.thm("REAL_MUL_LZERO"), @analysis.thm("REAL_MUL_RZERO"), @realax.thm("REAL_ADD_LID")]))
  let t311 = @simp.rewrite_tac(@list.List([@analysis.thm("SUM_1")]))
  let t308 = @simp.rewrite_rule(@list.List([@arith.thm("ADD1")]))
  let t305 = @term_syntax.parse_term("1")
  let t306 = @drule.match_mp(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Num) -> Real)"), t305]), @analysis.thm("SER_OFFSET_REV")))
  let t310 = @tactics.first_assum(fn(x309 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x307 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x302 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s303 = @tactics.mp_tac(x302)
        fn(x304 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s303(x304)
        }
      })(t306(x307))
    })(t308(x309))
  })
  let t300 = @simp.asm_simp_tac(@list.List([@analysis.thm("GP"), @real.thm("REAL_ABS_ABS")]))
  let t299 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(1) - abs(pow((x : Real), (a : Num))))"))
  let t298 = @simp.rewrite_tac(@list.List([@analysis.thm("summable")]))
  let t296 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_MULT_RCANCEL"), @int.arith_rule(@term_syntax.parse_term("(1 <= (n : Num)) == !(n == 0)"))]))
  let t295 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("1 * (n : Num) <= (b : Num) → n <= b + (c : Num)")))
  let t294 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_OF_NUM_LE"), @real.thm("REAL_OF_NUM_LT"), @real.thm("REAL_ABS_DIV"), @calc_int.thm("REAL_ABS_NUM"), @int.arith_rule(@term_syntax.parse_term("!((b : Num) == 0) → 0 < (a : Num) + b && 1 <= a + b")), @realax.thm("REAL_MUL_LID"), @real.thm("REAL_LE_LDIV_EQ")]))
  let t293 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t292 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t291 = @simp.gen_rewrite_tac(fn(x288 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s289 = @equal.rand_conv(x288)
    fn(x290 : @kernel.Term) -> @kernel.Thm raise {
      s289(x290)
    }
  }, @list.List([@equal.gsym(@realax.thm("REAL_MUL_LID"))]))
  let t287 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_ABS_POW"))]))
  let t286 = @simp.once_rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t285 = @simp.rewrite_tac(@list.List([]))
  let t284 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t297 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t284), @tactics.disch_tac), t285), t286), t287), t291), t292), t293), t294), t295), t296), @tactics.all_tac])
  let t283 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => pow(abs(pow((x : Real), (a : Num))), n)"))
  let t282 = @tactics.match_mp_tac(@analysis.thm("SER_COMPAR"))
  let t301 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@analysis.thm("SUC_SUB1")])), t282), t283), @tactics.conj_tac), t297), t298), t299), t300), @tactics.all_tac])
  let t281 = @tactics.subgoal_then(@term_syntax.parse_term("summable((n : Num) => real_of_num(SUC(n)) / real_of_num((a : Num) * SUC(n) + (b : Num)) * pow(pow((x : Real), a), SUC(n) - 1))"), fn(x278 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s279 = @tactics.assume_tac(x278)
    fn(x280 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s279(x280)
    }
  })
  let t277 = @simp.rewrite_tac(@list.List([]))
  let t274 = @drule.match_mp(@analysis.thm("DIFF_MUL"))
  let t276 = @tactics.disch_then(fn(x275 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x271 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s272 = @tactics.mp_tac(x271)
      fn(x273 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s272(x273)
      }
    })(t274(x275))
  })
  let t270 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b && a → c)"))]))
  let t268 = @term_syntax.parse_term("(x : Real)")
  let t269 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(b : Num)"), t268]), @analysis.thm("DIFF_POW")))
  let t267 = @simp.rewrite_tac(@list.List([]))
  let t264 = @drule.match_mp(@analysis.thm("DIFF_CHAIN"))
  let t266 = @tactics.disch_then(fn(x265 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x261 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s262 = @tactics.mp_tac(x261)
      fn(x263 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s262(x263)
      }
    })(t264(x265))
  })
  let t260 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b && a → c)"))]))
  let t258 = @term_syntax.parse_term("(x : Real)")
  let t259 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : Num)"), t258]), @analysis.thm("DIFF_POW")))
  let t257 = @simp.rewrite_tac(@list.List([@transc.thm("diffs")]))
  let t255 = @simp.asm_simp_tac(@list.List([@analysis.thm("GP"), @real.thm("REAL_ABS_ABS")]))
  let t254 = @tactics.exists_tac(@term_syntax.parse_term("inv(real_of_num(1) - abs((k : Real)))"))
  let t253 = @simp.rewrite_tac(@list.List([@analysis.thm("summable")]))
  let t251 = @simp.asm_simp_tac(@list.List([@realax.thm("REAL_OF_NUM_LE"), @int.arith_rule(@term_syntax.parse_term("!((b : Num) == 0) → 1 <= (a : Num) + b"))]))
  let t250 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t249 = @tactics.match_mp_tac(@real.thm("REAL_LE_LMUL"))
  let t248 = @simp.gen_rewrite_tac(fn(x245 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s246 = @equal.land_conv(x245)
    fn(x247 : @kernel.Term) -> @kernel.Thm raise {
      s246(x247)
    }
  }, @list.List([@equal.gsym(@analysis.thm("REAL_MUL_RID"))]))
  let t244 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LE_LDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @int.arith_rule(@term_syntax.parse_term("!((b : Num) == 0) → 0 < (a : Num) + b"))]))
  let t242 = @equal.gsym(@real.thm("REAL_ABS_POW"))
  let t243 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @real.thm("REAL_ABS_DIV"), t242, @calc_int.thm("REAL_ABS_NUM")]))
  let t241 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t240 = @simp.rewrite_tac(@list.List([]))
  let t239 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t252 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t239), @tactics.disch_tac), t240), t241), t243), t244), t248), t249), t250), t251), @tactics.all_tac])
  let t238 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => pow(abs((k : Real)), n)"))
  let t237 = @tactics.match_mp_tac(@analysis.thm("SER_COMPAR"))
  let t236 = @simp.asm_rewrite_tac(@list.List([]))
  let t234 = @tactics.undisch_tac(@term_syntax.parse_term("abs(pow((x : Real), (a : Num))) < real_of_num(1)"))
  let t233 = @simp.simp_tac(@list.List([@real.thm("REAL_ABS_DIV"), @calc_int.thm("REAL_ABS_NUM"), @real.thm("REAL_LT_RDIV_EQ"), @real.thm("REAL_LT_LDIV_EQ"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t235 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@analysis.expand_tac("k"), t233), t234), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t232 = @tactics.subgoal_then(@term_syntax.parse_term("abs(pow((x : Real), (a : Num))) < abs((k : Real)) && abs(k) < real_of_num(1)"), @tactics.strip_assume_tac)
  let t231 = @simp.abbrev_tac(@term_syntax.parse_term("(k : Real) == (abs(pow((x : Real), (a : Num))) + real_of_num(1)) / real_of_num(2)"))
  let t230 = @tactics.exists_tac(@term_syntax.parse_term("(abs(pow((x : Real), (a : Num))) + real_of_num(1)) / real_of_num(2)"))
  let t256 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@transc.thm("TERMDIFF_STRONG")), t230), t231), t232), t235), t236), t237), t238), @tactics.conj_tac), t252), t253), t254), t255), @tactics.all_tac])
  let t229 = @tactics.subgoal_then(@term_syntax.parse_term("diffl((x : Real) => suminf((n : Num) => inv(real_of_num((a : Num) * n + (b : Num))) * pow(x, n)), suminf((n : Num) => diffs((n : Num) => inv(real_of_num(a * n + b)), n) * pow(pow((x : Real), a), n)), pow(x, a))"), fn(x226 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s227 = @tactics.mp_tac(x226)
    fn(x228 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s227(x228)
    }
  })
  let t225 = @simp.asm_rewrite_tac(@list.List([]))
  let t224 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("pow((x : Real), (a : Num))"), @analysis.thm("GP")))
  let t222 = @simp.asm_rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t221 = @tactics.match_mp_tac(@real.thm("REAL_POW_LT2"))
  let t220 = @tactics.subst1_tac(@equal.sym(@bool.spec(@term_syntax.parse_term("(a : Num)"), @real.thm("REAL_POW_ONE"))))
  let t223 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POW")])), t220), t221), t222), @tactics.all_tac])
  let t219 = @tactics.subgoal_then(@term_syntax.parse_term("abs(pow((x : Real), (a : Num))) < real_of_num(1)"), fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s217 = @tactics.assume_tac(x216)
    fn(x218 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s217(x218)
    }
  })
  let t486 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t219), t223), t224), t225), @tactics.strip_tac), t229), t256), t257), t259), t260), t266), t267), t269), t270), t276), t277), t281), t301), t310), t311), t312), t313), t314), t315), t316), t322), t329), t333), t349), t353), t359), t365), t372), t373), t379), t380), t383), t413), t419), t424), t429), t430), t432), t433), t434), t435), t436), @tactics.disch_tac), t437), t438), t439), @tactics.strip_tac), t440), t441), @tactics.ap_thm_tac), @tactics.ap_term_tac), t445), t446), t449), t450), @tactics.disch_tac), t451), t452), t453), t454), t462), t463), t464), t465), t466), t467), @tactics.conj_tac), t478), t479), t480), t481), t482), t483), t484), t485)
  thm_store.set("POLYLOG_DERIVATIVE", @tactics.prove(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ x : Real, !(a == 0) && !(b == 0) && abs(x) < real_of_num(1) → diffl((x : Real) => suminf((n : Num) => pow(x, a * n + b) / real_of_num(a * n + b)), pow(x, b - 1) / (real_of_num(1) - pow(x, a)), x)"), t486))
}

///|
/// POLYLOG_THM
fn step_5() -> Unit raise {
  let t824 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t825 = @tactics.then_tac(@tactics.match_mp_tac(@transc.thm("ATN_LT_PI4_POS")), t824)
  let t823 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t822 = @tactics.match_mp_tac(@transc.thm("ATN_MONO_LT"))
  let t826 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.subst1_tac(@equal.sym(@transc.thm("ATN_0"))), t822), t823), t825])
  let t821 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) && x < (p4 : Real) → -(real_of_num(2) * p4) < real_of_num(2) * p4 - x && real_of_num(2) * p4 - x < real_of_num(2) * p4")))
  let t820 = @simp.rewrite_tac(@list.List([@transc.thm("PI2_PI4")]))
  let t819 = @tactics.match_mp_tac(@transc.thm("TAN_ATN"))
  let t818 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (d : Real) - (c : Real) → a == (b : Real) → b + c == d")))
  let t817 = @simp.rewrite_tac(@list.List([@real.thm("REAL_DIV_1")]))
  let t813 = @term_syntax.parse_term("atn")
  let t816 = @tactics.disch_then(fn(x815 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x810 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s811 = @tactics.mp_tac(x810)
      fn(x812 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s811(x812)
      }
    })(((x814 : @kernel.Thm) => @equal.ap_term(t813, x814))(x815))
  })
  let t809 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t808 = @simp.rewrite_tac(@list.List([@transc.thm("ATN_TAN")]))
  let t807 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("atn(real_of_num(1) / real_of_num(2))"), @transc.thm("TAN_COT")))
  let t806 = @simp.simp_tac(@list.List([@equal.gsym(@real.thm("REAL_EQ_RDIV_EQ")), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t805 = @simp.once_rewrite_tac(@list.List([@realax.thm("REAL_MUL_SYM")]))
  let t804 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_LID")]))
  let t803 = @tactics.match_mp_tac(@theorems.thm("EQ_IMP"))
  let t802 = @simp.asm_rewrite_tac(@list.List([]))
  let t799 = @drule.match_mp(@analysis.thm("SUMMABLE_SUM"))
  let t801 = @tactics.disch_then(fn(x800 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x796 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s797 = @tactics.mp_tac(x796)
      fn(x798 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s797(x798)
      }
    })(t799(x800))
  })
  let t794 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t793 = @tactics.match_mp_tac(@analysis.thm("GP"))
  let t792 = @tactics.match_mp_tac(@analysis.thm("SER_CMUL"))
  let t791 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @equal.gsym(@real.thm("REAL_POW_INV"))]))
  let t790 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(8) / (real_of_num(1) - inv(real_of_num(16)))"))
  let t789 = @simp.rewrite_tac(@list.List([@analysis.thm("summable")]))
  let t787 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE")]))
  let t786 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t785 = @tactics.match_mp_tac(@real.thm("REAL_LE_INV2"))
  let t784 = @tactics.repeat_tac(@tactics.conj_tac)
  let t783 = @tactics.subst1_tac(@equal.sym(@real.thm("REAL_INV_1")))
  let t782 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV"), @calc_int.thm("REAL_ABS_NUM")]))
  let t781 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("abs((v : Real)) <= real_of_num(1) && abs((w : Real)) <= real_of_num(1) && abs((x : Real)) <= real_of_num(1) && abs((y : Real)) <= real_of_num(1) → abs(real_of_num(4) * v - real_of_num(2) * w - real_of_num(1) * x - real_of_num(1) * y) <= real_of_num(8)")))
  let t780 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_INV"), @real.thm("REAL_ABS_POW"), @calc_int.thm("REAL_ABS_NUM"), @analysis.thm("REAL_LE_REFL")]))
  let t779 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t778 = @tactics.match_mp_tac(@real.thm("REAL_LE_MUL2"))
  let t777 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t776 = @simp.gen_rewrite_tac(fn(x773 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s774 = @equal.land_conv(x773)
    fn(x775 : @kernel.Term) -> @kernel.Thm raise {
      s774(x775)
    }
  }, @list.List([@realax.thm("REAL_MUL_SYM")]))
  let t772 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL"), @equal.gsym(@real.thm("REAL_ABS_POW")), @calc_int.thm("REAL_ABS_NUM")]))
  let t771 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t788 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t771), @tactics.disch_tac), t772), t776), t777), t778), t779), t780), t781), t782), t783), t784), t785), t786), t787), @int.arith_tac), @tactics.all_tac])
  let t770 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) => real_of_num(8) / pow(real_of_num(16), n)"))
  let t795 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.thm("SER_COMPAR")), t770), @tactics.conj_tac), t788), t789), t790), t791), t792), t793), t794), @tactics.all_tac])
  let t769 = @tactics.subgoal_then(@term_syntax.parse_term("summable((n : Num) => inv(pow(real_of_num(16), n)) * (real_of_num(4) / real_of_num(8 * n + 1) - real_of_num(2) / real_of_num(8 * n + 4) - real_of_num(1) / real_of_num(8 * n + 5) - real_of_num(1) / real_of_num(8 * n + 6)))"), fn(x766 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s767 = @tactics.mp_tac(x766)
    fn(x768 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s767(x768)
    }
  })
  let t765 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_SUB_0")]))
  let t764 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t763 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("REAL_SUB_LDISTRIB"))]))
  let t761 = @term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == b * (a * c)")
  let t762 = @simp.once_rewrite_tac(@list.List([@theorems.ac(@real.thm("REAL_MUL_AC"))(t761)]))
  let t760 = @simp.rewrite_tac(@list.List([@real.thm("REAL_INV_MUL")]))
  let t759 = @simp.once_rewrite_tac(@list.List([@arith.thm("ADD_SYM")]))
  let t758 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t757 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t755 = @simp.simp_tac(@list.List([@real.thm("SQRT_POW_2"), @analysis.thm("REAL_POS")]))
  let t756 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_INV"), @realax.thm("real_div"), @realax.thm("REAL_MUL_LID")])), @tactics.ap_term_tac), t755), @tactics.all_tac])
  let t754 = @tactics.subgoal_then(@term_syntax.parse_term("pow(inv(sqrt(real_of_num(2))), 2) == real_of_num(1) / real_of_num(2)"), fn(x751 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s752 = @tactics.subst1_tac(x751)
    fn(x753 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s752(x753)
    }
  })
  let t750 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_POW"), @calc_num.thm("ARITH")])), @tactics.all_tac])
  let t749 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, pow(x, 4) == pow(pow(x, 2), 2)"), fn(x747 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_8 = x747
    @simp.rewrite_tac(@list.List([th_8]))
  })
  let t746 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_POW"), @calc_num.thm("ARITH")])), @tactics.all_tac])
  let t745 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, pow(x, 6) == pow(pow(x, 2), 3)"), fn(x743 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_7 = x743
    @simp.rewrite_tac(@list.List([th_7]))
  })
  let t742 = @simp.simp_tac(@list.List([@analysis.thm("REAL_MUL_RINV"), @analysis.thm("REAL_LT_IMP_NZ"), @real.thm("SQRT_POS_LT"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH_LT"), @calc_num.thm("ARITH_LE")]))
  let t741 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((s : Real) * ((i : Real) * (b : Real))) - (c : Real) - (d : Real) * (s * (i * (e : Real) * (f : Real))) - (g : Real) == s * i * (a * b) - c - s * i * (d * (e * f)) - g"))]))
  let t740 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_1")]))
  let t739 = @list.List([@simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct2(@realax.thm("real_pow"))), @calc_num.thm("ARITH")])), @tactics.all_tac])
  let t738 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, pow(x, 5) == x * pow(x, 4)"), fn(x736 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_6 = x736
    @simp.rewrite_tac(@list.List([th_6]))
  })
  let t734 = @equal.gsym(@real.thm("REAL_INV_MUL"))
  let t735 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC")), t734]))
  let t732 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_LID")]))
  let t731 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_INV"))]))
  let t730 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t728 = @simp.simp_tac(@list.List([@real.thm("SQRT_POW_2"), @analysis.thm("REAL_POS")]))
  let t729 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_INV"), @realax.thm("real_div"), @realax.thm("REAL_MUL_LID")])), @tactics.ap_term_tac), t728), @tactics.all_tac])
  let t727 = @tactics.subgoal_then(@term_syntax.parse_term("pow(inv(sqrt(real_of_num(2))), 2) == real_of_num(1) / real_of_num(2)"), fn(x724 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s725 = @tactics.subst1_tac(x724)
    fn(x726 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s725(x726)
    }
  })
  let t723 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_POW"))]))
  let t733 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.subst1_tac(@equal.sym(@calc_num.num_reduce_conv(@term_syntax.parse_term("2 * 4")))), t723), t727), t729), t730), t731), t732), @tactics.all_tac])
  let t722 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, pow(inv(sqrt(real_of_num(2))), 8 * n) == inv(pow(real_of_num(16), n))"), fn(x720 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_5 = x720
    @simp.rewrite_tac(@list.List([th_5]))
  })
  let t719 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @realax.thm("real_div"), @realax.thm("REAL_MUL_ASSOC")]))
  let t718 = @simp.once_rewrite_tac(@list.List([@arith.thm("ADD_SYM")]))
  let t717 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_ADD_LDISTRIB"))]))
  let t716 = @simp.rewrite_tac(@list.List([@transc.thm("LN_1"), @realax.thm("REAL_ADD_LID")]))
  let t715 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t713 = @equal.gsym(@transc.thm("LN_MUL"))
  let t714 = @simp.simp_tac(@list.List([@equal.gsym(@transc.thm("LN_DIV")), t713, @real.thm("REAL_LT_DIV"), @real.thm("REAL_LT_MUL"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH_LE"), @calc_num.thm("ARITH_LT")]))
  let t712 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(l1 : Real) + ((l2 : Real) + ((a : Real) + ((y : Real) - (l3 : Real)))) == l1 + (l2 - l3) + (a + y)"))]))
  let t711 = @simp.rewrite_tac(@list.List([@transc.thm("ATN_0"), @analysis.thm("REAL_MUL_RZERO"), @realax.thm("REAL_ADD_LID")]))
  let t709 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t707 = @simp.simp_tac(@list.List([@real.thm("SQRT_POW_2"), @analysis.thm("REAL_POS")]))
  let t708 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_INV"), @realax.thm("real_div"), @realax.thm("REAL_MUL_LID")])), @tactics.ap_term_tac), t707), @tactics.all_tac])
  let t706 = @tactics.subgoal_then(@term_syntax.parse_term("pow(inv(sqrt(real_of_num(2))), 2) == real_of_num(1) / real_of_num(2)"), fn(x703 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s704 = @tactics.subst1_tac(x703)
    fn(x705 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s704(x705)
    }
  })
  let t702 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t701 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) - real_of_num(1)) * (x + real_of_num(1)) == x * x - real_of_num(1)"))]))
  let t700 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_POW_MUL"))]))
  let t698 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t697 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LE"))
  let t696 = @simp.simp_tac(@list.List([@equal.gsym(@real.thm("SQRT_INV")), @analysis.thm("REAL_POS")]))
  let t694 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t695 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("POW_2_SQRT"), @real.thm("REAL_LE_DIV"), @analysis.thm("REAL_POS")])), t694)])
  let t693 = @tactics.exists_tac(@term_syntax.parse_term("sqrt(pow(real_of_num(4) / real_of_num(5), 2))"))
  let t692 = @tactics.match_mp_tac(@realarith.thm("REAL_LET_TRANS"))
  let t691 = @simp.simp_tac(@list.List([@real.thm("REAL_LT_INV_EQ"), @real.thm("SQRT_POS_LT"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")]))
  let t690 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) && x < real_of_num(1) → !(x - real_of_num(1) == real_of_num(0)) && !(x + real_of_num(1) == real_of_num(0))")))
  let t689 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2"), @analysis.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_ENTIRE")]))
  let t699 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (x : Real)) == (real_of_num(0) <= x && !(x == real_of_num(0)))"))])), t689), t690), t691), t692), t693), @tactics.conj_tac), t695), t696), t697), t698), @tactics.all_tac])
  let t688 = @tactics.subgoal_then(@term_syntax.parse_term("real_of_num(0) < pow(inv(sqrt(real_of_num(2))) - real_of_num(1), 2) && real_of_num(0) < pow(inv(sqrt(real_of_num(2))) + real_of_num(1), 2)"), fn(x686 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_4 = x686
    @simp.simp_tac(@list.List([@equal.gsym(@transc.thm("LN_MUL")), th_4]))
  })
  let t710 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_ASSOC")]))), @tactics.ap_thm_tac), @tactics.ap_term_tac), t688), t699), t700), t701), t702), t706), t708), t709), @tactics.all_tac])
  let t685 = @tactics.subgoal_then(@term_syntax.parse_term("∀ other : Real, ln(pow(inv(sqrt(real_of_num(2))) - real_of_num(1), 2)) + (ln(pow(inv(sqrt(real_of_num(2))) + real_of_num(1), 2)) + other) == ln(real_of_num(1) / real_of_num(4)) + other"), fn(x683 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_3 = x683
    @simp.once_rewrite_tac(@list.List([th_3]))
  })
  let t682 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t680 = @simp.simp_tac(@list.List([@real.thm("SQRT_POW_2"), @analysis.thm("REAL_POS")]))
  let t681 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_INV"), @realax.thm("real_div"), @realax.thm("REAL_MUL_LID")])), @tactics.ap_term_tac), t680), @tactics.all_tac])
  let t679 = @tactics.subgoal_then(@term_syntax.parse_term("pow(inv(sqrt(real_of_num(2))), 2) == real_of_num(1) / real_of_num(2)"), fn(x676 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s677 = @tactics.subst1_tac(x676)
    fn(x678 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s677(x678)
    }
  })
  let t675 = @list.List([@simp.rewrite_tac(@list.List([@real.thm("REAL_POW_POW"), @calc_num.thm("ARITH")])), @tactics.all_tac])
  let t674 = @tactics.subgoal_then(@term_syntax.parse_term("pow(inv(sqrt(real_of_num(2))), 4) == pow(pow(inv(sqrt(real_of_num(2))), 2), 2)"), fn(x671 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s672 = @tactics.subst1_tac(x671)
    fn(x673 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s672(x673)
    }
  })
  let t670 = @simp.simp_tac(@list.List([@realax.thm("REAL_MUL_LINV"), @analysis.thm("REAL_LT_IMP_NZ"), @real.thm("REAL_LT_INV_EQ"), @real.thm("SQRT_POS_LT"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH_LE"), @calc_num.thm("ARITH_LT")]))
  let t669 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_MUL_RZERO"), @realax.thm("REAL_ADD_LID"), @analysis.thm("REAL_SUB_REFL")]))
  let t667 = @simp.rewrite_tac(@list.List([@analysis.thm("sum")]))
  let t665 = @term_syntax.parse_term("0")
  let t666 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num) => real_of_num(0)"), t665]), @analysis.thm("SER_0")))
  let t668 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@equal.gsym(@analysis.thm("SUM_UNIQ"))), t666), t667), @tactics.all_tac])
  let t664 = @tactics.subgoal_then(@term_syntax.parse_term("suminf((n : Num) => real_of_num(0)) == real_of_num(0)"), fn(x661 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s662 = @tactics.subst1_tac(x661)
    fn(x663 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s662(x663)
    }
  })
  let t660 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) + (a * -b + (c : Real)) == c"))]))
  let t659 = @simp.rewrite_tac(@list.List([@real.thm("REAL_DIV_1"), @transc.thm("LN_1"), @transc.thm("ATN_1"), @transc.thm("ATN_NEG"), @transc.thm("ATN_0")]))
  let t658 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t657 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div")), @realax.thm("REAL_ADD_LID"), @calc_int.thm("REAL_ADD_RID")]))
  let t656 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @analysis.thm("REAL_MUL_LZERO"), @analysis.thm("REAL_MUL_RZERO")]))
  let t654 = @int.arith_rule(@term_syntax.parse_term("!((b : Num) == 0) → !((a : Num) + b == 0)"))
  let t655 = @simp.simp_tac(@list.List([@bool.eq_imp_rule(@bool.spec_all(@real.thm("REAL_POW_EQ_0"))).1, t654, @calc_num.thm("ARITH_EQ")]))
  let t652 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_SUB_REFL")]))
  let t649 = @drule.match_mp(@analysis.thm("DIFF_SUB"))
  let t651 = @tactics.disch_then(fn(x650 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x646 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s647 = @tactics.mp_tac(x646)
      fn(x648 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s647(x648)
      }
    })(t649(x650))
  })
  let t645 = @simp.once_rewrite_tac(@list.List([@theorems.thm("IMP_IMP")]))
  let t644 = @tactics.disch_then(fn(x638 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x638
    let t643 = @tactics.ante_res_then(fn(x640 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s641 = @tactics.mp_tac(x640)
      fn(x642 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s641(x642)
      }
    })(th_2)
    @tactics.then_tac(@tactics.mp_tac(@drule.match_mp(thm_store.get("MAGIC_DERIVATIVE"))(th_2)), t643)
  })
  let t636 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t635 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LE"))
  let t633 = @tactics.conv_tac(@calc_rat.real_rat_reduce_conv)
  let t634 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("POW_2_SQRT"), @real.thm("REAL_LE_DIV"), @analysis.thm("REAL_POS")])), t633), @tactics.all_tac])
  let t632 = @tactics.exists_tac(@term_syntax.parse_term("sqrt(pow(real_of_num(5) / real_of_num(4), 2))"))
  let t631 = @tactics.match_mp_tac(@analysis.thm("REAL_LTE_TRANS"))
  let t630 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LT_01")]))
  let t629 = @tactics.match_mp_tac(@real.thm("REAL_LT_INV2"))
  let t628 = @tactics.subst1_tac(@equal.sym(@calc_rat.real_rat_reduce_conv(@term_syntax.parse_term("inv(real_of_num(1))"))))
  let t627 = @simp.asm_rewrite_tac(@list.List([]))
  let t626 = @tactics.exists_tac(@term_syntax.parse_term("inv(sqrt(real_of_num(2)))"))
  let t637 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ a : Real, real_of_num(0) <= (x : Real) && x <= a && a < real_of_num(1) → abs(x) < real_of_num(1)"))), t626), t627), t628), t629), t630), t631), t632), @tactics.conj_tac), t634), t635), t636), @tactics.all_tac])
  let t625 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real)) < real_of_num(1)"), fn(x622 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s623 = @tactics.mp_tac(x622)
    fn(x624 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s623(x624)
    }
  })
  let t621 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t653 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([@real.thm("SQRT_POS_LT"), @real.thm("REAL_LT_INV_EQ"), @real.thm("REAL_OF_NUM_LT"), @calc_num.thm("ARITH")])), t621), @tactics.strip_tac), t625), t637), t644), t645), t651), t652), @tactics.all_tac])
  let t604 = @term_syntax.parse_term("inv(sqrt(real_of_num(2)))")
  let t605 = @list.List([@term_syntax.parse_term("real_of_num(0)"), t604])
  let t608 = @tactics.disch_then(fn(x607 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x601 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s602 = @tactics.mp_tac(x601)
      fn(x603 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s602(x603)
      }
    })(((x606 : @kernel.Thm) => @bool.specl(t605, x606))(x607))
  })
  let t600 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) => suminf((n : Num) => real_of_num(4) * (sqrt(real_of_num(2)) * (pow(x, 8 * n + 1) / real_of_num(8 * n + 1))) - real_of_num(8) * (pow(x, 8 * n + 4) / real_of_num(8 * n + 4)) - real_of_num(4) * (sqrt(real_of_num(2)) * (pow(x, 8 * n + 5) / real_of_num(8 * n + 5))) - real_of_num(8) * (pow(x, 8 * n + 6) / real_of_num(8 * n + 6))) - (ln(pow(x - real_of_num(1), 2)) + (ln(pow(x + real_of_num(1), 2)) + (ln((pow(x, 2) + (x * sqrt(real_of_num(2)) + real_of_num(1))) / (pow(x, 2) - x * sqrt(real_of_num(2)) + real_of_num(1))) + (real_of_num(2) * atn(x * sqrt(real_of_num(2)) + real_of_num(1)) + (real_of_num(2) * atn(x * sqrt(real_of_num(2)) - real_of_num(1)) + (real_of_num(2) * atn(pow(x, 2)) - ln(pow(x, 4) + real_of_num(1))))))))"), @analysis.thm("DIFF_ISCONST_END_SIMPLE")))
  let t598 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t597 = @simp.asm_rewrite_tac(@list.List([]))
  let t596 = @tactics.match_mp_tac(thm_store.get("POLYLOG_CONVERGES"))
  let t595 = @tactics.match_mp_tac(@analysis.thm("SUMMABLE_SUM"))
  let t594 = @tactics.match_mp_tac(@analysis.thm("SER_CMUL"))
  let t593 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@analysis.thm("SER_SUB")), @tactics.conj_tac))
  let t592 = @tactics.match_mp_tac(@equal.gsym(@analysis.thm("SUM_UNIQ")))
  let t591 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Real)"))
  let t590 = @tactics.subgoal_then(@term_syntax.parse_term("∀ z : Real, abs(z) < real_of_num(1) → suminf((n : Num) => real_of_num(4) * sqrt(real_of_num(2)) * (pow(z, 8 * n + 1) / real_of_num(8 * n + 1)) - real_of_num(8) * (pow(z, 8 * n + 4) / real_of_num(8 * n + 4)) - real_of_num(4) * sqrt(real_of_num(2)) * (pow(z, 8 * n + 5) / real_of_num(8 * n + 5)) - real_of_num(8) * (pow(z, 8 * n + 6) / real_of_num(8 * n + 6))) == real_of_num(4) * sqrt(real_of_num(2)) * suminf((n : Num) => pow(z, 8 * n + 1) / real_of_num(8 * n + 1)) - real_of_num(8) * suminf((n : Num) => pow(z, 8 * n + 4) / real_of_num(8 * n + 4)) - real_of_num(4) * sqrt(real_of_num(2)) * suminf((n : Num) => pow(z, 8 * n + 5) / real_of_num(8 * n + 5)) - real_of_num(8) * suminf((n : Num) => pow(z, 8 * n + 6) / real_of_num(8 * n + 6))"), fn(x588 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x588
    @simp.asm_simp_tac(@list.List([th]))
  })
  let t587 = @list.List([@tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("abs((h : Real)) < real_of_num(1) - abs((x : Real))")), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t586 = @tactics.subgoal_then(@term_syntax.parse_term("abs((x : Real) + (h : Real)) < real_of_num(1)"), fn(x583 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s584 = @tactics.assume_tac(x583)
    fn(x585 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s584(x585)
    }
  })
  let t582 = @simp.asm_rewrite_tac(@list.List([]))
  let t581 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (a' : Real) && real_of_num(0) < (b : Real) → abs(a - a') < b")))
  let t580 = @tactics.x_gen_tac(@term_syntax.parse_term("(h : Real)"))
  let t579 = @simp.asm_rewrite_tac(@list.List([@analysis.thm("REAL_SUB_LT"), @analysis.thm("REAL_SUB_RZERO")]))
  let t578 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1) - abs((x : Real))"))
  let t577 = @tactics.x_gen_tac(@term_syntax.parse_term("(e : Real)"))
  let t576 = @simp.rewrite_tac(@list.List([@analysis.thm("LIM")]))
  let t575 = @tactics.match_mp_tac(@simp.once_rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(@analysis.thm("LIM_TRANSFORM")))
  let t574 = @simp.rewrite_tac(@list.List([@analysis.thm("diffl")]))
  let t573 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC"), @analysis.thm("REAL_MUL_RID")]))
  let t572 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("real_div"))]))
  let t571 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t570 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) - ((b : Real) + ((c : Real) + (d : Real))) == a - b - c - d"))]))
  let t568 = @equal.gsym(@analysis.thm("REAL_SUB_RDISTRIB"))
  let t569 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @realax.thm("REAL_MUL_ASSOC"), @equal.gsym(@real.thm("REAL_ADD_RDISTRIB")), t568]))
  let t565 = @drule.match_mp(@analysis.thm("DIFF_SUB"))
  let t567 = @tactics.disch_then(fn(x566 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x562 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s563 = @tactics.mp_tac(x562)
      fn(x564 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s563(x564)
      }
    })(t565(x566))
  })
  let t561 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b && a → c)"))]))
  let t558 = @drule.match_mp(@analysis.thm("DIFF_ADD"))
  let t560 = @tactics.disch_then(fn(x559 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x555 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s556 = @tactics.mp_tac(x555)
      fn(x557 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s556(x557)
      }
    })(t558(x559))
  })
  let t554 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b && a → c)"))]))
  let t551 = @drule.match_mp(@analysis.thm("DIFF_ADD"))
  let t553 = @tactics.disch_then(fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x548 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s549 = @tactics.mp_tac(x548)
      fn(x550 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s549(x550)
      }
    })(t551(x552))
  })
  let t547 = @simp.once_rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) → (c : Bool)) == (b && a → c)"))]))
  let t546 = @simp.rewrite_tac(@list.List([]))
  let t543 = @drule.match_mp(@analysis.thm("DIFF_CMUL"))
  let t540 = @term_syntax.parse_term("real_of_num(8)")
  let t545 = @tactics.disch_then(fn(x544 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x542 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x537 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s538 = @tactics.mp_tac(x537)
        fn(x539 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s538(x539)
        }
      })(((x541 : @kernel.Thm) => @bool.spec(t540, x541))(x542))
    })(t543(x544))
  })
  let t536 = @simp.asm_rewrite_tac(@list.List([]))
  let t535 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t532 = @term_syntax.parse_term("(x : Real)")
  let t533 = @term_syntax.parse_term("6")
  let t534 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("8"), t533, t532]), thm_store.get("POLYLOG_DERIVATIVE")))
  let t529 = @drule.match_mp(@analysis.thm("DIFF_CMUL"))
  let t526 = @term_syntax.parse_term("real_of_num(4) * sqrt(real_of_num(2))")
  let t531 = @tactics.disch_then(fn(x530 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x528 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x523 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s524 = @tactics.mp_tac(x523)
        fn(x525 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s524(x525)
        }
      })(((x527 : @kernel.Thm) => @bool.spec(t526, x527))(x528))
    })(t529(x530))
  })
  let t522 = @simp.asm_rewrite_tac(@list.List([]))
  let t521 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t518 = @term_syntax.parse_term("(x : Real)")
  let t519 = @term_syntax.parse_term("5")
  let t520 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("8"), t519, t518]), thm_store.get("POLYLOG_DERIVATIVE")))
  let t515 = @drule.match_mp(@analysis.thm("DIFF_CMUL"))
  let t512 = @term_syntax.parse_term("real_of_num(8)")
  let t517 = @tactics.disch_then(fn(x516 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x514 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x509 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s510 = @tactics.mp_tac(x509)
        fn(x511 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s510(x511)
        }
      })(((x513 : @kernel.Thm) => @bool.spec(t512, x513))(x514))
    })(t515(x516))
  })
  let t508 = @simp.asm_rewrite_tac(@list.List([]))
  let t507 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t504 = @term_syntax.parse_term("(x : Real)")
  let t505 = @term_syntax.parse_term("4")
  let t506 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("8"), t505, t504]), thm_store.get("POLYLOG_DERIVATIVE")))
  let t501 = @drule.match_mp(@analysis.thm("DIFF_CMUL"))
  let t498 = @term_syntax.parse_term("real_of_num(4) * sqrt(real_of_num(2))")
  let t503 = @tactics.disch_then(fn(x502 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x500 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x495 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s496 = @tactics.mp_tac(x495)
        fn(x497 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s496(x497)
        }
      })(((x499 : @kernel.Thm) => @bool.spec(t498, x499))(x500))
    })(t501(x502))
  })
  let t494 = @simp.asm_rewrite_tac(@list.List([@realax.thm("real_pow")]))
  let t493 = @tactics.conv_tac(@calc_num.num_reduce_conv)
  let t490 = @term_syntax.parse_term("(x : Real)")
  let t491 = @term_syntax.parse_term("1")
  let t492 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("8"), t491, t490]), thm_store.get("POLYLOG_DERIVATIVE")))
  let t599 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t492), t493), t494), t503), t506), t507), t508), t517), t520), t521), t522), t531), t534), t535), t536), t545), t546), t547), t553), t554), t560), t561), t567), t569), t570), t571), t572), t573), t574), t575), t576), t577), @tactics.disch_tac), t578), t579), t580), @tactics.strip_tac), t581), t582), @tactics.ap_thm_tac), @tactics.ap_term_tac), t586), t587), t590), t591), @tactics.disch_tac), t592), t593), t594), t595), t596), t597), t598), @tactics.all_tac])
  let t827 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, abs(x) < real_of_num(1) → diffl((x : Real) => suminf((n : Num) => real_of_num(4) * (sqrt(real_of_num(2)) * (pow(x, 8 * n + 1) / real_of_num(8 * n + 1))) - real_of_num(8) * (pow(x, 8 * n + 4) / real_of_num(8 * n + 4)) - real_of_num(4) * (sqrt(real_of_num(2)) * (pow(x, 8 * n + 5) / real_of_num(8 * n + 5))) - real_of_num(8) * (pow(x, 8 * n + 6) / real_of_num(8 * n + 6))), (real_of_num(4) * sqrt(real_of_num(2)) - real_of_num(8) * pow(x, 3) - real_of_num(4) * (sqrt(real_of_num(2)) * pow(x, 4)) - real_of_num(8) * pow(x, 5)) / (real_of_num(1) - pow(x, 8)), x)"), fn(x487 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s488 = @tactics.assume_tac(x487)
    fn(x489 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s488(x489)
    }
  }), t599), t600), t608), fn(x620 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x619 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x617 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x615 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x609 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) {
            fn(x610 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
              let s611 = @tactics.subgoal_then(x609, x610)
              fn(x612 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s611(x612)
              }
            }
          })(x615)(fn(x613 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let th_1 = x613
            @simp.rewrite_tac(@list.List([th_1]))
          })
        })(((x616 : @kernel.Term) => @lib.funpow(2, @equal.lhand, x616))(x617))
      })((fn(x618 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term {
        x618.1
      })(x619))
    })(x620)(x620)
  }), t653), t655), t656), t657), t658), t659), t660), t664), t668), t669), t670), t674), t675), t679), t681), t682), t685), t710), t711), t712), t714), t715), t716), t717), t718), t719), t722), t733), t735), t738), t739), t740), t741), t742), t745), t746), t749), t750), t754), t756), t757), t758), t759), t760), t762), t763), t764), t765), @tactics.disch_tac), t769), t795), t801), t802), t803), t804), @tactics.ap_term_tac), t805), t806), t807), t808), t809), t816), t817), t818), t819), t820), t821), @tactics.conj_tac), t826)
  thm_store.set("POLYLOG_THM", @tactics.prove(@term_syntax.parse_term("sums((n : Num) => inv(pow(real_of_num(16), n)) * (real_of_num(4) / real_of_num(8 * n + 1) - real_of_num(2) / real_of_num(8 * n + 4) - real_of_num(1) / real_of_num(8 * n + 5) - real_of_num(1) / real_of_num(8 * n + 6)), pi)"), t827))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
}
