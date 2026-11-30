// Translated from upstream Examples/kb.ml; edit this file directly.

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
/// `LIST_MK_COMB`
pub fn list_mk_comb(x38 : @kernel.Term, x39 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let f = x38
  let ths = x39
  @lib.rev_itlist(fn(x40 : @kernel.Thm, x41 : @kernel.Thm) -> @kernel.Thm raise {
    let s = x40
    let t = x41
    @kernel.mk_comb_rule(t, s)
  }, ths, @kernel.refl(f))
}

///|
/// `listcases`
pub fn[TA, TB, TC] listcases(x42 : (@kernel.Term) -> (((TC) -> ((@kernel.Thm) -> TB raise) raise) -> @list.List[TA] raise) raise, x43 : (TC) -> ((@list.List[@kernel.Thm]) -> TB raise) raise, x44 : @list.List[@kernel.Term], x45 : @list.List[TA]) -> @list.List[TA] raise {
  let fn_ = x42
  let rfn = x43
  let lis = x44
  let acc = x45
  match lis {
    Empty => acc
    More(h, tail=t) => {
      let t53 = listcases(fn_, fn(x50 : TC) -> ((@list.List[@kernel.Thm]) -> TB raise) raise {
        let i_1 = x50
        fn(x51 : @list.List[@kernel.Thm]) -> TB raise {
          let t_p = x51
          let t52 = t_p.prepend(@kernel.refl(h))
          rfn(i_1)(t52)
        }
      }, t, acc)
      fn_(h)(fn(x46 : TC) -> ((@kernel.Thm) -> TB raise) raise {
        let i = x46
        fn(x47 : @kernel.Thm) -> TB raise {
          let h_p = x47
          let t49 = @lib.map(fn(x48 : @kernel.Term) -> @kernel.Thm raise {
            @kernel.refl(x48)
          }, t).prepend(h_p)
          rfn(i)(t49)
        }
      }).concat(t53)
    }
  }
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
/// `fixvariables`
pub fn fixvariables(x65 : String, x66 : @kernel.Thm) -> @kernel.Thm raise {
  let s = x65
  let th = x66
  let t67 = @kernel.freesl(@kernel.hyp(th))
  let fvs = @lib.subtract(@kernel.frees(@kernel.concl(th)), t67)
  let gvs = @lib.map2(fn(x68 : @kernel.Term, x69 : Int64) -> @kernel.Term raise {
    let v = x68
    let n = x69
    let t70 = @kernel.type_of(v)
    @kernel.mk_var((s + Int64::to_string(n)), t70)
  }, fvs, @lib.range(1L, Int::to_int64(@lib.length(fvs))))
  @kernel.inst_rule(@lib.zip(gvs, fvs), th)
}

///|
/// `renamepair`
pub fn renamepair(x71 : @kernel.Thm, x72 : @kernel.Thm) -> ((@kernel.Thm, @kernel.Thm)) raise {
  let (th1, th2) = (x71, x72)
  let t73 = fixvariables("y", th2)
  (fixvariables("x", th1), t73)
}

///|
/// `crit1`
pub fn crit1(x74 : @list.List[@kernel.Term], x75 : @kernel.Thm, x76 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let w = x74
  let eq1 = x75
  let eq2 = x76
  let (l1, r1) = @kernel.dest_eq(@kernel.concl(eq1))
  let (l2, r2) = @kernel.dest_eq(@kernel.concl(eq2))
  overlaps(w, eq1, l2, fn(x77 : @list.List[(@kernel.Term, @kernel.Term)]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let i = x77
    fn(x78 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x78
      let t79 = @kernel.inst_rule(i, eq2)
      @kernel.trans(@equal.sym(@kernel.inst_rule(i, th)), t79)
    }
  })
}

///|
/// `thm_union`
pub fn thm_union(x80 : @list.List[@kernel.Thm], x81 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
  let l1 = x80
  let l2 = x81
  @lib.itlist(fn(x82 : @kernel.Thm, x83 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
    let th = x82
    let ths = x83
    let th_p = fixvariables("x", th)
    let tm = @kernel.concl(th_p)
    if @lib.exists(fn(x84 : @kernel.Thm) -> Bool raise {
      let th_p_p = x84
      (@kernel.concl(th_p_p) == tm)
    }, ths) {
      ths
    } else {
      ths.prepend(th_p)
    }
  }, l1, l2)
}

///|
/// `critical_pairs`
pub fn critical_pairs(x85 : @list.List[@kernel.Term], x86 : @kernel.Thm, x87 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let w = x85
  let tha = x86
  let thb = x87
  let (th1, th2) = renamepair(tha, thb)
  let t88 = @kernel.concl(th2)
  if (@kernel.concl(th1) == t88) {
    crit1(w, th1, th2)
  } else {
    let t90 = thm_union(crit1(w, th2, th1), @list.List([]))
    @lib.filter(fn(x89 : @kernel.Thm) -> Bool raise {
      let th = x89
      let (l, r) = @kernel.dest_eq(@kernel.concl(th))
      (l != r)
    }, thm_union(crit1(w, th1, th2), t90))
  }
}

///|
/// `normalize_and_orient`
pub fn normalize_and_orient(x91 : @list.List[@kernel.Term], x92 : @list.List[@kernel.Thm], x93 : @kernel.Thm) -> @kernel.Thm raise {
  let w = x91
  let eqs = x92
  let th = x93
  let th_p = @simp.gen_rewrite_rule(fn(x94 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s95 = @equal.top_depth_conv(x94)
    fn(x96 : @kernel.Term) -> @kernel.Thm raise {
      s95(x96)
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
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] status(x97 : (@list.List[TA], @list.List[TB]), x98 : @list.List[TA]) -> Unit raise {
  let (eqs, crs) = x97
  let eqs0 = x98
  if ((eqs == eqs0) && (@lib.mod_int64(Int::to_int64(@lib.length(crs)), 1000L) != 0L)) {
    ()
  } else {
    let t99 = (" equations and " + (Int64::to_string(Int::to_int64(@lib.length(crs))) + " pending critical pairs"))
    @pp.std_formatter.print_string((Int64::to_string(Int::to_int64(@lib.length(eqs))) + t99))
    {
      @pp.std_formatter.print_newline()
    }
  }
}

///|
/// `left_reducible`
pub fn left_reducible(x100 : @list.List[@kernel.Thm], x101 : @kernel.Thm) -> Bool raise {
  let eqs = x100
  let eq = x101
  let t109 = @kernel.concl(eq)
  @lib.can(@equal.changed_conv(@simp.gen_rewrite_conv(fn(x108 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    (fn(x102 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s103 = @equal.land_conv(x102)
      fn(x104 : @kernel.Term) -> @kernel.Thm raise {
        s103(x104)
      }
    })((fn(x105 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s106 = @equal.once_depth_conv(x105)
      fn(x107 : @kernel.Term) -> @kernel.Thm raise {
        s106(x107)
      }
    })(x108))
  }, eqs)), t109)
}

///|
/// `complete`
pub fn complete(x110 : @list.List[@kernel.Term], x111 : (@list.List[@kernel.Thm], @list.List[@kernel.Thm])) -> @list.List[@kernel.Thm] raise {
  let w = x110
  let (eqs, crits) = x111
  match crits {
    More(eq, tail=ocrits) => {
      let trip = try {
        let eq_p = normalize_and_orient(w, eqs, eq)
        let (s_p, t_p) = @kernel.dest_eq(@kernel.concl(eq_p))
        if (s_p == t_p) {
          (eqs, ocrits)
        } else {
          let (crits_p, eqs_p) = @lib.partition((x112 : @kernel.Thm) => left_reducible(@list.List([eq_p]), x112), eqs)
          let eqs_p_p = eqs_p.prepend(eq_p)
          (eqs_p_p, ocrits.concat(crits_p.concat(@lib.itlist(fn(x116 : @kernel.Thm, x117 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
            (fn(x113 : @list.List[@kernel.Thm]) -> ((@list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise) raise {
              fn(x114 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
                x113.concat(x114)
              }
            })(((x115 : @kernel.Thm) => critical_pairs(w, eq_p, x115))(x116))(x117)
          }, eqs_p_p, @list.List([])))))
        }
      } catch {
        Failure(_) => {
          if @lib.exists((x119 : @kernel.Thm) => @lib.can((x118 : @kernel.Thm) => normalize_and_orient(w, eqs, x118), x119), ocrits) {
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
pub fn complete_equations(x120 : @list.List[@kernel.Term], x121 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
  let wts = x120
  let eqs = x121
  let eqs_p = @lib.map((x122 : @kernel.Thm) => normalize_and_orient(wts, @list.List([]), x122), eqs)
  complete(wts, (@list.List([]), eqs_p))
}

///|
/// Examples/kb.ml:201
fn step_1() -> Unit raise {
  let t125 = @list.List([@bool.spec_all(@kernel.assume_rule(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, (i : (Num) -> Num)(a) * (a * b) == b")))])
  let t123 = @term_syntax.parse_term("(i : (Num) -> Num)")
  let t124 = @term_syntax.parse_term("op_star")
  ignore(complete_equations(@list.List([@term_syntax.parse_term("1"), t124, t123]), t125))
}

///|
/// Examples/kb.ml:208
fn step_2() -> Unit raise {
  let t126 = @list.List([@bool.spec_all(@kernel.assume_rule(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, ∀ c : Num, a * b * (b * c) == b")))])
  ignore(complete_equations(@list.List([@term_syntax.parse_term("op_star")]), t126))
}

///|
/// Examples/kb.ml:215
fn step_3() -> Unit raise {
  let t130 = @lib.map(@bool.spec_all, @bool.conjuncts_rule(@kernel.assume_rule(@term_syntax.parse_term("(∀ a : Num, ∀ b : Num, a - a * b == b) && (∀ a : Num, ∀ b : Num, a * b - b == a) && (∀ a : Num, a * 1 == a) && (∀ a : Num, 1 * a == a)"))))
  let t127 = @term_syntax.parse_term("op_minus")
  let t128 = @term_syntax.parse_term("op_plus")
  let t129 = @term_syntax.parse_term("op_star")
  ignore(complete_equations(@list.List([@term_syntax.parse_term("1"), t129, t128, t127]), t130))
}

///|
/// Examples/kb.ml:227
fn step_4() -> Unit raise {
  let t132 = @lib.map(@bool.spec_all, @bool.conjuncts_rule(@kernel.assume_rule(@term_syntax.parse_term("(f : (A) -> A)(f(f(f(f((c : A)))))) == c && f(f(f(c))) == c"))))
  let t131 = @term_syntax.parse_term("(f : (A) -> A)")
  ignore(complete_equations(@list.List([@term_syntax.parse_term("(c : A)"), t131]), t132))
}

///|
/// eqs
fn step_5() -> Unit raise {
  eqs_v1_c.set(@lib.map(@bool.spec_all, @bool.conjuncts_rule(@kernel.assume_rule(@term_syntax.parse_term("(∀ x : Num, 1 * x == x) && (∀ x : Num, (i : (Num) -> Num)(x) * x == 1) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * y * z == x * (y * z))")))))
}

///|
let eqs_v1_c : @lib.Cell[@list.List[@kernel.Thm]] = @lib.Cell::new("eqs")

///|
/// `eqs`
pub fn eqs_v1() -> @list.List[@kernel.Thm] {
  eqs_v1_c.get()
}

///|
/// Examples/kb.ml:239
fn step_6() -> Unit raise {
  let t133 = @term_syntax.parse_term("(i : (Num) -> Num)")
  let t134 = @term_syntax.parse_term("op_star")
  ignore(complete_equations(@list.List([@term_syntax.parse_term("1"), t134, t133]), eqs_v1()))
}

///|
/// eqs
fn step_7() -> Unit raise {
  eqs_c.set(@lib.map(@bool.spec_all, @bool.conjuncts_rule(@kernel.assume_rule(@term_syntax.parse_term("(∀ x : Num, 0 + x == x) && (∀ x : Num, (neg : (Num) -> Num)(x) + x == 0) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x + y + z == x + (y + z)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * y * z == x * (y * z)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, (x + y) * z == x * z + y * z)")))))
}

///|
let eqs_c : @lib.Cell[@list.List[@kernel.Thm]] = @lib.Cell::new("eqs")

///|
/// `eqs`
pub fn eqs() -> @list.List[@kernel.Thm] {
  eqs_c.get()
}

///|
/// nreqs
fn step_8() -> Unit raise {
  let t135 = @term_syntax.parse_term("op_star")
  let t136 = @term_syntax.parse_term("(neg : (Num) -> Num)")
  let t137 = @term_syntax.parse_term("op_plus")
  nreqs_c.set(complete_equations(@list.List([@term_syntax.parse_term("0"), t137, t136, t135]), eqs()))
}

///|
let nreqs_c : @lib.Cell[@list.List[@kernel.Thm]] = @lib.Cell::new("nreqs")

///|
/// `nreqs`
pub fn nreqs() -> @list.List[@kernel.Thm] {
  nreqs_c.get()
}

///|
/// `COMPLETE_TAC`
pub fn complete_tac(x138 : @list.List[@kernel.Term], x139 : @kernel.Thm) -> @tactics.Tactic raise {
  let w = x138
  let th = x139
  let eqs_1 = @lib.map(@bool.spec_all, @bool.conjuncts_rule(@bool.spec_all(th)))
  let eqs_p = complete_equations(w, eqs_1)
  @tactics.map_every(fn(x144 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s142 = @tactics.assume_tac(x141)
      fn(x143 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s142(x143)
      }
    })(@bool.gen_all(x144))
  }, eqs_p)
}

///|
/// Examples/kb.ml:277
fn step_9() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("(∀ x : Num, 1 * x == x) && (∀ x : Num, (i : (Num) -> Num)(x) * x == 1) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * y * z == x * (y * z)) → (∀ x : Num, ∀ y : Num, i(y) * (i(i(i(x * i(y)))) * x) == 1)")))
}

///|
/// Examples/kb.ml:282
fn step_10() -> Unit raise {
  let t145 = @term_syntax.parse_term("(i : (Num) -> Num)")
  let t146 = @term_syntax.parse_term("op_star")
  let t147 = @list.List([@term_syntax.parse_term("1"), t146, t145])
  ignore(@tactics.e(@tactics.disch_then((x148 : @kernel.Thm) => complete_tac(t147, x148))))
}

///|
/// Examples/kb.ml:283
fn step_11() -> Unit raise {
  ignore(@tactics.e(@simp.asm_rewrite_tac(@list.List([]))))
}

///|
/// Examples/kb.ml:285
fn step_12() -> Unit raise {
  ignore(@tactics.g(@term_syntax.parse_term("(∀ x : Num, 0 + x == x) && (∀ x : Num, (neg : (Num) -> Num)(x) + x == 0) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x + y + z == x + (y + z)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * y * z == x * (y * z)) && (∀ x : Num, ∀ y : Num, ∀ z : Num, (x + y) * z == x * z + y * z) → neg(0) * ((x : Num) * (y : Num) + ((z : Num) + neg(neg((w : Num) + z)))) + neg(neg((b : Num)) + neg((a : Num))) == a + b")))
}

///|
/// Examples/kb.ml:293
fn step_13() -> Unit raise {
  let t149 = @term_syntax.parse_term("op_star")
  let t150 = @term_syntax.parse_term("(neg : (Num) -> Num)")
  let t151 = @term_syntax.parse_term("op_plus")
  let t152 = @list.List([@term_syntax.parse_term("0"), t151, t150, t149])
  ignore(@tactics.e(@tactics.disch_then((x153 : @kernel.Thm) => complete_tac(t152, x153))))
}

///|
/// Examples/kb.ml:295
fn step_14() -> Unit raise {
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
  step_11()
  step_12()
  step_13()
  step_14()
}
