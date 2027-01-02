// Port of upstream normalizer.ml: semiring/ring polynomial normalizers.

///|
using @kernel {type Term, type Thm}

///|
using @equal {type Conv}

///|
using @list {type List}

///|
let semiring_pths_c : @lib.Cell[Thm] = @lib.Cell::new("semiring_pths")

///|
let true_tm_c : @lib.Cell[Term] = @lib.Cell::new("true_tm")

///|
/// Prove `semiring_pths` used by `semiring_normalizers_conv`.
fn init_semiring_pths() -> Unit raise {
  let then_ = @tactics.then_tac
  let thenl = @tactics.thenl
  let drop_axioms_tac = then_(
    @tactics.map_every(
      t => @tactics.undisch_then(t, _ => @tactics.all_tac),
      List([
        @term_syntax.parse_term(
          "∀ x : A, ∀ y : A, ∀ z : A, (add : (A, A) -> A)(x, add(y, z)) == add(add(x, y), z)",
        ),
        @term_syntax.parse_term(
          "∀ x : A, ∀ y : A, (add : (A, A) -> A)(x, y) == add(y, x)",
        ),
        @term_syntax.parse_term(
          "∀ x : A, ∀ y : A, ∀ z : A, (mul : (A, A) -> A)(x, mul(y, z)) == mul(mul(x, y), z)",
        ),
        @term_syntax.parse_term(
          "∀ x : A, ∀ y : A, (mul : (A, A) -> A)(x, y) == mul(y, x)",
        ),
      ]),
    ),
    @tactics.strip_tac,
  )
  let num_1_th = @calc_num.num_conv(@term_syntax.parse_term("1"))
  let num_2_1_tac = @simp.asm_rewrite_tac(
    List([@calc_num.num_conv(@term_syntax.parse_term("2")), num_1_th]),
  )
  let pwr_add_tac = @tactics.subgoal_then(
    @term_syntax.parse_term(
      "∀ m : Num, ∀ n : Num, ∀ x : A, (pwr : (A, Num) -> A)(x, m + n) == (mul : (A, A) -> A)(pwr(x, m), pwr(x, n))",
    ),
    th => @tactics.assume_tac(th),
  )
  let pwr_mul_tac = @tactics.subgoal_then(
    @term_syntax.parse_term(
      "∀ x : A, ∀ y : A, ∀ n : Num, (pwr : (A, Num) -> A)((mul : (A, A) -> A)(x, y), n) == mul(pwr(x, n), pwr(y, n))",
    ),
    th => @tactics.assume_tac(th),
  )
  let pwr_pwr_tac = @tactics.subgoal_then(
    @term_syntax.parse_term(
      "∀ x : A, ∀ m : Num, ∀ n : Num, (pwr : (A, Num) -> A)(pwr(x, m), n) == pwr(x, m * n)",
    ),
    th => @meson.asm_meson_tac(@list.singleton(th)),
  )
  let tac = then_(
    then_(
      then_(
        then_(
          then_(
            thenl(
              then_(
                thenl(
                  then_(
                    then_(
                      thenl(
                        then_(
                          @tactics.strip_tac,
                          @tactics.subgoal_then(
                            @term_syntax.parse_term(
                              "(∀ m : A, ∀ n : A, (add : (A, A) -> A)(m, n) == add(n, m)) && (∀ m : A, ∀ n : A, ∀ p : A, add(add(m, n), p) == add(m, add(n, p))) && (∀ m : A, ∀ n : A, ∀ p : A, add(m, add(n, p)) == add(n, add(m, p))) && (∀ x : A, add(x, (r0 : A)) == x) && (∀ m : A, ∀ n : A, (mul : (A, A) -> A)(m, n) == mul(n, m)) && (∀ m : A, ∀ n : A, ∀ p : A, mul(mul(m, n), p) == mul(m, mul(n, p))) && (∀ m : A, ∀ n : A, ∀ p : A, mul(m, mul(n, p)) == mul(n, mul(m, p))) && (∀ m : A, ∀ n : A, ∀ p : A, mul(add(m, n), p) == add(mul(m, p), mul(n, p))) && (∀ x : A, mul(x, (r1 : A)) == x) && (∀ x : A, mul(x, r0) == r0)",
                            ),
                            th => @tactics.mp_tac(th),
                          ),
                        ),
                        List([@meson.asm_meson_tac(List([])), drop_axioms_tac]),
                      ),
                      num_2_1_tac,
                    ),
                    pwr_add_tac,
                  ),
                  List([
                    then_(
                      then_(@tactics.gen_tac, @nums.induct_tac),
                      @simp.asm_rewrite_tac(
                        @list.singleton(@arith.thm("ADD_CLAUSES")),
                      ),
                    ),
                    @tactics.all_tac,
                  ]),
                ),
                pwr_mul_tac,
              ),
              List([
                then_(
                  then_(
                    then_(@tactics.gen_tac, @tactics.gen_tac),
                    @nums.induct_tac,
                  ),
                  @simp.asm_rewrite_tac(List([])),
                ),
                @tactics.all_tac,
              ]),
            ),
            pwr_pwr_tac,
          ),
          @tactics.gen_tac,
        ),
        @tactics.gen_tac,
      ),
      @nums.induct_tac,
    ),
    @simp.asm_rewrite_tac(@list.singleton(@arith.thm("MULT_CLAUSES"))),
  )
  let semiring_pths = @tactics.prove(
    @term_syntax.parse_term(
      "(∀ x : A, ∀ y : A, ∀ z : A, (add : (A, A) -> A)(x, add(y, z)) == add(add(x, y), z)) && (∀ x : A, ∀ y : A, add(x, y) == add(y, x)) && (∀ x : A, add((r0 : A), x) == x) && (∀ x : A, ∀ y : A, ∀ z : A, (mul : (A, A) -> A)(x, mul(y, z)) == mul(mul(x, y), z)) && (∀ x : A, ∀ y : A, mul(x, y) == mul(y, x)) && (∀ x : A, mul((r1 : A), x) == x) && (∀ x : A, mul(r0, x) == r0) && (∀ x : A, ∀ y : A, ∀ z : A, mul(x, add(y, z)) == add(mul(x, y), mul(x, z))) && (∀ x : A, (pwr : (A, Num) -> A)(x, 0) == r1) && (∀ x : A, ∀ n : Num, pwr(x, SUC(n)) == mul(x, pwr(x, n))) → mul(r1, (x : A)) == x && add(mul((a : A), (m : A)), mul((b : A), m)) == mul(add(a, b), m) && add(mul(a, m), m) == mul(add(a, r1), m) && add(m, mul(a, m)) == mul(add(a, r1), m) && add(m, m) == mul(add(r1, r1), m) && mul(r0, m) == r0 && add(r0, a) == a && add(a, r0) == a && mul(a, b) == mul(b, a) && mul(add(a, b), (c : A)) == add(mul(a, c), mul(b, c)) && mul(r0, a) == r0 && mul(a, r0) == r0 && mul(r1, a) == a && mul(a, r1) == a && mul(mul((lx : A), (ly : A)), mul((rx : A), (ry : A))) == mul(mul(lx, rx), mul(ly, ry)) && mul(mul(lx, ly), mul(rx, ry)) == mul(lx, mul(ly, mul(rx, ry))) && mul(mul(lx, ly), mul(rx, ry)) == mul(rx, mul(mul(lx, ly), ry)) && mul(mul(lx, ly), rx) == mul(mul(lx, rx), ly) && mul(mul(lx, ly), rx) == mul(lx, mul(ly, rx)) && mul(lx, rx) == mul(rx, lx) && mul(lx, mul(rx, ry)) == mul(mul(lx, rx), ry) && mul(lx, mul(rx, ry)) == mul(rx, mul(lx, ry)) && add(add(a, b), add(c, (d : A))) == add(add(a, c), add(b, d)) && add(add(a, b), c) == add(a, add(b, c)) && add(a, add(c, d)) == add(c, add(a, d)) && add(add(a, b), c) == add(add(a, c), b) && add(a, c) == add(c, a) && add(a, add(c, d)) == add(add(a, c), d) && mul(pwr(x, (p : Num)), pwr(x, (q : Num))) == pwr(x, p + q) && mul(x, pwr(x, q)) == pwr(x, SUC(q)) && mul(pwr(x, q), x) == pwr(x, SUC(q)) && mul(x, x) == pwr(x, 2) && pwr(mul(x, (y : A)), q) == mul(pwr(x, q), pwr(y, q)) && pwr(pwr(x, p), q) == pwr(x, p * q) && pwr(x, 0) == r1 && pwr(x, 1) == x && mul(x, add(y, (z : A))) == add(mul(x, y), mul(x, z)) && pwr(x, SUC(q)) == mul(x, pwr(x, q))",
    ),
    tac,
  )
  semiring_pths_c.set(semiring_pths)
  true_tm_c.set(@kernel.concl(@bool.thm("TRUTH")))
}

///|
/// `SEMIRING_NORMALIZERS_CONV`
#warnings("-unused_error_type")
pub fn semiring_normalizers_conv(
  sth : Thm,
) -> ((Thm) -> ((((Term) -> Bool raise, Conv, Conv, Conv)) -> ((
  (Term) -> ((Term) -> Bool raise) raise,
) -> (Conv, Conv, Conv, Conv, Conv, Conv) raise) raise) raise) raise {
  let semiring_pths = semiring_pths_c.get()
  let true_tm = true_tm_c.get()
  fn(
    rth : Thm,
  ) -> (((Term) -> Bool raise, Conv, Conv, Conv)) -> ((
    (Term) -> ((Term) -> Bool raise) raise,
  ) -> (Conv, Conv, Conv, Conv, Conv, Conv) raise) raise {
    fn(
      ops : ((Term) -> Bool raise, Conv, Conv, Conv),
    ) -> (((Term) -> ((Term) -> Bool raise) raise) -> (
      Conv,
      Conv,
      Conv,
      Conv,
      Conv,
      Conv,
    ) raise) raise {
      let (
        is_semiring_constant,
        semiring_add_conv,
        semiring_mul_conv,
        semiring_pow_conv,
      ) = ops
      let pthms = @bool.conjuncts_rule(@drule.match_mp(semiring_pths)(sth)).to_array()
      guard pthms
        is [
          pthm_01,
          pthm_02,
          pthm_03,
          pthm_04,
          pthm_05,
          pthm_06,
          pthm_07,
          pthm_08,
          pthm_09,
          pthm_10,
          pthm_11,
          pthm_12,
          pthm_13,
          pthm_14,
          pthm_15,
          pthm_16,
          pthm_17,
          pthm_18,
          pthm_19,
          pthm_20,
          pthm_21,
          pthm_22,
          pthm_23,
          pthm_24,
          pthm_25,
          pthm_26,
          pthm_27,
          pthm_28,
          pthm_29,
          pthm_30,
          pthm_31,
          pthm_32,
          pthm_33,
          pthm_34,
          pthm_35,
          pthm_36,
          pthm_37,
          pthm_38,
        ] else {
        raise @lib.MatchFailure("tscript.ml:95")
      }
      let add_tm = @kernel.rator(
        @kernel.rator(@equal.lhand(@kernel.concl(pthm_07))),
      )
      let mul_tm = @kernel.rator(
        @kernel.rator(@equal.lhand(@kernel.concl(pthm_13))),
      )
      let pow_tm = @kernel.rator(
        @kernel.rator(@kernel.rand(@kernel.concl(pthm_32))),
      )
      let zero_tm = @kernel.rand(@kernel.concl(pthm_06))
      let one_tm = @kernel.rand(@equal.lhand(@kernel.concl(pthm_14)))
      let ty = @kernel.type_of(@kernel.rand(@kernel.concl(pthm_01)))
      let p_tm = @term_syntax.parse_term("(p : Num)")
      let q_tm = @term_syntax.parse_term("(q : Num)")
      let zeron_tm = @term_syntax.parse_term("0")
      let onen_tm = @term_syntax.parse_term("1")
      let a_tm = @kernel.mk_var("a", ty)
      let b_tm = @kernel.mk_var("b", ty)
      let c_tm = @kernel.mk_var("c", ty)
      let d_tm = @kernel.mk_var("d", ty)
      let lx_tm = @kernel.mk_var("lx", ty)
      let ly_tm = @kernel.mk_var("ly", ty)
      let m_tm = @kernel.mk_var("m", ty)
      let rx_tm = @kernel.mk_var("rx", ty)
      let ry_tm = @kernel.mk_var("ry", ty)
      let x_tm = @kernel.mk_var("x", ty)
      let y_tm = @kernel.mk_var("y", ty)
      let z_tm = @kernel.mk_var("z", ty)
      let dest_add = (tm : Term) => @basics.dest_binop(add_tm, tm)
      let dest_mul = (tm : Term) => @basics.dest_binop(mul_tm, tm)
      let dest_pow = (tm : Term) => {
        let (l, r) = @basics.dest_binop(pow_tm, tm)
        if @nums.is_numeral(r) {
          (l, r)
        } else {
          raise Failure("dest_pow")
        }
      }
      let is_add = (tm : Term) => @basics.is_binop(add_tm, tm)
      let is_mul = (tm : Term) => @basics.is_binop(mul_tm, tm)
      let (nthm_1, nthm_2, sub_tm, neg_tm, dest_sub) : (
        Thm,
        Thm,
        Term,
        Term,
        (Term) -> (Term, Term) raise,
      ) = if @kernel.concl(rth) == true_tm {
        (rth, rth, true_tm, true_tm, tm => (tm, tm))
      } else {
        let nthm_1 = @bool.spec(x_tm, @bool.conjunct1(rth))
        let nthm_2 = @bool.specl(List([x_tm, y_tm]), @bool.conjunct2(rth))
        let sub_tm = @kernel.rator(
          @kernel.rator(@equal.lhand(@kernel.concl(nthm_2))),
        )
        let neg_tm = @kernel.rator(@equal.lhand(@kernel.concl(nthm_1)))
        let dest_sub = (tm : Term) => @basics.dest_binop(sub_tm, tm)
        (nthm_1, nthm_2, sub_tm, neg_tm, dest_sub)
      }
      fn(
        variable_order : (Term) -> ((Term) -> Bool raise) raise,
      ) -> (Conv, Conv, Conv, Conv, Conv, Conv) {
        let powvar_mul_conv : Conv = tm => {
          let (l, r) = dest_mul(tm)
          if is_semiring_constant(l) && is_semiring_constant(r) {
            semiring_mul_conv(tm)
          } else {
            try {
              let (lx, ln) = dest_pow(l)
              try {
                let (_, rn) = dest_pow(r)
                let th1 = @kernel.inst_rule(
                  List([(lx, x_tm), (ln, p_tm), (rn, q_tm)]),
                  pthm_29,
                )
                let (tm1, tm2) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th1)),
                )
                @kernel.trans(
                  th1,
                  @equal.ap_term(tm1, @calc_num.num_add_conv(tm2)),
                )
              } catch {
                Failure(_) => {
                  let th1 = @kernel.inst_rule(
                    List([(lx, x_tm), (ln, q_tm)]),
                    pthm_31,
                  )
                  let (tm1, tm2) = @kernel.dest_comb(
                    @kernel.rand(@kernel.concl(th1)),
                  )
                  @kernel.trans(
                    th1,
                    @equal.ap_term(tm1, @calc_num.num_suc_conv(tm2)),
                  )
                }
                e => raise e
              }
            } catch {
              Failure(_) =>
                try {
                  let (rx, rn) = dest_pow(r)
                  let th1 = @kernel.inst_rule(
                    List([(rx, x_tm), (rn, q_tm)]),
                    pthm_30,
                  )
                  let (tm1, tm2) = @kernel.dest_comb(
                    @kernel.rand(@kernel.concl(th1)),
                  )
                  @kernel.trans(
                    th1,
                    @equal.ap_term(tm1, @calc_num.num_suc_conv(tm2)),
                  )
                } catch {
                  Failure(_) =>
                    @kernel.inst_rule(@list.singleton((l, x_tm)), pthm_32)
                  e => raise e
                }
              e => raise e
            }
          }
        }
        let monomial_deone : (Thm) -> Thm raise = th => {
          try {
            let (l, r) = dest_mul(@kernel.rand(@kernel.concl(th)))
            if l == one_tm {
              @kernel.trans(
                th,
                @kernel.inst_rule(@list.singleton((r, x_tm)), pthm_01),
              )
            } else {
              th
            }
          } catch {
            Failure(_) => th
            e => raise e
          }
        }
        fn monomial_pow(tm : Term, bod : Term, ntm : Term) -> Thm raise {
          if !@kernel.is_comb(bod) {
            @kernel.refl(tm)
          } else if is_semiring_constant(bod) {
            semiring_pow_conv(tm)
          } else {
            let (lop, r) = @kernel.dest_comb(bod)
            if !@kernel.is_comb(lop) {
              @kernel.refl(tm)
            } else {
              let (op, l) = @kernel.dest_comb(lop)
              if op == pow_tm && @nums.is_numeral(r) {
                let th1 = @kernel.inst_rule(
                  List([(l, x_tm), (r, p_tm), (ntm, q_tm)]),
                  pthm_34,
                )
                let (l1, r1) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th1)),
                )
                @kernel.trans(
                  th1,
                  @equal.ap_term(l1, @calc_num.num_mult_conv(r1)),
                )
              } else if op == mul_tm {
                let th1 = @kernel.inst_rule(
                  List([(l, x_tm), (r, y_tm), (ntm, q_tm)]),
                  pthm_33,
                )
                let (xy, z) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th1)),
                )
                let (x, y) = @kernel.dest_comb(xy)
                let thl = monomial_pow(y, l, ntm)
                let thr = monomial_pow(z, r, ntm)
                @kernel.trans(
                  th1,
                  @kernel.mk_comb_rule(@equal.ap_term(x, thl), thr),
                )
              } else {
                @kernel.refl(tm)
              }
            }
          }
        }
        let monomial_pow_conv : Conv = tm => {
          let (lop, r) = @kernel.dest_comb(tm)
          let (op, l) = @kernel.dest_comb(lop)
          if op != pow_tm || !@nums.is_numeral(r) {
            raise Failure("MONOMIAL_POW_CONV")
          } else if r == zeron_tm {
            @kernel.inst_rule(@list.singleton((l, x_tm)), pthm_35)
          } else if r == onen_tm {
            @kernel.inst_rule(@list.singleton((l, x_tm)), pthm_36)
          } else {
            monomial_deone(monomial_pow(tm, l, r))
          }
        }
        let powvar : (Term) -> Term raise = tm => {
          if is_semiring_constant(tm) {
            one_tm
          } else {
            try {
              let (lop, r) = @kernel.dest_comb(tm)
              let (op, l) = @kernel.dest_comb(lop)
              if op == pow_tm && @nums.is_numeral(r) {
                l
              } else {
                raise Failure("")
              }
            } catch {
              Failure(_) => tm
              e => raise e
            }
          }
        }
        let vorder : (Term) -> (Term) -> Int64 raise = x => {
          y => {
            if x == y {
              0L
            } else if x == one_tm {
              -1L
            } else if y == one_tm {
              1L
            } else if variable_order(x)(y) {
              -1L
            } else {
              1L
            }
          }
        }
        fn monomial_mul(tm : Term, l : Term, r : Term) -> Thm raise {
          try {
            let (lx, ly) = dest_mul(l)
            let vl = powvar(lx)
            try {
              let (rx, ry) = dest_mul(r)
              let vr = powvar(rx)
              let ord = vorder(vl)(vr)
              if ord == 0L {
                let th1 = @kernel.inst_rule(
                  List([(lx, lx_tm), (ly, ly_tm), (rx, rx_tm), (ry, ry_tm)]),
                  pthm_15,
                )
                let (tm1, tm2) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th1)),
                )
                let (tm3, tm4) = @kernel.dest_comb(tm1)
                let th2 = @equal.ap_thm(
                  @equal.ap_term(tm3, powvar_mul_conv(tm4)),
                  tm2,
                )
                let th3 = @kernel.trans(th1, th2)
                let (tm5, tm6) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th3)),
                )
                let (tm7, tm8) = @kernel.dest_comb(tm6)
                let th4 = monomial_mul(tm6, @kernel.rand(tm7), tm8)
                @kernel.trans(th3, @equal.ap_term(tm5, th4))
              } else {
                let th0 = if ord < 0L { pthm_16 } else { pthm_17 }
                let th1 = @kernel.inst_rule(
                  List([(lx, lx_tm), (ly, ly_tm), (rx, rx_tm), (ry, ry_tm)]),
                  th0,
                )
                let (tm1, tm2) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th1)),
                )
                let (tm3, tm4) = @kernel.dest_comb(tm2)
                @kernel.trans(
                  th1,
                  @equal.ap_term(tm1, monomial_mul(tm2, @kernel.rand(tm3), tm4)),
                )
              }
            } catch {
              Failure(_) => {
                let vr = powvar(r)
                let ord = vorder(vl)(vr)
                if ord == 0L {
                  let th1 = @kernel.inst_rule(
                    List([(lx, lx_tm), (ly, ly_tm), (r, rx_tm)]),
                    pthm_18,
                  )
                  let (tm1, tm2) = @kernel.dest_comb(
                    @kernel.rand(@kernel.concl(th1)),
                  )
                  let (tm3, tm4) = @kernel.dest_comb(tm1)
                  let th2 = @equal.ap_thm(
                    @equal.ap_term(tm3, powvar_mul_conv(tm4)),
                    tm2,
                  )
                  @kernel.trans(th1, th2)
                } else if ord < 0L {
                  let th1 = @kernel.inst_rule(
                    List([(lx, lx_tm), (ly, ly_tm), (r, rx_tm)]),
                    pthm_19,
                  )
                  let (tm1, tm2) = @kernel.dest_comb(
                    @kernel.rand(@kernel.concl(th1)),
                  )
                  let (tm3, tm4) = @kernel.dest_comb(tm2)
                  @kernel.trans(
                    th1,
                    @equal.ap_term(
                      tm1,
                      monomial_mul(tm2, @kernel.rand(tm3), tm4),
                    ),
                  )
                } else {
                  @kernel.inst_rule(List([(l, lx_tm), (r, rx_tm)]), pthm_20)
                }
              }
              e => raise e
            }
          } catch {
            Failure(_) => {
              let vl = powvar(l)
              try {
                let (rx, ry) = dest_mul(r)
                let vr = powvar(rx)
                let ord = vorder(vl)(vr)
                if ord == 0L {
                  let th1 = @kernel.inst_rule(
                    List([(l, lx_tm), (rx, rx_tm), (ry, ry_tm)]),
                    pthm_21,
                  )
                  let (tm1, tm2) = @kernel.dest_comb(
                    @kernel.rand(@kernel.concl(th1)),
                  )
                  let (tm3, tm4) = @kernel.dest_comb(tm1)
                  @kernel.trans(
                    th1,
                    @equal.ap_thm(
                      @equal.ap_term(tm3, powvar_mul_conv(tm4)),
                      tm2,
                    ),
                  )
                } else if ord > 0L {
                  let th1 = @kernel.inst_rule(
                    List([(l, lx_tm), (rx, rx_tm), (ry, ry_tm)]),
                    pthm_22,
                  )
                  let (tm1, tm2) = @kernel.dest_comb(
                    @kernel.rand(@kernel.concl(th1)),
                  )
                  let (tm3, tm4) = @kernel.dest_comb(tm2)
                  @kernel.trans(
                    th1,
                    @equal.ap_term(
                      tm1,
                      monomial_mul(tm2, @kernel.rand(tm3), tm4),
                    ),
                  )
                } else {
                  @kernel.refl(tm)
                }
              } catch {
                Failure(_) => {
                  let vr = powvar(r)
                  let ord = vorder(vl)(vr)
                  if ord == 0L {
                    powvar_mul_conv(tm)
                  } else if ord > 0L {
                    @kernel.inst_rule(List([(l, lx_tm), (r, rx_tm)]), pthm_20)
                  } else {
                    @kernel.refl(tm)
                  }
                }
                e => raise e
              }
            }
            e => raise e
          }
        }
        let monomial_mul_conv : Conv = tm => {
          let (l, r) = dest_mul(tm)
          monomial_deone(monomial_mul(tm, l, r))
        }
        fn pmm_conv(tm : Term) -> Thm raise {
          let (l, r) = dest_mul(tm)
          try {
            let (y, z) = dest_add(r)
            let th1 = @kernel.inst_rule(
              List([(l, x_tm), (y, y_tm), (z, z_tm)]),
              pthm_37,
            )
            let (tm1, tm2) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th1)))
            let (tm3, tm4) = @kernel.dest_comb(tm1)
            // Preserve OCaml right-to-left evaluation order.
            let thr = pmm_conv(tm2)
            let th2 = @kernel.mk_comb_rule(
              @equal.ap_term(tm3, monomial_mul_conv(tm4)),
              thr,
            )
            @kernel.trans(th1, th2)
          } catch {
            Failure(_) => monomial_mul_conv(tm)
            e => raise e
          }
        }
        let polynomial_monomial_mul_conv : Conv = pmm_conv
        let monomial_add_conv : Conv = tm => {
          let (l, r) = dest_add(tm)
          if is_semiring_constant(l) && is_semiring_constant(r) {
            semiring_add_conv(tm)
          } else {
            let th1 = if is_mul(l) && is_semiring_constant(@equal.lhand(l)) {
              if is_mul(r) && is_semiring_constant(@equal.lhand(r)) {
                @kernel.inst_rule(
                  List([
                    (@equal.lhand(l), a_tm),
                    (@equal.lhand(r), b_tm),
                    (@kernel.rand(r), m_tm),
                  ]),
                  pthm_02,
                )
              } else {
                @kernel.inst_rule(
                  List([(@equal.lhand(l), a_tm), (r, m_tm)]),
                  pthm_03,
                )
              }
            } else if is_mul(r) && is_semiring_constant(@equal.lhand(r)) {
              @kernel.inst_rule(
                List([(@equal.lhand(r), a_tm), (l, m_tm)]),
                pthm_04,
              )
            } else {
              @kernel.inst_rule(@list.singleton((r, m_tm)), pthm_05)
            }
            let (tm1, tm2) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th1)))
            let (tm3, tm4) = @kernel.dest_comb(tm1)
            let th2 = @equal.ap_term(tm3, semiring_add_conv(tm4))
            let th3 = @kernel.trans(th1, @equal.ap_thm(th2, tm2))
            let tm5 = @kernel.rand(@kernel.concl(th3))
            if @equal.lhand(tm5) == zero_tm {
              @kernel.trans(
                th3,
                @kernel.inst_rule(
                  @list.singleton((@kernel.rand(tm5), m_tm)),
                  pthm_06,
                ),
              )
            } else {
              monomial_deone(th3)
            }
          }
        }
        let powervars : (Term) -> List[Term] raise = tm => {
          let ptms = @lib.striplist(dest_mul, tm)
          if is_semiring_constant(@lib.hd(ptms)) {
            @lib.tl(ptms)
          } else {
            ptms
          }
        }
        let dest_varpow : (Term) -> (Term, @num.Num) raise = tm => {
          try {
            let (x, n) = dest_pow(tm)
            (x, @basics.dest_numeral(n))
          } catch {
            Failure(_) =>
              (
                tm,
                if is_semiring_constant(tm) {
                  @num.num_0
                } else {
                  @num.num_1
                },
              )
            e => raise e
          }
        }
        fn lexorder(
          l1 : List[(Term, @num.Num)],
          l2 : List[(Term, @num.Num)],
        ) -> Int64 raise {
          match (l1, l2) {
            (Empty, Empty) => 0L
            (_, Empty) => -1L
            (Empty, _) => 1L
            (More((x1, n1), tail=vs1), More((x2, n2), tail=vs2)) =>
              if variable_order(x1)(x2) {
                1L
              } else if variable_order(x2)(x1) {
                -1L
              } else if n1 < n2 {
                -1L
              } else if n2 < n1 {
                1L
              } else {
                lexorder(vs1, vs2)
              }
          }
        }
        let morder : (Term) -> (Term) -> Int64 raise = tm1 => {
          tm2 => {
            let vdegs1 = powervars(tm1).map(dest_varpow)
            let vdegs2 = powervars(tm2).map(dest_varpow)
            let deg1 = @lib.itlist(
              (vp : (Term, @num.Num), acc : @num.Num) => vp.1 + acc,
              vdegs1,
              @num.num_0,
            )
            let deg2 = @lib.itlist(
              (vp : (Term, @num.Num), acc : @num.Num) => vp.1 + acc,
              vdegs2,
              @num.num_0,
            )
            if deg1 < deg2 {
              -1L
            } else if deg1 > deg2 {
              1L
            } else {
              lexorder(vdegs1, vdegs2)
            }
          }
        }
        let dezero_rule : (Thm) -> Thm raise = th => {
          let tm = @kernel.rand(@kernel.concl(th))
          if !is_add(tm) {
            th
          } else {
            let (lop, r) = @kernel.dest_comb(tm)
            let l = @kernel.rand(lop)
            if l == zero_tm {
              @kernel.trans(
                th,
                @kernel.inst_rule(@list.singleton((r, a_tm)), pthm_07),
              )
            } else if r == zero_tm {
              @kernel.trans(
                th,
                @kernel.inst_rule(@list.singleton((l, a_tm)), pthm_08),
              )
            } else {
              th
            }
          }
        }
        fn padd(tm : Term) -> Thm raise {
          let (l, r) = dest_add(tm)
          if l == zero_tm {
            @kernel.inst_rule(@list.singleton((r, a_tm)), pthm_07)
          } else if r == zero_tm {
            @kernel.inst_rule(@list.singleton((l, a_tm)), pthm_08)
          } else if is_add(l) {
            let (a, b) = dest_add(l)
            if is_add(r) {
              let (c, d) = dest_add(r)
              let ord = morder(a)(c)
              if ord == 0L {
                let th1 = @kernel.inst_rule(
                  List([(a, a_tm), (b, b_tm), (c, c_tm), (d, d_tm)]),
                  pthm_23,
                )
                let (tm1, tm2) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th1)),
                )
                let (tm3, tm4) = @kernel.dest_comb(tm1)
                let th2 = @equal.ap_term(tm3, monomial_add_conv(tm4))
                dezero_rule(
                  @kernel.trans(th1, @kernel.mk_comb_rule(th2, padd(tm2))),
                )
              } else {
                let th1 = if ord > 0L {
                  @kernel.inst_rule(
                    List([(a, a_tm), (b, b_tm), (r, c_tm)]),
                    pthm_24,
                  )
                } else {
                  @kernel.inst_rule(
                    List([(l, a_tm), (c, c_tm), (d, d_tm)]),
                    pthm_25,
                  )
                }
                let (tm1, tm2) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th1)),
                )
                dezero_rule(@kernel.trans(th1, @equal.ap_term(tm1, padd(tm2))))
              }
            } else {
              let ord = morder(a)(r)
              if ord == 0L {
                let th1 = @kernel.inst_rule(
                  List([(a, a_tm), (b, b_tm), (r, c_tm)]),
                  pthm_26,
                )
                let (tm1, tm2) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th1)),
                )
                let (tm3, tm4) = @kernel.dest_comb(tm1)
                let th2 = @equal.ap_thm(
                  @equal.ap_term(tm3, monomial_add_conv(tm4)),
                  tm2,
                )
                dezero_rule(@kernel.trans(th1, th2))
              } else if ord > 0L {
                let th1 = @kernel.inst_rule(
                  List([(a, a_tm), (b, b_tm), (r, c_tm)]),
                  pthm_24,
                )
                let (tm1, tm2) = @kernel.dest_comb(
                  @kernel.rand(@kernel.concl(th1)),
                )
                dezero_rule(@kernel.trans(th1, @equal.ap_term(tm1, padd(tm2))))
              } else {
                dezero_rule(
                  @kernel.inst_rule(List([(l, a_tm), (r, c_tm)]), pthm_27),
                )
              }
            }
          } else if is_add(r) {
            let (c, d) = dest_add(r)
            let ord = morder(l)(c)
            if ord == 0L {
              let th1 = @kernel.inst_rule(
                List([(l, a_tm), (c, c_tm), (d, d_tm)]),
                pthm_28,
              )
              let (tm1, tm2) = @kernel.dest_comb(
                @kernel.rand(@kernel.concl(th1)),
              )
              let (tm3, tm4) = @kernel.dest_comb(tm1)
              let th2 = @equal.ap_thm(
                @equal.ap_term(tm3, monomial_add_conv(tm4)),
                tm2,
              )
              dezero_rule(@kernel.trans(th1, th2))
            } else if ord > 0L {
              @kernel.refl(tm)
            } else {
              let th1 = @kernel.inst_rule(
                List([(l, a_tm), (c, c_tm), (d, d_tm)]),
                pthm_25,
              )
              let (tm1, tm2) = @kernel.dest_comb(
                @kernel.rand(@kernel.concl(th1)),
              )
              dezero_rule(@kernel.trans(th1, @equal.ap_term(tm1, padd(tm2))))
            }
          } else {
            let ord = morder(l)(r)
            if ord == 0L {
              monomial_add_conv(tm)
            } else if ord > 0L {
              dezero_rule(@kernel.refl(tm))
            } else {
              dezero_rule(
                @kernel.inst_rule(List([(l, a_tm), (r, c_tm)]), pthm_27),
              )
            }
          }
        }
        let polynomial_add_conv : Conv = padd
        fn pmul(tm : Term) -> Thm raise {
          let (l, r) = dest_mul(tm)
          if !is_add(l) {
            polynomial_monomial_mul_conv(tm)
          } else if !is_add(r) {
            let th1 = @kernel.inst_rule(List([(l, a_tm), (r, b_tm)]), pthm_09)
            @kernel.trans(
              th1,
              polynomial_monomial_mul_conv(@kernel.rand(@kernel.concl(th1))),
            )
          } else {
            let (a, b) = dest_add(l)
            let th1 = @kernel.inst_rule(
              List([(a, a_tm), (b, b_tm), (r, c_tm)]),
              pthm_10,
            )
            let (tm1, tm2) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th1)))
            let (tm3, tm4) = @kernel.dest_comb(tm1)
            let th2 = @equal.ap_term(tm3, polynomial_monomial_mul_conv(tm4))
            let th3 = @kernel.trans(th1, @kernel.mk_comb_rule(th2, pmul(tm2)))
            @kernel.trans(
              th3,
              polynomial_add_conv(@kernel.rand(@kernel.concl(th3))),
            )
          }
        }
        let polynomial_mul_conv : Conv = tm => {
          let (l, r) = dest_mul(tm)
          if l == zero_tm {
            @kernel.inst_rule(@list.singleton((r, a_tm)), pthm_11)
          } else if r == zero_tm {
            @kernel.inst_rule(@list.singleton((l, a_tm)), pthm_12)
          } else if l == one_tm {
            @kernel.inst_rule(@list.singleton((r, a_tm)), pthm_13)
          } else if r == one_tm {
            @kernel.inst_rule(@list.singleton((l, a_tm)), pthm_14)
          } else {
            pmul(tm)
          }
        }
        fn ppow(tm : Term) -> Thm raise {
          let (l, n) = dest_pow(tm)
          if n == zeron_tm {
            @kernel.inst_rule(@list.singleton((l, x_tm)), pthm_35)
          } else if n == onen_tm {
            @kernel.inst_rule(@list.singleton((l, x_tm)), pthm_36)
          } else {
            let th1 = @calc_num.num_conv(n)
            let th2 = @kernel.inst_rule(
              List([
                (l, x_tm),
                (@kernel.rand(@kernel.rand(@kernel.concl(th1))), q_tm),
              ]),
              pthm_38,
            )
            let (tm1, tm2) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th2)))
            let th3 = @kernel.trans(th2, @equal.ap_term(tm1, ppow(tm2)))
            let th4 = @kernel.trans(@equal.ap_term(@kernel.rator(tm), th1), th3)
            @kernel.trans(
              th4,
              polynomial_mul_conv(@kernel.rand(@kernel.concl(th4))),
            )
          }
        }
        let polynomial_pow_conv : Conv = tm => {
          if is_add(@equal.lhand(tm)) {
            ppow(tm)
          } else {
            monomial_pow_conv(tm)
          }
        }
        let polynomial_neg_conv : Conv = tm => {
          let (l, r) = @kernel.dest_comb(tm)
          if l != neg_tm {
            raise Failure("POLYNOMIAL_NEG_CONV")
          } else {
            let th1 = @kernel.inst_rule(@list.singleton((r, x_tm)), nthm_1)
            @kernel.trans(
              th1,
              polynomial_monomial_mul_conv(@kernel.rand(@kernel.concl(th1))),
            )
          }
        }
        let polynomial_sub_conv : Conv = tm => {
          let (l, r) = dest_sub(tm)
          let th1 = @kernel.inst_rule(List([(l, x_tm), (r, y_tm)]), nthm_2)
          let (tm1, tm2) = @kernel.dest_comb(@kernel.rand(@kernel.concl(th1)))
          let th2 = @equal.ap_term(tm1, polynomial_monomial_mul_conv(tm2))
          @kernel.trans(
            th1,
            @kernel.trans(
              th2,
              polynomial_add_conv(@kernel.rand(@kernel.concl(th2))),
            ),
          )
        }
        fn polynomial_conv(tm : Term) -> Thm raise {
          if !@kernel.is_comb(tm) || is_semiring_constant(tm) {
            @kernel.refl(tm)
          } else {
            let (lop, r) = @kernel.dest_comb(tm)
            if lop == neg_tm {
              let th1 = @equal.ap_term(lop, polynomial_conv(r))
              @kernel.trans(
                th1,
                polynomial_neg_conv(@kernel.rand(@kernel.concl(th1))),
              )
            } else if !@kernel.is_comb(lop) {
              @kernel.refl(tm)
            } else {
              let (op, l) = @kernel.dest_comb(lop)
              if op == pow_tm && @nums.is_numeral(r) {
                let th1 = @equal.ap_thm(
                  @equal.ap_term(op, polynomial_conv(l)),
                  r,
                )
                @kernel.trans(
                  th1,
                  polynomial_pow_conv(@kernel.rand(@kernel.concl(th1))),
                )
              } else if op == add_tm || op == mul_tm || op == sub_tm {
                // Preserve OCaml right-to-left evaluation order.
                let thr = polynomial_conv(r)
                let th1 = @kernel.mk_comb_rule(
                  @equal.ap_term(op, polynomial_conv(l)),
                  thr,
                )
                let op_conv : Conv = if op == add_tm {
                  polynomial_add_conv
                } else if op == mul_tm {
                  polynomial_mul_conv
                } else {
                  polynomial_sub_conv
                }
                @kernel.trans(th1, op_conv(@kernel.rand(@kernel.concl(th1))))
              } else {
                @kernel.refl(tm)
              }
            }
          }
        }
        (
          polynomial_neg_conv, polynomial_add_conv, polynomial_sub_conv, polynomial_mul_conv,
          polynomial_pow_conv, polynomial_conv,
        )
      }
    }
  }
}

///|
let num_normalize_conv_c : @lib.Cell[Conv] = @lib.Cell::new(
  "NUM_NORMALIZE_CONV",
)

///|
/// Build `NUM_NORMALIZE_CONV` for natural numbers.
fn init_num_normalize_conv() -> Unit raise {
  let sth = @tactics.prove(
    @term_syntax.parse_term(
      "(∀ x : Num, ∀ y : Num, ∀ z : Num, x + (y + z) == x + y + z) && (∀ x : Num, ∀ y : Num, x + y == y + x) && (∀ x : Num, 0 + x == x) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * (y * z) == x * y * z) && (∀ x : Num, ∀ y : Num, x * y == y * x) && (∀ x : Num, 1 * x == x) && (∀ x : Num, 0 * x == 0) && (∀ x : Num, ∀ y : Num, ∀ z : Num, x * (y + z) == x * y + x * z) && (∀ x : Num, EXP(x, 0) == 1) && (∀ x : Num, ∀ n : Num, EXP(x, SUC(n)) == x * EXP(x, n))",
    ),
    @tactics.then_tac(
      @simp.rewrite_tac(
        List([
          @arith.thm("EXP"),
          @arith.thm("MULT_CLAUSES"),
          @arith.thm("ADD_CLAUSES"),
          @arith.thm("LEFT_ADD_DISTRIB"),
        ]),
      ),
      @simp.rewrite_tac(List([@arith.thm("ADD_AC"), @arith.thm("MULT_AC")])),
    ),
  )
  let (_, _, _, _, _, conv) = semiring_normalizers_conv(sth)(@bool.thm("TRUTH"))(
    (
      @nums.is_numeral, @calc_num.num_add_conv, @calc_num.num_mult_conv, @calc_num.num_exp_conv,
    ),
  )(x => y => Compare::compare(x, y) < 0)
  num_normalize_conv_c.set(conv)
}

///|
/// `NUM_NORMALIZE_CONV`
pub fn num_normalize_conv(x : Term) -> Thm raise {
  num_normalize_conv_c.get()(x)
}

///|
fn load_steps() -> Unit raise {
  init_semiring_pths()
  init_num_normalize_conv()
}
