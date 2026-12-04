// Translated from upstream Minisat/minisat_resolve.ml; edit this file directly.

///|
/// `toVar`
pub fn tovar(x1 : @kernel.Term) -> @kernel.Term raise {
  let p = x1
  if @basics.is_neg(p) {
    @kernel.rand(p)
  } else {
    p
  }
}

///|
let not_not_elim_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("NOT_NOT_ELIM")

///|
/// `NOT_NOT_ELIM`
pub fn not_not_elim(x : @kernel.Thm) -> @kernel.Thm raise {
  (not_not_elim_c.get())(x)
}

///|
let not_not_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NOT_NOT_CONV")

///|
/// `NOT_NOT_CONV`
pub fn not_not_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (not_not_conv_c.get())(x)
}

///|
/// NOT_NOT_ELIM, NOT_NOT_CONV
fn step_1() -> Unit raise {
  let t = @kernel.mk_var("t", @kernel.bool_ty)
  let not_not2 = @bool.spec_all(@sat_script.not_not())
  let (not_not_elim, not_not_conv) = (fn(x2 : @kernel.Thm) -> @kernel.Thm raise {
    let th = x2
    @kernel.eq_mp(@kernel.inst_rule(@list.List([(@kernel.rand(@kernel.rand(@kernel.concl(th))), t)]), not_not2), th)
  }, fn(x3 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x3
    @kernel.inst_rule(@list.List([(@kernel.rand(@kernel.rand(tm)), t)]), not_not2)
  })
  not_not_elim_c.set(not_not_elim)
  not_not_conv_c.set(not_not_conv)
}

///|
/// `l2hh`
pub fn[TA] l2hh(x4 : @list.List[TA]) -> ((TA, TA, @list.List[TA])) raise {
  match x4 {
    More(h0, tail=More(h1, tail=t)) => (h0, h1, t)
    _ => raise Failure("Match failure in l2hh")
  }
}

///|
/// `mk_sat_var`
pub fn mk_sat_var(x5 : @lib.Func[@kernel.Term, @kernel.Term], x6 : Int64) -> @kernel.Term raise {
  let lfn = x5
  let n = x6
  let rv = @dimacs_tools.lookup_sat_num((n + 1L))
  @lib.tryapplyd(lfn, rv, rv)
}

///|
/// `get_var_num`
pub fn[TA] get_var_num(x7 : TA, x8 : @kernel.Term) -> Int64 raise {
  let _ = x7
  let v = x8
  (@dimacs_tools.lookup_sat_var(v) - 1L)
}

///|
/// dualise
fn step_2() -> Unit raise {
  let pth_and = @class.taut(@term_syntax.parse_term("(false || false) == false"))
  let pth_not = @class.taut(@term_syntax.parse_term("!true == false"))
  fn refute_disj(x9 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x9
    match tm {
      @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("\\/", _) as op, l), r) => {
        let t10 = refute_disj(r)
        @kernel.trans(@kernel.mk_comb_rule(@equal.ap_term(op, refute_disj(l)), t10), pth_and)
      }
      @kernel.Term::Comb(@kernel.Term::Const("~", _) as l_1, r_1) => @kernel.trans(@equal.ap_term(l_1, @bool.eqt_intro(@kernel.assume_rule(r_1))), pth_not)
      _ => @kernel.assume_rule(@bool.mk_iff(tm, @sat_common_tools.f_tm()))
    }
  }
  dualise_c.set(fn(x11 : @lib.Func[@kernel.Term, @kernel.Term]) -> ((@sorted_map.SortedMap[@kernel.Term, @kernel.Thm]) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Term, @kernel.Thm) raise) raise) {
    let lfn = x11
    let instantiate_all_underlying : (@kernel.Thm) -> @kernel.Thm raise = fn(x13 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x13
      let fvs = @basics.thm_frees(th)
      let tms = @lib.map(fn(x14 : @kernel.Term) -> @kernel.Term {
        let v = x14
        @lib.tryapplyd(lfn, v, v)
      }, fvs)
      @kernel.inst_rule(@lib.zip(tms, fvs), th)
    }
    fn(x15 : @sorted_map.SortedMap[@kernel.Term, @kernel.Thm]) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Term, @kernel.Thm) raise) {
      let mcth = x15
      fn(x16 : @kernel.Term) -> (@kernel.Thm, @kernel.Term, @kernel.Thm) raise {
        let t = x16
        let t17 = match mcth.get(t) {
          Some(v) => v
          None => raise @lib.NotFound
        }
        (@kernel.eq_mp(instantiate_all_underlying(refute_disj(t)), t17), @sat_common_tools.t_tm(), @bool.truth())
      }
    }
  })
}

///|
let dualise_c : @lib.Cell[(@lib.Func[@kernel.Term, @kernel.Term]) -> ((@sorted_map.SortedMap[@kernel.Term, @kernel.Thm]) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Term, @kernel.Thm) raise) raise) raise] = @lib.Cell::new("dualise")

///|
/// `dualise`
pub fn dualise(x : @lib.Func[@kernel.Term, @kernel.Term]) -> ((@sorted_map.SortedMap[@kernel.Term, @kernel.Thm]) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Term, @kernel.Thm) raise) raise) raise {
  (dualise_c.get())(x)
}

///|
/// `prepareRootClause`
pub fn preparerootclause(x18 : @lib.Func[@kernel.Term, @kernel.Term], x19 : @sorted_map.SortedMap[@kernel.Term, @kernel.Thm], x20 : FixedArray[@minisat_parse.Clause], x21 : (@kernel.Term, @sorted_set.SortedSet[(Bool, Int64)]), x22 : Int64) -> ((@kernel.Thm, @sorted_set.SortedSet[(Bool, Int64)])) raise {
  let lfn = x18
  let mcth = x19
  let cl = x20
  let (t, lns) = x21
  let ci = x22
  let (th, dl, cdef) = dualise(lfn)(mcth)(t)
  let _ = @lib.array_set(cl, @lib.int64_to_int(ci), @minisat_parse.Clause::Root(@minisat_parse.Rootc::Rthm(th, lns, dl, cdef)))
  (th, lns)
}

///|
/// `exception Fn_get_clause__match`
pub(all) suberror Fn_get_clause__match {
  Fn_get_clause__match
}

///|
/// `exception Fn_get_root_clause__match`
pub(all) suberror Fn_get_root_clause__match {
  Fn_get_root_clause__match
}

///|
/// `getRootClause`
pub fn getrootclause(x23 : FixedArray[@minisat_parse.Clause], x24 : Int64) -> ((@kernel.Thm, @sorted_set.SortedSet[(Bool, Int64)], @kernel.Term, @kernel.Thm)) raise {
  let cl = x23
  let ci = x24
  let res = match @lib.array_get(cl, @lib.int64_to_int(ci)) {
    @minisat_parse.Clause::Root(@minisat_parse.Rootc::Rthm(t, lns, dl, cdef)) => (t, lns, dl, cdef)
    _ => raise Fn_get_root_clause__match::Fn_get_root_clause__match
  }
  res
}

///|
/// `getClause`
pub fn getclause(x25 : @lib.Func[@kernel.Term, @kernel.Term], x26 : @sorted_map.SortedMap[@kernel.Term, @kernel.Thm], x27 : FixedArray[@minisat_parse.Clause], x28 : Int64) -> ((@kernel.Thm, @sorted_set.SortedSet[(Bool, Int64)])) raise {
  let lfn = x25
  let mcth = x26
  let cl = x27
  let ci = x28
  let res = match @lib.array_get(cl, @lib.int64_to_int(ci)) {
    @minisat_parse.Clause::Root(@minisat_parse.Rootc::Ll(t, lns)) => preparerootclause(lfn, mcth, cl, (t, lns), ci)
    @minisat_parse.Clause::Root(@minisat_parse.Rootc::Rthm(t_1, lns_1, _, _)) => (t_1, lns_1)
    @minisat_parse.Clause::Chain(_, _) => raise Fn_get_clause__match::Fn_get_clause__match
    @minisat_parse.Clause::Learnt(th, lns_2) => (th, lns_2)
    @minisat_parse.Clause::Blank => raise Fn_get_clause__match::Fn_get_clause__match
  }
  res
}

///|
/// resolve
fn step_3() -> Unit raise {
  let pth = @bool.undisch(@class.taut(@term_syntax.parse_term("false → (p : Bool)")))
  let p = @kernel.concl(pth)
  let f_tm = @lib.hd(@kernel.hyp(pth))
  resolve_c.set(fn(x29 : @kernel.Term) -> ((Bool) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) {
    let v = x29
    fn(x30 : Bool) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) {
      let n0 = x30
      fn(x31 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) {
        let rth0 = x31
        fn(x32 : @kernel.Thm) -> @kernel.Thm raise {
          let rth1 = x32
          let t33 = if n0 {
            rth0
          } else {
            rth1
          }
          let th0 = @kernel.deduct_antisym_rule(@kernel.inst_rule(@list.List([(v, p)]), pth), t33)
          let t34 = if n0 {
            rth1
          } else {
            rth0
          }
          let th1 = @kernel.deduct_antisym_rule(@kernel.inst_rule(@list.List([(@bool.mk_iff(v, f_tm), p)]), pth), t34)
          @kernel.eq_mp(th1, th0)
        }
      }
    }
  })
}

///|
let resolve_c : @lib.Cell[(@kernel.Term) -> ((Bool) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise] = @lib.Cell::new("resolve")

///|
/// `resolve`
pub fn resolve(x : @kernel.Term) -> ((Bool) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise) raise {
  (resolve_c.get())(x)
}

///|
/// `resolveClause`
pub fn resolveclause(x35 : @lib.Func[@kernel.Term, @kernel.Term], x36 : @sorted_map.SortedMap[@kernel.Term, @kernel.Thm], x37 : FixedArray[@minisat_parse.Clause], x38 : Int64, x39 : Int64, x40 : (Int64, Int64)) -> Unit raise {
  let lfn = x35
  let mcth = x36
  let cl = x37
  let vi = x38
  let rci = x39
  let (c0i, c1i) = x40
  let ((rth0, lns0), (rth1, _)) = @sat_common_tools.pair_map((x41 : Int64) => getclause(lfn, mcth, cl, x41), (c0i, c1i))
  let piv = mk_sat_var(lfn, vi)
  let n0 = @lib.mem(piv, @kernel.hyp(rth0))
  let rth = resolve(piv)(n0)(rth0)(rth1)
  let _ = @lib.array_set(cl, @lib.int64_to_int(rci), @minisat_parse.Clause::Learnt(rth, lns0))
  ()
}

///|
/// `resolveChain`
pub fn resolvechain(x42 : @lib.Func[@kernel.Term, @kernel.Term], x43 : @sorted_map.SortedMap[@kernel.Term, @kernel.Thm], x44 : FixedArray[@minisat_parse.Clause], x45 : Int64) -> Unit raise {
  let lfn = x42
  let mcth = x43
  let cl = x44
  let rci = x45
  let (nl, _) = match @lib.array_get(cl, @lib.int64_to_int(rci)) {
    @minisat_parse.Clause::Chain(l, ll) => (l, ll)
    _ => raise Failure("resolveChain")
  }
  let (vil, cil) = @lib.unzip(nl)
  let vil_1 = @lib.tl(vil)
  let (c0i, c1i, _) = l2hh(cil)
  let _ = resolveclause(lfn, mcth, cl, @lib.hd(vil_1), rci, (c0i, c1i))
  let _ = @lib.do_list(fn(x46 : (Int64, Int64)) -> Unit raise {
    let (vi, ci) = x46
    resolveclause(lfn, mcth, cl, vi, rci, (ci, rci))
  }, @lib.tl(@lib.tl(nl)))
  ()
}

///|
/// `unsatProveResolve`
pub fn unsatproveresolve(x47 : @lib.Func[@kernel.Term, @kernel.Term], x48 : @sorted_map.SortedMap[@kernel.Term, @kernel.Thm], x49 : (FixedArray[@minisat_parse.Clause], @list.List[Int64], Int64)) -> @kernel.Thm raise {
  let lfn = x47
  let mcth = x48
  let (cl, sk, srl) = x49
  let _ = @lib.do_list((x50 : Int64) => resolvechain(lfn, mcth, cl, x50), @lib.rev(sk))
  let rth = match @lib.array_get(cl, @lib.int64_to_int((srl - 1L))) {
    @minisat_parse.Clause::Learnt(th, _) => th
    _ => raise Failure("unsatProveTrace")
  }
  rth
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
}
