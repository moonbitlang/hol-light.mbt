// Translated from upstream Cadical/ldrup.ml; edit this file directly.

///|
/// problem_dir
fn step_1() -> Unit raise {
  problem_dir_c.set(Ref::{ val: "/tmp" })
}

///|
let problem_dir_c : @lib.Cell[Ref[String]] = @lib.Cell::new("problem_dir")

///|
/// `problem_dir`
pub fn problem_dir() -> Ref[String] {
  problem_dir_c.get()
}

///|
/// LRAT_PROVE_GEN
fn step_2() -> Unit raise {
  let ptm = @term_syntax.parse_term("(p : Bool)")
  let qtm = @term_syntax.parse_term("(q : Bool)")
  let orth = @kernel.refl(@kernel.rator(@kernel.rator(@bool.mk_disj(ptm, ptm))))
  let number_clauses : ((@list.List[@list.List[Int64]], @kernel.Thm)) -> @lib.Func[Int64, (@list.List[Int64], @kernel.Thm)] raise = (x5 : (@list.List[@list.List[Int64]], @kernel.Thm)) => aux_l(@lib.undefined(), 1L, x5)
  let pth = @bool.spec(ptm, @class.taut(@term_syntax.parse_term("∀ p : Bool, (!p → false) == p")))
  let dedrup_rule : (@kernel.Thm) -> @kernel.Thm raise = fn(x6 : @kernel.Thm) -> @kernel.Thm raise {
    let th_1 = x6
    @kernel.eq_mp(@kernel.inst_rule(@list.List([(@kernel.rand(@equal.lhand(@kernel.concl(th_1))), ptm)]), pth), th_1)
  }
  let orify : ((Int64, @kernel.Thm)) -> ((@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise) raise = fn(x7 : (Int64, @kernel.Thm)) -> ((@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise) raise {
    let (c_2, th_2) = x7
    fn(x8 : @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise {
      let uths = x8
      let t9 = (th_2, @kernel.mk_comb_rule(orth, th_2))
      @lib.update((-(c_2)), t9, uths)
    }
  }
  let nth = @bool.spec(ptm, @class.taut(@term_syntax.parse_term("∀ p : Bool, !p == (p == false)")))
  let pth_1 = @bool.spec(ptm, @class.taut(@term_syntax.parse_term("∀ p : Bool, p == (!p == false)")))
  let equify : ((Int64, @kernel.Thm)) -> ((@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise) raise = fn(x10 : (Int64, @kernel.Thm)) -> ((@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise) raise {
    let (c_3, th_3) = x10
    fn(x11 : @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise {
      let uths_1 = x11
      let tm = @kernel.concl(th_3)
      let th_p = if (c_3 < 0L) {
        @kernel.eq_mp(@kernel.inst_rule(@list.List([(@kernel.rand(tm), ptm)]), nth), th_3)
      } else {
        @kernel.eq_mp(@kernel.inst_rule(@list.List([(tm, ptm)]), pth_1), th_3)
      }
      let th_p_p = @kernel.mk_comb_rule(orth, th_p)
      @lib.update((-(c_3)), (th_p, th_p_p), uths_1)
    }
  }
  let upth_l = @bool.spec(ptm, @class.taut(@term_syntax.parse_term("∀ p : Bool, (false || p) == p")))
  let upth_r = @bool.spec(ptm, @class.taut(@term_syntax.parse_term("∀ p : Bool, (p || false) == p")))
  let upth_b = @class.taut(@term_syntax.parse_term("(false || false) == false"))
  lrat_prove_gen_c.set(fn(x12 : (Int64) -> @kernel.Term raise) -> ((String) -> ((String) -> @kernel.Thm raise) raise) raise {
    let amap = x12
    fn(x13 : String) -> ((String) -> @kernel.Thm raise) raise {
      let cnfname = x13
      fn(x14 : String) -> @kernel.Thm raise {
        let lratname = x14
        let adjust : (String) -> String raise = fn(x15 : String) -> String raise {
          let s = x15
          if @lib.filename_is_relative(s) {
            @lib.filename_concat(problem_dir().val, s)
          } else {
            s
          }
        }
        let probfile = adjust(cnfname)
        let lratfile = adjust(lratname)
        let prb = @dimacs.read_dimacs(probfile)
        let ctm = @dimacs.term_of_clauses(amap)(prb)
        let nvars = @lib.rev_itlist((x21 : @list.List[Int64], x22 : Int64) => @lib.rev_itlist(fn(x19 : Int64, x20 : Int64) -> Int64 raise {
          (fn(x16 : Int64) -> ((Int64) -> Int64 raise) raise {
            fn(x17 : Int64) -> Int64 raise {
              if (x16 >= x17) {
                x16
              } else {
                x17
              }
            }
          })((fn(x18 : Int64) -> Int64 raise {
            Int64::abs(x18)
          })(x19))(x20)
        }, x21, x22), prb, 0L)
        let upth_l_pos = @lib.array_init((nvars + 1L), fn(x23 : Int64) -> @kernel.Thm raise {
          let v = x23
          if (v == 0L) {
            upth_b
          } else {
            @kernel.inst_rule(@list.List([(amap(v), ptm)]), upth_l)
          }
        })
        let upth_l_neg = @lib.array_init((nvars + 1L), fn(x24 : Int64) -> @kernel.Thm raise {
          let v_1 = x24
          if (v_1 == 0L) {
            upth_b
          } else {
            @kernel.inst_rule(@list.List([(@bool.mk_neg(amap(v_1)), ptm)]), upth_l)
          }
        })
        let upth_r_pos = @lib.array_init((nvars + 1L), fn(x25 : Int64) -> @kernel.Thm raise {
          let v_2 = x25
          if (v_2 == 0L) {
            upth_b
          } else {
            @kernel.inst_rule(@list.List([(amap(v_2), ptm)]), upth_r)
          }
        })
        let upth_r_neg = @lib.array_init((nvars + 1L), fn(x26 : Int64) -> @kernel.Thm raise {
          let v_3 = x26
          if (v_3 == 0L) {
            upth_b
          } else {
            @kernel.inst_rule(@list.List([(@bool.mk_neg(amap(v_3)), ptm)]), upth_r)
          }
        })
        let upth_t_pos = @lib.array_init((nvars + 1L), fn(x27 : Int64) -> @kernel.Thm raise {
          let v_4 = x27
          @kernel.refl(@kernel.rator(@equal.lhand(@kernel.concl(@lib.array_get(upth_r_pos, @lib.int64_to_int(v_4))))))
        })
        let upth_t_neg = @lib.array_init((nvars + 1L), fn(x28 : Int64) -> @kernel.Thm raise {
          let v_5 = x28
          @kernel.refl(@kernel.rator(@equal.lhand(@kernel.concl(@lib.array_get(upth_r_neg, @lib.int64_to_int(v_5))))))
        })
        let unitprop : (@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> (((@list.List[Int64], @kernel.Thm)) -> (Int64, @kernel.Thm) raise) raise = fn(x29 : @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> (((@list.List[Int64], @kernel.Thm)) -> (Int64, @kernel.Thm) raise) raise {
          let uths_2 = x29
          fn conv(x31 : @list.List[Int64], x32 : @kernel.Term) -> ((Int64, @kernel.Thm)) raise {
            let (cl_1, tm_1) = (x31, x32)
            match (cl_1, tm_1) {
              (More(c_4, tail=Empty), _) => {
                try {
                  (0L, @lib.apply(uths_2, c_4).0)
                } catch {
                  Failure(_) => (c_4, @kernel.refl(tm_1))
                  e => raise e
                }
              }
              (More(c_5, tail=cs_1), @kernel.Term::Comb(@kernel.Term::Comb(_, l), r)) => {
                let (rl, rth) = conv(cs_1, r)
                try {
                  let (lth, lth_p) = @lib.apply(uths_2, c_5)
                  let th_4 = @kernel.mk_comb_rule(lth_p, rth)
                  (rl, @kernel.trans(th_4, if (rl < 0L) {
                    @lib.array_get(upth_l_neg, @lib.int64_to_int((-(rl))))
                  } else {
                    @lib.array_get(upth_l_pos, @lib.int64_to_int(rl))
                  }))
                } catch {
                  Failure(_) => (c_5, if (c_5 < 0L) {
                    let t33 = @lib.array_get(upth_r_neg, @lib.int64_to_int((-(c_5))))
                    @kernel.trans(@kernel.mk_comb_rule(@lib.array_get(upth_t_neg, @lib.int64_to_int((-(c_5)))), rth), t33)
                  } else {
                    let t34 = @lib.array_get(upth_r_pos, @lib.int64_to_int(c_5))
                    @kernel.trans(@kernel.mk_comb_rule(@lib.array_get(upth_t_pos, @lib.int64_to_int(c_5)), rth), t34)
                  })
                  e => raise e
                }
              }
              _ => raise Failure("UNITPROP: Sanity check")
            }
          }
          fn(x35 : (@list.List[Int64], @kernel.Thm)) -> (Int64, @kernel.Thm) raise {
            let (cl_2, th_5) = x35
            let (d, th_p_1) = conv(cl_2, @kernel.concl(th_5))
            (d, @kernel.eq_mp(th_p_1, th_5))
          }
        }
        let pth_lor = @bool.undisch(@bool.specl(@list.List([ptm, qtm]), @class.taut(@term_syntax.parse_term("∀ p : Bool, ∀ q : Bool, !(p || q) → p == false"))))
        let pth_ror = @bool.undisch(@bool.specl(@list.List([ptm, qtm]), @class.taut(@term_syntax.parse_term("∀ p : Bool, ∀ q : Bool, !(p || q) → !q"))))
        let pth_ide = @bool.spec(ptm, @class.taut(@term_syntax.parse_term("∀ p : Bool, !p == (p == false)")))
        let nrule : ((Int64, @kernel.Thm)) -> (Int64, @kernel.Thm) raise = fn(x48 : (Int64, @kernel.Thm)) -> (Int64, @kernel.Thm) raise {
          let (c_7, th_7) = x48
          match @kernel.concl(th_7) {
            @kernel.Term::Comb(_, t) => {
              let t49 = @kernel.eq_mp(@kernel.inst_rule(@list.List([(t, ptm)]), pth_ide), th_7)
              ((-(c_7)), t49)
            }
            _ => raise @lib.MatchFailure("tscript.ml:105")
          }
        }
        fn rule_1(x50 : @list.List[Int64], x51 : @kernel.Thm) -> @list.List[(Int64, @kernel.Thm)] raise {
          let (cl_3, th_8) = (x50, x51)
          match (cl_3, @kernel.concl(th_8)) {
            (More(c_8, tail=Empty), _) => @list.List([nrule((c_8, th_8))])
            (More(c_9, tail=cs_2), @kernel.Term::Comb(_, @kernel.Term::Comb(@kernel.Term::Comb(_, l_1), r_1))) => {
              let iptho : (@kernel.Thm) -> @kernel.Thm raise = (x52 : @kernel.Thm) => @kernel.inst_rule(@list.List([(l_1, ptm), (r_1, qtm)]), x52)
              let th1_1 = @kernel.eq_mp(@kernel.deduct_antisym_rule(th_8, iptho(pth_lor)), th_8)
              let th2_1 = @kernel.eq_mp(@kernel.deduct_antisym_rule(th_8, iptho(pth_ror)), th_8)
              let t53 = rule_1(cs_2, th2_1)
              t53.prepend(((-(c_9)), th1_1))
            }
            (Empty, _) => @list.List([])
            _ => raise Failure("NEGATE_CLAUSE: sanity check")
          }
        }
        let negate_clause : ((@list.List[Int64], @kernel.Thm)) -> @list.List[(Int64, @kernel.Thm)] raise = fn(x54 : (@list.List[Int64], @kernel.Thm)) -> @list.List[(Int64, @kernel.Thm)] raise {
          rule_1(x54.0, x54.1)
        }
        fn process_lrat(x57 : @lib.InChannel, x58 : Int64, x59 : @lib.Func[Int64, (@list.List[Int64], @kernel.Thm)]) -> ((@list.List[Int64], @kernel.Thm)) raise {
          let fd = x57
          let m = x58
          let cls_2 = x59
          match (try {
            Some(@lib.input_line(fd))
          } catch {
            @lib.EndOfFile => None
            e => raise e
          }) {
            Some(s_1) => {
              match @lib.string_split_on_char(' ', s_1) {
                More(ns, tail=More("d", tail=dnums)) => {
                  let n_2 = @lib.int64_of_string(ns)
                  let cls_p = @lib.rev_itlist(fn(x63 : String, x64 : @lib.Func[Int64, (@list.List[Int64], @kernel.Thm)]) -> @lib.Func[Int64, (@list.List[Int64], @kernel.Thm)] raise {
                    (fn(x60 : Int64) -> ((@lib.Func[Int64, (@list.List[Int64], @kernel.Thm)]) -> @lib.Func[Int64, (@list.List[Int64], @kernel.Thm)] raise) raise {
                      fn(x61 : @lib.Func[Int64, (@list.List[Int64], @kernel.Thm)]) -> @lib.Func[Int64, (@list.List[Int64], @kernel.Thm)] raise {
                        @lib.undefine(x60, x61)
                      }
                    })((fn(x62 : String) -> Int64 raise {
                      @lib.int64_of_string(x62)
                    })(x63))(x64)
                  }, dnums, cls_2)
                  process_lrat(fd, n_2, cls_p)
                }
                More(ns_1, tail=clap) => {
                  let n_3 = @lib.int64_of_string(ns_1)
                  let clans = @lib.map(fn(x65 : String) -> Int64 raise {
                    @lib.int64_of_string(x65)
                  }, clap)
                  let i = Int::to_int64(@lib.index(0L, clans))
                  let (c_10, u) = @lib.chop_list(@lib.int64_to_int(i), clans)
                  let cls_p_1 = ((x55, x56) => lrat_add_l(amap, negate_clause, unitprop, equify, orify, dedrup_rule, x55, x56))((n_3, c_10, @lib.butlast(@lib.tl(u))), cls_2)
                  process_lrat(fd, n_3, cls_p_1)
                }
                _ => raise Failure("PROCESS_LRAT: Can't parse input line")
              }
            }
            None => @lib.apply(cls_2, m)
          }
        }
        let cls_3 = number_clauses((prb, @kernel.assume_rule(ctm)))
        let fd_1 = try {
          @lib.open_in(lratfile)
        } catch {
          @lib.SysError(_) => raise Failure(("LRAT_PROVE: can't open " + lratfile))
          e => raise e
        }
        let (_, fth_1) = process_lrat(fd_1, 0L, cls_3)
        let _ = @lib.close_in(fd_1)
        @bool.not_intro(@bool.disch(ctm, fth_1))
      }
    }
  })
}

///|
let lrat_prove_gen_c : @lib.Cell[((Int64) -> @kernel.Term raise) -> ((String) -> ((String) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("LRAT_PROVE_GEN")

///|
/// `LRAT_PROVE_GEN`
pub fn lrat_prove_gen(x : (Int64) -> @kernel.Term raise) -> ((String) -> ((String) -> @kernel.Thm raise) raise) raise {
  (lrat_prove_gen_c.get())(x)
}

///|
fn[TA] aux_l(x1 : @lib.Func[Int64, (TA, @kernel.Thm)], x2 : Int64, x3 : (@list.List[TA], @kernel.Thm)) -> @lib.Func[Int64, (TA, @kernel.Thm)] raise {
  let f = x1
  let n = x2
  let (cl, th) = x3
  match cl {
    More(c, tail=Empty) => @lib.update(n, (c, th), f)
    More(c_1, tail=cs) => {
      let (th1, th2) = @bool.conj_pair(th)
      let t4 = (n + 1L)
      aux_l(@lib.update(n, (c_1, th1), f), t4, (cs, th2))
    }
    _ => raise Failure("number_clauses: there are no clauses")
  }
}

///|
fn[TB : Eq + @lib.OCompare + @lib.OHash] unitprops_l(unitprop : (@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> (((@list.List[Int64], @kernel.Thm)) -> (Int64, @kernel.Thm) raise) raise, equify : ((Int64, @kernel.Thm)) -> ((@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise) raise, orify : ((Int64, @kernel.Thm)) -> ((@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise) raise, x36 : @lib.Func[TB, (@list.List[Int64], @kernel.Thm)]) -> ((@list.List[(Int64, @kernel.Thm)]) -> ((@list.List[TB]) -> @kernel.Thm raise) raise) raise {
  let cls = x36
  fn rule(x38 : @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)], x39 : @list.List[TB]) -> @kernel.Thm raise {
    let uths_3 = x38
    let pf = x39
    match pf {
      More(c_6, tail=ops) => {
        let t40 = @lib.apply(cls, c_6)
        let (p, th_6) = unitprop(uths_3)(t40)
        if (p == 0L) {
          th_6
        } else {
          rule(equify((p, th_6))(uths_3), ops)
        }
      }
      Empty => raise Failure("UNITPROPS: did not reach a contradiction")
    }
  }
  fn(x41 : @list.List[(Int64, @kernel.Thm)]) -> ((@list.List[TB]) -> @kernel.Thm raise) raise {
    let dths = x41
    let t46 = @lib.rev_itlist(fn(x43 : (Int64, @kernel.Thm), x44 : @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise {
      let s45 = orify(x43)
      s45(x44)
    }, dths, @lib.undefined())
    (x47 : @list.List[TB]) => rule(t46, x47)
  }
}

///|
fn[TC : Eq + @lib.OCompare + @lib.OHash] lrat_add_l(amap : (Int64) -> @kernel.Term raise, negate_clause : ((@list.List[Int64], @kernel.Thm)) -> @list.List[(Int64, @kernel.Thm)] raise, unitprop : (@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> (((@list.List[Int64], @kernel.Thm)) -> (Int64, @kernel.Thm) raise) raise, equify : ((Int64, @kernel.Thm)) -> ((@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise) raise, orify : ((Int64, @kernel.Thm)) -> ((@lib.Func[Int64, (@kernel.Thm, @kernel.Thm)]) -> @lib.Func[Int64, (@kernel.Thm, @kernel.Thm)] raise) raise, dedrup_rule : (@kernel.Thm) -> @kernel.Thm raise, x55 : (TC, @list.List[Int64], @list.List[TC]), x56 : @lib.Func[TC, (@list.List[Int64], @kernel.Thm)]) -> @lib.Func[TC, (@list.List[Int64], @kernel.Thm)] raise {
  let (n_1, cl_4, pf_1) = x55
  let cls_1 = x56
  let ctm_1 = @dimacs.term_of_clause(amap)(cl_4)
  let ctm_p = @bool.mk_neg(ctm_1)
  let dths_1 = negate_clause((cl_4, @kernel.assume_rule(ctm_p)))
  let fth = ((x36) => unitprops_l(unitprop, equify, orify, x36))(cls_1)(dths_1)(pf_1)
  let th_9 = dedrup_rule(@bool.disch(ctm_p, fth))
  @lib.update(n_1, (cl_4, th_9), cls_1)
}

///|
/// `LRAT_PROVE`
pub fn lrat_prove(x66 : (Int64) -> @kernel.Term raise, x67 : String) -> @kernel.Thm raise {
  let amap = x66
  let basename = x67
  let t68 = (basename + ".lrat")
  let t69 = (basename + ".cnf")
  lrat_prove_gen(amap)(t69)(t68)
}

///|
/// `LRAT_REFUTE_GEN`
pub fn lrat_refute_gen(x70 : (Int64) -> @kernel.Term raise, x71 : String, x72 : String) -> @kernel.Thm raise {
  let amap = x70
  let cnfname = x71
  let lratname = x72
  @bool.undisch(@bool.not_elim(lrat_prove_gen(amap)(cnfname)(lratname)))
}

///|
/// `LRAT_REFUTE`
pub fn lrat_refute(x73 : (Int64) -> @kernel.Term raise, x74 : String) -> @kernel.Thm raise {
  let amap = x73
  let basename = x74
  let t75 = (basename + ".lrat")
  lrat_refute_gen(amap, (basename + ".cnf"), t75)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
