// Translated from upstream Rqe/matinsert.ml; edit this file directly.

///|
/// ROWINSERT
fn step_1() -> Unit raise {
  let lxt = @term_syntax.parse_term("(x : Real) => true")
  rowinsert_c.set(fn(x1 : Int64) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) {
    let i = x1
    fn(x2 : @kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      let const_thm = x2
      fn(x3 : @kernel.Thm) -> @kernel.Thm raise {
        let interpsigns_thm = x3
        let isigns_thms = @defs.interpsigns_thms2(interpsigns_thm)
        let isigns_thm = @lib.hd(isigns_thms)
        let (set, _, _) = if (@kernel.concl(isigns_thm) == @lift_qelim.t_tm()) {
          (lxt, @lift_qelim.t_tm(), @lift_qelim.t_tm())
        } else {
          @defs.dest_interpsign(@lib.hd(isigns_thms))
        }
        let const_thm_p = @drule.match_mp(@bool.ispec(set, @matinsert_thms.thm("matinsert_lem0")))(const_thm)
        let const_thm_p_p = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@defs.thm("interpsign"))]))(const_thm_p)
        let isigns_thms_p = @rqe_lib.insertat(i, const_thm_p_p, isigns_thms)
        let isigns_thms_p_p = if (isigns_thm == @bool.thm("TRUTH")) {
          @lib.butlast(isigns_thms_p)
        } else {
          isigns_thms_p
        }
        @defs.mk_interpsigns(isigns_thms_p_p)
      }
    }
  })
}

///|
let rowinsert_c : @lib.Cell[(Int64) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise] = @lib.Cell::new("ROWINSERT")

///|
/// `ROWINSERT`
pub fn rowinsert(x : Int64) -> ((@kernel.Thm) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise {
  (rowinsert_c.get())(x)
}

///|
/// `MATINSERT`
pub fn[TA] matinsert_v1(x4 : @list.List[@kernel.Term], x5 : Int64, x6 : @kernel.Thm, x7 : (@kernel.Thm) -> TA raise, x8 : @kernel.Thm) -> TA raise {
  let vars = x4
  let i = x5
  let const_thm = x6
  let cont = x7
  let mat_thm = x8
  let const_thm_p = @bool.gen(@lib.hd(vars), const_thm)
  let (rol_thm, all2_thm) = @defs.interpmat_thms(mat_thm)
  let part_thm = @defs.partition_line_conv(@kernel.dest_comb(@kernel.concl(rol_thm)).1)
  let isigns_thms = @bool.conjuncts_rule(@simp.rewrite_rule(@list.List([@lists.thm("ALL2"), part_thm]))(all2_thm))
  let isigns_thms_p = @lib.map(rowinsert(i)(const_thm_p), isigns_thms)
  let all2_thm_p = @defs.mk_all2_interpsigns(part_thm, isigns_thms_p)
  let mat_thm_p = @defs.mk_interpmat_thm(rol_thm, all2_thm_p)
  cont(mat_thm_p)
}

///|
let mk_suc_c : @lib.Cell[(Int64) -> @kernel.Term raise] = @lib.Cell::new("mk_suc")

///|
/// `mk_suc`
pub fn mk_suc(x : Int64) -> @kernel.Term raise {
  (mk_suc_c.get())(x)
}

///|
/// mk_suc
fn step_2() -> Unit raise {
  let zero = @term_syntax.parse_term("0")
  let suc = @term_syntax.parse_term("SUC")
  fn mk_suc_rec(x9 : Int64) -> @kernel.Term raise {
    let n = x9
    match n {
      0L => zero
      n_1 => @kernel.mk_comb(suc, mk_suc_rec((n_1 - 1L)))
    }
  }
  let mk_suc = mk_suc_rec
  mk_suc_c.set(mk_suc)
}

///|
let mk_suc_v1_c : @lib.Cell[(Int64) -> @kernel.Thm raise] = @lib.Cell::new("MK_SUC")

///|
/// `MK_SUC`
pub fn mk_suc_v1(x : Int64) -> @kernel.Thm raise {
  (mk_suc_v1_c.get())(x)
}

///|
/// MK_SUC
fn step_3() -> Unit raise {
  let f : (Int64) -> @kernel.Thm raise = fn(x10 : Int64) -> @kernel.Thm raise {
    let n = x10
    let t11 = mk_suc(n)
    @tactics.prove(@basics.mk_eq(@nums.mk_small_numeral(n), t11), @int.arith_tac)
  }
  let size = 100L
  let range = @lib.range(0L, size)
  let suc_tbl = Map([], capacity=(if (@lib.int64_to_int(size)) > 0 { @lib.int64_to_int(size) } else { 0 }))
  ignore(@lib.map2(fn(x14 : Int64, x15 : @kernel.Thm) -> Unit raise {
    let s16 = (fn(x12 : Int64) -> ((@kernel.Thm) -> Unit raise) {
      fn(x13 : @kernel.Thm) -> Unit {
        suc_tbl.set(x12, x13)
      }
    })(x14)
    s16(x15)
  }, range, @lib.map(f, range)))
  let mk_suc_1 = fn(x17 : Int64) -> @kernel.Thm raise {
    let n_1 = x17
    try {
      (match suc_tbl.get(n_1) { Some(v) => v
 None => raise @lib.NotFound })
    } catch {
      _ => f(n_1)
    }
  }
  mk_suc_v1_c.set(mk_suc_1)
}

///|
/// PL_LENGTH
fn step_4() -> Unit raise {
  let pl_tm = @term_syntax.parse_term("partition_line")
  let len_tm = @term_syntax.parse_term("(LENGTH : (List[(Real) -> Bool]) -> Num)")
  pl_length_c.set(fn(x18 : @kernel.Term) -> @kernel.Thm raise {
    let pts = x18
    let lpts = @kernel.mk_comb(len_tm, @kernel.mk_comb(pl_tm, pts))
    let lthm = @num_calc_simp.arith_simp_conv(@list.List([@work_thms.thm("PARTITION_LINE_LENGTH"), @lists.thm("LENGTH")]))(lpts)
    let pts_p = @kernel.dest_eq(@kernel.concl(lthm)).1
    let n = @nums.dest_small_numeral(pts_p)
    let suc_thm = mk_suc_v1(n)
    @kernel.trans(lthm, suc_thm)
  })
}

///|
let pl_length_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("PL_LENGTH")

///|
/// `PL_LENGTH`
pub fn pl_length(x : @kernel.Term) -> @kernel.Thm raise {
  (pl_length_c.get())(x)
}

///|
let mk_lt_c : @lib.Cell[((Int64, Int64)) -> @kernel.Thm raise] = @lib.Cell::new("MK_LT")

///|
/// `MK_LT`
pub fn mk_lt(x : (Int64, Int64)) -> @kernel.Thm raise {
  (mk_lt_c.get())(x)
}

///|
/// MK_LT
fn step_5() -> Unit raise {
  let f : ((Int64, Int64)) -> @kernel.Thm raise = fn(x19 : (Int64, Int64)) -> @kernel.Thm raise {
    let (n1, n2) = x19
    let t20 = mk_suc(n2)
    @tactics.prove(@basics.mk_binop(@rqe_num.nle(), mk_suc(n1), t20), @int.arith_tac)
  }
  let size1 = 20L
  let size2 = 20L
  let range1 = @lib.range(0L, size1)
  let range2 = @lib.range(0L, size2)
  let range = @lib.filter(fn(x21 : (Int64, Int64)) -> Bool {
    let (x, y) = x21
    (x <= y)
  }, @lib.allpairs(fn(x22 : Int64, x23 : Int64) -> (Int64, Int64) {
    let x_1 = x22
    let y_1 = x23
    (x_1, y_1)
  }, range1, range2))
  let suc_tbl = Map([], capacity=(if (@lib.int64_to_int((size1 * size2))) > 0 { @lib.int64_to_int((size1 * size2)) } else { 0 }))
  ignore(@lib.map2(fn(x26 : (Int64, Int64), x27 : @kernel.Thm) -> Unit raise {
    let s28 = (fn(x24 : (Int64, Int64)) -> ((@kernel.Thm) -> Unit raise) {
      fn(x25 : @kernel.Thm) -> Unit {
        suc_tbl.set(x24, x25)
      }
    })(x26)
    s28(x27)
  }, range, @lib.map(f, range)))
  let mk_lt = fn(x29 : (Int64, Int64)) -> @kernel.Thm raise {
    let (n1_1, n2_1) = x29
    try {
      (match suc_tbl.get((n1_1, n2_1)) { Some(v) => v
 None => raise @lib.NotFound })
    } catch {
      _ => f((n1_1, n2_1))
    }
  }
  mk_lt_c.set(mk_lt)
}

///|
/// `MATINSERT`
pub fn[TA] matinsert(x30 : @list.List[@kernel.Term], x31 : Int64, x32 : @kernel.Thm, x33 : (@kernel.Thm) -> TA raise, x34 : @kernel.Thm) -> TA raise {
  let vars = x30
  let i = x31
  let const_thm = x32
  let cont = x33
  let mat_thm = x34
  let start_time = {
    (@lib.cpu_time.val)()
  }
  let res = matinsert_v1(vars, i, const_thm, cont, mat_thm)
  @rqe_lib.op_plus_dot_eq(@timers.matinsert_timer(), (({
    (@lib.cpu_time.val)()
  }) - start_time))
  res
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
}
