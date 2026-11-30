// Translated from upstream Formal_ineqs/list/list_conversions.hl; edit this file directly.

///|
/// MY_RULE
fn step_1() -> Unit raise {
  let t1 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  my_rule_c.set(fn(x3 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x2 : @kernel.Thm) -> @kernel.Thm raise {
      @bool.undisch_all(t1(x2))
    })(@bool.spec_all(x3))
  })
}

///|
let my_rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("MY_RULE")

///|
/// `MY_RULE`
pub fn my_rule(x : @kernel.Thm) -> @kernel.Thm raise {
  (my_rule_c.get())(x)
}

///|
/// MY_RULE_NUM
fn step_2() -> Unit raise {
  let t5 = @simp.pure_rewrite_rule(@list.List([@equal.gsym(@theorems.imp_imp())]))
  my_rule_num_c.set(fn(x7 : @kernel.Thm) -> @kernel.Thm raise {
    (fn(x6 : @kernel.Thm) -> @kernel.Thm raise {
      (fn(x4 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.undisch_all(@arith_nat.numerals_to_num(x4))
      })(t5(x6))
    })(@bool.spec_all(x7))
  })
}

///|
let my_rule_num_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("MY_RULE_NUM")

///|
/// `MY_RULE_NUM`
pub fn my_rule_num(x : @kernel.Thm) -> @kernel.Thm raise {
  (my_rule_num_c.get())(x)
}

///|
/// HD_A_CONS
fn step_3() -> Unit raise {
  let t8 = @simp.rewrite_tac(@list.List([@lists.hd()]))
  hd_a_cons_c.set(@tactics.prove(@term_syntax.parse_term("HD(CONS((h : A), (t : List[A]))) == h"), t8))
}

///|
let hd_a_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("HD_A_CONS")

///|
/// `HD_A_CONS` (not in the signature of its module)
pub fn hd_a_cons() -> @kernel.Thm {
  hd_a_cons_c.get()
}

///|
/// `eval_hd`
pub fn eval_hd(x9 : @kernel.Term) -> @kernel.Thm raise {
  let list_tm = x9
  let (ltm, t_tm) = @kernel.dest_comb(list_tm)
  let h_tm = @kernel.rand(ltm)
  let list_ty = @kernel.type_of(t_tm)
  let ty = @kernel.type_of(h_tm)
  let h_var = @kernel.mk_var("h", ty)
  let t_var = @kernel.mk_var("t", list_ty)
  ((x10 : @kernel.Thm) => @kernel.inst_rule(@list.List([(h_tm, h_var), (t_tm, t_var)]), x10))((fn(x12 : @kernel.Thm) -> @kernel.Thm raise {
    ((x11 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x11))(x12)
  })(hd_a_cons()))
}

///|
/// `hd_conv`
pub fn hd_conv(x13 : @kernel.Term) -> @kernel.Thm raise {
  let hd_tm = x13
  if ((fn(x15 : @kernel.Term) -> String raise {
    (fn(x14 : (String, @kernel.HolType)) -> String raise {
      x14.0
    })(@kernel.dest_const(x15))
  })(@kernel.rator(hd_tm)) != "HD") {
    raise Failure("hd_conv")
  } else {
    eval_hd(@kernel.rand(hd_tm))
  }
}

///|
/// EL_0'
fn step_4() -> Unit raise {
  let t17 = @simp.rewrite_tac(@list.List([@lists.el(), @lists.hd()]))
  let t18 = (@term_syntax.parse_term("EL(0, CONS((h : A), (t : List[A]))) == h"), t17)
  el_0_p_c.set(my_rule_num((fn(x16 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x16.0, x16.1)
  })(t18)))
}

///|
let el_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EL_0'")

///|
/// `EL_0'` (not in the signature of its module)
pub fn el_0_p() -> @kernel.Thm {
  el_0_p_c.get()
}

///|
/// EL_n'
fn step_5() -> Unit raise {
  let t27 = @simp.asm_rewrite_tac(@list.List([@lists.el(), @lists.tl()]))
  let t26 = @list.List([@tactics.then_tac(@tactics.repeat_tac(@tactics.pop_assum(fn(x23 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s24 = @tactics.mp_tac(x23)
    fn(x25 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s24(x25)
    }
  })), @int.arith_tac), @tactics.all_tac])
  let t28 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.subgoal_then(@term_syntax.parse_term("(n : Num) == SUC((m : Num))"), fn(x20 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s21 = @tactics.assume_tac(x20)
    fn(x22 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s21(x22)
    }
  })), t26), t27)
  let t29 = (@term_syntax.parse_term("0 < (n : Num) && PRE(n) == (m : Num) → EL(n, CONS((h : A), (t : List[A]))) == EL(m, t)"), t28)
  el_n_p_c.set(my_rule_num((fn(x19 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x19.0, x19.1)
  })(t29)))
}

///|
let el_n_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("EL_n'")

///|
/// `EL_n'` (not in the signature of its module)
pub fn el_n_p() -> @kernel.Thm {
  el_n_p_c.get()
}

///|
/// `eval_el`
pub fn eval_el(x30 : @kernel.Term, x31 : @kernel.Term) -> @kernel.Thm raise {
  let n_tm = x30
  let list_tm = x31
  let list_ty = @kernel.type_of(list_tm)
  let ty = (fn(x33 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x32 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x32.1
    })(x33))
  })(@kernel.dest_type(list_ty))
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x35 : @kernel.Thm) -> @kernel.Thm raise {
    ((x34 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x34))(x35)
  }
  let t36 = inst_t(el_n_p())
  let (el_0, el_n) = (inst_t(el_0_p()), t36)
  let t37 = @kernel.mk_var("t", list_ty)
  let (h_var, t_var) = (@kernel.mk_var("h", ty), t37)
  fn el_conv_raw(x38 : @kernel.Term, x39 : @kernel.Term) -> @kernel.Thm raise {
    let n_tm_1 = x38
    let list_tm_1 = x39
    let (h_tm, t_tm) = @basics.dest_cons(list_tm_1)
    let inst0 : (@kernel.Thm) -> @kernel.Thm raise = (x40 : @kernel.Thm) => @kernel.inst_rule(@list.List([(h_tm, h_var), (t_tm, t_var)]), x40)
    if (n_tm_1 == @misc_vars.zero_const()) {
      inst0(el_0)
    } else {
      let n_gt0 = @bool.eqt_elim(@arith_nat.raw_gt0_hash_conv(n_tm_1))
      let pre_n = @arith_nat.raw_pre_hash_conv(@kernel.mk_comb(@misc_vars.pre_op_num(), n_tm_1))
      let m_tm = @kernel.rand((fn(x41 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x41)
      })(pre_n))
      let th0 = (fn(x46 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x44 : @kernel.Thm) -> @kernel.Thm raise {
          ((x42 : @kernel.Thm) => @misc_functions.my_prove_hyp(pre_n, x42))(((x43 : @kernel.Thm) => @misc_functions.my_prove_hyp(n_gt0, x43))(x44))
        })(((x45 : @kernel.Thm) => @kernel.inst_rule(@list.List([(n_tm_1, @misc_vars.n_var_num()), (m_tm, @misc_vars.m_var_num())]), x45))(x46))
      })(inst0(el_n))
      let th1 = el_conv_raw(m_tm, t_tm)
      @kernel.trans(th0, th1)
    }
  }
  el_conv_raw(n_tm, list_tm)
}

///|
/// `el_conv`
pub fn el_conv(x47 : @kernel.Term) -> @kernel.Thm raise {
  let el_tm = x47
  let (ltm, list_tm) = @kernel.dest_comb(el_tm)
  let (el, n_tm) = @kernel.dest_comb(ltm)
  if ((fn(x48 : (String, @kernel.HolType)) -> String raise {
    x48.0
  })(@kernel.dest_const(el)) != "EL") {
    raise Failure("el_conv")
  } else {
    eval_el(n_tm, list_tm)
  }
}

///|
/// FST'
fn step_6() -> Unit raise {
  let t49 = @term_syntax.parse_term("(y : B)")
  fst_p_c.set(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : A)"), t49]), @pair.fst()))
}

///|
let fst_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FST'")

///|
/// `FST'` (not in the signature of its module)
pub fn fst_p() -> @kernel.Thm {
  fst_p_c.get()
}

///|
/// SND'
fn step_7() -> Unit raise {
  let t50 = @term_syntax.parse_term("(y : B)")
  snd_p_c.set(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : A)"), t50]), @pair.snd()))
}

///|
let snd_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SND'")

///|
/// `SND'` (not in the signature of its module)
pub fn snd_p() -> @kernel.Thm {
  snd_p_c.get()
}

///|
/// `fst_conv`
pub fn fst_conv(x51 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x51
  let (x_tm, y_tm) = @pair.dest_pair(@kernel.rand(tm))
  let t52 = @kernel.type_of(y_tm)
  let (x_ty, y_ty) = (@kernel.type_of(x_tm), t52)
  let t53 = @kernel.mk_var("y", y_ty)
  let (x_var, y_var) = (@kernel.mk_var("x", x_ty), t53)
  ((x54 : @kernel.Thm) => @kernel.inst_rule(@list.List([(x_tm, x_var), (y_tm, y_var)]), x54))((fn(x56 : @kernel.Thm) -> @kernel.Thm raise {
    ((x55 : @kernel.Thm) => @kernel.inst_type(@list.List([(x_ty, @kernel.aty), (y_ty, @basics.bty)]), x55))(x56)
  })(fst_p()))
}

///|
/// `snd_conv`
pub fn snd_conv(x57 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x57
  let (x_tm, y_tm) = @pair.dest_pair(@kernel.rand(tm))
  let t58 = @kernel.type_of(y_tm)
  let (x_ty, y_ty) = (@kernel.type_of(x_tm), t58)
  let t59 = @kernel.mk_var("y", y_ty)
  let (x_var, y_var) = (@kernel.mk_var("x", x_ty), t59)
  ((x60 : @kernel.Thm) => @kernel.inst_rule(@list.List([(x_tm, x_var), (y_tm, y_var)]), x60))((fn(x62 : @kernel.Thm) -> @kernel.Thm raise {
    ((x61 : @kernel.Thm) => @kernel.inst_type(@list.List([(x_ty, @kernel.aty), (y_ty, @basics.bty)]), x61))(x62)
  })(snd_p()))
}

///|
/// LENGTH_0'
fn step_8() -> Unit raise {
  let t64 = @simp.rewrite_tac(@list.List([@lists.length()]))
  let t65 = (@term_syntax.parse_term("(LENGTH : (List[A]) -> Num)((NIL : List[A])) == 0"), t64)
  length_0_p_c.set(my_rule_num((fn(x63 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x63.0, x63.1)
  })(t65)))
}

///|
let length_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_0'")

///|
/// `LENGTH_0'` (not in the signature of its module)
pub fn length_0_p() -> @kernel.Thm {
  length_0_p_c.get()
}

///|
/// LENGTH_CONS'
fn step_9() -> Unit raise {
  let t66 = @simp.rewrite_tac(@list.List([@lists.length()]))
  length_cons_p_c.set(@tactics.prove(@term_syntax.parse_term("LENGTH(CONS((h : A), (t : List[A]))) == SUC(LENGTH(t))"), t66))
}

///|
let length_cons_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("LENGTH_CONS'")

///|
/// `LENGTH_CONS'` (not in the signature of its module)
pub fn length_cons_p() -> @kernel.Thm {
  length_cons_p_c.get()
}

///|
/// `eval_length`
pub fn eval_length(x67 : @kernel.Term) -> @kernel.Thm raise {
  let list_tm = x67
  let list_ty = @kernel.type_of(list_tm)
  let ty = (fn(x69 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x68 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x68.1
    })(x69))
  })(@kernel.dest_type(list_ty))
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x71 : @kernel.Thm) -> @kernel.Thm raise {
    ((x70 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x70))(x71)
  }
  let t72 = inst_t(length_cons_p())
  let (length_empty, length_cons) = (inst_t(length_0_p()), t72)
  let t73 = @kernel.mk_var("t", list_ty)
  let (h_var, t_var) = (@kernel.mk_var("h", ty), t73)
  fn length_conv_raw(x74 : @kernel.Term) -> @kernel.Thm raise {
    let list_tm_1 = x74
    if @kernel.is_comb(list_tm_1) {
      let (ltm, t_tm) = @kernel.dest_comb(list_tm_1)
      let h_tm = @kernel.rand(ltm)
      let th0 = @kernel.inst_rule(@list.List([(h_tm, h_var), (t_tm, t_var)]), length_cons)
      let th1_p = length_conv_raw(t_tm)
      let th1 = @equal.ap_term(@misc_vars.suc_op_num(), th1_p)
      let th2 = @arith_nat.raw_suc_conv_hash(@kernel.rand(@kernel.concl(th1)))
      @kernel.trans(@kernel.trans(th0, th1), th2)
    } else {
      length_empty
    }
  }
  length_conv_raw(list_tm)
}

///|
/// `length_conv`
pub fn length_conv(x75 : @kernel.Term) -> @kernel.Thm raise {
  let length_tm = x75
  if ((fn(x77 : @kernel.Term) -> String raise {
    (fn(x76 : (String, @kernel.HolType)) -> String raise {
      x76.0
    })(@kernel.dest_const(x77))
  })(@kernel.rator(length_tm)) != "LENGTH") {
    raise Failure("length_conv")
  } else {
    eval_length(@kernel.rand(length_tm))
  }
}

///|
/// ZIP_0'
fn step_10() -> Unit raise {
  let t78 = @simp.rewrite_tac(@list.List([@lists.zip()]))
  zip_0_p_c.set(@tactics.prove(@term_syntax.parse_term("(ZIP : (List[A], List[B]) -> List[(A, B)])((NIL : List[A]), (NIL : List[B])) == (NIL : List[(A, B)])"), t78))
}

///|
let zip_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ZIP_0'")

///|
/// `ZIP_0'` (not in the signature of its module)
pub fn zip_0_p() -> @kernel.Thm {
  zip_0_p_c.get()
}

///|
/// ZIP_CONS'
fn step_11() -> Unit raise {
  let t79 = @simp.rewrite_tac(@list.List([@lists.zip()]))
  zip_cons_p_c.set(@tactics.prove(@term_syntax.parse_term("ZIP(CONS((h1 : A), (t1 : List[A])), CONS((h2 : B), (t2 : List[B]))) == CONS((h1, h2), ZIP(t1, t2))"), t79))
}

///|
let zip_cons_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ZIP_CONS'")

///|
/// `ZIP_CONS'` (not in the signature of its module)
pub fn zip_cons_p() -> @kernel.Thm {
  zip_cons_p_c.get()
}

///|
/// `eval_zip`
pub fn eval_zip(x80 : @kernel.Term, x81 : @kernel.Term) -> @kernel.Thm raise {
  let list1_tm = x80
  let list2_tm = x81
  let list1_ty = @kernel.type_of(list1_tm)
  let list2_ty = @kernel.type_of(list2_tm)
  let ty1 = (fn(x83 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x82 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x82.1
    })(x83))
  })(@kernel.dest_type(list1_ty))
  let ty2 = (fn(x85 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x84 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x84.1
    })(x85))
  })(@kernel.dest_type(list2_ty))
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x87 : @kernel.Thm) -> @kernel.Thm raise {
    ((x86 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty1, @kernel.aty), (ty2, @basics.bty)]), x86))(x87)
  }
  let t88 = inst_t(zip_cons_p())
  let (zip0, zip_cons) = (inst_t(zip_0_p()), t88)
  let t89 = @kernel.mk_var("t1", list1_ty)
  let (h1_var, t1_var) = (@kernel.mk_var("h1", ty1), t89)
  let t90 = @kernel.mk_var("t2", list2_ty)
  let (h2_var, t2_var) = (@kernel.mk_var("h2", ty2), t90)
  fn zip_conv_rec(x91 : @kernel.Term, x92 : @kernel.Term) -> @kernel.Thm raise {
    let list1_tm_1 = x91
    let list2_tm_1 = x92
    if @kernel.is_comb(list1_tm_1) {
      let (ltm1, t1_tm) = @kernel.dest_comb(list1_tm_1)
      let (ltm2, t2_tm) = @kernel.dest_comb(list2_tm_1)
      let t93 = @kernel.rand(ltm2)
      let (h1_tm, h2_tm) = (@kernel.rand(ltm1), t93)
      let th0 = @kernel.inst_rule(@list.List([(h1_tm, h1_var), (t1_tm, t1_var), (h2_tm, h2_var), (t2_tm, t2_var)]), zip_cons)
      let cons_tm = (fn(x94 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rator(@kernel.rand(x94))
      })((fn(x95 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x95)
      })(th0))
      let th1_p = zip_conv_rec(t1_tm, t2_tm)
      let th1 = @equal.ap_term(cons_tm, th1_p)
      @kernel.trans(th0, th1)
    } else {
      zip0
    }
  }
  zip_conv_rec(list1_tm, list2_tm)
}

///|
/// ALL_0'
fn step_12() -> Unit raise {
  let t96 = @simp.rewrite_tac(@list.List([@lists.all()]))
  all_0_p_c.set(@tactics.prove(@term_syntax.parse_term("ALL((P : (A) -> Bool), NIL) == true"), t96))
}

///|
let all_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL_0'")

///|
/// `ALL_0'` (not in the signature of its module)
pub fn all_0_p() -> @kernel.Thm {
  all_0_p_c.get()
}

///|
/// ALL_CONS_T'
fn step_13() -> Unit raise {
  let t98 = @simp.rewrite_tac(@list.List([@lists.all()]))
  let t99 = (@term_syntax.parse_term("(P : (A) -> Bool)((h : A)) == true && ALL(P, (t : List[A])) == true → ALL(P, CONS(h, t)) == true"), t98)
  all_cons_t_p_c.set(my_rule((fn(x97 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x97.0, x97.1)
  })(t99)))
}

///|
let all_cons_t_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL_CONS_T'")

///|
/// `ALL_CONS_T'` (not in the signature of its module)
pub fn all_cons_t_p() -> @kernel.Thm {
  all_cons_t_p_c.get()
}

///|
/// ALL_CONS_F2'
fn step_14() -> Unit raise {
  let t101 = @simp.simp_tac(@list.List([@lists.all()]))
  let t102 = (@term_syntax.parse_term("ALL((P : (A) -> Bool), (t : List[A])) == false → ALL(P, CONS((h : A), t)) == false"), t101)
  all_cons_f2_p_c.set(my_rule((fn(x100 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x100.0, x100.1)
  })(t102)))
}

///|
let all_cons_f2_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL_CONS_F2'")

///|
/// `ALL_CONS_F2'` (not in the signature of its module)
pub fn all_cons_f2_p() -> @kernel.Thm {
  all_cons_f2_p_c.get()
}

///|
/// ALL_CONS_F1'
fn step_15() -> Unit raise {
  let t104 = @simp.simp_tac(@list.List([@lists.all()]))
  let t105 = (@term_syntax.parse_term("(P : (A) -> Bool)((h : A)) == false → ALL(P, CONS(h, (t : List[A]))) == false"), t104)
  all_cons_f1_p_c.set(my_rule((fn(x103 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x103.0, x103.1)
  })(t105)))
}

///|
let all_cons_f1_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL_CONS_F1'")

///|
/// `ALL_CONS_F1'` (not in the signature of its module)
pub fn all_cons_f1_p() -> @kernel.Thm {
  all_cons_f1_p_c.get()
}

///|
/// `all_conv_univ`
pub fn all_conv_univ(x106 : (@kernel.Term) -> @kernel.Thm raise, x107 : @kernel.Term) -> @kernel.Thm raise {
  let p_conv = x106
  let tm = x107
  let (ltm, list_tm) = @kernel.dest_comb(tm)
  let p_tm = @kernel.rand(ltm)
  let list_ty = @kernel.type_of(list_tm)
  let p_ty = @kernel.type_of(p_tm)
  let ty = (fn(x109 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x108 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x108.1
    })(x109))
  })(@kernel.dest_type(list_ty))
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x111 : @kernel.Thm) -> @kernel.Thm raise {
    ((x110 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x110))(x111)
  }
  let t112 = inst_t(all_cons_f2_p())
  let t113 = inst_t(all_cons_f1_p())
  let t114 = inst_t(all_cons_t_p())
  let (all_0, all_t, all_f1, all_f2) = (inst_t(all_0_p()), t114, t113, t112)
  let t115 = @kernel.mk_var("t", list_ty)
  let (h_var, t_var) = (@kernel.mk_var("h", ty), t115)
  let p_var = @kernel.mk_var("P", p_ty)
  fn all_conv_rec(x116 : @kernel.Term) -> @kernel.Thm raise {
    let list_tm_1 = x116
    if @kernel.is_comb(list_tm_1) {
      let (ltm_1, t_tm) = @kernel.dest_comb(list_tm_1)
      let h_tm = @kernel.rand(ltm_1)
      let p_th = p_conv(@kernel.mk_comb(p_tm, h_tm))
      let inst : (@kernel.Thm) -> @kernel.Thm raise = (x117 : @kernel.Thm) => @kernel.inst_rule(@list.List([(h_tm, h_var), (t_tm, t_var), (p_tm, p_var)]), x117)
      if (@kernel.rand((fn(x118 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x118)
      })(p_th)) == @misc_vars.t_const()) {
        let all_th = all_conv_rec(t_tm)
        if (@kernel.rand((fn(x119 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x119)
        })(all_th)) == @misc_vars.t_const()) {
          (fn(x122 : @kernel.Thm) -> @kernel.Thm raise {
            ((x120 : @kernel.Thm) => @misc_functions.my_prove_hyp(all_th, x120))(((x121 : @kernel.Thm) => @misc_functions.my_prove_hyp(p_th, x121))(x122))
          })(inst(all_t))
        } else {
          ((x123 : @kernel.Thm) => @misc_functions.my_prove_hyp(all_th, x123))(inst(all_f2))
        }
      } else {
        ((x124 : @kernel.Thm) => @misc_functions.my_prove_hyp(p_th, x124))(inst(all_f1))
      }
    } else {
      @kernel.inst_rule(@list.List([(p_tm, p_var)]), all_0)
    }
  }
  all_conv_rec(list_tm)
}

///|
/// ALL2_0'
fn step_16() -> Unit raise {
  let t125 = @simp.rewrite_tac(@list.List([@lists.all2()]))
  all2_0_p_c.set(@tactics.prove(@term_syntax.parse_term("ALL2((P : (A, B) -> Bool), NIL, NIL) == true"), t125))
}

///|
let all2_0_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL2_0'")

///|
/// `ALL2_0'` (not in the signature of its module)
pub fn all2_0_p() -> @kernel.Thm {
  all2_0_p_c.get()
}

///|
/// ALL2_CONS_T'
fn step_17() -> Unit raise {
  let t127 = @simp.rewrite_tac(@list.List([@lists.all2()]))
  let t128 = (@term_syntax.parse_term("(P : (A, B) -> Bool)((h1 : A), (h2 : B)) == true && ALL2(P, (t1 : List[A]), (t2 : List[B])) == true → ALL2(P, CONS(h1, t1), CONS(h2, t2)) == true"), t127)
  all2_cons_t_p_c.set(my_rule((fn(x126 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x126.0, x126.1)
  })(t128)))
}

///|
let all2_cons_t_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL2_CONS_T'")

///|
/// `ALL2_CONS_T'` (not in the signature of its module)
pub fn all2_cons_t_p() -> @kernel.Thm {
  all2_cons_t_p_c.get()
}

///|
/// ALL2_CONS_F2'
fn step_18() -> Unit raise {
  let t130 = @simp.simp_tac(@list.List([@lists.all2()]))
  let t131 = (@term_syntax.parse_term("ALL2((P : (A, B) -> Bool), (t1 : List[A]), (t2 : List[B])) == false → ALL2(P, CONS((h1 : A), t1), CONS((h2 : B), t2)) == false"), t130)
  all2_cons_f2_p_c.set(my_rule((fn(x129 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x129.0, x129.1)
  })(t131)))
}

///|
let all2_cons_f2_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL2_CONS_F2'")

///|
/// `ALL2_CONS_F2'` (not in the signature of its module)
pub fn all2_cons_f2_p() -> @kernel.Thm {
  all2_cons_f2_p_c.get()
}

///|
/// ALL2_CONS_F1'
fn step_19() -> Unit raise {
  let t133 = @simp.simp_tac(@list.List([@lists.all2()]))
  let t134 = (@term_syntax.parse_term("(P : (A, B) -> Bool)((h1 : A), (h2 : B)) == false → ALL2(P, CONS(h1, (t1 : List[A])), CONS(h2, (t2 : List[B]))) == false"), t133)
  all2_cons_f1_p_c.set(my_rule((fn(x132 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x132.0, x132.1)
  })(t134)))
}

///|
let all2_cons_f1_p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL2_CONS_F1'")

///|
/// `ALL2_CONS_F1'` (not in the signature of its module)
pub fn all2_cons_f1_p() -> @kernel.Thm {
  all2_cons_f1_p_c.get()
}

///|
/// `all2_conv_univ`
pub fn all2_conv_univ(x135 : (@kernel.Term) -> @kernel.Thm raise, x136 : @kernel.Term) -> @kernel.Thm raise {
  let p_conv = x135
  let tm = x136
  let (ltm, list2_tm) = @kernel.dest_comb(tm)
  let (ltm2, list1_tm) = @kernel.dest_comb(ltm)
  let p_tm = @kernel.rand(ltm2)
  let list1_ty = @kernel.type_of(list1_tm)
  let list2_ty = @kernel.type_of(list2_tm)
  let p_ty = @kernel.type_of(p_tm)
  let ty1 = (fn(x138 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x137 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x137.1
    })(x138))
  })(@kernel.dest_type(list1_ty))
  let ty2 = (fn(x140 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x139 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x139.1
    })(x140))
  })(@kernel.dest_type(list2_ty))
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x142 : @kernel.Thm) -> @kernel.Thm raise {
    ((x141 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty1, @kernel.aty), (ty2, @basics.bty)]), x141))(x142)
  }
  let t143 = inst_t(all2_cons_f2_p())
  let t144 = inst_t(all2_cons_f1_p())
  let t145 = inst_t(all2_cons_t_p())
  let (all2_0, all2_t, all2_f1, all2_f2) = (inst_t(all2_0_p()), t145, t144, t143)
  let t146 = @kernel.mk_var("t1", list1_ty)
  let (h1_var, t1_var) = (@kernel.mk_var("h1", ty1), t146)
  let t147 = @kernel.mk_var("t2", list2_ty)
  let (h2_var, t2_var) = (@kernel.mk_var("h2", ty2), t147)
  let p_var = @kernel.mk_var("P", p_ty)
  fn all2_conv_rec(x148 : @kernel.Term, x149 : @kernel.Term) -> @kernel.Thm raise {
    let list1_tm_1 = x148
    let list2_tm_1 = x149
    if @kernel.is_comb(list1_tm_1) {
      let (ltm1, t1_tm) = @kernel.dest_comb(list1_tm_1)
      let (ltm2_1, t2_tm) = @kernel.dest_comb(list2_tm_1)
      let t150 = @kernel.rand(ltm2_1)
      let (h1_tm, h2_tm) = (@kernel.rand(ltm1), t150)
      let p_th = p_conv(@basics.mk_binop(p_tm, h1_tm, h2_tm))
      let inst : (@kernel.Thm) -> @kernel.Thm raise = (x151 : @kernel.Thm) => @kernel.inst_rule(@list.List([(h1_tm, h1_var), (t1_tm, t1_var), (h2_tm, h2_var), (t2_tm, t2_var), (p_tm, p_var)]), x151)
      if (@kernel.rand((fn(x152 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x152)
      })(p_th)) == @misc_vars.t_const()) {
        let all2_th = all2_conv_rec(t1_tm, t2_tm)
        if (@kernel.rand((fn(x153 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x153)
        })(all2_th)) == @misc_vars.t_const()) {
          (fn(x156 : @kernel.Thm) -> @kernel.Thm raise {
            ((x154 : @kernel.Thm) => @misc_functions.my_prove_hyp(all2_th, x154))(((x155 : @kernel.Thm) => @misc_functions.my_prove_hyp(p_th, x155))(x156))
          })(inst(all2_t))
        } else {
          ((x157 : @kernel.Thm) => @misc_functions.my_prove_hyp(all2_th, x157))(inst(all2_f2))
        }
      } else {
        ((x158 : @kernel.Thm) => @misc_functions.my_prove_hyp(p_th, x158))(inst(all2_f1))
      }
    } else {
      if @kernel.is_comb(list2_tm_1) {
        raise Failure(("all2_conv_univ: l1 = []; l2 = " + @printer.string_of_term(list2_tm_1)))
      } else {
        @kernel.inst_rule(@list.List([(p_tm, p_var)]), all2_0)
      }
    }
  }
  all2_conv_rec(list1_tm, list2_tm)
}

///|
/// MEM_A_EMPTY
fn step_20() -> Unit raise {
  let t159 = @simp.rewrite_tac(@list.List([@lists.mem()]))
  mem_a_empty_c.set(@tactics.prove(@term_syntax.parse_term("MEM((x : A), NIL) == false"), t159))
}

///|
let mem_a_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MEM_A_EMPTY")

///|
/// `MEM_A_EMPTY` (not in the signature of its module)
pub fn mem_a_empty() -> @kernel.Thm {
  mem_a_empty_c.get()
}

///|
/// MEM_A_HD
fn step_21() -> Unit raise {
  let t160 = @simp.simp_tac(@list.List([@lists.mem()]))
  mem_a_hd_c.set(my_rule(@tactics.prove(@term_syntax.parse_term("((x : A) == (h : A)) == true → MEM(x, CONS(h, (t : List[A]))) == true"), t160)))
}

///|
let mem_a_hd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MEM_A_HD")

///|
/// `MEM_A_HD` (not in the signature of its module)
pub fn mem_a_hd() -> @kernel.Thm {
  mem_a_hd_c.get()
}

///|
/// MEM_A_TL
fn step_22() -> Unit raise {
  let t161 = @simp.simp_tac(@list.List([@lists.mem()]))
  mem_a_tl_c.set(my_rule(@tactics.prove(@term_syntax.parse_term("((x : A) == (h : A)) == false → MEM(x, CONS(h, (t : List[A]))) == MEM(x, t)"), t161)))
}

///|
let mem_a_tl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MEM_A_TL")

///|
/// `MEM_A_TL` (not in the signature of its module)
pub fn mem_a_tl() -> @kernel.Thm {
  mem_a_tl_c.get()
}

///|
/// `eval_mem_univ`
pub fn eval_mem_univ(x162 : (@kernel.Term) -> @kernel.Thm raise, x163 : @kernel.Term, x164 : @kernel.Term) -> @kernel.Thm raise {
  let eq_conv = x162
  let x_tm = x163
  let list_tm = x164
  let ty = @kernel.type_of(x_tm)
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x166 : @kernel.Thm) -> @kernel.Thm raise {
    ((x165 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x165))(x166)
  }
  let t167 = inst_t(mem_a_tl())
  let t168 = inst_t(mem_a_hd())
  let (mem_empty, mem_hd, mem_tl) = (inst_t(mem_a_empty()), t168, t167)
  let t169 = @kernel.mk_var("h", ty)
  let (x_var, h_var) = (@kernel.mk_var("x", ty), t169)
  let t_var = @kernel.mk_var("t", @kernel.mk_type("list", @list.List([ty])))
  fn mem_conv_raw(x170 : @kernel.Term) -> @kernel.Thm raise {
    let list_tm_1 = x170
    if @kernel.is_comb(list_tm_1) {
      let (h_tm_p, t_tm) = @kernel.dest_comb(list_tm_1)
      let h_tm = @kernel.rand(h_tm_p)
      let eq_th = eq_conv(@basics.mk_eq(x_tm, h_tm))
      if (@kernel.rand(@kernel.concl(eq_th)) == @misc_vars.t_const()) {
        let th0_p = @kernel.inst_rule(@list.List([(x_tm, x_var), (h_tm, h_var), (t_tm, t_var)]), mem_hd)
        @misc_functions.my_prove_hyp(eq_th, th0_p)
      } else {
        let th0_p_1 = @kernel.inst_rule(@list.List([(x_tm, x_var), (h_tm, h_var), (t_tm, t_var)]), mem_tl)
        let th0 = @misc_functions.my_prove_hyp(eq_th, th0_p_1)
        let th1 = mem_conv_raw(t_tm)
        @kernel.trans(th0, th1)
      }
    } else {
      @kernel.inst_rule(@list.List([(x_tm, x_var)]), mem_empty)
    }
  }
  mem_conv_raw(list_tm)
}

///|
/// `mem_conv_univ`
pub fn mem_conv_univ(x171 : (@kernel.Term) -> @kernel.Thm raise, x172 : @kernel.Term) -> @kernel.Thm raise {
  let eq_conv = x171
  let mem_tm = x172
  let (ltm, list_tm) = @kernel.dest_comb(mem_tm)
  let (c_tm, x_tm) = @kernel.dest_comb(ltm)
  if ((fn(x173 : (String, @kernel.HolType)) -> String raise {
    x173.0
  })(@kernel.dest_const(c_tm)) != "MEM") {
    raise Failure("mem_conv_univ")
  } else {
    eval_mem_univ(eq_conv, x_tm, list_tm)
  }
}

///|
/// FILTER_A_EMPTY
fn step_23() -> Unit raise {
  let t174 = @simp.rewrite_tac(@list.List([@lists.filter()]))
  filter_a_empty_c.set(@tactics.prove(@term_syntax.parse_term("FILTER((P : (A) -> Bool), NIL) == NIL"), t174))
}

///|
let filter_a_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FILTER_A_EMPTY")

///|
/// `FILTER_A_EMPTY` (not in the signature of its module)
pub fn filter_a_empty() -> @kernel.Thm {
  filter_a_empty_c.get()
}

///|
/// FILTER_A_HD
fn step_24() -> Unit raise {
  let t176 = @simp.simp_tac(@list.List([@lists.filter()]))
  let t177 = (@term_syntax.parse_term("(P : (A) -> Bool)((h : A)) == true → FILTER(P, CONS(h, (t : List[A]))) == CONS(h, FILTER(P, t))"), t176)
  filter_a_hd_c.set(my_rule((fn(x175 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x175.0, x175.1)
  })(t177)))
}

///|
let filter_a_hd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FILTER_A_HD")

///|
/// `FILTER_A_HD` (not in the signature of its module)
pub fn filter_a_hd() -> @kernel.Thm {
  filter_a_hd_c.get()
}

///|
/// FILTER_A_TL
fn step_25() -> Unit raise {
  let t179 = @simp.simp_tac(@list.List([@lists.filter()]))
  let t180 = (@term_syntax.parse_term("(P : (A) -> Bool)((h : A)) == false → FILTER(P, CONS(h, (t : List[A]))) == FILTER(P, t)"), t179)
  filter_a_tl_c.set(my_rule((fn(x178 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x178.0, x178.1)
  })(t180)))
}

///|
let filter_a_tl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FILTER_A_TL")

///|
/// `FILTER_A_TL` (not in the signature of its module)
pub fn filter_a_tl() -> @kernel.Thm {
  filter_a_tl_c.get()
}

///|
/// `filter_conv_univ`
pub fn filter_conv_univ(x181 : (@kernel.Term) -> @kernel.Thm raise, x182 : @kernel.Term) -> @kernel.Thm raise {
  let p_conv = x181
  let tm = x182
  let (ltm, list_tm) = @kernel.dest_comb(tm)
  let p_tm = @kernel.rand(ltm)
  let p_ty = @kernel.type_of(p_tm)
  let ty = (fn(x184 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x183 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x183.1
    })(x184))
  })(@kernel.dest_type(p_ty))
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x186 : @kernel.Thm) -> @kernel.Thm raise {
    ((x185 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x185))(x186)
  }
  let t187 = inst_t(filter_a_tl())
  let t188 = inst_t(filter_a_hd())
  let (filter_empty, filter_hd, filter_tl) = (inst_t(filter_a_empty()), t188, t187)
  let p_var = @kernel.mk_var("P", p_ty)
  let h_var = @kernel.mk_var("h", ty)
  let t_var = @kernel.mk_var("t", @kernel.mk_type("list", @list.List([ty])))
  fn filter_conv_raw(x189 : @kernel.Term) -> @kernel.Thm raise {
    let list_tm_1 = x189
    if @kernel.is_comb(list_tm_1) {
      let (ltm_1, t_tm) = @kernel.dest_comb(list_tm_1)
      let h_tm = @kernel.rand(ltm_1)
      let p_th = p_conv(@kernel.mk_comb(p_tm, h_tm))
      if (@kernel.rand(@kernel.concl(p_th)) == @misc_vars.t_const()) {
        let th0_p = @kernel.inst_rule(@list.List([(p_tm, p_var), (h_tm, h_var), (t_tm, t_var)]), filter_hd)
        let th0 = @misc_functions.my_prove_hyp(p_th, th0_p)
        let ltm_2 = @kernel.rator(@kernel.rand(@kernel.concl(th0)))
        let th1 = filter_conv_raw(t_tm)
        @kernel.trans(th0, @equal.ap_term(ltm_2, th1))
      } else {
        let th0_p_1 = @kernel.inst_rule(@list.List([(p_tm, p_var), (h_tm, h_var), (t_tm, t_var)]), filter_tl)
        let th0_1 = @misc_functions.my_prove_hyp(p_th, th0_p_1)
        let th1_1 = filter_conv_raw(t_tm)
        @kernel.trans(th0_1, th1_1)
      }
    } else {
      @kernel.inst_rule(@list.List([(p_tm, p_var)]), filter_empty)
    }
  }
  filter_conv_raw(list_tm)
}

///|
/// MAP_AB_EMPTY
fn step_26() -> Unit raise {
  let t190 = @simp.rewrite_tac(@list.List([@lists.map()]))
  map_ab_empty_c.set(@tactics.prove(@term_syntax.parse_term("MAP((f : (A) -> B), NIL) == NIL"), t190))
}

///|
let map_ab_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAP_AB_EMPTY")

///|
/// `MAP_AB_EMPTY` (not in the signature of its module)
pub fn map_ab_empty() -> @kernel.Thm {
  map_ab_empty_c.get()
}

///|
/// MAP_AB_CONS
fn step_27() -> Unit raise {
  let t191 = @simp.rewrite_tac(@list.List([@lists.map()]))
  map_ab_cons_c.set(@tactics.prove(@term_syntax.parse_term("MAP((f : (A) -> B), CONS((h : A), (t : List[A]))) == CONS(f(h), MAP(f, t))"), t191))
}

///|
let map_ab_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("MAP_AB_CONS")

///|
/// `MAP_AB_CONS` (not in the signature of its module)
pub fn map_ab_cons() -> @kernel.Thm {
  map_ab_cons_c.get()
}

///|
/// `map_conv_univ`
pub fn map_conv_univ(x192 : (@kernel.Term) -> @kernel.Thm raise, x193 : @kernel.Term) -> @kernel.Thm raise {
  let f_conv = x192
  let tm = x193
  let (ltm, list_tm) = @kernel.dest_comb(tm)
  let ftm = @kernel.rand(ltm)
  let ftm_ty = @kernel.type_of(ftm)
  let f_var = @kernel.mk_var("f", ftm_ty)
  let (a_type, b_type) = @misc_functions.pair_of_list(@kernel.dest_type(ftm_ty).1)
  let h_var = @kernel.mk_var("h", a_type)
  let t_var = @kernel.mk_var("t", @kernel.mk_type("list", @list.List([a_type])))
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x197 : @kernel.Thm) -> @kernel.Thm raise {
    ((x194 : @kernel.Thm) => @kernel.inst_rule(@list.List([(ftm, f_var)]), x194))((fn(x196 : @kernel.Thm) -> @kernel.Thm raise {
      ((x195 : @kernel.Thm) => @kernel.inst_type(@list.List([(a_type, @kernel.aty), (b_type, @basics.bty)]), x195))(x196)
    })(x197))
  }
  let t198 = inst_t(map_ab_cons())
  let (map_empty, map_cons) = (inst_t(map_ab_empty()), t198)
  fn map_conv_raw(x199 : @kernel.Term) -> @kernel.Thm raise {
    let list_tm_1 = x199
    if @kernel.is_comb(list_tm_1) {
      let (h_tm_p, t_tm) = @kernel.dest_comb(list_tm_1)
      let h_tm = @kernel.rand(h_tm_p)
      let th0 = @kernel.inst_rule(@list.List([(h_tm, h_var), (t_tm, t_var)]), map_cons)
      let (ltm_1, rtm) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
      let (cons_tm, f_h_tm) = @kernel.dest_comb(ltm_1)
      let f_h_th = f_conv(f_h_tm)
      let map_t_th = map_conv_raw(t_tm)
      @kernel.trans(th0, @kernel.mk_comb_rule(@equal.ap_term(cons_tm, f_h_th), map_t_th))
    } else {
      map_empty
    }
  }
  map_conv_raw(list_tm)
}

///|
/// ALL_A_HD
fn step_28() -> Unit raise {
  let t200 = @simp.simp_tac(@list.List([@lists.all()]))
  all_a_hd_c.set(@bool.undisch_all(@tactics.prove(@term_syntax.parse_term("ALL((P : (A) -> Bool), CONS((h : A), (t : List[A]))) → P(h)"), t200)))
}

///|
let all_a_hd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL_A_HD")

///|
/// `ALL_A_HD` (not in the signature of its module)
pub fn all_a_hd() -> @kernel.Thm {
  all_a_hd_c.get()
}

///|
/// ALL_A_TL
fn step_29() -> Unit raise {
  let t201 = @simp.simp_tac(@list.List([@lists.all()]))
  all_a_tl_c.set(@bool.undisch_all(@tactics.prove(@term_syntax.parse_term("ALL((P : (A) -> Bool), CONS((h : A), (t : List[A]))) → ALL(P, t)"), t201)))
}

///|
let all_a_tl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ALL_A_TL")

///|
/// `ALL_A_TL` (not in the signature of its module)
pub fn all_a_tl() -> @kernel.Thm {
  all_a_tl_c.get()
}

///|
/// `get_all`
pub fn get_all(x202 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let th = x202
  let (ltm, list_tm) = @kernel.dest_comb(@kernel.concl(th))
  let p_tm = @kernel.rand(ltm)
  let list_ty = @kernel.type_of(list_tm)
  let p_ty = @kernel.type_of(p_tm)
  let ty = (fn(x204 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x203 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x203.1
    })(x204))
  })(@kernel.dest_type(list_ty))
  let p_var = @kernel.mk_var("P", p_ty)
  let h_var = @kernel.mk_var("h", ty)
  let t_var = @kernel.mk_var("t", list_ty)
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x208 : @kernel.Thm) -> @kernel.Thm raise {
    ((x205 : @kernel.Thm) => @kernel.inst_rule(@list.List([(p_tm, p_var)]), x205))((fn(x207 : @kernel.Thm) -> @kernel.Thm raise {
      ((x206 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x206))(x207)
    })(x208))
  }
  let t209 = inst_t(all_a_tl())
  let (all_hd, all_tl) = (inst_t(all_a_hd()), t209)
  fn get_all_raw(x210 : @kernel.Thm, x211 : @kernel.Term) -> @list.List[@kernel.Thm] raise {
    let all_th = x210
    let list_tm_1 = x211
    if @kernel.is_comb(list_tm_1) {
      let (h_tm_p, t_tm) = @kernel.dest_comb(list_tm_1)
      let h_tm = @kernel.rand(h_tm_p)
      let inst_t_1 : (@kernel.Thm) -> @kernel.Thm raise = (x212 : @kernel.Thm) => @kernel.inst_rule(@list.List([(h_tm, h_var), (t_tm, t_var)]), x212)
      let th_tl = @misc_functions.my_prove_hyp(all_th, inst_t_1(all_tl))
      let th_hd = @misc_functions.my_prove_hyp(all_th, inst_t_1(all_hd))
      get_all_raw(th_tl, t_tm).prepend(th_hd)
    } else {
      @list.List([])
    }
  }
  get_all_raw(th, list_tm)
}

///|
/// `select_all`
pub fn select_all(x213 : @kernel.Thm, x214 : @list.List[Int64]) -> @list.List[@kernel.Thm] raise {
  let th = x213
  let indices = x214
  let (ltm, list_tm) = @kernel.dest_comb(@kernel.concl(th))
  let p_tm = @kernel.rand(ltm)
  let list_ty = @kernel.type_of(list_tm)
  let p_ty = @kernel.type_of(p_tm)
  let ty = (fn(x216 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x215 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x215.1
    })(x216))
  })(@kernel.dest_type(list_ty))
  let p_var = @kernel.mk_var("P", p_ty)
  let h_var = @kernel.mk_var("h", ty)
  let t_var = @kernel.mk_var("t", list_ty)
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x220 : @kernel.Thm) -> @kernel.Thm raise {
    ((x217 : @kernel.Thm) => @kernel.inst_rule(@list.List([(p_tm, p_var)]), x217))((fn(x219 : @kernel.Thm) -> @kernel.Thm raise {
      ((x218 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x218))(x219)
    })(x220))
  }
  let t221 = inst_t(all_a_tl())
  let (all_hd, all_tl) = (inst_t(all_a_hd()), t221)
  fn get_all_raw(x222 : @kernel.Thm, x223 : @kernel.Term, x224 : @list.List[Int64], x225 : Int64) -> @list.List[@kernel.Thm] raise {
    let all_th = x222
    let list_tm_1 = x223
    let indices_1 = x224
    let n = x225
    match indices_1 {
      Empty => @list.List([])
      More(i, tail=is_) => {
        let (h_tm_p, t_tm) = @kernel.dest_comb(list_tm_1)
        let h_tm = @kernel.rand(h_tm_p)
        let inst_t_1 : (@kernel.Thm) -> @kernel.Thm raise = (x226 : @kernel.Thm) => @kernel.inst_rule(@list.List([(h_tm, h_var), (t_tm, t_var)]), x226)
        let th_tl = @misc_functions.my_prove_hyp(all_th, inst_t_1(all_tl))
        if ((i - n) == 0L) {
          let th_hd = @misc_functions.my_prove_hyp(all_th, inst_t_1(all_hd))
          get_all_raw(th_tl, t_tm, is_, (n + 1L)).prepend(th_hd)
        } else {
          get_all_raw(th_tl, t_tm, is_.prepend(i), (n + 1L))
        }
      }
    }
  }
  get_all_raw(th, list_tm, indices, 0L)
}

///|
/// SET_OF_LIST_A_EMPTY
fn step_30() -> Unit raise {
  let t227 = @simp.rewrite_tac(@list.List([@sets.set_of_list()]))
  set_of_list_a_empty_c.set(@tactics.prove(@term_syntax.parse_term("(set_of_list : (List[A], A) -> Bool)((NIL : List[A])) == ({} : (A) -> Bool)"), t227))
}

///|
let set_of_list_a_empty_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_A_EMPTY")

///|
/// `SET_OF_LIST_A_EMPTY` (not in the signature of its module)
pub fn set_of_list_a_empty() -> @kernel.Thm {
  set_of_list_a_empty_c.get()
}

///|
/// SET_OF_LIST_A_H
fn step_31() -> Unit raise {
  let t228 = @simp.rewrite_tac(@list.List([@sets.set_of_list()]))
  set_of_list_a_h_c.set(@tactics.prove(@term_syntax.parse_term("set_of_list([(h : A)]) == {h}"), t228))
}

///|
let set_of_list_a_h_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_A_H")

///|
/// `SET_OF_LIST_A_H` (not in the signature of its module)
pub fn set_of_list_a_h() -> @kernel.Thm {
  set_of_list_a_h_c.get()
}

///|
/// SET_OF_LIST_A_CONS
fn step_32() -> Unit raise {
  let t229 = @simp.rewrite_tac(@list.List([@sets.set_of_list()]))
  set_of_list_a_cons_c.set(@tactics.prove(@term_syntax.parse_term("set_of_list(CONS((h : A), (t : List[A]))) == INSERT(h, set_of_list(t))"), t229))
}

///|
let set_of_list_a_cons_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("SET_OF_LIST_A_CONS")

///|
/// `SET_OF_LIST_A_CONS` (not in the signature of its module)
pub fn set_of_list_a_cons() -> @kernel.Thm {
  set_of_list_a_cons_c.get()
}

///|
/// `set_of_list_conv`
pub fn set_of_list_conv(x230 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x230
  let list_tm = @kernel.rand(tm)
  let list_ty = @kernel.type_of(list_tm)
  let ty = (fn(x232 : (String, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
    @lib.hd((fn(x231 : (String, @list.List[@kernel.HolType])) -> @list.List[@kernel.HolType] raise {
      x231.1
    })(x232))
  })(@kernel.dest_type(list_ty))
  let h_var = @kernel.mk_var("h", ty)
  let t_var = @kernel.mk_var("t", list_ty)
  let inst_t : (@kernel.Thm) -> @kernel.Thm raise = fn(x234 : @kernel.Thm) -> @kernel.Thm raise {
    ((x233 : @kernel.Thm) => @kernel.inst_type(@list.List([(ty, @kernel.aty)]), x233))(x234)
  }
  let t235 = inst_t(set_of_list_a_cons())
  let (set_of_list_h, set_of_list_cons) = (inst_t(set_of_list_a_h()), t235)
  fn set_of_list_conv_raw(x236 : @kernel.Term, x237 : @kernel.Term) -> @kernel.Thm raise {
    let h_tm = x236
    let t_tm = x237
    if @kernel.is_comb(t_tm) {
      let (h_tm_p, t_tm_p) = @kernel.dest_comb(t_tm)
      let th0 = @kernel.inst_rule(@list.List([(h_tm, h_var), (t_tm, t_var)]), set_of_list_cons)
      let (ltm, rtm) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th0)))
      @kernel.trans(th0, @equal.ap_term(ltm, set_of_list_conv_raw(@kernel.rand(h_tm_p), t_tm_p)))
    } else {
      @kernel.inst_rule(@list.List([(h_tm, h_var)]), set_of_list_h)
    }
  }
  if @kernel.is_comb(list_tm) {
    let (h_tm_1, t_tm_1) = @kernel.dest_comb(list_tm)
    set_of_list_conv_raw(@kernel.rand(h_tm_1), t_tm_1)
  } else {
    inst_t(set_of_list_a_empty())
  }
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
}
