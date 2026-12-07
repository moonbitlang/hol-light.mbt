// Translated from upstream Examples/vitali.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/vitali")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// NON_MEASURABLE_SET
fn step_1() -> Unit raise {
  let t149 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t148 = @tactics.match_mp_tac(@sets.thm("FUN_IN_IMAGE"))
  let t147 = @simp.expand_tac("V")
  let t146 = @simp.asm_rewrite_tac(@list.List([]))
  let t144 = @term_syntax.parse_term("(canonize : (Real) -> Real)((x : Real))")
  let t145 = @tactics.map_every(fn(x141 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s142 = @tactics.exists_tac(x141)
    fn(x143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s142(x143)
    }
  }, @list.List([@term_syntax.parse_term("(n : Num)"), t144]))
  let t140 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE")]))
  let t139 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS_IMAGE")]))
  let t138 = @simp.once_rewrite_tac(@list.List([@sets.thm("SIMPLE_IMAGE_GEN")]))
  let t137 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(n : Num)"))(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x133 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s134 = @tactics.assume_tac(x133)
      fn(x135 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s134(x135)
      }
    })(@equal.sym(x136))
  }))
  let t132 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_UNIV")]))
  let t131 = @simp.gen_rewrite_tac(fn(x128 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s129 = @equal.land_conv(x128)
    fn(x130 : @kernel.Term) -> @kernel.Thm raise {
      s129(x130)
    }
  }, @list.List([@equal.gsym(@sets.thm("IN"))]))
  let t127 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s122 = @tactics.assume_tac(x121)
    fn(x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s122(x123)
    }
  }, fn(x124 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s125 = @tactics.mp_tac(x124)
    fn(x126 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s125(x126)
    }
  })))
  let t120 = @simp.asm_rewrite_tac(@list.List([]))
  let t119 = @simp.expand_tac("equiv")
  let t118 = @list.List([@meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LT_IMP_LE")])), @tactics.all_tac])
  let t117 = @tactics.subgoal_then(@term_syntax.parse_term("(equiv : (Real, Real) -> Bool)((x : Real), (canonize : (Real) -> Real)(x))"), fn(x114 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s115 = @tactics.mp_tac(x114)
    fn(x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s115(x116)
    }
  })
  let t113 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t112 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")]))
  let t111 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ_ALT")]))(@realanalysis.thm("REAL_NEGLIGIBLE_SUBSET")))
  let t110 = @simp.rewrite_tac(@list.List([@class.thm("CONTRAPOS_THM")]))
  let t109 = @list.List([@tactics.then_tac(@simp.simp_tac(@list.List([@equal.gsym(@realanalysis.thm("REAL_MEASURABLE_REAL_MEASURE_EQ_0")), @realanalysis.thm("REAL_MEASURABLE_REAL_INTERVAL"), @realanalysis.thm("REAL_MEASURE_REAL_INTERVAL")])), @calc_rat.real_arith_tac), @tactics.all_tac])
  let t108 = @tactics.subgoal_then(@term_syntax.parse_term("!real_negligible(real_interval((real_of_num(0), real_of_num(1))))"), fn(x105 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s106 = @tactics.mp_tac(x105)
    fn(x107 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s106(x107)
    }
  })
  let t104 = @list.List([@simp.asm_simp_tac(@list.List([@realanalysis.thm("REAL_NEGLIGIBLE_TRANSLATION")])), @tactics.all_tac])
  let t103 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(n : Num) => IMAGE((x : Real) => (r : (Num) -> Real)(n) + x, (V : (Real) -> Bool))"), @realanalysis.thm("REAL_NEGLIGIBLE_COUNTABLE_UNIONS")))
  let t101 = @meson.meson_tac(@list.List([@floor.thm("RATIONAL_NUM")]))
  let t100 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @sets.thm("EMPTY")]))
  let t99 = @simp.rewrite_tac(@list.List([@misc.thm("COUNTABLE_RATIONAL")]))
  let t102 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@card.thm("COUNTABLE_AS_IMAGE")), t99), t100), t101), @tactics.all_tac])
  let t98 = @tactics.subgoal_then(@term_syntax.parse_term("∃ r : (Num) -> Real, rational == IMAGE(r, UNIV)"), @tactics.strip_assume_tac)
  let t150 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realanalysis.thm("HAS_REAL_MEASURE_0")])), @tactics.disch_tac), t98), t102), t103), @tactics.ants_tac), t104), t108), t109), t110), t111), t112), t113), @tactics.strip_tac), t117), t118), t119), t120), t127), t131), t132), t137), t138), t139), t140), t145), t146), @tactics.conj_tac), @list.List([@calc_rat.real_arith_tac, @tactics.all_tac])), t147), t148), t149), @calc_rat.asm_real_arith_tac)
  let t97 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_SUB_0")]))
  let t96 = @class.asm_cases_tac(@term_syntax.parse_term("(q : Real) == real_of_num(0)"))
  let t95 = @simp.rewrite_tac(@list.List([@class.thm("NOT_IMP")]))
  let t91 = @term_syntax.parse_term("(q : Real)")
  let t94 = @tactics.disch_then(fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s89 = @tactics.mp_tac(x88)
      fn(x90 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s89(x90)
      }
    })(((x92 : @kernel.Thm) => @bool.spec(t91, x92))(x93))
  })
  let t87 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL"), @sets.thm("IN_ELIM_THM")]))
  let t86 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Real)"))
  let t85 = @simp.asm_rewrite_tac(@list.List([@misc.thm("REAL_HALF"), @theorems.thm("LEFT_IMP_EXISTS_THM")]))
  let t83 = @term_syntax.parse_term("(d : Real) / real_of_num(2)")
  let t84 = @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(d : Real) / real_of_num(2)"), t83]), @floor.thm("RATIONAL_APPROXIMATION")))
  let t81 = @tactics.conjuncts_then2(fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s76 = @tactics.assume_tac(x75)
    fn(x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s76(x77)
    }
  }, fn(x78 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s79 = @tactics.mp_tac(x78)
    fn(x80 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s79(x80)
    }
  })
  let t82 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(d : Real)"))(t81))
  let t74 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(p : Bool) → p → (q : Bool)")))
  let t73 = @simp.asm_rewrite_tac(@list.List([]))
  let t151 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(V : (Real) -> Bool)"), @realanalysis.thm("REAL_STEINHAUS"))), t73), t74), t82), t84), t85), t86), @tactics.strip_tac), t87), t94), t95), @tactics.conj_tac), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t96), @list.List([@calc_rat.asm_real_arith_tac, @tactics.all_tac])), t97), t150])
  let t72 = @tactics.disch_then(@tactics.disj_cases_then2(fn(x66 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s67 = @tactics.assume_tac(x66)
    fn(x68 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s67(x68)
    }
  }, fn(x69 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s70 = @tactics.subst1_tac(x69)
    fn(x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s70(x71)
    }
  }))
  let t65 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (x : Real)) == (real_of_num(0) < x || x == real_of_num(0))"))]))
  let t62 = @drule.match_mp(@realanalysis.thm("REAL_MEASURE_POS_LE"))
  let t64 = @tactics.first_assum(fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s60 = @tactics.mp_tac(x59)
      fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s60(x61)
      }
    })(t62(x63))
  })
  let t56 = @simp.gen_rewrite_rule(fn(x55 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x55
  }, @list.List([@realanalysis.thm("HAS_REAL_MEASURE_MEASURE")]))
  let t58 = @tactics.first_assum(fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x52 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s53 = @tactics.mp_tac(x52)
      fn(x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s53(x54)
      }
    })(t56(x57))
  })
  let t50 = @tactics.asm_tac(@sets.set_tac)(@list.List([@realarith.thm("REAL_LT_IMP_LE")]))
  let t49 = @simp.rewrite_tac(@list.List([@metric.thm("REAL_BOUNDED_REAL_INTERVAL"), @sets.thm("SUBSET"), @misc.thm("IN_REAL_INTERVAL")]))
  let t48 = @tactics.exists_tac(@term_syntax.parse_term("real_interval([(real_of_num(0), real_of_num(1))])"))
  let t51 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@realanalysis.thm("REAL_BOUNDED_SUBSET")), t48), t49), t50), @tactics.disch_tac])
  let t47 = @tactics.exists_tac(@term_syntax.parse_term("(V : (Real) -> Bool)"))
  let t45 = @meson.asm_meson_tac(@list.List([]))
  let t44 = @simp.rewrite_tac(@list.List([]))
  let t43 = @simp.expand_tac("equiv")
  let t42 = @tactics.subgoal_then(@term_syntax.parse_term("(equiv : (Real, Real) -> Bool)((canonize : (Real) -> Real)((x : Real)), canonize((y : Real)))"), fn(x39 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x39
    let t41 = @meson.asm_meson_tac(@list.List([]))
    @tactics.then_tac(@tactics.mp_tac(th), t41)
  })
  let t38 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Real)"))
  let t37 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t36 = @simp.expand_tac("canonize")
  let t35 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Real)"))
  let t34 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Real)"))
  let t33 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t32 = @simp.rewrite_tac(@list.List([@theorems.thm("IMP_CONJ"), @theorems.thm("RIGHT_FORALL_IMP_THM"), @sets.thm("FORALL_IN_IMAGE")]))
  let t46 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("V"), t32), t33), t34), @tactics.strip_tac), t35), @tactics.strip_tac), @tactics.strip_tac), t36), @tactics.ap_term_tac), t37), t38), t42), t43), t44), t45), @tactics.all_tac])
  let t31 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, IN(x, (V : (Real) -> Bool)) && IN(y, V) && rational(x - y) → x == y"), fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s29 = @tactics.assume_tac(x28)
    fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s29(x30)
    }
  })
  let t26 = @meson.asm_meson_tac(@list.List([]))
  let t25 = @simp.expand_tac("canonize")
  let t27 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t25), t26), @tactics.all_tac])
  let t24 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x && x < real_of_num(1) → (equiv : (Real, Real) -> Bool)(x, (canonize : (Real) -> Real)(x))"), fn(x21 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s22 = @tactics.assume_tac(x21)
    fn(x23 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s22(x23)
    }
  })
  let t19 = @meson.meson_tac(@list.List([@floor.thm("RATIONAL_ADD"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) - (z : Real) == x - (y : Real) + (y - z)"))]))
  let t20 = @list.List([@tactics.then_tac(@simp.expand_tac("equiv"), t19), @tactics.all_tac])
  let t18 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, (equiv : (Real, Real) -> Bool)(x, y) && equiv(y, z) → equiv(x, z)"), fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s16 = @tactics.assume_tac(x15)
    fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s16(x17)
    }
  })
  let t13 = @meson.meson_tac(@list.List([@floor.thm("RATIONAL_NEG"), @realarith.thm("REAL_NEG_SUB")]))
  let t14 = @list.List([@tactics.then_tac(@simp.expand_tac("equiv"), t13), @tactics.all_tac])
  let t12 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (equiv : (Real, Real) -> Bool)(x, y) → equiv(y, x)"), fn(x9 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s10 = @tactics.assume_tac(x9)
    fn(x11 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s10(x11)
    }
  })
  let t7 = @simp.rewrite_tac(@list.List([@real.thm("REAL_SUB_REFL"), @floor.thm("RATIONAL_NUM"), @theorems.thm("CONJ_ACI")]))
  let t8 = @list.List([@tactics.then_tac(@simp.expand_tac("equiv"), t7), @tactics.all_tac])
  let t6 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : Real, (equiv : (Real, Real) -> Bool)(x, x) == (real_of_num(0) <= x && x < real_of_num(1))"), fn(x3 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4 = @tactics.assume_tac(x3)
    fn(x5 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4(x5)
    }
  })
  let t1 = @term_syntax.parse_term("(V : (Real) -> Bool) == IMAGE((canonize : (Real) -> Real), {(x : Real) | real_of_num(0) <= x && x < real_of_num(1)})")
  let t2 = @term_syntax.parse_term("(canonize : (Real) -> Real) == ((x : Real) => select((y : Real) => (equiv : (Real, Real) -> Bool)(x, y)))")
  let t152 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(equiv : (Real, Real) -> Bool) == ((x : Real) => (y : Real) => real_of_num(0) <= x && x < real_of_num(1) && real_of_num(0) <= y && y < real_of_num(1) && rational(x - y))"), t2, t1])), t6), t8), t12), t14), t18), t20), t24), t27), t31), t46), t47), @tactics.conj_tac), t51), t58), t64), t65), t72), t151)
  thm_store.set("NON_MEASURABLE_SET", @tactics.prove(@term_syntax.parse_term("∃ s : (Real) -> Bool, real_bounded(s) && !real_measurable(s)"), t152))
}

///|
fn load_steps() -> Unit raise {
  step_1()
}
