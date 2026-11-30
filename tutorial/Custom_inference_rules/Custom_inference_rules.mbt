// Translated from upstream Tutorial/Custom_inference_rules.ml; edit this file directly.

///|
/// near_ring_axioms
fn step_1() -> Unit raise {
  near_ring_axioms_c.set(@term_syntax.parse_term("(∀ x : Num, 0 + x == x) && (∀ x : Num, (neg : (Num) -> Num)(x) + x == 0) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x + y + z == x + (y + z)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * y * z == x * (y * z)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, (x + y) * z == x * z + y * z)"))
}

///|
let near_ring_axioms_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("near_ring_axioms")

///|
/// `near_ring_axioms`
pub fn near_ring_axioms() -> @kernel.Term {
  near_ring_axioms_c.get()
}

///|
/// `is_realvar`
pub fn is_realvar(x1 : @list.List[@kernel.Term], x2 : @kernel.Term) -> Bool raise {
  let w = x1
  let x = x2
  (@kernel.is_var(x) && !@lib.mem(x, w))
}

///|
/// `real_strip`
pub fn real_strip(x3 : @list.List[@kernel.Term], x4 : @kernel.Term) -> ((@kernel.Term, @list.List[@kernel.Term])) raise {
  let w = x3
  let tm = x4
  if @lib.mem(tm, w) {
    (tm, @list.List([]))
  } else {
    let (l, r) = @kernel.dest_comb(tm)
    let (f, args) = real_strip(w, l)
    (f, args.concat(@list.List([r])))
  }
}

///|
/// `weight`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB : Eq + @lib.OCompare + @lib.OHash] weight(x5 : @list.List[TA], x6 : (TA, TB), x7 : (TA, TB)) -> Bool raise {
  let lis = x5
  let (f, n) = x6
  let (g, m) = x7
  let i = Int::to_int64(@lib.index(f, lis))
  let j = Int::to_int64(@lib.index(g, lis))
  ((i > j) || ((i == j) && (@lib.compare(n, m) > 0)))
}

///|
/// `lexord`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] lexord(x8 : (TA) -> ((TA) -> Bool raise) raise, x9 : @list.List[TA], x10 : @list.List[TA]) -> Bool raise {
  let ord = x8
  let l1 = x9
  let l2 = x10
  match (l1, l2) {
    (More(h1, tail=t1), More(h2, tail=t2)) => {
      if ord(h1)(h2) {
        let t11 = Int::to_int64(@lib.length(t2))
        (Int::to_int64(@lib.length(t1)) == t11)
      } else {
        ((h1 == h2) && lexord(ord, t1, t2))
      }
    }
    _ => false
  }
}

///|
/// `lpo_gt`
pub fn lpo_gt(x12 : @list.List[@kernel.Term], x13 : @kernel.Term, x14 : @kernel.Term) -> Bool raise {
  let w = x12
  let s = x13
  let t = x14
  if is_realvar(w, t) {
    (!((s == t)) && @lib.mem(t, @kernel.frees(s)))
  } else {
    if (is_realvar(w, s) || (@kernel.is_abs(s) || @kernel.is_abs(t))) {
      false
    } else {
      let (f, fargs) = real_strip(w, s)
      let (g, gargs) = real_strip(w, t)
      (@lib.exists(fn(x15 : @kernel.Term) -> Bool raise {
        let si = x15
        lpo_ge(w, si, t)
      }, fargs) || (@lib.forall((x16 : @kernel.Term) => lpo_gt(w, s, x16), gargs) && (if ((f == g) && lexord(fn(x19 : @kernel.Term) -> ((@kernel.Term) -> Bool raise) raise {
        fn(x20 : @kernel.Term) -> Bool raise {
          ((x17 : @kernel.Term, x18 : @kernel.Term) => lpo_gt(w, x17, x18))(x19, x20)
        }
      }, fargs, gargs)) {
        true
      } else {
        let t21 = (g, Int::to_int64(@lib.length(gargs)))
        weight(w, (f, Int::to_int64(@lib.length(fargs))), t21)
      })))
    }
  }
}

///|
/// `lpo_ge`
pub fn lpo_ge(x22 : @list.List[@kernel.Term], x23 : @kernel.Term, x24 : @kernel.Term) -> Bool raise {
  let w_1 = x22
  let s_1 = x23
  let t_1 = x24
  ((s_1 == t_1) || lpo_gt(w_1, s_1, t_1))
}

///|
/// `istriv`
pub fn istriv(x25 : @list.List[@kernel.Term], x26 : @lib.Func[@kernel.Term, @kernel.Term], x27 : @kernel.Term, x28 : @kernel.Term) -> Bool raise {
  let w = x25
  let env = x26
  let x = x27
  let t = x28
  if is_realvar(w, t) {
    ((t == x) || (@lib.defined(env, t) && istriv(w, env, x, @lib.apply(env, t))))
  } else {
    if @kernel.is_const(t) {
      false
    } else {
      let (f, args) = @basics.strip_comb(t)
      (@lib.exists((x29 : @kernel.Term) => istriv(w, env, x, x29), args) && @lib.raise_error(Failure("cyclic")))
    }
  }
}

///|
/// `unify`
pub fn unify(x30 : @list.List[@kernel.Term], x31 : @lib.Func[@kernel.Term, @kernel.Term], x32 : (@kernel.Term, @kernel.Term)) -> @lib.Func[@kernel.Term, @kernel.Term] raise {
  let w = x30
  let env = x31
  let tp = x32
  match tp {
    ((@kernel.Term::Var(_, _) as x, t)) | ((t, @kernel.Term::Var(_, _) as x)) if !@lib.mem(x, w) => {
      if @lib.defined(env, x) {
        unify(w, env, (@lib.apply(env, x), t))
      } else {
        if istriv(w, env, x, t) {
          env
        } else {
          @lib.update(x, t, env)
        }
      }
    }
    (@kernel.Term::Comb(f, x_1), @kernel.Term::Comb(g, y)) => unify(w, unify(w, env, (x_1, y)), (f, g))
    (s, t_1) => {
      if (s == t_1) {
        env
      } else {
        raise Failure("unify: not unifiable")
      }
    }
  }
}

///|
/// `fullunify`
pub fn fullunify(x33 : @list.List[@kernel.Term], x34 : (@kernel.Term, @kernel.Term)) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
  let w = x33
  let (s, t) = x34
  let env = unify(w, @lib.undefined(), (s, t))
  let th = @lib.map(fn(x35 : (@kernel.Term, @kernel.Term)) -> (@kernel.Term, @kernel.Term) raise {
    let (x, t_1) = x35
    (t_1, x)
  }, @lib.graph(env))
  fn subs(x36 : @kernel.Term) -> @kernel.Term raise {
    let t_2 = x36
    let t_p = @kernel.vsubst(th, t_2)
    if (t_p == t_2) {
      t_2
    } else {
      subs(t_p)
    }
  }
  @lib.map(fn(x37 : (@kernel.Term, @kernel.Term)) -> (@kernel.Term, @kernel.Term) raise {
    let (t_3, x_1) = x37
    (subs(t_3), x_1)
  }, th)
}

///|
/// `listcases`
pub fn[TA, TB, TC] listcases(x38 : (@kernel.Term) -> (((TC) -> ((@kernel.Thm) -> TB raise) raise) -> @list.List[TA] raise) raise, x39 : (TC) -> ((@list.List[@kernel.Thm]) -> TB raise) raise, x40 : @list.List[@kernel.Term], x41 : @list.List[TA]) -> @list.List[TA] raise {
  let fn_ = x38
  let rfn = x39
  let lis = x40
  let acc = x41
  match lis {
    Empty => acc
    More(h, tail=t) => {
      let t49 = listcases(fn_, fn(x46 : TC) -> ((@list.List[@kernel.Thm]) -> TB raise) raise {
        let i_1 = x46
        fn(x47 : @list.List[@kernel.Thm]) -> TB raise {
          let t_p = x47
          let t48 = t_p.prepend(@kernel.refl(h))
          rfn(i_1)(t48)
        }
      }, t, acc)
      fn_(h)(fn(x42 : TC) -> ((@kernel.Thm) -> TB raise) raise {
        let i = x42
        fn(x43 : @kernel.Thm) -> TB raise {
          let h_p = x43
          let t45 = @lib.map(fn(x44 : @kernel.Term) -> @kernel.Thm raise {
            @kernel.refl(x44)
          }, t).prepend(h_p)
          rfn(i)(t45)
        }
      }).concat(t49)
    }
  }
}

///|
/// `LIST_MK_COMB`
pub fn list_mk_comb(x50 : @kernel.Term, x51 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let f = x50
  let ths = x51
  @lib.rev_itlist(fn(x52 : @kernel.Thm, x53 : @kernel.Thm) -> @kernel.Thm raise {
    let s = x52
    let t = x53
    @kernel.mk_comb_rule(t, s)
  }, ths, @kernel.refl(f))
}

///|
/// `overlaps`
pub fn[TA] overlaps(x54 : @list.List[@kernel.Term], x55 : @kernel.Thm, x56 : @kernel.Term, x57 : (@list.List[(@kernel.Term, @kernel.Term)]) -> ((@kernel.Thm) -> TA raise) raise) -> @list.List[TA] raise {
  let w = x54
  let th = x55
  let tm = x56
  let rfn = x57
  let (l, r) = @kernel.dest_eq(@kernel.concl(th))
  if !@kernel.is_comb(tm) {
    @list.List([])
  } else {
    let (f, args) = @basics.strip_comb(tm)
    listcases(fn(x60 : @kernel.Term) -> (((@list.List[(@kernel.Term, @kernel.Term)]) -> ((@kernel.Thm) -> TA raise) raise) -> @list.List[TA] raise) raise {
      fn(x61 : (@list.List[(@kernel.Term, @kernel.Term)]) -> ((@kernel.Thm) -> TA raise) raise) -> @list.List[TA] raise {
        ((x58 : @kernel.Term, x59 : (@list.List[(@kernel.Term, @kernel.Term)]) -> ((@kernel.Thm) -> TA raise) raise) => overlaps(w, th, x58, x59))(x60, x61)
      }
    }, fn(x62 : @list.List[(@kernel.Term, @kernel.Term)]) -> ((@list.List[@kernel.Thm]) -> TA raise) raise {
      let i = x62
      fn(x63 : @list.List[@kernel.Thm]) -> TA raise {
        let a = x63
        let t64 = list_mk_comb(f, a)
        rfn(i)(t64)
      }
    }, args, try {
      @list.List([rfn(fullunify(w, (l, tm)))(th)])
    } catch {
      Failure(_) => @list.List([])
      e => raise e
    })
  }
}

///|
/// `crit1`
pub fn crit1(x65 : @list.List[@kernel.Term], x66 : @kernel.Thm, x67 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let w = x65
  let eq1 = x66
  let eq2 = x67
  let (l1, r1) = @kernel.dest_eq(@kernel.concl(eq1))
  let (l2, r2) = @kernel.dest_eq(@kernel.concl(eq2))
  overlaps(w, eq1, l2, fn(x68 : @list.List[(@kernel.Term, @kernel.Term)]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let i = x68
    fn(x69 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x69
      let t70 = @kernel.inst_rule(i, eq2)
      @kernel.trans(@equal.sym(@kernel.inst_rule(i, th)), t70)
    }
  })
}

///|
/// `fixvariables`
pub fn fixvariables(x71 : String, x72 : @kernel.Thm) -> @kernel.Thm raise {
  let s = x71
  let th = x72
  let t73 = @kernel.freesl(@kernel.hyp(th))
  let fvs = @lib.subtract(@kernel.frees(@kernel.concl(th)), t73)
  let gvs = @lib.map2(fn(x74 : @kernel.Term, x75 : Int64) -> @kernel.Term raise {
    let v = x74
    let n = x75
    let t76 = @kernel.type_of(v)
    @kernel.mk_var((s + Int64::to_string(n)), t76)
  }, fvs, @lib.range(1L, Int::to_int64(@lib.length(fvs))))
  @kernel.inst_rule(@lib.zip(gvs, fvs), th)
}

///|
/// `renamepair`
pub fn renamepair(x77 : @kernel.Thm, x78 : @kernel.Thm) -> ((@kernel.Thm, @kernel.Thm)) raise {
  let (th1, th2) = (x77, x78)
  let t79 = fixvariables("y", th2)
  (fixvariables("x", th1), t79)
}

///|
/// `critical_pairs`
pub fn critical_pairs(x80 : @list.List[@kernel.Term], x81 : @kernel.Thm, x82 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let w = x80
  let tha = x81
  let thb = x82
  let (th1, th2) = renamepair(tha, thb)
  let t83 = crit1(w, th2, th1)
  crit1(w, th1, th2).concat(t83)
}

///|
/// `normalize_and_orient`
pub fn normalize_and_orient(x84 : @list.List[@kernel.Term], x85 : @list.List[@kernel.Thm], x86 : @kernel.Thm) -> @kernel.Thm raise {
  let w = x84
  let eqs = x85
  let th = x86
  let th_p = @simp.gen_rewrite_rule(fn(x87 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s88 = @equal.top_depth_conv(x87)
    fn(x89 : @kernel.Term) -> @kernel.Thm raise {
      s88(x89)
    }
  }, eqs)(th)
  let (s_p, t_p) = @kernel.dest_eq(@kernel.concl(th_p))
  if lpo_ge(w, s_p, t_p) {
    th_p
  } else {
    if lpo_ge(w, t_p, s_p) {
      @equal.sym(th_p)
    } else {
      raise Failure("Can't orient equation")
    }
  }
}

///|
/// `status`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] status(x90 : (@list.List[TA], @list.List[TB]), x91 : @list.List[TA]) -> Unit raise {
  let (eqs, crs) = x90
  let eqs0 = x91
  if ((eqs == eqs0) && (@lib.mod_int64(Int::to_int64(@lib.length(crs)), 1000L) != 0L)) {
    ()
  } else {
    let t92 = (" equations and " + (Int64::to_string(Int::to_int64(@lib.length(crs))) + " pending critical pairs"))
    @pp.std_formatter.print_string((Int64::to_string(Int::to_int64(@lib.length(eqs))) + t92))
    {
      @pp.std_formatter.print_newline()
    }
  }
}

///|
/// `left_reducible`
pub fn left_reducible(x93 : @list.List[@kernel.Thm], x94 : @kernel.Thm) -> Bool raise {
  let eqs = x93
  let eq = x94
  let t102 = @kernel.concl(eq)
  @lib.can(@equal.changed_conv(@simp.gen_rewrite_conv(fn(x101 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x95 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s96 = @equal.land_conv(x95)
      fn(x97 : @kernel.Term) -> @kernel.Thm raise {
        s96(x97)
      }
    })((fn(x98 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s99 = @equal.once_depth_conv(x98)
      fn(x100 : @kernel.Term) -> @kernel.Thm raise {
        s99(x100)
      }
    })(x101))
  }, eqs)), t102)
}

///|
/// `complete`
pub fn complete(x103 : @list.List[@kernel.Term], x104 : (@list.List[@kernel.Thm], @list.List[@kernel.Thm])) -> @list.List[@kernel.Thm] raise {
  let w = x103
  let (eqs, crits) = x104
  match crits {
    More(eq, tail=ocrits) => {
      let trip = try {
        let eq_p = normalize_and_orient(w, eqs, eq)
        let (s_p, t_p) = @kernel.dest_eq(@kernel.concl(eq_p))
        if (s_p == t_p) {
          (eqs, ocrits)
        } else {
          let (crits_p, eqs_p) = @lib.partition((x105 : @kernel.Thm) => left_reducible(@list.List([eq_p]), x105), eqs)
          let eqs_p_p = eqs_p.prepend(eq_p)
          (eqs_p_p, ocrits.concat(crits_p.concat(@lib.itlist(fn(x109 : @kernel.Thm, x110 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
            (fn(x106 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise) raise {
              fn(x107 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
                x106.concat(x107)
              }
            })(((x108 : @kernel.Thm) => critical_pairs(w, eq_p, x108))(x109))(x110)
          }, eqs_p_p, @list.List([])))))
        }
      } catch {
        Failure(_) => {
          if @lib.exists((x112 : @kernel.Thm) => @lib.can((x111 : @kernel.Thm) => normalize_and_orient(w, eqs, x111), x112), ocrits) {
            (eqs, ocrits.concat(@list.List([eq])))
          } else {
            raise Failure("complete: no orientable equations")
          }
        }
        e => raise e
      }
      status(trip, eqs)
      complete(w, trip)
    }
    Empty => eqs
  }
}

///|
/// `complete_equations`
pub fn complete_equations(x113 : @list.List[@kernel.Term], x114 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
  let wts = x113
  let eqs = x114
  let eqs_p = @lib.map((x115 : @kernel.Thm) => normalize_and_orient(wts, @list.List([]), x115), eqs)
  complete(wts, (@list.List([]), eqs_p))
}

///|
/// Tutorial/Custom_inference_rules.ml:136
fn step_2() -> Unit raise {
  let t118 = @list.List([@bool.spec_all(@kernel.assume_rule(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, (i : (Num) -> Num)(a) * (a * b) == b")))])
  let t116 = @term_syntax.parse_term("(i : (Num) -> Num)")
  let t117 = @term_syntax.parse_term("op_star")
  ignore(complete_equations(@list.List([@term_syntax.parse_term("1"), t117, t116]), t118))
}

///|
/// Tutorial/Custom_inference_rules.ml:139
fn step_3() -> Unit raise {
  let t120 = @lib.map(@bool.spec_all, @bool.conjuncts_rule(@kernel.assume_rule(@term_syntax.parse_term("(f : (A) -> A)(f(f(f(f((c : A)))))) == c && f(f(f(c))) == c"))))
  let t119 = @term_syntax.parse_term("(f : (A) -> A)")
  ignore(complete_equations(@list.List([@term_syntax.parse_term("(c : A)"), t119]), t120))
}

///|
/// Tutorial/Custom_inference_rules.ml:143
fn step_4() -> Unit raise {
  let eqs = @lib.map(@bool.spec_all, @bool.conjuncts_rule(@kernel.assume_rule(@term_syntax.parse_term("(∀ x : Num, 1 * x == x) && (∀ x : Num, (i : (Num) -> Num)(x) * x == 1) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * y * z == x * (y * z))"))))
  let t122 = @term_syntax.parse_term("(i : (Num) -> Num)")
  let t123 = @term_syntax.parse_term("op_star")
  ignore(@lib.map(fn(x121 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x121)
  }, complete_equations(@list.List([@term_syntax.parse_term("1"), t123, t122]), eqs)))
}

///|
/// `COMPLETE_TAC`
pub fn complete_tac(x124 : @list.List[@kernel.Term], x125 : @kernel.Thm) -> @tactics.Tactic raise {
  let w = x124
  let th = x125
  let eqs = @lib.map(@bool.spec_all, @bool.conjuncts_rule(@bool.spec_all(th)))
  let eqs_p = complete_equations(w, eqs)
  @tactics.map_every(fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x127 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s128 = @tactics.assume_tac(x127)
      fn(x129 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s128(x129)
      }
    })(@bool.gen_all(x130))
  }, eqs_p)
}

///|
/// Tutorial/Custom_inference_rules.ml:153
fn step_5() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("(∀ x : Num, 1 * x == x) && (∀ x : Num, (i : (Num) -> Num)(x) * x == 1) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * y * z == x * (y * z)) → (∀ x : Num, ∀ y : Num, i(y) * (i(i(i(x * i(y)))) * x) == 1)")))
}

///|
/// Tutorial/Custom_inference_rules.ml:158
fn step_6() -> Unit raise {
  let t131 = @term_syntax.parse_term("(i : (Num) -> Num)")
  let t132 = @term_syntax.parse_term("op_star")
  let t133 = @list.List([@term_syntax.parse_term("1"), t132, t131])
  ignore(@tactics.e(@tactics.disch_then((x134 : @kernel.Thm) => complete_tac(t133, x134))))
}

///|
/// Tutorial/Custom_inference_rules.ml:159
fn step_7() -> Unit raise {
  ignore(@tactics.e(@simp.asm_rewrite_tac(@list.List([]))))
}

///|
/// Tutorial/Custom_inference_rules.ml:161
fn step_8() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("(∀ x : Num, 0 + x == x) && (∀ x : Num, (neg : (Num) -> Num)(x) + x == 0) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x + y + z == x + (y + z)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * y * z == x * (y * z)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, (x + y) * z == x * z + y * z) → neg(0) * ((x : Num) * (y : Num) + ((z : Num) + neg(neg((w : Num) + z)))) + neg(neg((b : Num)) + neg((a : Num))) == a + b")))
}

///|
/// Tutorial/Custom_inference_rules.ml:169
fn step_9() -> Unit raise {
  let t135 = @term_syntax.parse_term("op_star")
  let t136 = @term_syntax.parse_term("(neg : (Num) -> Num)")
  let t137 = @term_syntax.parse_term("op_plus")
  let t138 = @list.List([@term_syntax.parse_term("0"), t137, t136, t135])
  ignore(@tactics.e(@tactics.disch_then((x139 : @kernel.Thm) => complete_tac(t138, x139))))
}

///|
/// Tutorial/Custom_inference_rules.ml:171
fn step_10() -> Unit raise {
  ignore(@tactics.e(@simp.asm_rewrite_tac(@list.List([]))))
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
}
