// Translated from upstream Rqe/rqe_main.ml; edit this file directly.

///|
/// `TRAPOUT`
pub fn[TA, TB] trapout(x1 : (TB) -> ((TA) -> @kernel.Thm raise) raise, x2 : TB, x3 : TA, x4 : @kernel.Term) -> @kernel.Thm raise {
  let cont = x1
  let mat_thm = x2
  let ex_thms = x3
  let fm = x4
  try {
    cont(mat_thm)(ex_thms)
  } catch {
    @inferisign.Isign((false_thm, ex_thms_1)) => {
      let ftm = @basics.mk_eq(fm, @lift_qelim.f_tm())
      let fthm = @bool.contr(ftm, false_thm)
      let ex_thms_p = @lib.sort(fn(x5 : (@kernel.Term, @kernel.Thm), x6 : (@kernel.Term, @kernel.Thm)) -> Bool raise {
        let x = x5
        let y = x6
        @signs.xterm_lt(y.0, x.0)
      }, ex_thms_1)
      let fthm_p = @lib.rev_itlist(fn(x7 : (@kernel.Term, @kernel.Thm), x8 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.choose_rule(x7.0, x7.1, x8)
      }, ex_thms_p, fthm)
      fthm_p
    }
    e => raise e
  }
}

///|
/// `get_repeats`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] get_repeats(x9 : @list.List[TA]) -> @list.List[Int64] raise {
  let l = x9
  get_repeats_l(l, @list.List([]), 0L)
}

///|
fn[TB : Eq + @lib.OCompare + @lib.OHash] get_repeats_l(x10 : @list.List[TB], x11 : @list.List[TB], x12 : Int64) -> @list.List[Int64] raise {
  let l_1 = x10
  let seen = x11
  let ind = x12
  match l_1 {
    Empty => @list.List([])
    More(h, tail=t) => {
      if @lib.mem(h, seen) {
        get_repeats_l(t, seen, (ind + 1L)).prepend(ind)
      } else {
        get_repeats_l(t, seen.prepend(h), (ind + 1L))
      }
    }
  }
}

///|
/// `subtract_index`
pub fn subtract_index(x13 : @list.List[Int64]) -> @list.List[Int64] raise {
  let l = x13
  fn subtract_index_1(x14 : @list.List[Int64], x15 : Int64) -> @list.List[Int64] raise {
    let l_1 = x14
    let ind = x15
    match l_1 {
      Empty => @list.List([])
      More(h, tail=t) => {
        let t16 = subtract_index_1(t, (ind + 1L))
        t16.prepend((h - ind))
      }
    }
  }
  subtract_index_1(l, 0L)
}

///|
/// `remove_column`
pub fn remove_column(x17 : Int64, x18 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x17
  let isigns_thm = x18
  let thms = @defs.interpsigns_thms2(isigns_thm)
  let (l, r) = @lib.chop_list(@lib.int64_to_int(n), thms)
  let thms_p = l.concat(@lib.tl(r))
  @defs.mk_interpsigns(thms_p)
}

///|
/// `REMOVE_COLUMN`
pub fn remove_column_v1(x19 : Int64, x20 : @kernel.Thm) -> @kernel.Thm raise {
  let n = x19
  let mat_thm = x20
  let (rol_thm, all_thm) = @defs.interpmat_thms(mat_thm)
  let (_, part, _) = @defs.dest_all2(@kernel.concl(all_thm))
  let part_thm = @defs.partition_line_conv(@kernel.dest_comb(part).1)
  let isigns_thms = @bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@lists.all2(), part_thm]))(all_thm))
  let isigns_thms_p = @lib.map((x21 : @kernel.Thm) => remove_column(n, x21), isigns_thms)
  let all_thm_p = @defs.mk_all2_interpsigns(part_thm, isigns_thms_p)
  let all_thm_p_p = @simp.rewrite_rule(@list.List([@equal.gsym(part_thm)]))(all_thm_p)
  let mat_thm_p = @defs.mk_interpmat_thm(rol_thm, all_thm_p_p)
  mat_thm_p
}

///|
/// `SETIFY_CONV`
pub fn setify_conv(x22 : @kernel.Thm) -> @kernel.Thm raise {
  let mat_thm = x22
  let (_, pols, _) = @defs.dest_interpmat(@kernel.concl(mat_thm))
  let pols_p = @basics.dest_list(pols)
  let sols = @lib.setify(@basics.dest_list(pols))
  let indices = @lib.map(fn(x23 : @kernel.Term) -> Int64 raise {
    let p = x23
    try {
      Int::to_int64(@lib.index(p, sols))
    } catch {
      _ => raise Failure("SETIFY: no index")
    }
  }, pols_p)
  let subtract_cols = subtract_index(get_repeats(indices))
  @lib.rev_itlist(remove_column_v1, subtract_cols, mat_thm)
}

///|
/// `duplicate_columns`
pub fn duplicate_columns(x24 : @list.List[Int64], x25 : @kernel.Thm) -> @kernel.Thm raise {
  let new_cols = x24
  let isigns_thm = x25
  let thms = @defs.interpsigns_thms2(isigns_thm)
  let thms_p = @lib.map(fn(x26 : Int64) -> @kernel.Thm raise {
    let i = x26
    @lib.el(@lib.int64_to_int(i), thms)
  }, new_cols)
  @defs.mk_interpsigns(thms_p)
}

///|
/// `DUPLICATE_COLUMNS`
pub fn duplicate_columns_v1(x27 : @kernel.Thm, x28 : @list.List[Int64]) -> @kernel.Thm raise {
  let mat_thm = x27
  let ls = x28
  if @list.List::is_empty(ls) {
    if (mat_thm == @main_thms.empty_mat()) {
      @main_thms.empty_mat()
    } else {
      raise Failure("empty duplication list")
    }
  } else {
    let (rol_thm, all_thm) = @defs.interpmat_thms(mat_thm)
    let (_, part, _) = @defs.dest_all2(@kernel.concl(all_thm))
    let part_thm = @defs.partition_line_conv(@kernel.dest_comb(part).1)
    let isigns_thms = @bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@lists.all2(), part_thm]))(all_thm))
    let isigns_thms_p = @lib.map((x29 : @kernel.Thm) => duplicate_columns(ls, x29), isigns_thms)
    let all_thm_p = @defs.mk_all2_interpsigns(part_thm, isigns_thms_p)
    let all_thm_p_p = @simp.rewrite_rule(@list.List([@equal.gsym(part_thm)]))(all_thm_p)
    let mat_thm_p = @defs.mk_interpmat_thm(rol_thm, all_thm_p_p)
    mat_thm_p
  }
}

///|
/// `DUPLICATE_COLUMNS`
pub fn duplicate_columns_v2(x30 : @kernel.Thm, x31 : @list.List[Int64]) -> @kernel.Thm raise {
  let mat_thm = x30
  let ls = x31
  let start_time = {
    (@lib.cpu_time.val)()
  }
  let res = duplicate_columns_v1(mat_thm, ls)
  @rqe_lib.op_plus_dot_eq(@timers.duplicate_columns_timer(), (({
    (@lib.cpu_time.val)()
  }) - start_time))
  res
}

///|
/// `UNMONICIZE_ISIGN`
pub fn unmonicize_isign(x32 : @list.List[@kernel.Term], x33 : @kernel.Thm, x34 : @kernel.Thm) -> @kernel.Thm raise {
  let vars = x32
  let monic_thm = x33
  let isign_thm = x34
  let (_, _, sign) = @defs.dest_interpsign(isign_thm)
  let const_ = (fn(x37 : @kernel.Term) -> @kernel.Term raise {
    (fn(x36 : @kernel.Term) -> @kernel.Term raise {
      (fn(x35 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
        x35.0
      })(@rqe_real.dest_mult(x36))
    })(@equal.lhs(x37))
  })((fn(x38 : @kernel.Thm) -> @kernel.Term raise {
    @kernel.concl(x38)
  })(monic_thm))
  let const_thm = @poly_ext.sign_const(const_)
  let (op, _, _) = @rqe_lib.get_binop(@kernel.concl(const_thm))
  let mp_thm = if (op == @rqe_real.rgt()) {
    if (sign == @defs.spos_tm()) {
      @main_thms.gtpos()
    } else {
      if (sign == @defs.sneg_tm()) {
        @main_thms.gtneg()
      } else {
        if (sign == @defs.szero_tm()) {
          @main_thms.gtzero()
        } else {
          raise Failure("bad sign")
        }
      }
    }
  } else {
    if (op == @rqe_real.rlt()) {
      if (sign == @defs.spos_tm()) {
        @main_thms.ltpos()
      } else {
        if (sign == @defs.sneg_tm()) {
          @main_thms.ltneg()
        } else {
          if (sign == @defs.szero_tm()) {
            @main_thms.ltzero()
          } else {
            raise Failure("bad sign")
          }
        }
      }
    } else {
      raise Failure("bad op")
    }
  }
  let monic_thm_p = @bool.gen(@lib.hd(vars), monic_thm)
  @rqe_tactics_ext.match_mpl(@list.List([mp_thm, monic_thm_p, const_thm, isign_thm]))
}

///|
/// `UNMONICIZE_ISIGNS`
pub fn unmonicize_isigns(x39 : @list.List[@kernel.Term], x40 : @list.List[@kernel.Thm], x41 : @kernel.Thm) -> @kernel.Thm raise {
  let vars = x39
  let monic_thms = x40
  let isigns_thm = x41
  let isign_thms = @defs.interpsigns_thms2(isigns_thm)
  let isign_thms_p = @lib.map2((x42 : @kernel.Thm, x43 : @kernel.Thm) => unmonicize_isign(vars, x42, x43), monic_thms, isign_thms)
  @defs.mk_interpsigns(isign_thms_p)
}

///|
/// `UNMONICIZE_MAT`
pub fn unmonicize_mat_v1(x44 : @list.List[@kernel.Term], x45 : @list.List[@kernel.Thm], x46 : @kernel.Thm) -> @kernel.Thm raise {
  let vars = x44
  let monic_thms = x45
  let mat_thm = x46
  if @list.List::is_empty(monic_thms) {
    mat_thm
  } else {
    let (rol_thm, all_thm) = @defs.interpmat_thms(mat_thm)
    let (_, part, _) = @defs.dest_all2(@kernel.concl(all_thm))
    let part_thm = @defs.partition_line_conv(@kernel.dest_comb(part).1)
    let _ = @lib.map(fn(x51 : @kernel.Thm) -> @kernel.Term raise {
      (fn(x49 : @kernel.Term) -> @kernel.Term raise {
        (fn(x48 : @kernel.Term) -> @kernel.Term raise {
          (fn(x47 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
            x47.0
          })(@rqe_real.dest_mult(x48))
        })(@equal.lhs(x49))
      })((fn(x50 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x50)
      })(x51))
    }, monic_thms)
    let isigns_thms = @bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@lists.all2(), part_thm]))(all_thm))
    let isigns_thms_p = @lib.map((x52 : @kernel.Thm) => unmonicize_isigns(vars, monic_thms, x52), isigns_thms)
    let all_thm_p = @defs.mk_all2_interpsigns(part_thm, isigns_thms_p)
    let all_thm_p_p = @simp.rewrite_rule(@list.List([@equal.gsym(part_thm)]))(all_thm_p)
    let mat_thm_p = @defs.mk_interpmat_thm(rol_thm, all_thm_p_p)
    mat_thm_p
  }
}

///|
/// `UNMONICIZE_MAT`
pub fn unmonicize_mat(x53 : @list.List[@kernel.Term], x54 : @list.List[@kernel.Thm], x55 : @kernel.Thm) -> @kernel.Thm raise {
  let vars = x53
  let monic_thms = x54
  let mat_thm = x55
  let start_time = {
    (@lib.cpu_time.val)()
  }
  let res = unmonicize_mat_v1(vars, monic_thms, mat_thm)
  @rqe_lib.op_plus_dot_eq(@timers.unmonicize_mat_timer(), (({
    (@lib.cpu_time.val)()
  }) - start_time))
  res
}

///|
/// `SWAP_HEAD_COL_ROW`
pub fn swap_head_col_row(x56 : Int64, x57 : @kernel.Thm) -> @kernel.Thm raise {
  let i = x56
  let isigns_thm = x57
  let s_thms = @defs.interpsigns_thms2(isigns_thm)
  let t58 = @lib.tl(s_thms)
  let s_thms_p = @rqe_lib.insertat(i, @lib.hd(s_thms), t58)
  @defs.mk_interpsigns(s_thms_p)
}

///|
/// `SWAP_HEAD_COL`
pub fn swap_head_col_v1(x59 : Int64, x60 : @kernel.Thm) -> @kernel.Thm raise {
  let i = x59
  let mat_thm = x60
  let (rol_thm, all_thm) = @defs.interpmat_thms(mat_thm)
  let (_, part, _) = @defs.dest_all2(@kernel.concl(all_thm))
  let part_thm = @defs.partition_line_conv(@kernel.dest_comb(part).1)
  let isigns_thms = @bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@lists.all2(), part_thm]))(all_thm))
  let isigns_thms_p = @lib.map((x61 : @kernel.Thm) => swap_head_col_row(i, x61), isigns_thms)
  let all_thm_p = @defs.mk_all2_interpsigns(part_thm, isigns_thms_p)
  @defs.mk_interpmat_thm(rol_thm, all_thm_p)
}

///|
/// `SWAP_HEAD_COL`
pub fn swap_head_col(x62 : Int64, x63 : @kernel.Thm) -> @kernel.Thm raise {
  let i = x62
  let mat_thm = x63
  let start_time = {
    (@lib.cpu_time.val)()
  }
  let res = swap_head_col_v1(i, mat_thm)
  @rqe_lib.op_plus_dot_eq(@timers.swap_head_col_timer(), (({
    (@lib.cpu_time.val)()
  }) - start_time))
  res
}

///|
/// LENGTH_CONV
fn step_1() -> Unit raise {
  let alength_tm = @term_syntax.parse_term("(LENGTH : (List[A]) -> Num)")
  length_conv_c.set(fn(x64 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x64
    try {
      let ty = @kernel.type_of(tm)
      match @kernel.dest_type(ty) {
        (lty, More(cty, tail=Empty)) => {
          if (lty != "list") {
            raise Failure("LENGTH_CONV: not a list")
          } else {
            let ltm = @kernel.mk_comb(@kernel.inst(@list.List([(cty, @kernel.aty)]), alength_tm), tm)
            let lthm = @simp.rewrite_conv(@list.List([@lists.length()]))(ltm)
            @drule.match_mp(@main_thms.main_lem000())(lthm)
          }
        }
        _ => raise @lib.MatchFailure("tscript.ml:213")
      }
    } catch {
      _ => raise Failure("LENGTH_CONV")
    }
  })
}

///|
let length_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("LENGTH_CONV")

///|
/// `LENGTH_CONV`
pub fn length_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (length_conv_c.get())(x)
}

///|
/// LAST_NZ_CONV
fn step_2() -> Unit raise {
  let alast_tm = @term_syntax.parse_term("(LAST : (List[A]) -> A)")
  last_nz_conv_c.set(fn(x65 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let nz_thm = x65
    fn(x66 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x66
      try {
        let ty = @kernel.type_of(tm)
        match @kernel.dest_type(ty) {
          (lty, More(cty, tail=Empty)) => {
            if (lty != "list") {
              raise Failure("LAST_NZ_CONV: not a list")
            } else {
              let ltm = @kernel.mk_comb(@kernel.inst(@list.List([(cty, @kernel.aty)]), alast_tm), tm)
              let lthm = @simp.rewrite_conv(@list.List([@lists.last(), @lists.not_cons_nil()]))(ltm)
              @rqe_tactics_ext.match_mpl(@list.List([@main_thms.main_lem001(), nz_thm, lthm]))
            }
          }
          _ => raise @lib.MatchFailure("tscript.ml:225")
        }
      } catch {
        _ => raise Failure("LAST_NZ_CONV")
      }
    }
  })
}

///|
let last_nz_conv_c : @lib.Cell[(@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise] = @lib.Cell::new("LAST_NZ_CONV")

///|
/// `LAST_NZ_CONV`
pub fn last_nz_conv(x : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  (last_nz_conv_c.get())(x)
}

///|
/// `first`
pub fn[TA, TB] first(x67 : (TB) -> TA raise, x68 : @list.List[TB]) -> TA raise {
  let f = x67
  let l = x68
  match l {
    Empty => raise Failure("first")
    More(h, tail=t) => {
      if @lib.can(f, h) {
        f(h)
      } else {
        first(f, t)
      }
    }
  }
}

///|
/// `NEQ_RULE`
pub fn neq_rule(x69 : @kernel.Thm) -> @kernel.Thm raise {
  let thm = x69
  let thms = @bool.conjuncts_rule(@main_thms.main_lem002())
  first(fn(x70 : @kernel.Thm) -> @kernel.Thm raise {
    @drule.match_mp(x70)(thm)
  }, thms)
}

///|
/// `NORMAL_LIST_CONV`
pub fn normal_list_conv(x71 : @kernel.Thm, x72 : @kernel.Term) -> @kernel.Thm raise {
  let nz_thm = x71
  let tm = x72
  let nz_thm_p = neq_rule(nz_thm)
  let len_thm = length_conv(tm)
  let last_thm = last_nz_conv(nz_thm_p)(tm)
  let cthm = @bool.conj(len_thm, last_thm)
  @rqe_tactics_ext.match_eq_mp(@equal.gsym(@simp.rewrite_rule(@list.List([@equal.gsym(@basic.neq())]))(@asym.normal_id())), cthm)
}

///|
/// pdiff_tm
fn step_3() -> Unit raise {
  pdiff_tm_c.set(@term_syntax.parse_term("poly_diff"))
}

///|
let pdiff_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("pdiff_tm")

///|
/// `pdiff_tm`
pub fn pdiff_tm() -> @kernel.Term {
  pdiff_tm_c.get()
}

///|
/// `GEN_POLY_DIFF_CONV`
pub fn gen_poly_diff_conv(x73 : @list.List[@kernel.Term], x74 : @kernel.Term) -> @kernel.Thm raise {
  let vars = x73
  let tm = x74
  let thm1 = @poly_ext.poly_enlist_conv(vars)(tm)
  let (l, _) = @poly_ext.dest_poly(@equal.rhs(@kernel.concl(thm1)))
  let thm2 = @poly_ext.canon_poly_diff_conv(@kernel.mk_comb(pdiff_tm(), l))
  let t75 = @poly_ext.polynate_conv(vars)
  let thm3 = @equal.conv_rule(@equal.rand_conv((x76 : @kernel.Term) => @lists.list_conv(t75, x76)), thm2)
  thm3
}

///|
let rppeq_c : @lib.Cell[Ref[@kernel.Thm]] = @lib.Cell::new("rppeq")

///|
/// `rppeq`
pub fn rppeq() -> Ref[@kernel.Thm] {
  rppeq_c.get()
}

///|
let rpmat_c : @lib.Cell[Ref[@kernel.Thm]] = @lib.Cell::new("rpmat")

///|
/// `rpmat`
pub fn rpmat() -> Ref[@kernel.Thm] {
  rpmat_c.get()
}

///|
/// rppeq, rpmat
fn step_4() -> Unit raise {
  let t77 = Ref::{ val: @bool.truth() }
  let (rppeq, rpmat) = (Ref::{ val: @bool.truth() }, t77)
  rppeq_c.set(rppeq)
  rpmat_c.set(rpmat)
}

///|
/// REPLACE_POL
fn step_5() -> Unit raise {
  let imat_tm = @term_syntax.parse_term("interpmat")
  replace_pol_v1_c.set(fn(x78 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let peq = x78
    fn(x79 : @kernel.Thm) -> @kernel.Thm raise {
      let mat_thm = x79
      {
        rppeq().val = peq
        ()
      }
      {
        rpmat().val = mat_thm
        ()
      }
      let (pts, pols, sgnll) = @defs.dest_interpmat(@kernel.concl(mat_thm))
      let rep_p = @equal.lhs(@kernel.concl(peq))
      let i = try {
        Int::to_int64(@lib.index(rep_p, @basics.dest_list(pols)))
      } catch {
        _ => raise Failure("REPLACE_POL: index")
      }
      let thm1 = @rqe_list.el_conv(fn(x80 : @kernel.Term) -> @kernel.Thm raise {
        let x = x80
        @simp.gen_rewrite_conv(fn(x81 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          x81
        }, @list.List([peq]))(x)
      }, i, pols)
      let t89 = @kernel.refl(sgnll)
      let t90 = @kernel.refl(pts)
      @lib.end_itlist(fn(x87 : @kernel.Thm, x88 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x85 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
          fn(x86 : @kernel.Thm) -> @kernel.Thm raise {
            ((x83 : @kernel.Thm, x84 : @kernel.Thm) => @lib.curry(fn(x82 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
              @kernel.mk_comb_rule(x82.0, x82.1)
            }, x83, x84))(x85, x86)
          }
        })(x88)(x87)
      }, @lib.rev(@list.List([@kernel.refl(imat_tm), t90, thm1, t89])))
    }
  })
}

///|
let replace_pol_v1_c : @lib.Cell[(@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise] = @lib.Cell::new("REPLACE_POL")

///|
/// `REPLACE_POL`
pub fn replace_pol_v1(x : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
  (replace_pol_v1_c.get())(x)
}

///|
/// `REPLACE_POL`
pub fn replace_pol(x91 : @kernel.Thm, x92 : @kernel.Thm) -> @kernel.Thm raise {
  let peq = x91
  let mat_thm = x92
  let start_time = {
    (@lib.cpu_time.val)()
  }
  let res = replace_pol_v1(peq)(mat_thm)
  @rqe_lib.op_plus_dot_eq(@timers.replace_pol_timer(), (({
    (@lib.cpu_time.val)()
  }) - start_time))
  res
}

///|
/// `UNFACTOR_ISIGN`
pub fn unfactor_isign(x93 : @list.List[@kernel.Term], x94 : @kernel.Thm, x95 : @kernel.Term, x96 : @kernel.Thm) -> @kernel.Thm raise {
  let vars = x93
  let xsign_thm = x94
  let pol = x95
  let isign_thm = x96
  let x = @lib.hd(vars)
  let (k, _) = @poly_ext.weakfactor(x, pol)
  if (k == 0L) {
    isign_thm
  } else {
    let fact_thm = @bool.gen(x, @equal.gsym(@poly_ext.weakfactor_conv(x, pol)))
    let par_thm = @rqe_num.parity_conv(@nums.mk_small_numeral(k))
    let (_, _, xsign) = @defs.dest_interpsign(xsign_thm)
    let (_, _, psign) = @defs.dest_interpsign(isign_thm)
    let (parity, _) = @kernel.dest_comb(@kernel.concl(par_thm))
    if (xsign == @defs.spos_tm()) {
      let mp_thm = if (psign == @defs.spos_tm()) {
        @main_thms.factor_pos_pos()
      } else {
        if (psign == @defs.sneg_tm()) {
          @main_thms.factor_pos_neg()
        } else {
          if (psign == @defs.szero_tm()) {
            @main_thms.factor_pos_zero()
          } else {
            raise Failure("bad sign")
          }
        }
      }
      let ret = @equal.beta_rule(@rqe_tactics_ext.match_mpl(@list.List([mp_thm, xsign_thm, isign_thm])))
      @drule.match_mp(ret)(fact_thm)
    } else {
      if (xsign == @defs.szero_tm()) {
        let k_thm = @tactics.prove(@bool.mk_neg(@basics.mk_eq(@nums.mk_small_numeral(k), @rqe_num.nzero())), @int.arith_tac)
        let mp_thm_1 = if (psign == @defs.spos_tm()) {
          @main_thms.factor_zero_pos()
        } else {
          if (psign == @defs.sneg_tm()) {
            @main_thms.factor_zero_neg()
          } else {
            if (psign == @defs.szero_tm()) {
              @main_thms.factor_zero_zero()
            } else {
              raise Failure("bad sign")
            }
          }
        }
        let ret_1 = @equal.beta_rule(@rqe_tactics_ext.match_mpl(@list.List([mp_thm_1, xsign_thm, isign_thm, k_thm])))
        @drule.match_mp(ret_1)(fact_thm)
      } else {
        if ((xsign == @defs.sneg_tm()) && (parity == @rqe_num.even_tm())) {
          let k_thm_1 = @tactics.prove(@bool.mk_neg(@basics.mk_eq(@nums.mk_small_numeral(k), @rqe_num.nzero())), @int.arith_tac)
          let mp_thm_2 = if (psign == @defs.spos_tm()) {
            @main_thms.factor_neg_even_pos()
          } else {
            if (psign == @defs.sneg_tm()) {
              @main_thms.factor_neg_even_neg()
            } else {
              if (psign == @defs.szero_tm()) {
                @main_thms.factor_neg_even_zero()
              } else {
                raise Failure("bad sign")
              }
            }
          }
          let ret_2 = @equal.beta_rule(@rqe_tactics_ext.match_mpl(@list.List([mp_thm_2, xsign_thm, isign_thm, par_thm, k_thm_1])))
          @drule.match_mp(ret_2)(fact_thm)
        } else {
          if ((xsign == @defs.sneg_tm()) && (parity == @rqe_num.odd_tm())) {
            let k_thm_2 = @tactics.prove(@bool.mk_neg(@basics.mk_eq(@nums.mk_small_numeral(k), @rqe_num.nzero())), @int.arith_tac)
            let mp_thm_3 = if (psign == @defs.spos_tm()) {
              @main_thms.factor_neg_odd_pos()
            } else {
              if (psign == @defs.sneg_tm()) {
                @main_thms.factor_neg_odd_neg()
              } else {
                if (psign == @defs.szero_tm()) {
                  @main_thms.factor_neg_odd_zero()
                } else {
                  raise Failure("bad sign")
                }
              }
            }
            let ret_3 = @equal.beta_rule(@rqe_tactics_ext.match_mpl(@list.List([mp_thm_3, xsign_thm, isign_thm, par_thm, k_thm_2])))
            @drule.match_mp(ret_3)(fact_thm)
          } else {
            raise Failure("bad something...")
          }
        }
      }
    }
  }
}

///|
/// `UNFACTOR_ISIGNS`
pub fn unfactor_isigns(x97 : @list.List[@kernel.Term], x98 : @list.List[@kernel.Term], x99 : @kernel.Thm) -> @kernel.Thm raise {
  let vars = x97
  let pols = x98
  let isigns_thm = x99
  let isign_thms = @defs.interpsigns_thms2(isigns_thm)
  let t103 = @lib.tl(isign_thms)
  let t100 = @lib.hd(isign_thms)
  let isign_thms_p = @lib.map2((x101 : @kernel.Term, x102 : @kernel.Thm) => unfactor_isign(vars, t100, x101, x102), pols, t103)
  @defs.mk_interpsigns(isign_thms_p)
}

///|
/// `UNFACTOR_MAT`
pub fn unfactor_mat_v1(x104 : @list.List[@kernel.Term], x105 : @list.List[@kernel.Term], x106 : @kernel.Thm) -> @kernel.Thm raise {
  let vars = x104
  let pols = x105
  let mat_thm = x106
  let (rol_thm, all_thm) = @defs.interpmat_thms(mat_thm)
  let (_, part, _) = @defs.dest_all2(@kernel.concl(all_thm))
  let part_thm = @defs.partition_line_conv(@kernel.dest_comb(part).1)
  let isigns_thms = @bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@lists.all2(), part_thm]))(all_thm))
  let isigns_thms_p = @lib.map((x107 : @kernel.Thm) => unfactor_isigns(vars, pols, x107), isigns_thms)
  let all_thm_p = @defs.mk_all2_interpsigns(part_thm, isigns_thms_p)
  let all_thm_p_p = @simp.rewrite_rule(@list.List([@equal.gsym(part_thm)]))(all_thm_p)
  let mat_thm_p = @defs.mk_interpmat_thm(rol_thm, all_thm_p_p)
  mat_thm_p
}

///|
/// `UNFACTOR_MAT`
pub fn unfactor_mat(x108 : @list.List[@kernel.Term], x109 : @list.List[@kernel.Term], x110 : @kernel.Thm) -> @kernel.Thm raise {
  let vars = x108
  let pols = x109
  let mat_thm = x110
  let start_time = {
    (@lib.cpu_time.val)()
  }
  let res = unfactor_mat_v1(vars, pols, mat_thm)
  @rqe_lib.op_plus_dot_eq(@timers.unfactor_mat_timer(), (({
    (@lib.cpu_time.val)()
  }) - start_time))
  res
}

///|
/// `message_time`
pub fn[TA, TB] message_time(x111 : String, x112 : (TB) -> TA raise, x113 : TB) -> TA raise {
  let s = x111
  let f = x112
  let x = x113
  @lib.report(s)
  @lib.time(f, x)
}

///|
let matrix_count_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("matrix_count")

///|
/// `matrix_count`
pub fn matrix_count() -> Ref[Int64] {
  matrix_count_c.get()
}

///|
let splitzero_count_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("splitzero_count")

///|
/// `splitzero_count`
pub fn splitzero_count() -> Ref[Int64] {
  splitzero_count_c.get()
}

///|
let splitsigns_count_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("splitsigns_count")

///|
/// `splitsigns_count`
pub fn splitsigns_count() -> Ref[Int64] {
  splitsigns_count_c.get()
}

///|
let monicize_count_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("monicize_count")

///|
/// `monicize_count`
pub fn monicize_count() -> Ref[Int64] {
  monicize_count_c.get()
}

///|
/// matrix_count, splitzero_count, splitsigns_count, monicize_count
fn step_6() -> Unit raise {
  let t114 = Ref::{ val: 0L }
  let t115 = Ref::{ val: 0L }
  let t116 = Ref::{ val: 0L }
  let (matrix_count, splitzero_count, splitsigns_count, monicize_count) = (Ref::{ val: 0L }, t116, t115, t114)
  matrix_count_c.set(matrix_count)
  splitzero_count_c.set(splitzero_count)
  splitsigns_count_c.set(splitsigns_count)
  monicize_count_c.set(monicize_count)
}

///|
/// `reset_counts`
pub fn reset_counts(x117 : Unit) -> Unit raise {
  let _ = x117
  {
    matrix_count().val = 0L
    ()
  }
  {
    splitzero_count().val = 0L
    ()
  }
  {
    splitsigns_count().val = 0L
    ()
  }
  {
    monicize_count().val = 0L
    ()
  }
}

///|
/// `print_counts`
pub fn print_counts(x118 : Unit) -> ((Int64, Int64, Int64, Int64)) raise {
  let _ = x118
  let t119 = monicize_count().val
  let t120 = splitsigns_count().val
  let t121 = splitzero_count().val
  (matrix_count().val, t121, t120, t119)
}

///|
/// `MATRIX`
pub fn[TA] matrix(x122 : @list.List[@kernel.Term], x123 : @list.List[@kernel.Term], x124 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise, x125 : @list.List[@kernel.Thm], x126 : TA, x127 : @kernel.Term) -> @kernel.Thm raise {
  let vars = x122
  let pols = x123
  let cont = x124
  let sgns = x125
  let ex_thms = x126
  let fm = x127
  @lib.incr(matrix_count())
  if @list.List::is_empty(pols) {
    trapout(cont, @main_thms.empty_mat(), @list.List([]), fm)
  } else {
    if @lib.exists((x128 : @kernel.Term) => @poly_ext.is_constant(vars, x128), pols) {
      let p = @lib.find((x129 : @kernel.Term) => @poly_ext.is_constant(vars, x129), pols)
      let i = try {
        Int::to_int64(@lib.index(p, pols))
      } catch {
        _ => raise Failure("MATRIX: no such pol")
      }
      let (pols1, pols2) = @lib.chop_list(@lib.int64_to_int(i), pols)
      let pols_p = pols1.concat(@lib.tl(pols2))
      let t130 = @signs.findsign(vars)(sgns)(p)
      let cont_p : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise = (x131 : @kernel.Thm) => @matinsert.matinsert(vars, i, t130, cont, x131)
      matrix(vars, pols_p, cont_p, sgns, ex_thms, fm)
    } else {
      let t132 = @lib.hd(vars)
      let kqs = @lib.map((x133 : @kernel.Term) => @poly_ext.weakfactor(t132, x133), pols)
      if @lib.exists(fn(x134 : (Int64, @kernel.Term)) -> Bool raise {
        let (k, q) = x134
        ((k != 0L) && !@poly_ext.is_constant(vars, q))
      }, kqs) {
        let t136 = @lib.map(fn(x135 : (Int64, @kernel.Term)) -> @kernel.Term raise {
          x135.1
        }, kqs)
        let pols_p_1 = t136.prepend(@poly_ext.poly_var(@lib.hd(vars)))
        let _ = @lib.map(fn(x137 : (Int64, @kernel.Term)) -> Int64 raise {
          x137.0
        }, kqs)
        let cont_p_1 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise = fn(x138 : @kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise {
          let mat_thm = x138
          fn(x139 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise {
            let ex_thms_1 = x139
            cont(unfactor_mat(vars, pols, mat_thm))(ex_thms_1)
          }
        }
        matrix(vars, pols_p_1, cont_p_1, sgns, ex_thms, fm)
      } else {
        let d = @lib.itlist(fn(x143 : @kernel.Term, x144 : Int64) -> Int64 raise {
          (fn(x140 : Int64) -> ((Int64) -> Int64 raise) raise {
            fn(x141 : Int64) -> Int64 raise {
              if (x140 >= x141) {
                x140
              } else {
                x141
              }
            }
          })(((x142 : @kernel.Term) => @poly_ext.degree_(vars, x142))(x143))(x144)
        }, pols, (-1L))
        let p_2 = @lib.find(fn(x145 : @kernel.Term) -> Bool raise {
          let p_1 = x145
          (@poly_ext.degree_(vars, p_1) == d)
        }, pols)
        let pl_thm = @poly_ext.poly_enlist_conv(vars)(p_2)
        let pl = @equal.rhs(@kernel.concl(pl_thm))
        let (_, _) = @poly_ext.dest_poly(pl)
        let pdiff_thm = gen_poly_diff_conv(vars, p_2)
        let p_pl = @equal.rhs(@kernel.concl(pdiff_thm))
        let t146 = @lib.hd(vars)
        let p_p = @kernel.mk_comb(@kernel.mk_comb(@poly_ext.poly_tm(), p_pl), t146)
        let p_pthm = @equal.thenc(@poly_ext.poly_delist_conv, @poly_ext.polynate_conv(vars))(p_p)
        let p_pc = @equal.rhs(@kernel.concl(p_pthm))
        let hdp_p = @lib.last(@basics.dest_list(p_pl))
        let sign_thm = @signs.findsign(vars)(sgns)(hdp_p)
        let normal_thm = normal_list_conv(sign_thm, p_pl)
        let i_1 = try {
          Int::to_int64(@lib.index(p_2, pols))
        } catch {
          _ => raise Failure("MATRIX: no such pol1")
        }
        let (p1, p2) = @lib.chop_list(@lib.int64_to_int(i_1), pols)
        let qs = (p1.prepend(p_pc)).concat(@lib.tl(p2))
        let (gs, div_thms) = @lib.unzip(@lib.map((x147 : @kernel.Term) => @pdivides.pdivides(vars, sgns, p_2, x147), qs))
        let cont_p_2 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise = fn(x148 : @kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise {
          let mat_thm_1 = x148
          cont(swap_head_col(i_1, mat_thm_1))
        }
        let dedcont : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise = fn(x150 : @kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise {
          let mat_thm_2 = x150
          fn(x151 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise {
            let ex_thms_2 = x151
            @dedmatrix.dedmatrix(vars, sgns, div_thms, pdiff_thm, normal_thm, cont_p_2, mat_thm_2, ex_thms_2)
          }
        }
        splitzero(vars, qs, gs, dedcont, sgns, ex_thms, fm)
      }
    }
  }
}

///|
/// `SPLITZERO`
pub fn[TA] splitzero(x152 : @list.List[@kernel.Term], x153 : @list.List[@kernel.Term], x154 : @list.List[@kernel.Term], x155 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise, x156 : @list.List[@kernel.Thm], x157 : TA, x158 : @kernel.Term) -> @kernel.Thm raise {
  let vars_1 = x152
  let dun = x153
  let pols_1 = x154
  let cont_1 = x155
  let sgns_1 = x156
  let ex_thms_3 = x157
  let fm_1 = x158
  @lib.incr(splitzero_count())
  match pols_1 {
    Empty => splitsigns(vars_1, @list.List([]), dun, cont_1, sgns_1, ex_thms_3, fm_1)
    More(p_3, tail=ops) => {
      if (p_3 == @rqe_real.rzero()) {
        let cont_p_3 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise = fn(x159 : @kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise {
          let mat_thm_3 = x159
          fn(x160 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise {
            let ex_thms_4 = x160
            let t161 = @kernel.refl(@rqe_real.rzero())
            @matinsert.matinsert(vars_1, Int::to_int64(@lib.length(dun)), t161, cont_1, mat_thm_3)(ex_thms_4)
          }
        }
        splitzero(vars_1, dun, ops, cont_p_3, sgns_1, ex_thms_3, fm_1)
      } else {
        let hp = @poly_ext.behead(vars_1, p_3)
        let h = @poly_ext.head(vars_1, p_3)
        let tmp : (@list.List[@kernel.Thm]) -> ((TA) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise = fn(x165 : @list.List[@kernel.Thm]) -> ((TA) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
          fn(x166 : TA) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            fn(x167 : @kernel.Term) -> @kernel.Thm raise {
              ((x162 : @list.List[@kernel.Thm], x163 : TA, x164 : @kernel.Term) => splitzero(vars_1, dun.concat(@list.List([p_3])), ops, cont_1, x162, x163, x164))(x165, x166, x167)
            }
          }
        }
        let nzcont : (@list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise = fn(x168 : @list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise {
          let sgns_2 = x168
          fn(x169 : TA) -> @kernel.Thm raise {
            let ex_thms_5 = x169
            tmp(sgns_2)(ex_thms_5)(fm_1)
          }
        }
        let tmp_1 : ((@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise) -> ((@list.List[@kernel.Thm]) -> ((TA) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise = fn(x174 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise) -> ((@list.List[@kernel.Thm]) -> ((TA) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise {
          fn(x175 : @list.List[@kernel.Thm]) -> ((TA) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise {
            fn(x176 : TA) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
              fn(x177 : @kernel.Term) -> @kernel.Thm raise {
                ((x170 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise, x171 : @list.List[@kernel.Thm], x172 : TA, x173 : @kernel.Term) => splitzero(vars_1, dun, ops.prepend(hp), x170, x171, x172, x173))(x174, x175, x176, x177)
              }
            }
          }
        }
        let zcont : (@list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise = fn(x178 : @list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise {
          let sgns_3 = x178
          fn(x179 : TA) -> @kernel.Thm raise {
            let ex_thms_6 = x179
            let zthm = @signs.findsign(vars_1)(sgns_3)(h)
            let b_thm = @equal.gsym(@poly_ext.behead_v2(vars_1)(zthm)(p_3))
            let lam_thm = @kernel.abs_rule(@lib.hd(vars_1), b_thm)
            let cont_p_4 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise = fn(x180 : @kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise {
              let mat_thm_4 = x180
              fn(x181 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise {
                let ex_thms_7 = x181
                let mat_thm_p = replace_pol(lam_thm, mat_thm_4)
                let mat_thm_p_p = @rqe_tactics_ext.match_eq_mp(mat_thm_p, mat_thm_4)
                cont_1(mat_thm_p_p)(ex_thms_7)
              }
            }
            tmp_1(cont_p_4)(sgns_3)(ex_thms_6)(fm_1)
          }
        }
        let t182 = @poly_ext.head(vars_1, p_3)
        @signs.split_zero(@lib.tl(vars_1), sgns_1, t182, zcont, nzcont, ex_thms_3)
      }
    }
  }
}

///|
/// `SPLITSIGNS`
pub fn[TA] splitsigns(x183 : @list.List[@kernel.Term], x184 : @list.List[@kernel.Term], x185 : @list.List[@kernel.Term], x186 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise, x187 : @list.List[@kernel.Thm], x188 : TA, x189 : @kernel.Term) -> @kernel.Thm raise {
  let vars_2 = x183
  let dun_1 = x184
  let pols_2 = x185
  let cont_2 = x186
  let sgns_4 = x187
  let ex_thms_8 = x188
  let fm_2 = x189
  @lib.incr(splitsigns_count())
  match pols_2 {
    Empty => monicize(vars_2, dun_1, cont_2, sgns_4, ex_thms_8, fm_2)
    More(p_4, tail=ops_1) => {
      let cont_p_5 : (@list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise = fn(x190 : @list.List[@kernel.Thm]) -> ((TA) -> @kernel.Thm raise) raise {
        let sgns_5 = x190
        fn(x191 : TA) -> @kernel.Thm raise {
          let ex_thms_9 = x191
          splitsigns(vars_2, dun_1.concat(@list.List([p_4])), ops_1, cont_2, sgns_5, ex_thms_9, fm_2)
        }
      }
      let t192 = @poly_ext.head(vars_2, p_4)
      @signs.split_sign(@lib.tl(vars_2), sgns_4, t192, cont_p_5, cont_p_5, ex_thms_8)
    }
  }
}

///|
/// `MONICIZE`
pub fn[TA] monicize(x193 : @list.List[@kernel.Term], x194 : @list.List[@kernel.Term], x195 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise, x196 : @list.List[@kernel.Thm], x197 : TA, x198 : @kernel.Term) -> @kernel.Thm raise {
  let vars_3 = x193
  let pols_3 = x194
  let cont_3 = x195
  let sgns_6 = x196
  let ex_thms_10 = x197
  let fm_3 = x198
  @lib.incr(monicize_count())
  let monic_thms = @lib.map(@poly_ext.monic_conv(vars_3), pols_3)
  let monic_pols = @lib.map(fn(x200 : @kernel.Thm) -> @kernel.Term raise {
    @equal.rhs((fn(x199 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.concl(x199)
    })(x200))
  }, monic_thms)
  let sols = @lib.setify(monic_pols)
  let indices = @lib.map(fn(x201 : @kernel.Term) -> Int64 raise {
    let p_5 = x201
    try {
      Int::to_int64(@lib.index(p_5, sols))
    } catch {
      _ => raise Failure("MONICIZE: no such pol")
    }
  }, monic_pols)
  let transform : (@kernel.Thm) -> @kernel.Thm raise = fn(x202 : @kernel.Thm) -> @kernel.Thm raise {
    let mat_thm_5 = x202
    let mat_thm_p_1 = duplicate_columns_v2(mat_thm_5, indices)
    unmonicize_mat(vars_3, monic_thms, mat_thm_p_1)
  }
  let cont_p_6 : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise = fn(x203 : @kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise {
    let mat_thm_6 = x203
    fn(x204 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise {
      let ex_thms_11 = x204
      cont_3(transform(mat_thm_6))(ex_thms_11)
    }
  }
  matrix(vars_3, sols, cont_p_6, sgns_6, ex_thms_10, fm_3)
}

///|
/// `polynomials`
pub fn polynomials(x205 : @kernel.Term) -> @list.List[@kernel.Term] raise {
  let tm = x205
  fn polynomials_1(x206 : @kernel.Term) -> @list.List[@kernel.Term] raise {
    let tm_1 = x206
    if ((tm_1 == @lift_qelim.t_tm()) || (tm_1 == @lift_qelim.f_tm())) {
      @list.List([])
    } else {
      if (@basics.is_conj(tm_1) || (@basics.is_disj(tm_1) || (@basics.is_imp(tm_1) || @bool.is_iff(tm_1)))) {
        let (_, l, r) = @rqe_lib.get_binop(tm_1)
        let t207 = polynomials_1(r)
        polynomials_1(l).concat(t207)
      } else {
        if @basics.is_neg(tm_1) {
          polynomials_1(@basics.dest_neg(tm_1))
        } else {
          if (@lib.can((x208 : @kernel.Term) => @basics.dest_binop(@rqe_real.rlt(), x208), tm_1) || (@lib.can((x209 : @kernel.Term) => @basics.dest_binop(@rqe_real.rgt(), x209), tm_1) || (@lib.can((x210 : @kernel.Term) => @basics.dest_binop(@rqe_real.rle(), x210), tm_1) || (@lib.can((x211 : @kernel.Term) => @basics.dest_binop(@rqe_real.rge(), x211), tm_1) || (@lib.can((x212 : @kernel.Term) => @basics.dest_binop(@rqe_real.req(), x212), tm_1) || @lib.can((x213 : @kernel.Term) => @basics.dest_binop(@rqe_real.rneq(), x213), tm_1)))))) {
            let (_, l_1, _) = @rqe_lib.get_binop(tm_1)
            @list.List([l_1])
          } else {
            raise Failure("not a fol atom")
          }
        }
      }
    }
  }
  @lib.setify(polynomials_1(tm))
}

///|
/// `BASIC_REAL_QELIM_CONV`
pub fn basic_real_qelim_conv(x214 : @list.List[@kernel.Term], x215 : @kernel.Term) -> @kernel.Thm raise {
  let vars = x214
  let fm = x215
  let (x, bod) = @basics.dest_exists(fm)
  let pols = polynomials(bod)
  let cont : (@kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise = fn(x216 : @kernel.Thm) -> ((@list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise) raise {
    let mat_thm = x216
    fn(x217 : @list.List[(@kernel.Term, @kernel.Thm)]) -> @kernel.Thm raise {
      let ex_thms = x217
      let ex_thms_p = @lib.sort(fn(x218 : (@kernel.Term, @kernel.Thm), x219 : (@kernel.Term, @kernel.Thm)) -> Bool raise {
        let x_1 = x218
        let y = x219
        @signs.xterm_lt(y.0, x_1.0)
      }, ex_thms)
      let comb_thm = @testform.combine_testforms(x, mat_thm, bod)
      let comb_thm_p = @lib.rev_itlist(fn(x220 : (@kernel.Term, @kernel.Thm), x221 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.choose_rule(x220.0, x220.1, x221)
      }, ex_thms_p, comb_thm)
      comb_thm_p
    }
  }
  let ret_thm = splitzero(
    vars.prepend(x),
    @list.List([]),
    pols,
    cont,
    @main_thms.empty_sgns(),
    (@list.List([]) : @list.List[Unit]),
    fm,
  )
  @simp.pure_rewrite_rule(@list.List([@basic.neq()]))(ret_thm)
}

///|
/// `REAL_QELIM_CONV`
pub fn real_qelim_conv(x222 : @kernel.Term) -> @kernel.Thm raise {
  let fm = x222
  reset_counts(())
  @equal.thenc(@equal.thenc(@lift_qelim.lift_qelim_conv(fn(x223 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    fn(x224 : @kernel.Term) -> @kernel.Thm raise {
      @poly_ext.polyatom_conv(x223, x224)
    }
  }, @equal.thenc(@simplify.evalc_conv, @simplify.simplify_conv), fn(x225 : @list.List[@kernel.Term]) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    fn(x226 : @kernel.Term) -> @kernel.Thm raise {
      basic_real_qelim_conv(x225, x226)
    }
  }), @simplify.evalc_conv), @simplify.simplify_conv)(fm)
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
