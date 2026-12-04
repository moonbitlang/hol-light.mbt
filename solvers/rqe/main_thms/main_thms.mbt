// Translated from upstream Rqe/main_thms.ml; edit this file directly.

///|
/// empty_mat
fn step_1() -> Unit raise {
  let t1 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpmat(), @rol.rol_empty(), @defs.interpsigns(), @lists.all2(), @defs.partition_line()]))])
  empty_mat_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpmat(NIL, NIL, [NIL])"), t1))
}

///|
let empty_mat_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("empty_mat")

///|
/// `empty_mat`
pub fn empty_mat() -> @kernel.Thm {
  empty_mat_c.get()
}

///|
/// empty_sgns
fn step_2() -> Unit raise {
  empty_sgns_c.set(@list.List([@int.arith_rule(@term_syntax.parse_term("real_of_num(1) > real_of_num(0)"))]))
}

///|
let empty_sgns_c : @lib.Cell[@list.List[@kernel.Thm]] = @lib.Cell::new("empty_sgns")

///|
/// `empty_sgns`
pub fn empty_sgns() -> @list.List[@kernel.Thm] {
  empty_sgns_c.get()
}

///|
/// monic_isign_lem
fn step_3() -> Unit raise {
  let t20 = @simp.asm_rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @rqe_real.real_mul_gt(), @realax.real_gt(), @realarith.real_entire()]))
  let t16 = @term_syntax.parse_term("(x : Real)")
  let t19 = @tactics.pop_assum(fn(x18 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x12 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s13 = @tactics.assume_tac(x12)
        fn(x14 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s13(x14)
        }
      })(@equal.gsym(x15))
    })(((x17 : @kernel.Thm) => @bool.ispec(t16, x17))(x18))
  })
  let t11 = @tactics.pop_assum(fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s9 = @tactics.mp_tac(x8)
    fn(x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s9(x10)
    }
  })
  let t7 = @tactics.pop_assum(fn(x3 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x3
    @tactics.pop_assum(fn(x5 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let y = x5
      @tactics.mp_tac(@drule.match_mp(y)(x))
    })
  })
  let t2 = @tactics.repeat_tac(@tactics.strip_tac)
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@defs.interpsign()])), t2), t7), t11), t19), t20), @calc_rat.real_arith_tac)
  monic_isign_lem_c.set(@tactics.prove(@term_syntax.parse_term("(∀ s : (Real) -> Bool, ∀ c : Real, ∀ mp : (Real) -> Real, ∀ p : (Real) -> Real, (∀ x : Real, c * p(x) == mp(x)) → c > real_of_num(0) → interpsign(s, mp, Pos) → interpsign(s, p, Pos)) && (∀ s : (Real) -> Bool, ∀ c : Real, ∀ mp : (Real) -> Real, ∀ p : (Real) -> Real, (∀ x : Real, c * p(x) == mp(x)) → c < real_of_num(0) → interpsign(s, mp, Pos) → interpsign(s, p, Neg)) && (∀ s : (Real) -> Bool, ∀ c : Real, ∀ mp : (Real) -> Real, ∀ p : (Real) -> Real, (∀ x : Real, c * p(x) == mp(x)) → c > real_of_num(0) → interpsign(s, mp, Neg) → interpsign(s, p, Neg)) && (∀ s : (Real) -> Bool, ∀ c : Real, ∀ mp : (Real) -> Real, ∀ p : (Real) -> Real, (∀ x : Real, c * p(x) == mp(x)) → c < real_of_num(0) → interpsign(s, mp, Neg) → interpsign(s, p, Pos)) && (∀ s : (Real) -> Bool, ∀ c : Real, ∀ mp : (Real) -> Real, ∀ p : (Real) -> Real, (∀ x : Real, c * p(x) == mp(x)) → c > real_of_num(0) → interpsign(s, mp, Zero) → interpsign(s, p, Zero)) && (∀ s : (Real) -> Bool, ∀ c : Real, ∀ mp : (Real) -> Real, ∀ p : (Real) -> Real, (∀ x : Real, c * p(x) == mp(x)) → c < real_of_num(0) → interpsign(s, mp, Zero) → interpsign(s, p, Zero))"), t21))
}

///|
let monic_isign_lem_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("monic_isign_lem")

///|
/// `monic_isign_lem`
pub fn monic_isign_lem() -> @kernel.Thm {
  monic_isign_lem_c.get()
}

///|
let gtpos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("gtpos")

///|
/// `gtpos`
pub fn gtpos() -> @kernel.Thm {
  gtpos_c.get()
}

///|
let ltpos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ltpos")

///|
/// `ltpos`
pub fn ltpos() -> @kernel.Thm {
  ltpos_c.get()
}

///|
let gtneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("gtneg")

///|
/// `gtneg`
pub fn gtneg() -> @kernel.Thm {
  gtneg_c.get()
}

///|
let ltneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ltneg")

///|
/// `ltneg`
pub fn ltneg() -> @kernel.Thm {
  ltneg_c.get()
}

///|
let gtzero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("gtzero")

///|
/// `gtzero`
pub fn gtzero() -> @kernel.Thm {
  gtzero_c.get()
}

///|
let ltzero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ltzero")

///|
/// `ltzero`
pub fn ltzero() -> @kernel.Thm {
  ltzero_c.get()
}

///|
/// gtpos, ltpos, gtneg, ltneg, gtzero, ltzero
fn step_4() -> Unit raise {
  match @bool.conjuncts_rule(monic_isign_lem()) {
    More(gtpos, tail=More(ltpos, tail=More(gtneg, tail=More(ltneg, tail=More(gtzero, tail=More(ltzero, tail=Empty)))))) => {
      gtpos_c.set(gtpos)
      ltpos_c.set(ltpos)
      gtneg_c.set(gtneg)
      ltneg_c.set(ltneg)
      gtzero_c.set(gtzero)
      ltzero_c.set(ltzero)
      ()
    }
    _ => raise @lib.MatchFailure("tscript.ml:31:4")
  }
}

///|
/// main_lem000
fn step_5() -> Unit raise {
  let t22 = @list.List([@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.length()])), @int.arith_tac, @int.arith_tac])
  main_lem000_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("∀ l : List[_], ∀ n : Num, LENGTH(l) == SUC(n) → 0 < LENGTH(l)"), t22))
}

///|
let main_lem000_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("main_lem000")

///|
/// `main_lem000`
pub fn main_lem000() -> @kernel.Thm {
  main_lem000_c.get()
}

///|
/// main_lem001
fn step_6() -> Unit raise {
  let t23 = @list.List([@meson.meson_tac(@list.List([]))])
  main_lem001_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("op_lt_gt((x : Real), real_of_num(0)) → LAST((l : List[Real])) == x → op_lt_gt(LAST(l), real_of_num(0))"), t23))
}

///|
let main_lem001_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("main_lem001")

///|
/// `main_lem001`
pub fn main_lem001() -> @kernel.Thm {
  main_lem001_c.get()
}

///|
/// main_lem002
fn step_7() -> Unit raise {
  let t24 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@basic.neq()])), @calc_rat.real_arith_tac)])
  main_lem002_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(op_lt_gt((x : Real), (y : Real)) → op_lt_gt(x, y)) && (x < y → op_lt_gt(x, y)) && (x > y → op_lt_gt(x, y)) && (!(x >= y) → op_lt_gt(x, y)) && (!(x <= y) → op_lt_gt(x, y)) && (!(x == y) → op_lt_gt(x, y))"), t24))
}

///|
let main_lem002_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("main_lem002")

///|
/// `main_lem002`
pub fn main_lem002() -> @kernel.Thm {
  main_lem002_c.get()
}

///|
/// factor_pos_pos
fn step_8() -> Unit raise {
  let t34 = @meson.asm_meson_tac(@list.List([@real.real_pow_lt(), @realax.real_gt()]))
  let t35 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @realax.real_gt()]))
  let t36 = @simp.asm_rewrite_tac(@list.List([]))
  let t37 = @tactics.pop_assum(fn(x33 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x32 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x28 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s29 = @tactics.assume_tac(x28)
        fn(x30 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s29(x30)
        }
      })(((x31 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x31))(x32))
    })(@equal.gsym(x33))
  })
  let t38 = @tactics.pop_assum(fn(x25 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x25
    @tactics.rule_assum_tac(fn(x27 : @kernel.Thm) -> @kernel.Thm {
      let y = x27
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t39 = @tactics.repeat_tac(@tactics.strip_tac)
  let t40 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t39, t38, t37, t36, t35, @tactics.disj2_tac, t34])
  factor_pos_pos_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Pos) → interpsign(s, (p : (Real) -> Real), Pos) → (∀ x : Real, pow(x, (k : Num)) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Pos)"), t40))
}

///|
let factor_pos_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_pos_pos")

///|
/// `factor_pos_pos`
pub fn factor_pos_pos() -> @kernel.Thm {
  factor_pos_pos_c.get()
}

///|
/// factor_pos_neg
fn step_9() -> Unit raise {
  let t50 = @meson.asm_meson_tac(@list.List([@real.real_pow_lt(), @realax.real_gt()]))
  let t51 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @realax.real_gt()]))
  let t52 = @simp.asm_rewrite_tac(@list.List([]))
  let t53 = @tactics.pop_assum(fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x48 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x44 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s45 = @tactics.assume_tac(x44)
        fn(x46 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s45(x46)
        }
      })(((x47 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x47))(x48))
    })(@equal.gsym(x49))
  })
  let t54 = @tactics.pop_assum(fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x41
    @tactics.rule_assum_tac(fn(x43 : @kernel.Thm) -> @kernel.Thm {
      let y = x43
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t55 = @tactics.repeat_tac(@tactics.strip_tac)
  let t56 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t55, t54, t53, t52, t51, @tactics.disj2_tac, t50])
  factor_pos_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Pos) → interpsign(s, (p : (Real) -> Real), Neg) → (∀ x : Real, pow(x, (k : Num)) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Neg)"), t56))
}

///|
let factor_pos_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_pos_neg")

///|
/// `factor_pos_neg`
pub fn factor_pos_neg() -> @kernel.Thm {
  factor_pos_neg_c.get()
}

///|
/// factor_pos_zero
fn step_10() -> Unit raise {
  let t66 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_lt(), @realarith.real_entire(), @realax.real_gt()]))
  let t67 = @simp.asm_rewrite_tac(@list.List([]))
  let t68 = @tactics.pop_assum(fn(x65 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x64 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x60 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s61 = @tactics.assume_tac(x60)
        fn(x62 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s61(x62)
        }
      })(((x63 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x63))(x64))
    })(@equal.gsym(x65))
  })
  let t69 = @tactics.pop_assum(fn(x57 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x57
    @tactics.rule_assum_tac(fn(x59 : @kernel.Thm) -> @kernel.Thm {
      let y = x59
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t70 = @tactics.repeat_tac(@tactics.strip_tac)
  let t71 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t70, t69, t68, t67, t66])
  factor_pos_zero_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Pos) → interpsign(s, (p : (Real) -> Real), Zero) → (∀ x : Real, pow(x, (k : Num)) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Zero)"), t71))
}

///|
let factor_pos_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_pos_zero")

///|
/// `factor_pos_zero`
pub fn factor_pos_zero() -> @kernel.Thm {
  factor_pos_zero_c.get()
}

///|
/// factor_zero_pos
fn step_11() -> Unit raise {
  let t81 = @meson.asm_meson_tac(@list.List([@analysis.pow_0(), @nums.num_cases()]))
  let t82 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realarith.real_entire()]))
  let t83 = @simp.asm_rewrite_tac(@list.List([]))
  let t84 = @tactics.pop_assum(fn(x80 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x79 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x75 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s76 = @tactics.assume_tac(x75)
        fn(x77 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s76(x77)
        }
      })(((x78 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x78))(x79))
    })(@equal.gsym(x80))
  })
  let t85 = @tactics.pop_assum(fn(x72 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x72
    @tactics.rule_assum_tac(fn(x74 : @kernel.Thm) -> @kernel.Thm {
      let y = x74
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t86 = @tactics.repeat_tac(@tactics.strip_tac)
  let t87 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t86, t85, t84, t83, t82, @tactics.disj1_tac, t81])
  factor_zero_pos_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Zero) → interpsign(s, (p : (Real) -> Real), Pos) → !((k : Num) == 0) → (∀ x : Real, pow(x, k) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Zero)"), t87))
}

///|
let factor_zero_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_zero_pos")

///|
/// `factor_zero_pos`
pub fn factor_zero_pos() -> @kernel.Thm {
  factor_zero_pos_c.get()
}

///|
/// factor_zero_neg
fn step_12() -> Unit raise {
  let t97 = @meson.asm_meson_tac(@list.List([@analysis.pow_0(), @nums.num_cases()]))
  let t98 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realarith.real_entire()]))
  let t99 = @simp.asm_rewrite_tac(@list.List([]))
  let t100 = @tactics.pop_assum(fn(x96 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x91 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s92 = @tactics.assume_tac(x91)
        fn(x93 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s92(x93)
        }
      })(((x94 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x94))(x95))
    })(@equal.gsym(x96))
  })
  let t101 = @tactics.pop_assum(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x88
    @tactics.rule_assum_tac(fn(x90 : @kernel.Thm) -> @kernel.Thm {
      let y = x90
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t102 = @tactics.repeat_tac(@tactics.strip_tac)
  let t103 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t102, t101, t100, t99, t98, @tactics.disj1_tac, t97])
  factor_zero_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Zero) → interpsign(s, (p : (Real) -> Real), Neg) → !((k : Num) == 0) → (∀ x : Real, pow(x, k) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Zero)"), t103))
}

///|
let factor_zero_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_zero_neg")

///|
/// `factor_zero_neg`
pub fn factor_zero_neg() -> @kernel.Thm {
  factor_zero_neg_c.get()
}

///|
/// factor_zero_zero
fn step_13() -> Unit raise {
  let t113 = @simp.asm_rewrite_tac(@list.List([]))
  let t114 = @tactics.pop_assum(fn(x112 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x111 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x107 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s108 = @tactics.assume_tac(x107)
        fn(x109 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s108(x109)
        }
      })(((x110 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x110))(x111))
    })(@equal.gsym(x112))
  })
  let t115 = @tactics.pop_assum(fn(x104 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x104
    @tactics.rule_assum_tac(fn(x106 : @kernel.Thm) -> @kernel.Thm {
      let y = x106
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t116 = @tactics.repeat_tac(@tactics.strip_tac)
  let t117 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t116, t115, t114, t113, @calc_rat.real_arith_tac])
  factor_zero_zero_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Zero) → interpsign(s, (p : (Real) -> Real), Zero) → !((k : Num) == 0) → (∀ x : Real, pow(x, k) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Zero)"), t117))
}

///|
let factor_zero_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_zero_zero")

///|
/// `factor_zero_zero`
pub fn factor_zero_zero() -> @kernel.Thm {
  factor_zero_zero_c.get()
}

///|
/// factor_neg_even_pos
fn step_14() -> Unit raise {
  let t127 = @meson.asm_meson_tac(@list.List([@real.real_pow_lt(), @realax.real_gt(), @rqe_real.parity_pow_lt()]))
  let t128 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realax.real_gt()]))
  let t129 = @simp.asm_rewrite_tac(@list.List([]))
  let t130 = @tactics.pop_assum(fn(x126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x125 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x121 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s122 = @tactics.assume_tac(x121)
        fn(x123 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s122(x123)
        }
      })(((x124 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x124))(x125))
    })(@equal.gsym(x126))
  })
  let t131 = @tactics.pop_assum(fn(x118 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x118
    @tactics.rule_assum_tac(fn(x120 : @kernel.Thm) -> @kernel.Thm {
      let y = x120
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t132 = @tactics.repeat_tac(@tactics.strip_tac)
  let t133 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t132, t131, t130, t129, t128, @tactics.disj2_tac, t127])
  factor_neg_even_pos_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Neg) → interpsign(s, (p : (Real) -> Real), Pos) → EVEN((k : Num)) → !(k == 0) → (∀ x : Real, pow(x, k) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Pos)"), t133))
}

///|
let factor_neg_even_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_neg_even_pos")

///|
/// `factor_neg_even_pos`
pub fn factor_neg_even_pos() -> @kernel.Thm {
  factor_neg_even_pos_c.get()
}

///|
/// factor_neg_even_neg
fn step_15() -> Unit raise {
  let t143 = @meson.asm_meson_tac(@list.List([@real.real_pow_lt(), @realax.real_gt(), @rqe_real.parity_pow_lt()]))
  let t144 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realax.real_gt()]))
  let t145 = @simp.asm_rewrite_tac(@list.List([]))
  let t146 = @tactics.pop_assum(fn(x142 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x141 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x137 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s138 = @tactics.assume_tac(x137)
        fn(x139 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s138(x139)
        }
      })(((x140 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x140))(x141))
    })(@equal.gsym(x142))
  })
  let t147 = @tactics.pop_assum(fn(x134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x134
    @tactics.rule_assum_tac(fn(x136 : @kernel.Thm) -> @kernel.Thm {
      let y = x136
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t148 = @tactics.repeat_tac(@tactics.strip_tac)
  let t149 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t148, t147, t146, t145, t144, @tactics.disj2_tac, t143])
  factor_neg_even_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Neg) → interpsign(s, (p : (Real) -> Real), Neg) → EVEN((k : Num)) → !(k == 0) → (∀ x : Real, pow(x, k) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Neg)"), t149))
}

///|
let factor_neg_even_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_neg_even_neg")

///|
/// `factor_neg_even_neg`
pub fn factor_neg_even_neg() -> @kernel.Thm {
  factor_neg_even_neg_c.get()
}

///|
/// factor_neg_even_zero
fn step_16() -> Unit raise {
  let t159 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realax.real_gt(), @realarith.real_entire()]))
  let t160 = @simp.asm_rewrite_tac(@list.List([]))
  let t161 = @tactics.pop_assum(fn(x158 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x157 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x153 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s154 = @tactics.assume_tac(x153)
        fn(x155 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s154(x155)
        }
      })(((x156 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x156))(x157))
    })(@equal.gsym(x158))
  })
  let t162 = @tactics.pop_assum(fn(x150 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x150
    @tactics.rule_assum_tac(fn(x152 : @kernel.Thm) -> @kernel.Thm {
      let y = x152
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t163 = @tactics.repeat_tac(@tactics.strip_tac)
  let t164 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t163, t162, t161, t160, t159])
  factor_neg_even_zero_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Neg) → interpsign(s, (p : (Real) -> Real), Zero) → EVEN((k : Num)) → !(k == 0) → (∀ x : Real, pow(x, k) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Zero)"), t164))
}

///|
let factor_neg_even_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_neg_even_zero")

///|
/// `factor_neg_even_zero`
pub fn factor_neg_even_zero() -> @kernel.Thm {
  factor_neg_even_zero_c.get()
}

///|
/// factor_neg_odd_pos
fn step_17() -> Unit raise {
  let t174 = @meson.asm_meson_tac(@list.List([@real.real_pow_lt(), @realax.real_gt(), @rqe_real.parity_pow_lt()]))
  let t175 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realax.real_gt(), @realarith.real_entire()]))
  let t176 = @simp.asm_rewrite_tac(@list.List([]))
  let t177 = @tactics.pop_assum(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x172 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x168 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s169 = @tactics.assume_tac(x168)
        fn(x170 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s169(x170)
        }
      })(((x171 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x171))(x172))
    })(@equal.gsym(x173))
  })
  let t178 = @tactics.pop_assum(fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x165
    @tactics.rule_assum_tac(fn(x167 : @kernel.Thm) -> @kernel.Thm {
      let y = x167
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t179 = @tactics.repeat_tac(@tactics.strip_tac)
  let t180 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t179, t178, t177, t176, t175, @tactics.disj1_tac, t174])
  factor_neg_odd_pos_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Neg) → interpsign(s, (p : (Real) -> Real), Pos) → ODD((k : Num)) → !(k == 0) → (∀ x : Real, pow(x, k) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Neg)"), t180))
}

///|
let factor_neg_odd_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_neg_odd_pos")

///|
/// `factor_neg_odd_pos`
pub fn factor_neg_odd_pos() -> @kernel.Thm {
  factor_neg_odd_pos_c.get()
}

///|
/// factor_neg_odd_neg
fn step_18() -> Unit raise {
  let t190 = @meson.asm_meson_tac(@list.List([@real.real_pow_lt(), @realax.real_gt(), @rqe_real.parity_pow_lt()]))
  let t191 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realax.real_gt(), @realarith.real_entire()]))
  let t192 = @simp.asm_rewrite_tac(@list.List([]))
  let t193 = @tactics.pop_assum(fn(x189 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x184 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s185 = @tactics.assume_tac(x184)
        fn(x186 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s185(x186)
        }
      })(((x187 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x187))(x188))
    })(@equal.gsym(x189))
  })
  let t194 = @tactics.pop_assum(fn(x181 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x181
    @tactics.rule_assum_tac(fn(x183 : @kernel.Thm) -> @kernel.Thm {
      let y = x183
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t195 = @tactics.repeat_tac(@tactics.strip_tac)
  let t196 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t195, t194, t193, t192, t191, @tactics.disj1_tac, t190])
  factor_neg_odd_neg_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Neg) → interpsign(s, (p : (Real) -> Real), Neg) → ODD((k : Num)) → !(k == 0) → (∀ x : Real, pow(x, k) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Pos)"), t196))
}

///|
let factor_neg_odd_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_neg_odd_neg")

///|
/// `factor_neg_odd_neg`
pub fn factor_neg_odd_neg() -> @kernel.Thm {
  factor_neg_odd_neg_c.get()
}

///|
/// factor_neg_odd_zero
fn step_19() -> Unit raise {
  let t206 = @simp.rewrite_tac(@list.List([@rqe_real.real_mul_gt(), @rqe_real.real_mul_lt(), @realax.real_gt(), @realarith.real_entire()]))
  let t207 = @simp.asm_rewrite_tac(@list.List([]))
  let t208 = @tactics.pop_assum(fn(x205 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x204 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
        let s201 = @tactics.assume_tac(x200)
        fn(x202 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s201(x202)
        }
      })(((x203 : @kernel.Thm) => @bool.ispec(@rqe_real.rx(), x203))(x204))
    })(@equal.gsym(x205))
  })
  let t209 = @tactics.pop_assum(fn(x197 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let x = x197
    @tactics.rule_assum_tac(fn(x199 : @kernel.Thm) -> @kernel.Thm {
      let y = x199
      try {
        @drule.match_mp(y)(x)
      } catch {
        _ => y
      }
    })
  })
  let t210 = @tactics.repeat_tac(@tactics.strip_tac)
  let t211 = @list.List([@simp.rewrite_tac(@list.List([@defs.interpsign(), @realax.real_add_lid(), @analysis.real_mul_rid()])), t210, t209, t208, t207, t206])
  factor_neg_odd_zero_c.set(@rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("interpsign((s : (Real) -> Bool), (x : Real) => real_of_num(0) + x * real_of_num(1), Neg) → interpsign(s, (p : (Real) -> Real), Zero) → ODD((k : Num)) → !(k == 0) → (∀ x : Real, pow(x, k) * p(x) == (q : (Real) -> Real)(x)) → interpsign(s, q, Zero)"), t211))
}

///|
let factor_neg_odd_zero_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("factor_neg_odd_zero")

///|
/// `factor_neg_odd_zero`
pub fn factor_neg_odd_zero() -> @kernel.Thm {
  factor_neg_odd_zero_c.get()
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
}
