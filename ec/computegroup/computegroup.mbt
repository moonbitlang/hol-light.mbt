// Translated from upstream EC/computegroup.ml; edit this file directly.

///|
/// curve_clauses
fn step_1() -> Unit raise {
  curve_clauses_c.set(Ref::{ val: @list.List([]) })
}

///|
let curve_clauses_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("curve_clauses")

///|
/// `curve_clauses`
pub fn curve_clauses() -> Ref[@list.List[@kernel.Thm]] {
  curve_clauses_c.get()
}

///|
/// curvezero_clauses
fn step_2() -> Unit raise {
  curvezero_clauses_c.set(Ref::{ val: @list.List([]) })
}

///|
let curvezero_clauses_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("curvezero_clauses")

///|
/// `curvezero_clauses`
pub fn curvezero_clauses() -> Ref[@list.List[@kernel.Thm]] {
  curvezero_clauses_c.get()
}

///|
/// curveneg_clauses
fn step_3() -> Unit raise {
  curveneg_clauses_c.set(Ref::{ val: @list.List([]) })
}

///|
let curveneg_clauses_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("curveneg_clauses")

///|
/// `curveneg_clauses`
pub fn curveneg_clauses() -> Ref[@list.List[@kernel.Thm]] {
  curveneg_clauses_c.get()
}

///|
/// curveadd_clauses
fn step_4() -> Unit raise {
  curveadd_clauses_c.set(Ref::{ val: @list.List([]) })
}

///|
let curveadd_clauses_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("curveadd_clauses")

///|
/// `curveadd_clauses`
pub fn curveadd_clauses() -> Ref[@list.List[@kernel.Thm]] {
  curveadd_clauses_c.get()
}

///|
/// ecgroup_carriers
fn step_5() -> Unit raise {
  ecgroup_carriers_c.set(Ref::{ val: @list.List([]) })
}

///|
let ecgroup_carriers_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("ecgroup_carriers")

///|
/// `ecgroup_carriers`
pub fn ecgroup_carriers() -> Ref[@list.List[@kernel.Thm]] {
  ecgroup_carriers_c.get()
}

///|
/// ecgroup_ids
fn step_6() -> Unit raise {
  ecgroup_ids_c.set(Ref::{ val: @list.List([]) })
}

///|
let ecgroup_ids_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("ecgroup_ids")

///|
/// `ecgroup_ids`
pub fn ecgroup_ids() -> Ref[@list.List[@kernel.Thm]] {
  ecgroup_ids_c.get()
}

///|
/// ecgroup_invs
fn step_7() -> Unit raise {
  ecgroup_invs_c.set(Ref::{ val: @list.List([]) })
}

///|
let ecgroup_invs_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("ecgroup_invs")

///|
/// `ecgroup_invs`
pub fn ecgroup_invs() -> Ref[@list.List[@kernel.Thm]] {
  ecgroup_invs_c.get()
}

///|
/// ecgroup_muls
fn step_8() -> Unit raise {
  ecgroup_muls_c.set(Ref::{ val: @list.List([]) })
}

///|
let ecgroup_muls_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("ecgroup_muls")

///|
/// `ecgroup_muls`
pub fn ecgroup_muls() -> Ref[@list.List[@kernel.Thm]] {
  ecgroup_muls_c.get()
}

///|
/// `add_curve`
pub fn add_curve(x1 : @kernel.Thm) -> Unit raise {
  let th = x1
  {
    curve_clauses().val = @lib.insert(th, curve_clauses().val)
    ()
  }
}

///|
/// `add_curvezero`
pub fn add_curvezero(x2 : @kernel.Thm) -> Unit raise {
  let th = x2
  {
    curvezero_clauses().val = @lib.insert(th, curvezero_clauses().val)
    ()
  }
}

///|
/// `add_curveneg`
pub fn add_curveneg(x3 : @kernel.Thm) -> Unit raise {
  let th = x3
  {
    curveneg_clauses().val = @lib.insert(th, curveneg_clauses().val)
    ()
  }
}

///|
/// `add_curveadd`
pub fn add_curveadd(x4 : @kernel.Thm) -> Unit raise {
  let th = x4
  {
    curveadd_clauses().val = @lib.insert(th, curveadd_clauses().val)
    ()
  }
}

///|
/// `add_ecgroup`
pub fn add_ecgroup(x5 : @list.List[@kernel.Thm], x6 : @kernel.Thm) -> Unit raise {
  let defs = x5
  let th = x6
  match @bool.conjuncts_rule(@simp.pure_rewrite_rule(defs)(th)) {
    More(cth, tail=More(ith, tail=More(nth, tail=More(ath, tail=Empty)))) => {
      {
        ecgroup_carriers().val = @lib.insert(cth, ecgroup_carriers().val)
        ()
      }
      {
        ecgroup_ids().val = @lib.insert(ith, ecgroup_ids().val)
        ()
      }
      {
        ecgroup_invs().val = @lib.insert(nth, ecgroup_invs().val)
        ()
      }
      {
        ecgroup_muls().val = @lib.insert(ath, ecgroup_muls().val)
        ()
      }
    }
    _ => raise @lib.MatchFailure("tscript.ml:27")
  }
}

///|
/// `ECGROUP_CARRIER_CONV`
pub fn ecgroup_carrier_conv(x7 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x7
  let t16 = @equal.depth_conv(@equal.orelsec(@ringtheory.integer_mod_ring_red_conv, @int.int_red_conv))
  let t15 = @simp.rewrite_conv(@list.List([@ringtheory.in_integer_mod_ring_carrier()]))
  let t14 = @simp.gen_rewrite_conv(fn(x13 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x13
  }, curve_clauses().val)
  let t12 = @simp.gen_rewrite_conv(fn(x11 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x11
  }, @list.List([@sets.in_()]))
  @equal.thenc(@equal.thenc(@equal.thenc(@equal.thenc(@simp.gen_rewrite_conv(fn(x8 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s9 = @equal.rand_conv(x8)
    fn(x10 : @kernel.Term) -> @kernel.Thm raise {
      s9(x10)
    }
  }, ecgroup_carriers().val), t12), t14), t15), t16)(tm)
}

///|
/// `ECGROUP_ID_CONV`
pub fn ecgroup_id_conv(x17 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x17
  let t20 = @equal.depth_conv(@ringtheory.integer_mod_ring_red_conv)
  let t21 = @equal.try_conv(@equal.thenc(@simp.gen_rewrite_conv(fn(x19 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x19
  }, curvezero_clauses().val), t20))
  @equal.thenc(@simp.gen_rewrite_conv(fn(x18 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x18
  }, ecgroup_ids().val), t21)(tm)
}

///|
/// `ECGROUP_INV_CONV`
pub fn ecgroup_inv_conv(x22 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x22
  let t28 = @equal.depth_conv(@ringtheory.integer_mod_ring_red_conv)
  let t27 = @simp.gen_rewrite_conv(fn(x26 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x26
  }, curveneg_clauses().val)
  @equal.thenc(@equal.thenc(@simp.gen_rewrite_conv(fn(x23 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s24 = @equal.rator_conv(x23)
    fn(x25 : @kernel.Term) -> @kernel.Thm raise {
      s24(x25)
    }
  }, ecgroup_invs().val), t27), t28)(tm)
}

///|
/// ECGROUP_MUL_CONV
fn step_9() -> Unit raise {
  let t30 = @simp.gen_rewrite_conv(fn(x29 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x29
  }, @list.List([@class.cond_clauses()]))
  let pconv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@equal.rator_conv(@equal.land_conv(@equal.depth_conv(@equal.orelsec(@ringtheory.integer_mod_ring_red_conv, @int.int_red_conv)))), t30)
  let condconv : (@kernel.Term) -> @kernel.Thm raise = fn(x31 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x31
    match tm {
      @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("COND", _), _), _), _) => pconv(tm)
      _ => raise Failure("condconv")
    }
  }
  let t33 = @equal.depth_conv(@ringtheory.integer_mod_ring_red_conv)
  let t32 = @equal.repeatc(@equal.thenc(@pair.sublet_conv(@equal.depth_conv(@ringtheory.integer_mod_ring_red_conv)), @pair.let_conv))
  let bodyconv : (@kernel.Term) -> @kernel.Thm raise = @equal.thenc(@equal.thenc(@equal.repeatc(condconv), t32), t33)
  ecgroup_mul_conv_c.set(fn(x34 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x34
    let t43 = @simp.gen_rewrite_conv(fn(x42 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      x42
    }, curveadd_clauses().val)
    @equal.thenc(@equal.thenc(@simp.gen_rewrite_conv(fn(x41 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      (fn(x35 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s36 = @equal.rator_conv(x35)
        fn(x37 : @kernel.Term) -> @kernel.Thm raise {
          s36(x37)
        }
      })((fn(x38 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        let s39 = @equal.rator_conv(x38)
        fn(x40 : @kernel.Term) -> @kernel.Thm raise {
          s39(x40)
        }
      })(x41))
    }, ecgroup_muls().val), t43), bodyconv)(tm_1)
  })
}

///|
let ecgroup_mul_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("ECGROUP_MUL_CONV")

///|
/// `ECGROUP_MUL_CONV`
pub fn ecgroup_mul_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (ecgroup_mul_conv_c.get())(x)
}

///|
/// ECGROUP_POW_CONV
fn step_10() -> Unit raise {
  let t44 = @simp.simp_tac(@list.List([@equal.gsym(@grouptheory.group_pow_2()), @grouptheory.group_pow_pow()]))
  let pth = @tactics.prove(@term_syntax.parse_term("∀ G : Group[_], ∀ x : _, ∀ m : _, ∀ n : Num, IN(x, group_carrier(G)) → group_pow(G, x, 2 * n) == group_pow(G, group_mul(G, x, x), n)"), t44)
  let t46 = @simp.rewrite_tac(@list.List([@nums.numeral()]))
  let t45 = @simp.rewrite_tac(@list.List([@arith.bit0()]))
  let t47 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@arith.mult_2()])), t45), t46)
  let dth = @tactics.prove(@term_syntax.parse_term("NUMERAL(BIT0((n : Num))) == 2 * NUMERAL(n)"), t47)
  let num_half_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x48 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x48
  }, @list.List([dth]))
  let conv_0 : (@kernel.Term) -> @kernel.Thm raise = fn(x49 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x49
    @equal.thenc(@simp.gen_rewrite_conv(fn(x50 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      x50
    }, @list.List([@bool.conjunct1(@grouptheory.group_pow())])), ecgroup_id_conv)(tm)
  }
  let conv_1 : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x51 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x51
  }, @list.List([@bool.conjunct2(@grouptheory.group_pow())]))
  let conv_2 : (@kernel.Term) -> @kernel.Thm raise = @drule.part_match(fn(x52 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhand(@kernel.rand(x52))
  }, pth)
  fn conv(x53 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x53
    match tm_1 {
      @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("group_pow", _), _), _), ntm) => {
        let n = @basics.dest_numeral(ntm)
        if @num.eq_num(n, @pocklington.num_0()) {
          conv_0(tm_1)
        } else {
          if @num.eq_num(@num.mod_num(n, @pocklington.num_2()), @pocklington.num_1()) {
            let t54 = @equal.rand_conv(conv)
            @equal.thenc(@equal.thenc(@equal.thenc(@equal.rand_conv(@calc_num.num_conv), conv_1), t54), ecgroup_mul_conv)(tm_1)
          } else {
            let th1 = @equal.rand_conv(num_half_conv)(tm_1)
            let th2 = conv_2(@kernel.rand(@kernel.concl(th1)))
            let th3 = @bool.mp(th2, @bool.eqt_elim(ecgroup_carrier_conv(@equal.lhand(@kernel.concl(th2)))))
            let th4 = @kernel.trans(th1, th3)
            @equal.conv_rule(@equal.rand_conv(@equal.thenc(@equal.land_conv(ecgroup_mul_conv), conv)), th4)
          }
        }
      }
      _ => raise Failure("ECGROUP_POW_CONV")
    }
  }
  ecgroup_pow_conv_c.set(conv)
}

///|
let ecgroup_pow_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("ECGROUP_POW_CONV")

///|
/// `ECGROUP_POW_CONV`
pub fn ecgroup_pow_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (ecgroup_pow_conv_c.get())(x)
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
