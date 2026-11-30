// Translated from upstream Jordan/tactics_ext.ml; edit this file directly.

///|
/// Jordan/tactics_ext.ml:3
fn step_1() -> Unit raise {
  @parse_ext_override_interface.unambiguous_interface(())
}

///|
/// Jordan/tactics_ext.ml:4
fn step_2() -> Unit raise {
  @parse_ext_override_interface.prioritize_real(())
}

///|
/// `print_rev_goal`
pub fn print_rev_goal(x1 : @list.List[(String, @kernel.Thm)], x2 : @kernel.Term) -> Unit raise {
  let (asl, w) = (x1, x2)
  {
    @pp.std_formatter.print_newline()
  }
  if !@list.List::is_empty(asl) {
    @tactics_fix.print_hyps(0L, asl)
    {
      @pp.std_formatter.print_newline()
    }
  } else {
    ()
  }
  @printer.print_qterm(w)
  {
    @pp.std_formatter.print_newline()
  }
}

///|
/// `print_rev_goalstate`
pub fn print_rev_goalstate(x3 : Int64, x4 : ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise)) -> Unit raise {
  let k = x3
  let gs = x4
  let (_, gl, _) = gs
  let n = Int::to_int64(@lib.length(gl))
  let s = if (n == 0L) {
    "No subgoals"
  } else {
    let t5 = (" (" + (Int64::to_string(n) + " total)"))
    let t6 = (" subgoal" + ((if (k > 1L) {
      "s"
    } else {
      ""
    }) + t5))
    (Int64::to_string(k) + t6)
  }
  @pp.std_formatter.print_string(s)
  {
    @pp.std_formatter.print_newline()
  }
  if @list.List::is_empty(gl) {
    ()
  } else {
    @lib.do_list(fn(x11 : Int64) -> Unit raise {
      (fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> Unit raise {
        print_rev_goal(x7.0, x7.1)
      })((fn(x10 : Int64) -> (@list.List[(String, @kernel.Thm)], @kernel.Term) raise {
        (fn(x8 : Int64) -> ((@list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)]) -> (@list.List[(String, @kernel.Thm)], @kernel.Term) raise) raise {
          fn(x9 : @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)]) -> (@list.List[(String, @kernel.Thm)], @kernel.Term) raise {
            @lib.el(@lib.int64_to_int(x8), x9)
          }
        })(x10)(gl)
      })(x11))
    }, @lib.rev(@lib.range(0L, (k - 1L))))
  }
}

///|
/// `print_rev_goalstack`
pub fn print_rev_goalstack(x12 : @list.List[((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise)]) -> Unit raise {
  let l = x12
  if @list.List::is_empty(l) {
    @pp.std_formatter.print_string("Empty goalstack")
  } else {
    if @list.List::is_empty(@lib.tl(l)) {
      let (_, gl, _) as gs = @lib.hd(l)
      print_rev_goalstate(1L, gs)
    } else {
      let (_, gl_1, _) as gs_1 = @lib.hd(l)
      let (_, gl0, _) = @lib.hd(@lib.tl(l))
      let t13 = Int::to_int64(@lib.length(gl0))
      let p = (Int::to_int64(@lib.length(gl_1)) - t13)
      let p_p = if (p < 1L) {
        1L
      } else {
        (p + 1L)
      }
      print_rev_goalstate(p_p, gs_1)
    }
  }
}

///|
/// `TAUT_TAC`
pub fn taut_tac(x14 : @kernel.Term) -> @tactics.Tactic raise {
  let t = x14
  @tactics.match_mp_tac(@class.taut(t))
}

///|
/// REP_GEN_TAC
fn step_3() -> Unit raise {
  rep_gen_tac_c.set(@tactics.repeat_tac(@tactics.gen_tac))
}

///|
let rep_gen_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("REP_GEN_TAC")

///|
/// `REP_GEN_TAC`
pub fn rep_gen_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (rep_gen_tac_c.get())(x)
}

///|
/// `SUBGOAL_TAC`
pub fn subgoal_tac(x16 : @kernel.Term) -> @tactics.Tactic raise {
  let t = x16
  @tactics.subgoal_then(t, fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s19 = @tactics.mp_tac(x18)
    fn(x20 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s19(x20)
    }
  })
}

///|
/// DISCH_ALL_TAC
fn step_4() -> Unit raise {
  let tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = taut_tac(@term_syntax.parse_term("((b : Bool) → (a : Bool) → (c : Bool)) → a && b → c"))
  disch_all_tac_c.set(@tactics.then_tac(rep_gen_tac, @tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.repeat_tac(tac), @tactics.disch_tac)), @tactics_refine.label_all_tac)))
}

///|
let disch_all_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("DISCH_ALL_TAC")

///|
/// `DISCH_ALL_TAC`
pub fn disch_all_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (disch_all_tac_c.get())(x)
}

///|
/// `UNDISCH_EL_TAC`
pub fn undisch_el_tac(x21 : Int64, x22 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let i = x21
  let (asl, w) = x22
  try {
    let t23 = @lib_ext.drop_(i, asl)
    let (sthm, asl_p) = (@lib.el(@lib.int64_to_int(i), asl), t23)
    let tm = @kernel.concl(@lib.el(@lib.int64_to_int(i), asl).1)
    let thm = sthm.1
    (@tactics.null_meta, @list.List([(asl_p, @bool.mk_imp(tm, w))]), fn(x24 : (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), x25 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let i_1 = x24
      match x25 {
        More(th, tail=Empty) => @bool.mp(th, @drule.instantiate_all(i_1, thm))
        _ => raise @lib.MatchFailure("tscript.ml:32")
      }
    })
  } catch {
    Failure(_) => raise Failure("UNDISCH_EL_TAC")
    e => raise e
  }
}

///|
let popl_tac_c : @lib.Cell[(@list.List[Int64]) -> @tactics.Tactic raise] = @lib.Cell::new("POPL_TAC")

///|
/// `POPL_TAC`
pub fn popl_tac(x : @list.List[Int64]) -> @tactics.Tactic raise {
  (popl_tac_c.get())(x)
}

///|
/// POPL_TAC
fn step_5() -> Unit raise {
  let pop_tac : (Int64) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise = fn(x26 : Int64) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let i = x26
    @tactics.then_tac((x28 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => undisch_el_tac(i, x28), taut_tac(@term_syntax.parse_term("(B : Bool) → (A : Bool) → B")))
  }
  let renumber : (Int64) -> ((@list.List[Int64]) -> @list.List[Int64] raise) raise = fn(x29 : Int64) -> ((@list.List[Int64]) -> @list.List[Int64] raise) raise {
    let i_1 = x29
    (x32 : @list.List[Int64]) => @lib.map(fn(x31 : Int64) -> Int64 raise {
      let j = x31
      if (j <= i_1) {
        j
      } else {
        (j - 1L)
      }
    }, x32)
  }
  fn popl_tac_rec(x33 : @list.List[Int64]) -> @tactics.Tactic raise {
    match x33 {
      Empty => @tactics.all_tac
      More(i_2, tail=b) => {
        let t36 = popl_tac_rec(renumber(i_2)(b))
        @tactics.then_tac(pop_tac(i_2), t36)
      }
    }
  }
  let popl_tac = popl_tac_rec
  popl_tac_c.set(popl_tac)
}

///|
let undisch_list_c : @lib.Cell[(@list.List[Int64]) -> @tactics.Tactic raise] = @lib.Cell::new("UNDISCH_LIST")

///|
/// `UNDISCH_LIST`
pub fn undisch_list(x : @list.List[Int64]) -> @tactics.Tactic raise {
  (undisch_list_c.get())(x)
}

///|
/// UNDISCH_LIST
fn step_6() -> Unit raise {
  let renumber : (Int64) -> ((@list.List[Int64]) -> @list.List[Int64] raise) raise = fn(x37 : Int64) -> ((@list.List[Int64]) -> @list.List[Int64] raise) raise {
    let i = x37
    (x40 : @list.List[Int64]) => @lib.map(fn(x39 : Int64) -> Int64 raise {
      let j = x39
      if (j <= i) {
        j
      } else {
        (j - 1L)
      }
    }, x40)
  }
  fn undisch_list_rec(x41 : @list.List[Int64]) -> @tactics.Tactic raise {
    match x41 {
      Empty => @tactics.all_tac
      More(i_1, tail=b) => @tactics.then_tac((x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => undisch_el_tac(i_1, x44), undisch_list_rec(renumber(i_1)(b)))
    }
  }
  let undisch_list = undisch_list_rec
  undisch_list_c.set(undisch_list)
}

///|
/// `goalthm`
pub type Goalthm = (@tactics.Goal) -> @kernel.Thm raise

///|
/// `HYP_INT`
pub fn hyp_int(x45 : Int64, x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise {
  let i = x45
  let (asl, _) = x46
  @lib.el(@lib.int64_to_int(i), asl).1
}

///|
/// `HYP`
pub fn hyp(x47 : String, x48 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise {
  let s = x47
  let (asl, w) = x48
  try {
    @lib.assoc(s, asl)
  } catch {
    Failure(_) => @lib.assoc(("Z-" + s), asl)
    e => raise e
  }
}

///|
/// `THM`
pub fn thm(x49 : @kernel.Thm, x50 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise {
  let thm_1 = x49
  thm_1
}

///|
/// `H_RULER`
pub fn h_ruler(x51 : (@list.List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise, x52 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise], x53 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x54 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let rule = x51
  let gthl = x52
  let gthm = x53
  let (asl, w) as g = x54
  let thl = @lib.map(fn(x55 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> @kernel.Thm raise {
    let x = x55
    x(g)
  }, gthl)
  let t56 = gthm(g)
  let th = rule(thl)(t56)
  @tactics.assume_tac(th)(g)
}

///|
/// `H_RULE_LIST`
pub fn h_rule_list(x57 : (@list.List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise, x58 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise], x59 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x60 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise {
  let rule = x57
  let gthl = x58
  let gthm = x59
  let g = x60
  let thl = @lib.map(fn(x61 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> @kernel.Thm raise {
    let x = x61
    x(g)
  }, gthl)
  let t62 = gthm(g)
  rule(thl)(t62)
}

///|
/// `H_RULE2`
pub fn h_rule2(x63 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise, x64 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x65 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> Goalthm raise {
  let _ as rule = x63
  let gthm1 = x64
  let gthm2 = x65
  (x69 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => h_rule_list(fn(x67 : @list.List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let thl = x67
    fn(x68 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x68
      rule(@lib.hd(thl))(th)
    }
  }, @list.List([gthm1]), gthm2, x69)
}

///|
/// `H_RULE`
pub fn h_rule(x70 : (@kernel.Thm) -> @kernel.Thm raise, x71 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> Goalthm raise {
  let _ as rule = x70
  let gthm = x71
  (x75 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => h_rule_list(fn(x73 : @list.List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x74 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x74
      rule(th)
    }
  }, @list.List([]), gthm, x75)
}

///|
/// `H_TTAC`
pub fn h_ttac(x76 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise, x77 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x78 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let ttac = x76
  let gthm = x77
  let g = x78
  ttac(gthm(g))(g)
}

///|
/// H_ASSUME_TAC
fn step_7() -> Unit raise {
  h_assume_tac_c.set(fn(x84 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      ((x82 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x83 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => h_ttac(fn(x79 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s80 = @tactics.assume_tac(x79)
        fn(x81 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s80(x81)
        }
      }, x82, x83))(x84, x85)
    }
  })
}

///|
let h_assume_tac_c : @lib.Cell[(Goalthm) -> @tactics.Tactic raise] = @lib.Cell::new("H_ASSUME_TAC")

///|
/// `H_ASSUME_TAC`
pub fn h_assume_tac(x : Goalthm) -> @tactics.Tactic raise {
  (h_assume_tac_c.get())(x)
}

///|
/// `INPUT`
pub fn input(x86 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> @tactics.Tactic raise {
  let gth = x86
  @tactics.then_tac(h_assume_tac(gth), @tactics_refine.label_all_tac)
}

///|
/// `H_VAL2`
pub fn h_val2(x88 : (@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise, x89 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x90 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> @tactics.Tactic raise {
  let _ as rule = x88
  let gthm1 = x89
  let gthm2 = x90
  (x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => h_ruler(fn(x92 : @list.List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let thl = x92
    fn(x93 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x93
      rule(@lib.hd(thl))(th)
    }
  }, @list.List([gthm1]), gthm2, x94)
}

///|
/// H_CONJ
fn step_8() -> Unit raise {
  h_conj_c.set(fn(x99 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> ((((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x100 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s101 = ((x97 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x98 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val2(fn(x95 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x96 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.conj(x95, x96)
        }
      }, x97, x98))(x99, x100)
      fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s101(x102)
      }
    }
  })
}

///|
let h_conj_c : @lib.Cell[(Goalthm) -> ((Goalthm) -> @tactics.Tactic raise) raise] = @lib.Cell::new("H_CONJ")

///|
/// `H_CONJ`
pub fn h_conj(x : Goalthm) -> ((Goalthm) -> @tactics.Tactic raise) raise {
  (h_conj_c.get())(x)
}

///|
/// H_MATCH_MP
fn step_9() -> Unit raise {
  h_match_mp_c.set(fn(x105 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> ((((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x106 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s107 = ((x103 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x104 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val2(@drule.match_mp, x103, x104))(x105, x106)
      fn(x108 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s107(x108)
      }
    }
  })
}

///|
let h_match_mp_c : @lib.Cell[(Goalthm) -> ((Goalthm) -> @tactics.Tactic raise) raise] = @lib.Cell::new("H_MATCH_MP")

///|
/// `H_MATCH_MP`
pub fn h_match_mp(x : Goalthm) -> ((Goalthm) -> @tactics.Tactic raise) raise {
  (h_match_mp_c.get())(x)
}

///|
/// `H_REWRITE_RULE`
pub fn h_rewrite_rule(x109 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise], x110 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> @tactics.Tactic raise {
  let gthml = x109
  let gth = x110
  (x112 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => h_ruler(@simp.rewrite_rule, gthml, gth, x112)
}

///|
/// `H_ONCE_REWRITE_RULE`
pub fn h_once_rewrite_rule(x113 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise], x114 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> @tactics.Tactic raise {
  let gthml = x113
  let gth = x114
  (x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => h_ruler(@simp.once_rewrite_rule, gthml, gth, x116)
}

///|
/// H_SIMP_RULE
fn step_10() -> Unit raise {
  h_simp_rule_c.set(fn(x120 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise]) -> ((((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x121 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      fn(x122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        ((x117 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise], x118 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x119 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => h_ruler(@simp.simp_rule, x117, x118, x119))(x120, x121, x122)
      }
    }
  })
}

///|
let h_simp_rule_c : @lib.Cell[(@list.List[Goalthm]) -> ((Goalthm) -> @tactics.Tactic raise) raise] = @lib.Cell::new("H_SIMP_RULE")

///|
/// `H_SIMP_RULE`
pub fn h_simp_rule(x : @list.List[Goalthm]) -> ((Goalthm) -> @tactics.Tactic raise) raise {
  (h_simp_rule_c.get())(x)
}

///|
/// `H_VAL`
pub fn h_val(x123 : (@kernel.Thm) -> @kernel.Thm raise, x124 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> @tactics.Tactic raise {
  let _ as rule = x123
  let gthm = x124
  (x128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => h_ruler(fn(x126 : @list.List[@kernel.Thm]) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    fn(x127 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x127
      rule(th)
    }
  }, @list.List([]), gthm, x128)
}

///|
/// H
fn step_11() -> Unit raise {
  h_c.set(fn(x129 : (@kernel.Thm) -> @kernel.Thm raise) -> ((((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x130 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s131 = h_val(x129, x130)
      fn(x132 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s131(x132)
      }
    }
  })
}

///|
let h_c : @lib.Cell[((@kernel.Thm) -> @kernel.Thm raise) -> ((Goalthm) -> @tactics.Tactic raise) raise] = @lib.Cell::new("H")

///|
/// `H`
pub fn h(x : (@kernel.Thm) -> @kernel.Thm raise) -> ((Goalthm) -> @tactics.Tactic raise) raise {
  (h_c.get())(x)
}

///|
/// H_CONJUNCT1
fn step_12() -> Unit raise {
  h_conjunct1_c.set((x133 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val(@bool.conjunct1, x133))
}

///|
let h_conjunct1_c : @lib.Cell[(Goalthm) -> @tactics.Tactic raise] = @lib.Cell::new("H_CONJUNCT1")

///|
/// `H_CONJUNCT1`
pub fn h_conjunct1(x : Goalthm) -> @tactics.Tactic raise {
  (h_conjunct1_c.get())(x)
}

///|
/// H_CONJUNCT2
fn step_13() -> Unit raise {
  h_conjunct2_c.set((x134 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val(@bool.conjunct2, x134))
}

///|
let h_conjunct2_c : @lib.Cell[(Goalthm) -> @tactics.Tactic raise] = @lib.Cell::new("H_CONJUNCT2")

///|
/// `H_CONJUNCT2`
pub fn h_conjunct2(x : Goalthm) -> @tactics.Tactic raise {
  (h_conjunct2_c.get())(x)
}

///|
/// H_EQT_INTRO
fn step_14() -> Unit raise {
  h_eqt_intro_c.set((x135 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val(@bool.eqt_intro, x135))
}

///|
let h_eqt_intro_c : @lib.Cell[(Goalthm) -> @tactics.Tactic raise] = @lib.Cell::new("H_EQT_INTRO")

///|
/// `H_EQT_INTRO`
pub fn h_eqt_intro(x : Goalthm) -> @tactics.Tactic raise {
  (h_eqt_intro_c.get())(x)
}

///|
/// H_EQT_ELIM
fn step_15() -> Unit raise {
  h_eqt_elim_c.set((x136 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val(@bool.eqt_elim, x136))
}

///|
let h_eqt_elim_c : @lib.Cell[(Goalthm) -> @tactics.Tactic raise] = @lib.Cell::new("H_EQT_ELIM")

///|
/// `H_EQT_ELIM`
pub fn h_eqt_elim(x : Goalthm) -> @tactics.Tactic raise {
  (h_eqt_elim_c.get())(x)
}

///|
/// `H_SPEC`
pub fn h_spec(x137 : @kernel.Term) -> ((Goalthm) -> @tactics.Tactic raise) raise {
  let t = x137
  (x140 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val((x139 : @kernel.Thm) => @bool.spec(t, x139), x140)
}

///|
/// `H_GEN`
pub fn h_gen(x141 : @kernel.Term) -> ((Goalthm) -> @tactics.Tactic raise) raise {
  let t = x141
  (x144 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val((x143 : @kernel.Thm) => @bool.gen(t, x143), x144)
}

///|
/// H_DISJ1
fn step_16() -> Unit raise {
  h_disj1_c.set(fn(x151 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> ((@kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
    fn(x152 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x145 : @kernel.Term) -> ((((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
        let t = x145
        (x150 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val(fn(x149 : @kernel.Thm) -> @kernel.Thm raise {
          (fn(x147 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            fn(x148 : @kernel.Term) -> @kernel.Thm raise {
              @bool.disj1(x147, x148)
            }
          })(x149)(t)
        }, x150)
      })(x152)(x151)
    }
  })
}

///|
let h_disj1_c : @lib.Cell[(Goalthm) -> ((@kernel.Term) -> @tactics.Tactic raise) raise] = @lib.Cell::new("H_DISJ1")

///|
/// `H_DISJ1`
pub fn h_disj1(x : Goalthm) -> ((@kernel.Term) -> @tactics.Tactic raise) raise {
  (h_disj1_c.get())(x)
}

///|
/// `H_DISJ2`
pub fn h_disj2(x153 : @kernel.Term) -> ((Goalthm) -> @tactics.Tactic raise) raise {
  let t = x153
  (x156 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val((x155 : @kernel.Thm) => @bool.disj2(t, x155), x156)
}

///|
/// H_NOT_ELIM
fn step_17() -> Unit raise {
  h_not_elim_c.set((x157 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val(@bool.not_elim, x157))
}

///|
let h_not_elim_c : @lib.Cell[(Goalthm) -> @tactics.Tactic raise] = @lib.Cell::new("H_NOT_ELIM")

///|
/// `H_NOT_ELIM`
pub fn h_not_elim(x : Goalthm) -> @tactics.Tactic raise {
  (h_not_elim_c.get())(x)
}

///|
/// H_NOT_INTRO
fn step_18() -> Unit raise {
  h_not_intro_c.set((x158 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val(@bool.not_intro, x158))
}

///|
let h_not_intro_c : @lib.Cell[(Goalthm) -> @tactics.Tactic raise] = @lib.Cell::new("H_NOT_INTRO")

///|
/// `H_NOT_INTRO`
pub fn h_not_intro(x : Goalthm) -> @tactics.Tactic raise {
  (h_not_intro_c.get())(x)
}

///|
/// H_EQF_ELIM
fn step_19() -> Unit raise {
  h_eqf_elim_c.set((x159 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val(@bool.eqf_elim, x159))
}

///|
let h_eqf_elim_c : @lib.Cell[(Goalthm) -> @tactics.Tactic raise] = @lib.Cell::new("H_EQF_ELIM")

///|
/// `H_EQF_ELIM`
pub fn h_eqf_elim(x : Goalthm) -> @tactics.Tactic raise {
  (h_eqf_elim_c.get())(x)
}

///|
/// H_EQF_INTRO
fn step_20() -> Unit raise {
  h_eqf_intro_c.set((x160 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_val(@bool.eqf_intro, x160))
}

///|
let h_eqf_intro_c : @lib.Cell[(Goalthm) -> @tactics.Tactic raise] = @lib.Cell::new("H_EQF_INTRO")

///|
/// `H_EQF_INTRO`
pub fn h_eqf_intro(x : Goalthm) -> @tactics.Tactic raise {
  (h_eqf_intro_c.get())(x)
}

///|
/// &&&
fn step_21() -> Unit raise {
  op_amp_amp_amp_c.set(fn(x165 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> ((((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) raise) raise {
    fn(x166 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) raise {
      let s167 = ((x163 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x164 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) => h_rule2(fn(x161 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
        fn(x162 : @kernel.Thm) -> @kernel.Thm raise {
          @bool.conj(x161, x162)
        }
      }, x163, x164))(x165, x166)
      fn(x168 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise {
        s167(x168)
      }
    }
  })
}

///|
let op_amp_amp_amp_c : @lib.Cell[(Goalthm) -> ((Goalthm) -> Goalthm raise) raise] = @lib.Cell::new("&&&")

///|
/// `&&&`
pub fn op_amp_amp_amp(x : Goalthm) -> ((Goalthm) -> Goalthm raise) raise {
  (op_amp_amp_amp_c.get())(x)
}

///|
/// `H_UNDISCH_TAC`
pub fn h_undisch_tac(x169 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let gthm = x169
  let g = x170
  let tm = @kernel.concl(gthm(g))
  @tactics.undisch_tac(tm)(g)
}

///|
/// `thm_op`
pub fn thm_op(x171 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x172 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x173 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise {
  let gt1 = x171
  let gt2 = x172
  let g = x173
  if @basics.is_eq(@basics.strip_forall(@kernel.concl(gt1(g))).1) {
    let t174 = gt2(g)
    @simp.rewrite_rule(@list.List([gt1(g)]))(t174)
  } else {
    let t175 = gt2(g)
    @drule.match_mp(gt1(g))(t175)
  }
}

///|
/// `COMBO`
pub fn combo(x176 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise]) -> Goalthm raise {
  let gthl = x176
  @lib.end_itlist(fn(x178 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise, x179 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise) raise {
    fn(x180 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise {
      thm_op(x178, x179, x180)
    }
  }, gthl)
}

///|
/// INPUT_COMBO
fn step_22() -> Unit raise {
  input_combo_c.set(fn(x181 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Thm raise]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    input(combo(x181))
  })
}

///|
let input_combo_c : @lib.Cell[(@list.List[Goalthm]) -> @tactics.Tactic raise] = @lib.Cell::new("INPUT_COMBO")

///|
/// `INPUT_COMBO`
pub fn input_combo(x : @list.List[Goalthm]) -> @tactics.Tactic raise {
  (input_combo_c.get())(x)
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
}
