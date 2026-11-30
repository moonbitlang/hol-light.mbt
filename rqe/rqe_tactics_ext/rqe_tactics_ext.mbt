// Translated from upstream Rqe/rqe_tactics_ext.ml; edit this file directly.

///|
/// labels_flag
fn step_1() -> Unit raise {
  labels_flag_c.set(Ref::{ val: false })
}

///|
let labels_flag_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("labels_flag")

///|
/// `labels_flag`
pub fn labels_flag() -> Ref[Bool] {
  labels_flag_c.get()
}

///|
/// LABEL_ALL_TAC
fn step_2() -> Unit raise {
  let mk_label : (@list.List[String]) -> String raise = fn(x1 : @list.List[String]) -> String raise {
    let avoid = x1
    fn mk_one_label(x2 : Int64, x3 : @list.List[String]) -> String raise {
      let i = x2
      let avoid_1 = x3
      let label = ("Z-" + Int64::to_string(i))
      if !@lib.mem(label, avoid_1) {
        label
      } else {
        mk_one_label((i + 1L), avoid_1)
      }
    }
    mk_one_label(0L, avoid)
  }
  label_all_tac_c.set(fn(x11 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let (asl_1, w) = x11
    let aslp = Ref::{ val: asl_1 }
    let i12 = Ref::{ val: 0L }
    let n13 = (Int::to_int64(@lib.length(asl_1)) - 1L)
    while true {
      if (i12.val <= n13) {
        ()
      } else {
        break
      }
      let i_2 = i12.val
      {
        aslp.val = ((x4, x5) => update_label_l(mk_label, x4, x5))(i_2, aslp.val)
        ()
      }
      i12.val = (i12.val + 1L)
      ()
    }
    @tactics.all_tac((aslp.val, w))
  })
}

///|
let label_all_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("LABEL_ALL_TAC")

///|
/// `LABEL_ALL_TAC`
pub fn label_all_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (label_all_tac_c.get())(x)
}

///|
fn[TB] f_at_i_l(x6 : (TB) -> TB raise, x7 : Int64, x8 : @list.List[TB]) -> @list.List[TB] raise {
  let f = x6
  let j = x7
  match x8 {
    Empty => @list.List([])
    More(a, tail=b) => {
      if (j == 0L) {
        b.prepend(f(a))
      } else {
        f_at_i_l(f, (j - 1L), b).prepend(a)
      }
    }
  }
}

///|
fn[TA] update_label_l(mk_label : (@list.List[String]) -> String raise, x4 : Int64, x5 : @list.List[(String, TA)]) -> @list.List[(String, TA)] raise {
  let i_1 = x4
  let asl = x5
  let avoid_2 = @lib.map(fn(x9 : (String, TA)) -> String raise {
    x9.0
  }, asl)
  let current = @lib.el(@lib.int64_to_int(i_1), avoid_2)
  let new_label = mk_label(avoid_2)
  if (Int::to_int64(@lib.string_length(current)) > 0L) {
    asl
  } else {
    f_at_i_l(fn(x10 : (String, TA)) -> (String, TA) raise {
      let (_, y) = x10
      (new_label, y)
    }, i_1, asl)
  }
}

///|
/// `e`
pub fn e(x14 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) -> @tactics.Goalstack raise {
  let tac = x14
  @tactics.refine(@tactics.by(@tactics.valid(if labels_flag().val {
    @tactics.then_tac(tac, label_all_tac)
  } else {
    tac
  })))
}

///|
/// `prove_by_refinement`
pub fn prove_by_refinement(x15 : @kernel.Term, x16 : @list.List[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise]) -> @kernel.Thm raise {
  let (t, _ as tacl) = (x15, x16)
  let gstate = @tactics.mk_goalstate((@list.List([]), t))
  let (_, sgs, just) = @lib.rev_itlist(fn(x17 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise, x18 : ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let tac = x17
    let gs = x18
    @tactics.by(if labels_flag().val {
      @tactics.then_tac(tac, label_all_tac)
    } else {
      tac
    })(gs)
  }, tacl, gstate)
  let th = if @list.List::is_empty(sgs) {
    just(@tactics.null_inst, @list.List([]))
  } else {
    raise Failure("BY_REFINEMENT_PROOF: Unsolved goals")
  }
  let t_p = @kernel.concl(th)
  if (t_p == t) {
    th
  } else {
    try {
      @kernel.eq_mp(@equal.alpha_rule(t_p, t), th)
    } catch {
      Failure(_) => raise Failure("prove_by_refinement: generated wrong theorem")
      e => raise e
    }
  }
}

///|
/// exclude_list
fn step_3() -> Unit raise {
  exclude_list_c.set(Ref::{ val: @list.List(["=", "FINITE", "COND", "@", "forall", "?", "UNION", "DELETE", "CARD", "swap", "IN"]) })
}

///|
let exclude_list_c : @lib.Cell[Ref[@list.List[String]]] = @lib.Cell::new("exclude_list")

///|
/// `exclude_list`
pub fn exclude_list() -> Ref[@list.List[String]] {
  exclude_list_c.get()
}

///|
/// `get_var_list`
pub fn get_var_list(x19 : @kernel.Term) -> @list.List[(String, @kernel.HolType)] raise {
  let tm = x19
  fn get_var_list_1(x20 : @kernel.Term) -> @list.List[(String, @kernel.HolType)] raise {
    let tm_1 = x20
    match tm_1 {
      @kernel.Term::Var(name, ty) => @list.List([(name, ty)])
      @kernel.Term::Const(name_1, ty_1) => @list.List([(name_1, ty_1)])
      @kernel.Term::Abs(bv, bod) => {
        let t21 = get_var_list_1(bod)
        @lib.union(get_var_list_1(bv), t21)
      }
      @kernel.Term::Comb(s, t) => {
        let t22 = get_var_list_1(t)
        @lib.union(get_var_list_1(s), t22)
      }
    }
  }
  @lib.filter(fn(x23 : (String, @kernel.HolType)) -> Bool raise {
    let x = x23
    !@lib.mem(x.0, exclude_list().val)
  }, get_var_list_1(tm))
}

///|
/// `auto_theta`
pub fn auto_theta(x24 : @kernel.HolType, x25 : @kernel.HolType) -> @list.List[(@kernel.HolType, @kernel.HolType)] raise {
  let new_type = x24
  let old_type = x25
  let tyvar_prefix = "?"
  let is_generated : (String) -> Bool raise = fn(x26 : String) -> Bool raise {
    let ty_name = x26
    let first_char = @lib.hd(@lib.explode(ty_name))
    if (first_char == tyvar_prefix) {
      true
    } else {
      false
    }
  }
  match new_type {
    @kernel.HolType::Tyvar(ns) => {
      match old_type {
        @kernel.HolType::Tyvar(os) => {
          if is_generated(ns) {
            @list.List([(old_type, new_type)])
          } else {
            @list.List([])
          }
        }
        @kernel.HolType::Tyapp(old_name, old_list) => @list.List([(old_type, new_type)])
      }
    }
    @kernel.HolType::Tyapp(new_ty_op, new_ty_list) => {
      match old_type {
        @kernel.HolType::Tyvar(_) => @list.List([])
        @kernel.HolType::Tyapp(old_ty_op, old_ty_list) => {
          if (new_ty_op == old_ty_op) {
            @lib.itlist2(fn(x27 : @kernel.HolType, x28 : @kernel.HolType, x29 : @list.List[(@kernel.HolType, @kernel.HolType)]) -> @list.List[(@kernel.HolType, @kernel.HolType)] raise {
              let newt = x27
              let oldt = x28
              let b = x29
              @lib.union(auto_theta(newt, oldt), b)
            }, new_ty_list, old_ty_list, @list.List([]))
          } else {
            @list.List([])
          }
        }
      }
    }
  }
}

///|
/// `auto_theta_list`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] auto_theta_list(x30 : @list.List[(TA, @kernel.HolType)], x31 : @list.List[(TA, @kernel.HolType)]) -> @list.List[(@kernel.HolType, @kernel.HolType)] raise {
  let newl = x30
  let oldl = x31
  match newl {
    Empty => @list.List([])
    More(h, tail=t) => {
      let head_list = try {
        let (new_name, new_type) = h
        let old_type = @lib.assoc(new_name, oldl)
        auto_theta(new_type, old_type)
      } catch {
        Failure(_) => @list.List([])
        e => raise e
      }
      @lib.union(head_list, auto_theta_list(t, oldl))
    }
  }
}

///|
/// `auto_type`
pub fn auto_type(x32 : @kernel.Term, x33 : @kernel.Term) -> @kernel.Term raise {
  let new_tm = x32
  let old_tm = x33
  let old_list = get_var_list(old_tm)
  let new_list = get_var_list(new_tm)
  let theta = auto_theta_list(new_list, old_list)
  @kernel.inst(theta, new_tm)
}

///|
/// `auto_type_list`
pub fn auto_type_list(x34 : @kernel.Term, x35 : @list.List[@kernel.Term]) -> @kernel.Term raise {
  let tm = x34
  let tml = x35
  match tml {
    Empty => tm
    More(h, tail=t) => auto_type_list(auto_type(tm, h), t)
  }
}

///|
/// `auto_type_goal`
pub fn[TA] auto_type_goal(x36 : @kernel.Term, x37 : (@list.List[(TA, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
  let tm = x36
  let (asl, w) = x37
  let thm_list = @lib.unzip(asl).1
  let term_list = @lib.map(fn(x38 : @kernel.Thm) -> @kernel.Term raise {
    let x = x38
    @kernel.dest_thm(x).1
  }, thm_list)
  auto_type_list(tm, (@list.List([w])).concat(term_list))
}

///|
/// `TYPE_TAC`
pub fn type_tac(x39 : (@kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise, x40 : @kernel.Term, x41 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let _ as f = x39
  let tm = x40
  let (asl, w) as g = x41
  let typed_term = auto_type_goal(tm, g)
  f(typed_term)(g)
}

///|
/// `TYPE_TACL`
pub fn type_tacl(x42 : (@list.List[@kernel.Term]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise, x43 : @list.List[@kernel.Term], x44 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let _ as f = x42
  let tml = x43
  let (asl, w) as g = x44
  let typed_terms = @lib.map(fn(x47 : @kernel.Term) -> @kernel.Term raise {
    (fn(x45 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise) raise {
      fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        auto_type_goal(x45, x46)
      }
    })(x47)(g)
  }, tml)
  f(typed_terms)(g)
}

///|
/// `CLAIM`
pub fn claim(x48 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise) raise {
  let t = x48
  (x58 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => type_tac(fn(x57 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x50 : @kernel.Term) -> (((@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) raise {
      fn(x51 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s52 = @tactics.subgoal_then(x50, x51)
        fn(x53 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s52(x53)
        }
      }
    })(x57)(fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s55 = @tactics.mp_tac(x54)
      fn(x56 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s55(x56)
      }
    })
  }, t, x58)
}

///|
/// lem
fn step_4() -> Unit raise {
  lem_c.set(@class.taut(@term_syntax.parse_term("((a : Bool) == (b : Bool)) == ((a → b) && (b → a))")))
}

///|
let lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("lem")

///|
/// `lem`
pub fn lem() -> @kernel.Thm {
  lem_c.get()
}

///|
/// `MATCH_EQ_MP`
pub fn match_eq_mp(x59 : @kernel.Thm, x60 : @kernel.Thm) -> @kernel.Thm raise {
  let t1 = x59
  let t2 = x60
  try {
    @kernel.eq_mp(t1, t2)
  } catch {
    Failure(_) => {
      let k1 = @bool.spec_all(@simp.pure_rewrite_rule(@list.List([lem()]))(t1))
      let t61 = @bool.conjunct2(k1)
      let (left, right) = (@bool.conjunct1(k1), t61)
      try {
        @drule.match_mp(left)(t2)
      } catch {
        Failure(_) => {
          try {
            @drule.match_mp(right)(t2)
          } catch {
            Failure(_) => raise Failure("MATCH_EQ_MP")
            e => raise e
          }
        }
        e => raise e
      }
    }
    e => raise e
  }
}

///|
/// `MATCH_EQ_MP_TAC`
pub fn match_eq_mp_tac(x62 : @kernel.Thm) -> @tactics.Tactic raise {
  let thm = x62
  let (t1, t2) = @bool.eq_imp_rule(@bool.spec_all(thm))
  let t64 = @tactics.match_mp_tac(t2)
  @tactics.orelse_tac(@tactics.match_mp_tac(t1), t64)
}

///|
/// `REPEAT_N_CONV`
pub fn repeat_n_conv(x65 : Int64, x66 : (@kernel.Term) -> @kernel.Thm raise) -> @equal.Conv raise {
  let n = x65
  let conv = x66
  if (n == 0L) {
    @equal.all_conv
  } else {
    @equal.thenc(conv, repeat_n_conv((n - 1L), conv))
  }
}

///|
/// `REPEAT_N`
pub fn repeat_n(x68 : Int64, x69 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) -> @tactics.Tactic raise {
  let n = x68
  let tac = x69
  if (n == 0L) {
    @tactics.all_tac
  } else {
    @tactics.then_tac(tac, repeat_n((n - 1L), tac))
  }
}

///|
/// `dest_goal`
pub fn dest_goal(x71 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[(String, @kernel.Thm)], @kernel.Term)) raise {
  let g = x71
  let (asms, conc) = g
  (asms, conc)
}

///|
/// `DISJ_LCASE`
pub fn disj_lcase(x72 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let g = x72
  let (_, c) = dest_goal(g)
  let (l, r) = @basics.dest_disj(c)
  let thm = @bool.ispec(l, @class.excluded_middle())
  let t76 = @list.List([@tactics.then_tac(@tactics.disj1_tac, @tactics.first_assum(fn(x73 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s74 = @tactics.match_accept_tac(x73)
    fn(x75 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s74(x75)
    }
  })), @tactics.disj2_tac])
  @tactics.thenl(@tactics.disj_cases_tac(thm), t76)(g)
}

///|
/// `DISJ_RCASE`
pub fn disj_rcase(x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let g = x77
  let (_, c) = dest_goal(g)
  let (l, r) = @basics.dest_disj(c)
  let thm = @bool.ispec(r, @class.excluded_middle())
  let t81 = @list.List([@tactics.then_tac(@tactics.disj2_tac, @tactics.first_assum(fn(x78 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s79 = @tactics.match_accept_tac(x78)
    fn(x80 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s79(x80)
    }
  })), @tactics.disj1_tac])
  @tactics.thenl(@tactics.disj_cases_tac(thm), t81)(g)
}

///|
/// `CASES_ON`
pub fn cases_on_v1(x82 : @kernel.Term) -> @tactics.Tactic raise {
  let tm = x82
  let (ty, _) = @kernel.dest_type(@kernel.type_of(tm))
  match ty {
    "num" => {
      let t90 = @tactics.pop_assum(fn(x87 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s88 = @tactics.subst1_tac(x87)
        fn(x89 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s88(x89)
        }
      })
      let t91 = @tactics.then_tac(@tactics.pop_assum(@tactics.strip_assume_tac), t90)
      let t92 = @list.List([@tactics.pop_assum(fn(x84 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s85 = @tactics.subst1_tac(x84)
        fn(x86 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s85(x86)
        }
      }), t91])
      @tactics.thenl(@tactics.disj_cases_tac(@bool.spec(tm, @nums.num_cases())), t92)
    }
    "bool" => @tactics.disj_cases_tac(@bool.spec(tm, @class.excluded_middle()))
    _ => raise Failure("not a case type")
  }
}

///|
/// `CASES_ON`
pub fn cases_on(x93 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise) raise {
  let t = x93
  (x95 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => type_tac(cases_on_v1, t, x95)
}

///|
/// `EXISTS_TAC`
pub fn exists_tac(x96 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise) raise {
  let t = x96
  (x101 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => type_tac(fn(x98 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s99 = @tactics.exists_tac(x98)
    fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s99(x100)
    }
  }, t, x101)
}

///|
/// `REWRITE_ASSUMS`
pub fn rewrite_assums_v1(x102 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let thl = x102
  @tactics.rule_assum_tac(@simp.rewrite_rule(thl))
}

///|
/// `ONCE_REWRITE_ASSUMS`
pub fn once_rewrite_assums_v1(x104 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let thl = x104
  @tactics.rule_assum_tac(@simp.once_rewrite_rule(thl))
}

///|
/// `REWRITE_ALL`
pub fn rewrite_all(x106 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let thl = x106
  let t108 = @simp.rewrite_tac(thl)
  @tactics.then_tac(rewrite_assums_v1(thl), t108)
}

///|
/// `USE_IASSUM`
pub fn use_iassum(x109 : Int64) -> ((@tactics.ThmTactic) -> @tactics.Tactic raise) raise {
  let n = x109
  let t111 = ("Z-" + Int64::to_string(n))
  fn(x113 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s114 = ((x112 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise) => @tactics.use_then(t111, x112))(x113)
    fn(x115 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s114(x115)
    }
  }
}

///|
/// `PROVE_ASSUM_ANTECEDENT_TAC`
pub fn prove_assum_antecedent_tac(x116 : Int64, x117 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let n = x116
  let (asl, w) as g = x117
  let assum = @lib.assoc(("Z-" + Int64::to_string(n)), asl)
  let (ant, _) = @basics.dest_imp(@kernel.concl(assum))
  @tactics.subgoal_then(ant, fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x118
    use_iassum(n)(fn(x120 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x120
      @tactics.assume_tac(@drule.match_mp(y)(x))
    })
  })(g)
}

///|
/// `FALSE_ANTECEDENT_TAC`
pub fn false_antecedent_tac(x122 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let (asl, w) as g = x122
  let (l, r) = @basics.dest_imp(w)
  @tactics.subgoal_then(@bool.mk_neg(l), fn(x123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x123
    @simp.rewrite_tac(@list.List([x]))
  })(g)
}

///|
/// `REWRITE_ASSUMS`
pub fn rewrite_assums(x125 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let thl = x125
  @tactics.rule_assum_tac(@simp.rewrite_rule(thl))
}

///|
/// `ONCE_REWRITE_ASSUMS`
pub fn once_rewrite_assums(x127 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let thl = x127
  @tactics.rule_assum_tac(@simp.once_rewrite_rule(thl))
}

///|
/// `REWRITE_ALL_TAC`
pub fn rewrite_all_tac(x129 : @list.List[@kernel.Thm]) -> @tactics.Tactic raise {
  let l = x129
  let t131 = @simp.rewrite_tac(l)
  @tactics.then_tac(rewrite_assums(l), t131)
}

///|
/// `MATCH_MPL`
pub fn match_mpl(x132 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let thms = x132
  match thms {
    More(thm, tail=Empty) => thm
    More(impl_, tail=More(ant, tail=rest)) => match_mpl(rest.prepend(@drule.match_mp(impl_)(ant)))
    _ => raise @lib.MatchFailure("tscript.ml:216")
  }
}

///|
/// `MATCH_EQ_MPL`
pub fn match_eq_mpl(x133 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let thms = x133
  match thms {
    More(thm, tail=Empty) => thm
    More(impl_, tail=More(ant, tail=rest)) => match_eq_mpl(rest.prepend(match_eq_mp(impl_, ant)))
    _ => raise @lib.MatchFailure("tscript.ml:222")
  }
}

///|
/// `USE_ASSUM_LIST`
pub fn use_assum_list(x134 : @list.List[String], x135 : (@kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise, x136 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let l = x134
  let ttac = x135
  let (asl, w) as g = x136
  try {
    let l_p = @rqe_lib.assoc_list(l, asl)
    let l_p_p = @lib.map(ttac, l_p)
    @tactics.every(l_p_p)(g)
  } catch {
    Failure(_) => raise Failure("USE_ASSUM_LIST")
    e => raise e
  }
}

///|
/// `KEEP`
pub fn keep(x137 : @list.List[String], x138 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let l = x137
  let (asl, w) = x138
  try {
    let asl_p = @lib.filter(fn(x139 : (String, @kernel.Thm)) -> Bool raise {
      let x = x139
      @lib.mem(x.0, l)
    }, asl)
    @tactics.all_tac((asl_p, w))
  } catch {
    Failure(_) => raise Failure("USE_ASSUM_LIST")
    e => raise e
  }
}

///|
/// `PROVE_THM_ANTECEDENT_TAC`
pub fn prove_thm_antecedent_tac(x140 : @kernel.Thm) -> @tactics.Tactic raise {
  let thm = x140
  let (ant, cons) = @basics.dest_imp(@kernel.concl(thm))
  @tactics.subgoal_then(ant, fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x142
    @tactics.mp_tac(@drule.match_mp(thm)(x))
  })
}

///|
/// `MOVE_TO_FRONT`
pub fn move_to_front(x144 : String, x145 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let s = x144
  let (asl, w) = x145
  let (k, asl_p) = @lib.remove(fn(x146 : (String, @kernel.Thm)) -> Bool raise {
    let x = x146
    (x.0 == s)
  }, asl)
  @tactics.all_tac((asl_p.prepend(k), w))
}

///|
/// `IGNORE`
pub fn[TA] ignore_(x147 : TA) -> @tactics.Tactic raise {
  let x = x147
  @tactics.all_tac
}

///|
/// CCONTR_TAC
fn step_5() -> Unit raise {
  ccontr_tac_c.set(@tactics.then_tac(@tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(!(x : Bool) → false) → x"))), @tactics.strip_tac))
}

///|
let ccontr_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("CCONTR_TAC")

///|
/// `CCONTR_TAC`
pub fn ccontr_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (ccontr_tac_c.get())(x)
}

///|
/// DISCH_ASS
fn step_6() -> Unit raise {
  disch_ass_c.set(@tactics.disch_then(fn(x149 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let x = x149
    let t151 = @tactics.mp_tac(x)
    @tactics.then_tac(@tactics.assume_tac(x), t151)
  }))
}

///|
let disch_ass_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("DISCH_ASS")

///|
/// `DISCH_ASS`
pub fn disch_ass(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (disch_ass_c.get())(x)
}

///|
/// `pgoal`
pub fn pgoal(x152 : Unit) -> @tactics.Goalstack raise {
  let _ = x152
  @tactics.current_goalstack.val
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
}
