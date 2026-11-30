// Translated from upstream Rqe/poly_ext.ml; edit this file directly.

///|
/// poly_tm
fn step_1() -> Unit raise {
  poly_tm_c.set(@term_syntax.parse_term("poly"))
}

///|
let poly_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("poly_tm")

///|
/// `poly_tm`
pub fn poly_tm() -> @kernel.Term {
  poly_tm_c.get()
}

///|
/// `dest_poly`
pub fn dest_poly(x1 : @kernel.Term) -> ((@kernel.Term, @kernel.Term)) raise {
  let tm = x1
  match @ind_defs.strip_ncomb(2L)(tm) {
    (poly, More(l, tail=More(var_, tail=Empty))) => {
      if !((poly == poly_tm())) {
        raise Failure("dest_poly: not a poly")
      } else {
        (l, var_)
      }
    }
    _ => raise @lib.MatchFailure("tscript.ml:4")
  }
}

///|
/// `is_poly`
pub fn is_poly(x2 : @kernel.Term) -> Bool raise {
  let tm = x2
  let t3 = @term_syntax.parse_term("poly")
  (@basics.strip_comb(tm).0 == t3)
}

///|
/// polyvar
fn step_2() -> Unit raise {
  let dummy_tm = @term_syntax.parse_term("real_of_num(1)")
  polyvar_c.set(fn(x4 : @kernel.Term) -> @kernel.Term raise {
    let tm = x4
    if @calc_int.is_ratconst(tm) {
      dummy_tm
    } else {
      @equal.lhand(@kernel.rand(tm))
    }
  })
}

///|
let polyvar_c : @lib.Cell[(@kernel.Term) -> @kernel.Term raise] = @lib.Cell::new("polyvar")

///|
/// `polyvar`
pub fn polyvar(x : @kernel.Term) -> @kernel.Term raise {
  (polyvar_c.get())(x)
}

///|
/// `is_constant`
pub fn is_constant(x5 : @list.List[@kernel.Term], x6 : @kernel.Term) -> Bool raise {
  let vars = x5
  let p = x6
  if !@list.List::is_empty(vars) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:31:2")
  }
  try {
    let (l, r) = @rqe_real.dest_plus(p)
    let (x, r2) = @rqe_real.dest_mult(r)
    if (x == @lib.hd(vars)) {
      false
    } else {
      true
    }
  } catch {
    _ => {
      if (p == @lib.hd(vars)) {
        false
      } else {
        true
      }
    }
  }
}

///|
/// POLY
fn step_3() -> Unit raise {
  let t7 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@poly.poly()])), @calc_rat.real_arith_tac)
  poly_c.set(@tactics.prove(@term_syntax.parse_term("poly(NIL, (x : Real)) == real_of_num(0) && poly([(__c__ : Real)], x) == __c__ && poly(CONS((__h__ : Real), (__t__ : List[Real])), x) == __h__ + x * poly(__t__, x)"), t7))
}

///|
let poly_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY")

///|
/// `POLY`
pub fn poly() -> @kernel.Thm {
  poly_c.get()
}

///|
/// `POLY_ENLIST_CONV`
pub fn poly_enlist_conv(x8 : @list.List[@kernel.Term]) -> @equal.Conv raise {
  let vars = x8
  let lem = @bool.gen(@rqe_real.rx(), poly())
  match @lib.map(fn(x10 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let th = x10
    @simp.gen_rewrite_conv(fn(x12 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      x12
    }, @list.List([@equal.gsym(th)]))
  }, @bool.conjuncts_rule(@bool.ispec(@lib.hd(vars), lem))) {
    More(cnv_0, tail=More(cnv_1, tail=More(cnv_2, tail=Empty))) => {
      let zero_tm = @rqe_real.rzero()
      fn conv(x13 : @kernel.Term) -> @kernel.Thm raise {
        let tm = x13
        let t14 = @lib.hd(vars)
        if (polyvar(tm) == t14) {
          @equal.thenc(@lib.funpow(2, fn(x15 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s16 = @equal.rand_conv(x15)
            fn(x17 : @kernel.Term) -> @kernel.Thm raise {
              s16(x17)
            }
          }, conv), cnv_2)(tm)
        } else {
          if (tm == zero_tm) {
            cnv_0(tm)
          } else {
            cnv_1(tm)
          }
        }
      }
      conv
    }
    _ => raise @lib.MatchFailure("tscript.ml:56")
  }
}

///|
/// POLY_DELIST_CONV
fn step_4() -> Unit raise {
  poly_delist_conv_c.set(match @lib.map(fn(x18 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let th = x18
    @simp.gen_rewrite_conv(fn(x20 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      x20
    }, @list.List([th]))
  }, @bool.conjuncts_rule(poly())) {
    More(cnv_0, tail=More(cnv_1, tail=More(cnv_2, tail=Empty))) => {
      fn conv(x21 : @kernel.Term) -> @kernel.Thm raise {
        let tm = x21
        let t25 = @equal.thenc(cnv_2, @lib.funpow(2, fn(x22 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s23 = @equal.rand_conv(x22)
          fn(x24 : @kernel.Term) -> @kernel.Thm raise {
            s23(x24)
          }
        }, conv))
        @equal.orelsec(@equal.orelsec(cnv_0, cnv_1), t25)(tm)
      }
      conv
    }
    _ => raise @lib.MatchFailure("tscript.ml:94")
  })
}

///|
let poly_delist_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("POLY_DELIST_CONV")

///|
/// `POLY_DELIST_CONV`
pub fn poly_delist_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (poly_delist_conv_c.get())(x)
}

///|
/// POLY_DIFF_CLAUSES
fn step_5() -> Unit raise {
  let t26 = @simp.rewrite_tac(@list.List([@poly.poly_diff(), @lists.not_cons_nil(), @lists.hd(), @lists.tl(), @poly.poly_diff_aux()]))
  poly_diff_clauses_c.set(@tactics.prove(@term_syntax.parse_term("poly_diff(NIL) == NIL && poly_diff([(c : Real)]) == NIL && poly_diff(CONS((h : Real), (t : List[Real]))) == poly_diff_aux(1, t)"), t26))
}

///|
let poly_diff_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_CLAUSES")

///|
/// `POLY_DIFF_CLAUSES`
pub fn poly_diff_clauses() -> @kernel.Thm {
  poly_diff_clauses_c.get()
}

///|
/// POLY_DIFF_LEMMA
fn step_6() -> Unit raise {
  let t64 = @simp.rewrite_tac(@list.List([@realax.real_mul_assoc()]))
  let t62 = @drule.match_mp(@analysis.diff_add())
  let t65 = @tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x63 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x59 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s60 = @tactics.mp_tac(x59)
      fn(x61 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s60(x61)
      }
    })(t62(x63))
  }), @tactics.beta_tac), t64)
  let t56 = @simp.once_rewrite_rule(@list.List([@realax.real_mul_sym()]))
  let t58 = @tactics.disch_then(fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x53 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s54 = @tactics.match_accept_tac(x53)
      fn(x55 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s54(x55)
      }
    })(t56(x57))
  })
  let t52 = @simp.rewrite_tac(@list.List([@analysis.suc_sub1()]))
  let t51 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("SUC((n : Num))"), @analysis.diff_pow()))
  let t50 = @tactics.disch_then(@tactics.match_mp_tac)
  let t49 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : Real) => pow(x, SUC((n : Num)))"), @analysis.diff_cmul()))
  let t48 = @simp.once_rewrite_tac(@list.List([@realax.real_mul_sym()]))
  let t66 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.real_mul_assoc()])), t48), t49), @tactics.beta_tac), t50), t51), t52), t58), t65])
  let t47 = @tactics.subgoal_then(@term_syntax.parse_term("diffl((x : Real) => pow(x, SUC((n : Num))) * (h : Real), pow((x : Real), n) * (real_of_num(SUC(n)) * h), x)"), fn(x40 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x40
    @tactics.disch_then(fn(x46 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x42 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s43 = @tactics.mp_tac(x42)
        fn(x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s43(x44)
        }
      })(((x45 : @kernel.Thm) => @bool.conj(th, x45))(x46))
    })
  })
  let t35 = @term_syntax.parse_term("(x : Real)")
  let t36 = @list.List([@term_syntax.parse_term("SUC((n : Num))"), t35])
  let t39 = @tactics.pop_assum(fn(x38 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s33 = @tactics.mp_tac(x32)
      fn(x34 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s33(x34)
      }
    })(((x37 : @kernel.Thm) => @bool.specl(t36, x37))(x38))
  })
  let t30 = @bool.conjunct2(@analysis.pow())
  let t31 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@simp.once_rewrite_rule(@list.List([@realax.real_mul_sym()]))(t30))]))
  let t29 = @simp.rewrite_tac(@list.List([@analysis.real_ldistrib(), @realax.real_mul_assoc()]))
  let t27 = @term_syntax.parse_term("(x : Real)")
  let t28 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(n : Num)"), t27]))
  let t67 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@poly.poly(), @poly.poly_diff_aux(), @analysis.real_mul_rzero(), @analysis.diff_const()]))), t28), t29), t31), t39), t47), t66)
  poly_diff_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Real], ∀ n : Num, ∀ x : Real, diffl((x : Real) => pow(x, SUC(n)) * poly(l, x), pow(x, n) * poly(poly_diff_aux(SUC(n), l), x), x)"), t67))
}

///|
let poly_diff_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF_LEMMA")

///|
/// `POLY_DIFF_LEMMA`
pub fn poly_diff_lemma() -> @kernel.Thm {
  poly_diff_lemma_c.get()
}

///|
/// POLY_DIFF
fn step_7() -> Unit raise {
  let t91 = @simp.rewrite_tac(@list.List([@realax.real_add_lid()]))
  let t88 = @drule.match_mp(@analysis.diff_add())
  let t90 = @tactics.disch_then(fn(x89 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s86 = @tactics.mp_tac(x85)
      fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s86(x87)
      }
    })(t88(x89))
  })
  let t80 = @term_syntax.parse_term("(x : Real)")
  let t81 = @bool.specl(@list.List([@term_syntax.parse_term("(h : Real)"), t80]), @analysis.diff_const())
  let t84 = @tactics.disch_then(fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x77 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s78 = @tactics.mp_tac(x77)
      fn(x79 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s78(x79)
      }
    })(((x82 : @kernel.Thm) => @bool.conj(t81, x82))(x83))
  })
  let t76 = @simp.rewrite_tac(@list.List([@analysis.pow_1()]))
  let t75 = @simp.rewrite_tac(@list.List([@analysis.pow(), @realax.real_mul_lid()]))
  let t74 = @simp.rewrite_tac(@list.List([@equal.sym(@calc_num.num_conv(@term_syntax.parse_term("1")))]))
  let t71 = @term_syntax.parse_term("(x : Real)")
  let t72 = @term_syntax.parse_term("0")
  let t73 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(t : List[Real])"), t72, t71]), poly_diff_lemma()))
  let t70 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Real)")]))
  let t69 = @simp.rewrite_tac(@list.List([@poly.poly(), @analysis.diff_const()]))
  let t68 = @simp.once_rewrite_tac(@list.List([@equal.sym(@class.eta_conv(@term_syntax.parse_term("(x : Real) => poly((l : List[Real]), x)")))]))
  let t92 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([poly_diff_clauses()]))), t68), t69), t70), t73), t74), t75), t76), t84), t90), @tactics.beta_tac), t91)
  poly_diff_c.set(@tactics.prove(@term_syntax.parse_term("∀ l : List[Real], ∀ x : Real, diffl((x : Real) => poly(l, x), poly(poly_diff(l), x), x)"), t92))
}

///|
let poly_diff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POLY_DIFF")

///|
/// `POLY_DIFF`
pub fn poly_diff() -> @kernel.Thm {
  poly_diff_c.get()
}

///|
/// CANON_POLY_DIFF_CONV
fn step_8() -> Unit raise {
  let aux_conv0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x93 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x93
  }, @list.List([@bool.conjunct1(@poly.poly_diff_aux())]))
  let aux_conv1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x94 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x94
  }, @list.List([@bool.conjunct2(@poly.poly_diff_aux())]))
  let diff_conv0 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x95 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x95
  }, @lib.butlast(@bool.conjuncts_rule(poly_diff_clauses())))
  let diff_conv1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x96 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x96
  }, @list.List([@lib.last(@bool.conjuncts_rule(poly_diff_clauses()))]))
  fn poly_diff_aux_conv(x97 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x97
    @equal.orelsec(aux_conv0, @equal.thenc(aux_conv1, @equal.rand_conv(@equal.thenc(@equal.land_conv(@calc_num.num_suc_conv), poly_diff_aux_conv))))(tm)
  }
  canon_poly_diff_conv_c.set(@equal.orelsec(diff_conv0, @equal.thenc(diff_conv1, poly_diff_aux_conv)))
}

///|
let canon_poly_diff_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("CANON_POLY_DIFF_CONV")

///|
/// `CANON_POLY_DIFF_CONV`
pub fn canon_poly_diff_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (canon_poly_diff_conv_c.get())(x)
}

///|
/// `earlier`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] earlier(x98 : @list.List[TA], x99 : TA, x100 : TA) -> Bool raise {
  let l = x98
  let x = x99
  let y = x100
  match l {
    More(h, tail=t) => {
      if (h == y) {
        false
      } else {
        if (h == x) {
          true
        } else {
          earlier(t, x, y)
        }
      }
    }
    Empty => false
  }
}

///|
/// POLY_ADD_CONV
fn step_9() -> Unit raise {
  let t103 = @term_syntax.parse_term("(pol1 : Real) + ((d : Real) + (y : Real) * (q : Real)) == pol1 + d + y * q && (c : Real) + (x : Real) * (p : Real) + (pol2 : Real) == c + pol2 + x * p && c + x * p + (d + x * q) == c + d + x * (p + q) && c + x * real_of_num(0) == c")
  poly_add_conv_c.set(match (fn(x102 : @kernel.Thm) -> @list.List[(@kernel.Term) -> @kernel.Thm raise] raise {
    ((x101 : @list.List[@kernel.Thm]) => @lib.map(@simp.rewr_conv, x101))(@bool.conjuncts_rule(x102))
  })(@calc_rat.real_arith(t103)) {
    More(cnv_r, tail=More(cnv_l, tail=More(cnv_2, tail=More(cnv_0, tail=Empty)))) => {
      let t104 = @term_syntax.parse_term("real_add")
      let dest_add : (@kernel.Term) -> (@kernel.Term, @kernel.Term) raise = (x105 : @kernel.Term) => @basics.dest_binop(t104, x105)
      fn poly_add_conv_1(x106 : @list.List[@kernel.Term], x107 : @kernel.Term) -> @kernel.Thm raise {
        let vars = x106
        let tm = x107
        let (pol1, pol2) = dest_add(tm)
        let x = polyvar(pol1)
        let y = polyvar(pol2)
        if (!@kernel.is_var(x) && !@kernel.is_var(y)) {
          @calc_rat.real_rat_reduce_conv(tm)
        } else {
          if (!@kernel.is_var(y) || earlier(vars, x, y)) {
            @equal.thenc(cnv_l, @equal.land_conv((x108 : @kernel.Term) => poly_add_conv_1(vars, x108)))(tm)
          } else {
            if (!@kernel.is_var(x) || earlier(vars, y, x)) {
              @equal.thenc(cnv_r, @equal.land_conv((x109 : @kernel.Term) => poly_add_conv_1(vars, x109)))(tm)
            } else {
              let t111 = @equal.try_conv(cnv_0)
              @equal.thenc(@equal.thenc(cnv_2, @equal.comb_conv(@equal.rand_conv((x110 : @kernel.Term) => poly_add_conv_1(vars, x110)))), t111)(tm)
            }
          }
        }
      }
      fn(x112 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x113 : @kernel.Term) -> @kernel.Thm raise {
          poly_add_conv_1(x112, x113)
        }
      }
    }
    _ => raise @lib.MatchFailure("tscript.ml:199")
  })
}

///|
let poly_add_conv_c : @lib.Cell[(@list.List[@kernel.Term]) -> @equal.Conv raise] = @lib.Cell::new("POLY_ADD_CONV")

///|
/// `POLY_ADD_CONV`
pub fn poly_add_conv(x : @list.List[@kernel.Term]) -> @equal.Conv raise {
  (poly_add_conv_c.get())(x)
}

///|
/// POLY_NEG_CONV
fn step_10() -> Unit raise {
  let cnv : (@kernel.Term) -> @kernel.Thm raise = @simp.rewr_conv(@calc_rat.real_arith(@term_syntax.parse_term("-((c : Real) + (x : Real) * (p : Real)) == -c + x * -p")))
  fn poly_neg_conv_1(x114 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x114
    if @calc_int.is_ratconst(@kernel.rand(tm)) {
      @calc_rat.real_rat_neg_conv(tm)
    } else {
      @equal.thenc(cnv, @equal.comb_conv(@equal.rand_conv(poly_neg_conv_1)))(tm)
    }
  }
  poly_neg_conv_c.set(poly_neg_conv_1)
}

///|
let poly_neg_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("POLY_NEG_CONV")

///|
/// `POLY_NEG_CONV`
pub fn poly_neg_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (poly_neg_conv_c.get())(x)
}

///|
/// POLY_SUB_CONV
fn step_11() -> Unit raise {
  let cnv : (@kernel.Term) -> @kernel.Thm raise = @simp.rewr_conv(@realax.real_sub())
  poly_sub_conv_c.set(fn(x115 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let vars = x115
    let t117 = poly_add_conv(vars)
    @equal.thenc(@equal.thenc(cnv, @equal.rand_conv(poly_neg_conv)), t117)
  })
}

///|
let poly_sub_conv_c : @lib.Cell[(@list.List[@kernel.Term]) -> @equal.Conv raise] = @lib.Cell::new("POLY_SUB_CONV")

///|
/// `POLY_SUB_CONV`
pub fn poly_sub_conv(x : @list.List[@kernel.Term]) -> @equal.Conv raise {
  (poly_sub_conv_c.get())(x)
}

///|
/// POLY_MUL_CONV
fn step_12() -> Unit raise {
  let t120 = @term_syntax.parse_term("(pol1 : Real) * ((d : Real) + (y : Real) * (q : Real)) == pol1 * d + y * (pol1 * q) && ((c : Real) + (x : Real) * (p : Real)) * (pol2 : Real) == c * pol2 + x * (p * pol2) && pol1 * (d + x * q) == pol1 * d + (real_of_num(0) + x * (pol1 * q)) && real_of_num(0) * pol2 == real_of_num(0) && pol1 * real_of_num(0) == real_of_num(0)")
  poly_mul_conv_c.set(match (fn(x119 : @kernel.Thm) -> @list.List[(@kernel.Term) -> @kernel.Thm raise] raise {
    ((x118 : @list.List[@kernel.Thm]) => @lib.map(@simp.rewr_conv, x118))(@bool.conjuncts_rule(x119))
  })(@calc_rat.real_arith(t120)) {
    More(cnv_l1, tail=More(cnv_r1, tail=More(cnv_2, tail=More(cnv_l0, tail=More(cnv_r0, tail=Empty))))) => {
      let t121 = @term_syntax.parse_term("real_mul")
      let dest_mul : (@kernel.Term) -> (@kernel.Term, @kernel.Term) raise = (x122 : @kernel.Term) => @basics.dest_binop(t121, x122)
      let zero_tm = @term_syntax.parse_term("real_of_num(0)")
      fn poly_mul_conv_1(x123 : @list.List[@kernel.Term], x124 : @kernel.Term) -> @kernel.Thm raise {
        let vars = x123
        let tm = x124
        let (pol1, pol2) = dest_mul(tm)
        if (pol1 == zero_tm) {
          cnv_l0(tm)
        } else {
          if (pol2 == zero_tm) {
            cnv_r0(tm)
          } else {
            if (@calc_int.is_ratconst(pol1) && @calc_int.is_ratconst(pol2)) {
              @calc_rat.real_rat_mul_conv(tm)
            } else {
              let x = polyvar(pol1)
              let y = polyvar(pol2)
              if (!@kernel.is_var(y) || earlier(vars, x, y)) {
                @equal.thenc(cnv_r1, @equal.comb_conv(@equal.rand_conv((x125 : @kernel.Term) => poly_mul_conv_1(vars, x125))))(tm)
              } else {
                if (!@kernel.is_var(x) || earlier(vars, y, x)) {
                  @equal.thenc(cnv_l1, @equal.comb_conv(@equal.rand_conv((x126 : @kernel.Term) => poly_mul_conv_1(vars, x126))))(tm)
                } else {
                  let t133 = poly_add_conv(vars)
                  let t132 = @lib.funpow(2, fn(x128 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
                    let s129 = @equal.rand_conv(x128)
                    fn(x130 : @kernel.Term) -> @kernel.Thm raise {
                      s129(x130)
                    }
                  }, (x131 : @kernel.Term) => poly_mul_conv_1(vars, x131))
                  @equal.thenc(@equal.thenc(cnv_2, @equal.comb2_conv(@equal.rand_conv((x127 : @kernel.Term) => poly_mul_conv_1(vars, x127)), t132)), t133)(tm)
                }
              }
            }
          }
        }
      }
      fn(x134 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x135 : @kernel.Term) -> @kernel.Thm raise {
          poly_mul_conv_1(x134, x135)
        }
      }
    }
    _ => raise @lib.MatchFailure("tscript.ml:254")
  })
}

///|
let poly_mul_conv_c : @lib.Cell[(@list.List[@kernel.Term]) -> @equal.Conv raise] = @lib.Cell::new("POLY_MUL_CONV")

///|
/// `POLY_MUL_CONV`
pub fn poly_mul_conv(x : @list.List[@kernel.Term]) -> @equal.Conv raise {
  (poly_mul_conv_c.get())(x)
}

///|
/// POLY_POW_CONV
fn step_13() -> Unit raise {
  poly_pow_conv_c.set(match @lib.map(@simp.rewr_conv, @bool.conjuncts_rule(@realax.real_pow())) {
    More(cnv_0, tail=More(cnv_1, tail=Empty)) => {
      let zero_tm = @term_syntax.parse_term("0")
      fn poly_pow_conv_1(x136 : @list.List[@kernel.Term], x137 : @kernel.Term) -> @kernel.Thm raise {
        let vars = x136
        let tm = x137
        if (@kernel.rand(tm) == zero_tm) {
          cnv_0(tm)
        } else {
          let t140 = poly_mul_conv(vars)
          let t139 = @equal.rand_conv((x138 : @kernel.Term) => poly_pow_conv_1(vars, x138))
          @equal.thenc(@equal.thenc(@equal.thenc(@equal.rand_conv(@calc_num.num_conv), cnv_1), t139), t140)(tm)
        }
      }
      fn(x141 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        fn(x142 : @kernel.Term) -> @kernel.Thm raise {
          poly_pow_conv_1(x141, x142)
        }
      }
    }
    _ => raise @lib.MatchFailure("tscript.ml:306")
  })
}

///|
let poly_pow_conv_c : @lib.Cell[(@list.List[@kernel.Term]) -> @equal.Conv raise] = @lib.Cell::new("POLY_POW_CONV")

///|
/// `POLY_POW_CONV`
pub fn poly_pow_conv(x : @list.List[@kernel.Term]) -> @equal.Conv raise {
  (poly_pow_conv_c.get())(x)
}

///|
/// POLYNATE_CONV
fn step_14() -> Unit raise {
  let cnv_var : (@kernel.Term) -> @kernel.Thm raise = @simp.rewr_conv(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(0) + x * real_of_num(1)")))
  let cnv_div : (@kernel.Term) -> @kernel.Thm raise = @simp.rewr_conv(@realax.real_div())
  let neg_tm = @term_syntax.parse_term("real_neg")
  let add_tm = @term_syntax.parse_term("real_add")
  let sub_tm = @term_syntax.parse_term("real_sub")
  let mul_tm = @term_syntax.parse_term("real_mul")
  let pow_tm = @term_syntax.parse_term("real_pow")
  let div_tm = @term_syntax.parse_term("op_slash")
  fn polynate_conv_1(x143 : @list.List[@kernel.Term], x144 : @kernel.Term) -> @kernel.Thm raise {
    let vars = x143
    let tm = x144
    if @kernel.is_var(tm) {
      cnv_var(tm)
    } else {
      if @calc_int.is_ratconst(tm) {
        @kernel.refl(tm)
      } else {
        let (lop, r) = @kernel.dest_comb(tm)
        if (lop == neg_tm) {
          @equal.thenc(@equal.rand_conv((x145 : @kernel.Term) => polynate_conv_1(vars, x145)), poly_neg_conv)(tm)
        } else {
          let (op, l) = @kernel.dest_comb(lop)
          if (op == pow_tm) {
            let t147 = poly_pow_conv(vars)
            @equal.thenc(@equal.land_conv((x146 : @kernel.Term) => polynate_conv_1(vars, x146)), t147)(tm)
          } else {
            if (op == div_tm) {
              let t149 = poly_mul_conv(vars)
              @equal.thenc(@equal.thenc(cnv_div, @equal.comb2_conv(@equal.rand_conv((x148 : @kernel.Term) => polynate_conv_1(vars, x148)), @calc_rat.real_rat_reduce_conv)), t149)(tm)
            } else {
              let cnv : (@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise = if (op == add_tm) {
                poly_add_conv
              } else {
                if (op == sub_tm) {
                  poly_sub_conv
                } else {
                  if (op == mul_tm) {
                    poly_mul_conv
                  } else {
                    raise Failure("POLYNATE_CONV: unknown operation")
                  }
                }
              }
              let t151 = cnv(vars)
              @equal.thenc(@equal.binop_conv((x150 : @kernel.Term) => polynate_conv_1(vars, x150)), t151)(tm)
            }
          }
        }
      }
    }
  }
  polynate_conv_c.set(fn(x152 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    fn(x153 : @kernel.Term) -> @kernel.Thm raise {
      polynate_conv_1(x152, x153)
    }
  })
}

///|
let polynate_conv_c : @lib.Cell[(@list.List[@kernel.Term]) -> @equal.Conv raise] = @lib.Cell::new("POLYNATE_CONV")

///|
/// `POLYNATE_CONV`
pub fn polynate_conv(x : @list.List[@kernel.Term]) -> @equal.Conv raise {
  (polynate_conv_c.get())(x)
}

///|
/// poly_add_
fn step_15() -> Unit raise {
  let add_tm = @term_syntax.parse_term("real_add")
  poly_add__c.set(fn(x154 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise {
    let vars = x154
    fn(x155 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise {
      let p1 = x155
      fn(x156 : @kernel.Term) -> @kernel.Term raise {
        let p2 = x156
        let t157 = @kernel.mk_comb(@kernel.mk_comb(add_tm, p1), p2)
        @kernel.rand(@kernel.concl(poly_add_conv(vars)(t157)))
      }
    }
  })
}

///|
let poly_add__c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise] = @lib.Cell::new("poly_add_")

///|
/// `poly_add_`
pub fn poly_add_(x : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise {
  (poly_add__c.get())(x)
}

///|
/// poly_sub_
fn step_16() -> Unit raise {
  let sub_tm = @term_syntax.parse_term("real_sub")
  poly_sub__c.set(fn(x158 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise {
    let vars = x158
    fn(x159 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise {
      let p1 = x159
      fn(x160 : @kernel.Term) -> @kernel.Term raise {
        let p2 = x160
        let t161 = @kernel.mk_comb(@kernel.mk_comb(sub_tm, p1), p2)
        @kernel.rand(@kernel.concl(poly_sub_conv(vars)(t161)))
      }
    }
  })
}

///|
let poly_sub__c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise] = @lib.Cell::new("poly_sub_")

///|
/// `poly_sub_`
pub fn poly_sub_(x : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise {
  (poly_sub__c.get())(x)
}

///|
/// poly_mul_
fn step_17() -> Unit raise {
  let mul_tm = @term_syntax.parse_term("real_mul")
  poly_mul__c.set(fn(x162 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise {
    let vars = x162
    fn(x163 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise {
      let p1 = x163
      fn(x164 : @kernel.Term) -> @kernel.Term raise {
        let p2 = x164
        let t165 = @kernel.mk_comb(@kernel.mk_comb(mul_tm, p1), p2)
        @kernel.rand(@kernel.concl(poly_mul_conv(vars)(t165)))
      }
    }
  })
}

///|
let poly_mul__c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise] = @lib.Cell::new("poly_mul_")

///|
/// `poly_mul_`
pub fn poly_mul_(x : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Term raise) raise) raise {
  (poly_mul__c.get())(x)
}

///|
/// poly_neg_
fn step_18() -> Unit raise {
  let neg_tm = @term_syntax.parse_term("real_neg")
  poly_neg__c.set(fn(x166 : @kernel.Term) -> @kernel.Term raise {
    let p = x166
    @kernel.rand(@kernel.concl(poly_neg_conv(@kernel.mk_comb(neg_tm, p))))
  })
}

///|
let poly_neg__c : @lib.Cell[(@kernel.Term) -> @kernel.Term raise] = @lib.Cell::new("poly_neg_")

///|
/// `poly_neg_`
pub fn poly_neg_(x : @kernel.Term) -> @kernel.Term raise {
  (poly_neg__c.get())(x)
}

///|
/// poly_pow_
fn step_19() -> Unit raise {
  let pow_tm = @term_syntax.parse_term("real_pow")
  poly_pow__c.set(fn(x167 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((Int64) -> @kernel.Term raise) raise) raise {
    let vars = x167
    fn(x168 : @kernel.Term) -> ((Int64) -> @kernel.Term raise) raise {
      let p = x168
      fn(x169 : Int64) -> @kernel.Term raise {
        let k = x169
        let t170 = @nums.mk_small_numeral(k)
        let t171 = @kernel.mk_comb(@kernel.mk_comb(pow_tm, p), t170)
        @kernel.rand(@kernel.concl(poly_pow_conv(vars)(t171)))
      }
    }
  })
}

///|
let poly_pow__c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Term) -> ((Int64) -> @kernel.Term raise) raise) raise] = @lib.Cell::new("poly_pow_")

///|
/// `poly_pow_`
pub fn poly_pow_(x : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((Int64) -> @kernel.Term raise) raise) raise {
  (poly_pow__c.get())(x)
}

///|
/// `degree_`
pub fn degree_(x172 : @list.List[@kernel.Term], x173 : @kernel.Term) -> Int64 raise {
  let vars = x172
  let tm = x173
  let t174 = @lib.hd(vars)
  if (polyvar(tm) == t174) {
    (1L + degree_(vars, @lib.funpow(2, @kernel.rand, tm)))
  } else {
    0L
  }
}

///|
/// `coefficients`
pub fn coefficients(x175 : @list.List[@kernel.Term], x176 : @kernel.Term) -> @list.List[@kernel.Term] raise {
  let vars = x175
  let tm = x176
  let t177 = @lib.hd(vars)
  if (polyvar(tm) == t177) {
    let t178 = coefficients(vars, @lib.funpow(2, @kernel.rand, tm))
    t178.prepend(@equal.lhand(tm))
  } else {
    @list.List([tm])
  }
}

///|
/// `head`
pub fn head(x179 : @list.List[@kernel.Term], x180 : @kernel.Term) -> @kernel.Term raise {
  let vars = x179
  let p = x180
  @lib.last(coefficients(vars, p))
}

///|
/// `behead`
pub fn behead(x181 : @list.List[@kernel.Term], x182 : @kernel.Term) -> @kernel.Term raise {
  let vars = x181
  let tm = x182
  try {
    let (c, r) = @rqe_real.dest_plus(tm)
    let (x, p) = @rqe_real.dest_mult(r)
    if !((x == @lib.hd(vars))) {
      raise Failure("")
    } else {
      let p_p = behead(vars, p)
      if (p_p == @rqe_real.rzero()) {
        c
      } else {
        let t183 = @rqe_real.mk_mult(x)(p_p)
        @rqe_real.mk_plus(c)(t183)
      }
    }
  } catch {
    _ => @rqe_real.rzero()
  }
}

///|
/// BEHEAD
fn step_20() -> Unit raise {
  let lem = @int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) * real_of_num(0) == a"))
  behead_v1_c.set(fn(x184 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
    let vars = x184
    fn(x185 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let zthm = x185
      fn(x186 : @kernel.Term) -> @kernel.Thm raise {
        let tm = x186
        let tm_p = behead(vars, tm)
        let thm1 = @simp.pure_rewrite_conv(@list.List([zthm]))(tm)
        let t187 = @equal.rhs(@kernel.concl(thm1))
        let thm2 = @simp.pure_rewrite_conv(@list.List([lem]))(t187)
        let thm3 = @kernel.trans(thm1, thm2)
        thm3
      }
    }
  })
}

///|
let behead_v1_c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("BEHEAD")

///|
/// `BEHEAD`
pub fn behead_v1(x : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (behead_v1_c.get())(x)
}

///|
/// BEHEAD3
fn step_21() -> Unit raise {
  let lem = @int.arith_rule(@term_syntax.parse_term("(a : Real) + (b : Real) * real_of_num(0) == a"))
  behead3_c.set(fn(x188 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
    let vars = x188
    fn(x189 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let zthm = x189
      fn(x190 : @kernel.Term) -> @kernel.Thm raise {
        let tm = x190
        let tm_p = behead(vars, tm)
        let (l, r) = @basics.dest_binop(@rqe_real.rp(), tm)
        let (l1, r1) = @basics.dest_binop(@rqe_real.rm(), r)
        let conv : (@kernel.Term) -> @kernel.Thm raise = if (l1 == @lib.hd(vars)) {
          @equal.rand_conv(@simp.pure_once_rewrite_conv(@list.List([zthm])))
        } else {
          @simp.pure_once_rewrite_conv(@list.List([zthm]))
        }
        let thm1 = conv(tm)
        let t191 = @equal.rhs(@kernel.concl(thm1))
        let thm2 = @simp.pure_rewrite_conv(@list.List([lem]))(t191)
        let thm3 = @kernel.trans(thm1, thm2)
        thm3
      }
    }
  })
}

///|
let behead3_c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("BEHEAD3")

///|
/// `BEHEAD3`
pub fn behead3(x : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (behead3_c.get())(x)
}

///|
/// BEHEAD
fn step_22() -> Unit raise {
  behead_v2_c.set(behead3)
}

///|
let behead_v2_c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("BEHEAD")

///|
/// `BEHEAD`
pub fn behead_v2(x : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (behead_v2_c.get())(x)
}

///|
/// `is_const_poly`
pub fn is_const_poly(x192 : @list.List[@kernel.Term], x193 : @kernel.Term) -> Bool raise {
  let vars = x192
  let tm = x193
  let t194 = @lib.hd(vars)
  (polyvar(tm) != t194)
}

///|
/// `headconst`
pub fn headconst(x195 : @kernel.Term) -> @num.Num raise {
  let p = x195
  try {
    @calc_int.rat_of_term(p)
  } catch {
    Failure(_) => headconst(@lib.funpow(2, @kernel.rand, p))
    e => raise e
  }
}

///|
/// MONIC_CONV
fn step_23() -> Unit raise {
  let mul_tm = @term_syntax.parse_term("real_mul")
  monic_conv_c.set(fn(x196 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let vars = x196
    fn(x197 : @kernel.Term) -> @kernel.Thm raise {
      let p = x197
      let t198 = headconst(p)
      let c = @num.div_num(@num.num_of_int64(1L), t198)
      let t199 = @kernel.mk_comb(@kernel.mk_comb(mul_tm, @calc_int.term_of_rat(c)), p)
      poly_mul_conv(vars)(t199)
    }
  })
}

///|
let monic_conv_c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("MONIC_CONV")

///|
/// `MONIC_CONV`
pub fn monic_conv(x : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (monic_conv_c.get())(x)
}

///|
/// PDIVIDE
fn step_24() -> Unit raise {
  let zero_tm = @term_syntax.parse_term("real_of_num(0)")
  let add0_tm = @term_syntax.parse_term("op_plus(real_of_num(0))")
  let add_tm = @term_syntax.parse_term("real_add")
  let mul_tm = @term_syntax.parse_term("real_mul")
  let pow_tm = @term_syntax.parse_term("real_pow")
  let one_tm = @term_syntax.parse_term("real_of_num(1)")
  let mk_varpow : (@list.List[@kernel.Term]) -> ((Int64) -> @kernel.Term raise) raise = fn(x200 : @list.List[@kernel.Term]) -> ((Int64) -> @kernel.Term raise) raise {
    let vars = x200
    fn(x201 : Int64) -> @kernel.Term raise {
      let k = x201
      let mulx_tm = @kernel.mk_comb(mul_tm, @lib.hd(vars))
      @lib.funpow(@lib.int64_to_int(k), fn(x202 : @kernel.Term) -> @kernel.Term raise {
        let t = x202
        @kernel.mk_comb(add0_tm, @kernel.mk_comb(mulx_tm, t))
      }, one_tm)
    }
  }
  fn pdivide_aux(x203 : @list.List[@kernel.Term], x204 : @kernel.Term, x205 : Int64, x206 : @kernel.Term, x207 : @kernel.Term) -> ((Int64, @kernel.Term, @kernel.Term)) raise {
    let vars_1 = x203
    let a = x204
    let n = x205
    let p = x206
    let s = x207
    if (s == zero_tm) {
      (0L, zero_tm, s)
    } else {
      let b = head(vars_1, s)
      let m = degree_(vars_1, s)
      if (m < n) {
        (0L, zero_tm, s)
      } else {
        let t208 = (m - n)
        let xp = mk_varpow(vars_1)(t208)
        let p_p = poly_mul_(vars_1)(xp)(p)
        if (a == b) {
          let (k_1, q, r) = pdivide_aux(vars_1, a, n, p, poly_sub_(vars_1)(s)(p_p))
          let t209 = poly_pow_(vars_1)(a)(k_1)
          let t210 = poly_mul_(vars_1)(xp)(t209)
          (k_1, poly_add_(vars_1)(q)(t210), r)
        } else {
          let t211 = poly_mul_(vars_1)(b)(p_p)
          let t212 = poly_mul_(vars_1)(a)(s)
          let (k_2, q_1, r_1) = pdivide_aux(vars_1, a, n, p, poly_sub_(vars_1)(t212)(t211))
          let t213 = poly_pow_(vars_1)(a)(k_2)
          let t214 = poly_mul_(vars_1)(t213)(xp)
          let t215 = poly_mul_(vars_1)(b)(t214)
          let q_p = poly_add_(vars_1)(q_1)(t215)
          ((k_2 + 1L), q_p, r_1)
        }
      }
    }
  }
  pdivide_c.set(fn(x216 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
    let vars_2 = x216
    fn(x217 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s_1 = x217
      fn(x218 : @kernel.Term) -> @kernel.Thm raise {
        let p_1 = x218
        let a_1 = head(vars_2, p_1)
        let (k_3, q_2, r_2) = pdivide_aux(vars_2, a_1, degree_(vars_2, p_1), p_1, s_1)
        let t219 = @kernel.mk_comb(@kernel.mk_comb(mul_tm, q_2), p_1)
        let th1 = poly_mul_conv(vars_2)(t219)
        let th2 = @equal.ap_thm(@equal.ap_term(add_tm, th1), r_2)
        let th3 = @equal.conv_rule(@equal.rand_conv(poly_add_conv(vars_2)), th2)
        let t220 = @nums.mk_small_numeral(k_3)
        let t221 = @kernel.mk_comb(@kernel.mk_comb(pow_tm, a_1), t220)
        let th4 = poly_pow_conv(vars_2)(t221)
        let th5 = @equal.ap_thm(@equal.ap_term(mul_tm, th4), s_1)
        let th6 = @equal.conv_rule(@equal.rand_conv(poly_mul_conv(vars_2)), th5)
        @kernel.trans(th6, @equal.gsym(th3))
      }
    }
  })
}

///|
let pdivide_c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("PDIVIDE")

///|
/// `PDIVIDE`
pub fn pdivide(x : @list.List[@kernel.Term]) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
  (pdivide_c.get())(x)
}

///|
/// SIGN_CONST
fn step_25() -> Unit raise {
  let zero = @num.num_of_int64(0L)
  let zero_tm = @term_syntax.parse_term("real_of_num(0)")
  let eq_tm = @term_syntax.parse_term("(op_eq : (Real, Real) -> Bool)")
  let gt_tm = @term_syntax.parse_term("real_gt")
  let lt_tm = @term_syntax.parse_term("real_lt")
  sign_const_c.set(fn(x222 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x222
    let x = @calc_int.rat_of_term(tm)
    if @num.eq_num(x, zero) {
      @bool.eqt_elim(@calc_rat.real_rat_eq_conv(@kernel.mk_comb(@kernel.mk_comb(eq_tm, tm), zero_tm)))
    } else {
      if @num.gt_num(x, zero) {
        @bool.eqt_elim(@calc_rat.real_rat_gt_conv(@kernel.mk_comb(@kernel.mk_comb(gt_tm, tm), zero_tm)))
      } else {
        @bool.eqt_elim(@calc_rat.real_rat_lt_conv(@kernel.mk_comb(@kernel.mk_comb(lt_tm, tm), zero_tm)))
      }
    }
  })
}

///|
let sign_const_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("SIGN_CONST")

///|
/// `SIGN_CONST`
pub fn sign_const(x : @kernel.Term) -> @kernel.Thm raise {
  (sign_const_c.get())(x)
}

///|
/// POLY_DERIV_CONV
fn step_26() -> Unit raise {
  let poly_diff_tm = @term_syntax.parse_term("poly_diff")
  let pth = @simp.gen_rewrite_rule(fn(x223 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x223
  }, @list.List([@theorems.swap_forall_thm()]))(poly_diff())
  poly_deriv_conv_c.set(fn(x224 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let vars = x224
    fn(x225 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x225
      let th1 = poly_enlist_conv(vars)(tm)
      let t226 = @equal.lhand(@kernel.rand(@kernel.concl(th1)))
      let th2 = @bool.specl(@list.List([@lib.hd(vars), t226]), pth)
      let t227 = poly_mul_conv(vars)
      let t229 = @equal.thenc(@equal.land_conv(@equal.thenc(canon_poly_diff_conv, (x228 : @kernel.Term) => @lists.list_conv(t227, x228))), poly_delist_conv)
      @equal.conv_rule(@equal.rator_conv(@equal.comb2_conv(@equal.rand_conv(@equal.abs_conv(poly_delist_conv)), t229)), th2)
    }
  })
}

///|
let poly_deriv_conv_c : @lib.Cell[(@list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("POLY_DERIV_CONV")

///|
/// `POLY_DERIV_CONV`
pub fn poly_deriv_conv(x : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (poly_deriv_conv_c.get())(x)
}

///|
/// lt_lem
fn step_27() -> Unit raise {
  lt_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (x < y) == (x - y < real_of_num(0))"), @list.List([@calc_rat.real_arith_tac])))
}

///|
let lt_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lt_lem")

///|
/// `lt_lem`
pub fn lt_lem() -> @kernel.Thm {
  lt_lem_c.get()
}

///|
/// le_lem
fn step_28() -> Unit raise {
  le_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (x <= y) == (x - y <= real_of_num(0))"), @list.List([@calc_rat.real_arith_tac])))
}

///|
let le_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("le_lem")

///|
/// `le_lem`
pub fn le_lem() -> @kernel.Thm {
  le_lem_c.get()
}

///|
/// eq_lem
fn step_29() -> Unit raise {
  eq_lem_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, (x == y) == (x - y == real_of_num(0))"), @list.List([@calc_rat.real_arith_tac])))
}

///|
let eq_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eq_lem")

///|
/// `eq_lem`
pub fn eq_lem() -> @kernel.Thm {
  eq_lem_c.get()
}

///|
/// `POLYATOM_CONV`
pub fn polyatom_conv(x230 : @list.List[@kernel.Term], x231 : @kernel.Term) -> @kernel.Thm raise {
  let vars = x230
  let tm = x231
  let thm1 = @simp.once_rewrite_conv(@list.List([@realax.real_gt(), @realax.real_ge(), eq_lem()]))(tm)
  let (l, r) = @kernel.dest_eq(@kernel.concl(thm1))
  let thm2 = @simp.once_rewrite_conv(@list.List([lt_lem(), le_lem()]))(r)
  let (op, l_p, r_p) = @rqe_lib.get_binop(@equal.rhs(@kernel.concl(thm2)))
  let thm3a = polynate_conv(vars)(l_p)
  let thm3b = @equal.ap_term(op, thm3a)
  let thm3 = @equal.ap_thm(thm3b, @rqe_real.rzero())
  @lib.end_itlist(@kernel.trans, @list.List([thm1, thm2, thm3]))
}

///|
/// `weakfactor`
pub fn weakfactor(x232 : @kernel.Term, x233 : @kernel.Term) -> ((Int64, @kernel.Term)) raise {
  let x = x232
  let pol = x233
  fn weakfactor_1(x234 : Int64, x235 : @kernel.Term, x236 : @kernel.Term) -> ((Int64, @kernel.Term)) raise {
    let k = x234
    let x_1 = x235
    let pol_1 = x236
    try {
      let (ls, rs) = @rqe_real.dest_plus(pol_1)
      if !((ls == @rqe_real.rzero())) {
        raise Failure("")
      } else {
        let (lm, rm) = @rqe_real.dest_mult(rs)
        if !((lm == x_1)) {
          raise Failure("")
        } else {
          weakfactor_1((k + 1L), x_1, rm)
        }
      }
    } catch {
      Failure(_) => (k, pol_1)
      e => raise e
    }
  }
  weakfactor_1(0L, x, pol)
}

///|
/// `poly_var`
pub fn poly_var(x237 : @kernel.Term) -> @kernel.Term raise {
  let x = x237
  let t238 = @rqe_real.mk_mult(x)(@rqe_real.rone())
  @rqe_real.mk_plus(@rqe_real.rzero())(t238)
}

///|
/// POW_PROD_SUM
fn step_30() -> Unit raise {
  let t243 = @tactics.pop_assum(fn(x242 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x239 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s240 = @tactics.subst1_tac(x239)
      fn(x241 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s240(x241)
      }
    })(@equal.gsym(x242))
  })
  let t244 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t245 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + SUC((m : Num)) == SUC(n + m)"))]))
  let t246 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t247 = @simp.rewrite_tac(@list.List([@realax.real_pow()]))
  let t248 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.strip_tac), @nums.induct_tac), t247, @rewrites.num_simp_tac, @rewrites.real_simp_tac, t246, t245, t244, t243, @calc_rat.real_arith_tac])
  pow_prod_sum_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ n : Num, ∀ m : Num, pow(x, n) * pow(x, m) == pow(x, n + m)"), t248))
}

///|
let pow_prod_sum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("POW_PROD_SUM")

///|
/// `POW_PROD_SUM`
pub fn pow_prod_sum() -> @kernel.Thm {
  pow_prod_sum_c.get()
}

///|
/// lem1
fn step_31() -> Unit raise {
  lem1_c.set(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) * x == pow(x, 2)")))
}

///|
let lem1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem1")

///|
/// `lem1`
pub fn lem1() -> @kernel.Thm {
  lem1_c.get()
}

///|
/// lem2
fn step_32() -> Unit raise {
  lem2_c.set(@equal.gsym(@bool.conjunct2(@realax.real_pow())))
}

///|
let lem2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem2")

///|
/// `lem2`
pub fn lem2() -> @kernel.Thm {
  lem2_c.get()
}

///|
/// lem3
fn step_33() -> Unit raise {
  lem3_c.set(@calc_rat.real_arith(@term_syntax.parse_term("∀ x : Real, x == pow(x, 1)")))
}

///|
let lem3_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem3")

///|
/// `lem3`
pub fn lem3() -> @kernel.Thm {
  lem3_c.get()
}

///|
/// `SIMP_POW_CONV`
pub fn simp_pow_conv(x249 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x249
  let t250 = @num_calc_simp.arith_simp_conv(@list.List([]))
  let thm1 = @equal.thenc(@simp.rewrite_conv(@list.List([@equal.gsym(@realax.real_mul_assoc()), lem1(), lem2(), pow_prod_sum()])), t250)(tm)
  let (_, r) = @kernel.dest_eq(@kernel.concl(thm1))
  if @lib.can(@rqe_real.dest_pow, r) {
    thm1
  } else {
    let thm2 = @bool.ispec(r, lem3())
    thm2
  }
}

///|
/// `WEAKFACTOR_CONV`
pub fn weakfactor_conv(x251 : @kernel.Term, x252 : @kernel.Term) -> @kernel.Thm raise {
  let x = x251
  let pol = x252
  let (k, pol_p) = weakfactor(x, pol)
  let t263 = @simp.pure_rewrite_conv(@list.List([@realax.real_mul_assoc()]))
  let t262 = @lib.range(0L, (k - 1L))
  let t261 = @lib.int64_to_int(k)
  let thm1 = @equal.thenc(@lib.itlist2(fn(x253 : (@kernel.Term) -> @kernel.Thm raise, x254 : Int64, x255 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let x_1 = x253
    let y = x254
    let z = x255
    @equal.thenc(@lib.funpow(@lib.int64_to_int(y), fn(x257 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s258 = @equal.rand_conv(x257)
      fn(x259 : @kernel.Term) -> @kernel.Thm raise {
        s258(x259)
      }
    }, x_1), z)
  }, @lib.replicate(@simp.gen_rewrite_conv(fn(x260 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x260
  }, @list.List([@realax.real_add_lid()])), t261), t262, @equal.all_conv), t263)(pol)
  let thm2 = @equal.conv_rule(@equal.rand_conv(@equal.land_conv(simp_pow_conv)), thm1)
  thm2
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
}
