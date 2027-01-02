// Port of upstream quot.ml: quotient type definition and function/theorem lifting.

///|
using @kernel {type Term, type Thm}

///|
using @list {type List}

///|
using @equal {type Conv}

///|
/// `define_quotient_type`
pub fn define_quotient_type(
  tyname : String,
  abs_rep : (String, String),
  eqv : Term,
) -> (Thm, Thm) raise {
  let (absname, repname) = abs_rep
  let ty = @lib.hd(@kernel.dest_type(@kernel.type_of(eqv)).1)
  let pty = @basics.mk_fun_ty(ty, @kernel.bool_ty)
  let s = @kernel.mk_var("s", pty)
  let x = @kernel.mk_var("x", ty)
  let eqvx = @kernel.mk_comb(eqv, x)
  let pred = @kernel.mk_abs(s, @bool.mk_exists(x, @basics.mk_eq(s, eqvx)))
  let th0 = @equal.beta_conv(@kernel.mk_comb(pred, eqvx))
  let th1 = @bool.exists_rule(
    @kernel.rand(@kernel.concl(th0)),
    x,
    @kernel.refl(eqvx),
  )
  let th2 = @kernel.eq_mp(@equal.sym(th0), th1)
  let (abs, rep) = @kernel.new_basic_type_definition(
    tyname, absname, repname, th2,
  )
  (abs, @equal.conv_rule(@equal.land_conv(@equal.beta_conv), rep))
}

///|
let select_lemma_c : @lib.Cell[Thm] = @lib.Cell::new("select_lemma")

///|
/// Prove the selection lemma used by `lift_function`.
fn init_select_lemma() -> Unit raise {
  let select_lemma = @tactics.prove(
    @term_syntax.parse_term("∀ x : A, select((y : A) => x == y) == x"),
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.gen_tac,
        @simp.gen_rewrite_tac(
          c => @equal.land_conv(@equal.binder_conv(c)),
          @list.singleton(@theorems.thm("EQ_SYM_EQ")),
        ),
      ),
      @tactics.match_accept_tac(@class.thm("SELECT_REFL")),
    ),
  )
  select_lemma_c.set(select_lemma)
}

///|
/// `lift_function`
pub fn lift_function(
  tybij2 : Thm,
) -> (((Thm, Thm)) -> ((String) -> ((Thm) -> (Thm, Thm) raise) raise) raise) raise {
  let select_lemma = select_lemma_c.get()
  let (tybl, tybr) = @kernel.dest_comb(@kernel.concl(tybij2))
  let eqvx = @kernel.rand(@basics.body(@kernel.rand(@kernel.rand(tybl))))
  let (eqv, xtm) = @kernel.dest_comb(eqvx)
  let (dmr, rtm) = @kernel.dest_eq(tybr)
  let (dest, mrt) = @kernel.dest_comb(dmr)
  let mk = @kernel.rator(mrt)
  let ety = @kernel.type_of(mrt)
  fn(equiv : (Thm, Thm)) -> (String) -> ((Thm) -> (Thm, Thm) raise) raise {
    let (refl_th, trans_th) = equiv
    fn(fname : String) -> (Thm) -> (Thm, Thm) raise {
      fn(wth : Thm) -> (Thm, Thm) raise {
        let wtm = @lib.repeat(
          tm => @basics.dest_forall(tm).1,
          @kernel.concl(wth),
        )
        let wfvs = @kernel.frees(wtm)
        let (hyps, con) = try {
          let (ant, con) = @basics.dest_imp(wtm)
          (@basics.conjuncts(ant), con)
        } catch {
          Failure(_) => (List([]), wtm)
          e => raise e
        }
        let (eqs, rels) = @lib.partition(tm => @basics.is_eq(tm), hyps)
        let rvs = rels.map(@equal.lhand)
        let qvs = eqs.map(@equal.lhs)
        let evs = @basics.variants(
          wfvs,
          rvs.map(v => @kernel.mk_var(@kernel.dest_var(v).0, ety)),
        )
        let mems = @lib.map2(
          (rv, ev) => @kernel.mk_comb(@kernel.mk_comb(dest, ev), rv),
          rvs,
          evs,
        )
        let (lcon, rcon) = @kernel.dest_comb(con)
        let u = @kernel.variant(
          evs.concat(wfvs),
          @kernel.mk_var("u", @kernel.type_of(rcon)),
        )
        let ucon = @kernel.mk_comb(lcon, u)
        let dbod = @bool.list_mk_conj(mems.prepend(ucon))
        let detm = @bool.list_mk_exists(rvs, dbod)
        let datm = @kernel.mk_abs(u, detm)
        let def = if @basics.is_eq(con) {
          @basics.list_mk_icomb("@", @list.singleton(datm))
        } else {
          @kernel.mk_comb(mk, datm)
        }
        let newargs = hyps.map(e => {
          @equal.lhs(e) catch {
            Failure(_) => @lib.assoc(@equal.lhand(e), @lib.zip(rvs, evs))
            e => raise e
          }
        })
        let rdef = @basics.list_mk_abs(newargs, def)
        let ldef = @kernel.mk_var(fname, @kernel.type_of(rdef))
        let dth = @drule.new_definition(@basics.mk_eq(ldef, rdef))
        let eth = newargs.fold(init=dth, (th, v) => {
          @equal.conv_rule(
            @equal.rand_conv(@equal.beta_conv),
            @equal.ap_thm(th, v),
          )
        })
        let targs = rvs.map(v => @kernel.mk_comb(mk, @kernel.mk_comb(eqv, v)))
        let dme_inst = @kernel.inst_rule(@list.singleton((eqvx, rtm)), tybij2)
        let dme_th = @kernel.eq_mp(
          dme_inst,
          @bool.exists_rule(
            @equal.lhs(@kernel.concl(dme_inst)),
            xtm,
            @kernel.refl(eqvx),
          ),
        )
        let ith = @kernel.inst_rule(@lib.zip(targs, evs), eth)
        let jth = @equal.subs(
          rvs.map(v => @kernel.inst_rule(@list.singleton((v, xtm)), dme_th)),
          ith,
        )
        let (apop, uxtm) = @kernel.dest_comb(@kernel.rand(@kernel.concl(jth)))
        let extm = @basics.body(uxtm)
        let (evs_bod, bod) = @basics.strip_exists(extm)
        let th1 = @kernel.assume_rule(bod)
        let th2 = if evs_bod.is_empty() {
          th1
        } else {
          let (th2a, th2b) = @bool.conj_pair(th1)
          let ethlist = @bool.conjuncts_rule(th2b).concat(
            qvs.map(v => @kernel.refl(v)),
          )
          let th2c = @lib.end_itlist(
            @bool.conj,
            hyps.map(v => {
              let lv = @equal.lhand(v)
              @lib.find(th => lv == @equal.lhand(@kernel.concl(th)), ethlist)
            }),
          )
          let th2d = @drule.match_mp(wth)(th2c)
          let th2e = @kernel.trans(th2d, th2a) catch {
            Failure(_) => @drule.match_mp(trans_th)(@bool.conj(th2d, th2a))
            e => raise e
          }
          @lib.itlist(@bool.simple_choose, evs_bod, th2e)
        }
        let th3 = @kernel.assume_rule(@kernel.concl(th2))
        let th4 = @lib.end_itlist(
          @bool.conj,
          rvs.map(v => @bool.spec(v, refl_th)).prepend(th3),
        )
        let th5 = @lib.itlist(
          @bool.simple_exists,
          evs_bod,
          @kernel.assume_rule(bod),
        )
        let th6 = @drule.match_mp(@bool.disch_all(th5))(th4)
        let th7 = @bool.imp_antisym_rule(
          @bool.disch_all(th2),
          @bool.disch_all(th6),
        )
        let th8 = @kernel.trans(
          jth,
          @equal.ap_term(apop, @kernel.abs_rule(u, th7)),
        )
        let fconv : Conv = if @basics.is_eq(con) {
          @simp.rewr_conv(select_lemma)
        } else {
          @equal.rand_conv(@class.eta_conv)
        }
        let th9 = @equal.conv_rule(@equal.rand_conv(fconv), th8)
        (eth, @equal.gsym(th9))
      }
    }
  }
}

///|
let lift_theorem_pth_c : @lib.Cell[Thm] = @lib.Cell::new("lift_theorem_pth")

///|
/// Prove the lifting theorem schema used by `lift_theorem`.
fn init_lift_theorem_pth() -> Unit raise {
  let then_ = @tactics.then_tac
  let thenl = @tactics.thenl
  let asm_meson = @meson.asm_meson_tac(List([]))
  let tac = then_(
    then_(
      then_(
        then_(
          thenl(
            then_(
              then_(
                then_(
                  thenl(
                    then_(
                      then_(
                        thenl(
                          then_(
                            @tactics.strip_tac,
                            @tactics.subgoal_then(
                              @term_syntax.parse_term(
                                "∀ x : Repty, ∀ y : Repty, ((mk : ((Repty) -> Bool) -> Absty)((R : (Repty, Repty) -> Bool)(x)) == mk(R(y))) == (R(x) == R(y))",
                              ),
                              th => @tactics.assume_tac(th),
                            ),
                          ),
                          List([asm_meson, @tactics.all_tac]),
                        ),
                        @tactics.match_mp_tac(
                          @class.taut(
                            @term_syntax.parse_term(
                              "((a : Bool) && (b : Bool) && (c : Bool)) && (b → a → (d : Bool)) → a && b && c && d",
                            ),
                          ),
                        ),
                      ),
                      @tactics.conj_tac,
                    ),
                    List([
                      then_(
                        then_(
                          @simp.asm_rewrite_tac(List([])),
                          @simp.rewrite_tac(
                            @list.singleton(@class.thm("FUN_EQ_THM")),
                          ),
                        ),
                        asm_meson,
                      ),
                      @tactics.all_tac,
                    ]),
                  ),
                  @tactics.repeat_tac(
                    @tactics.disch_then(th => {
                      @simp.rewrite_tac(@list.singleton(@equal.gsym(th)))
                    }),
                  ),
                ),
                @tactics.x_gen_tac(@term_syntax.parse_term("(x : Repty)")),
              ),
              @tactics.subgoal_then(
                @term_syntax.parse_term(
                  "(dest : (Absty, Repty) -> Bool)((mk : ((Repty) -> Bool) -> Absty)((R : (Repty, Repty) -> Bool)((x : Repty)))) == R(x)",
                ),
                th => @tactics.subst1_tac(th),
              ),
            ),
            List([asm_meson, @tactics.all_tac]),
          ),
          @simp.gen_rewrite_tac(
            c => @equal.land_conv(@equal.rand_conv(c)),
            @list.singleton(@equal.gsym(@class.thm("ETA_AX"))),
          ),
        ),
        @tactics.first_assum(th => {
          @simp.gen_rewrite_tac(c => c, @list.singleton(th))
        }),
      ),
      @tactics.conv_tac(@class.select_conv),
    ),
    asm_meson,
  )
  let pth = @tactics.prove(
    @term_syntax.parse_term(
      "(∀ x : Repty, (R : (Repty, Repty) -> Bool)(x, x)) && (∀ x : Repty, ∀ y : Repty, R(x, y) == R(y, x)) && (∀ x : Repty, ∀ y : Repty, ∀ z : Repty, R(x, y) && R(y, z) → R(x, z)) && (∀ a : Absty, (mk : ((Repty) -> Bool) -> Absty)((dest : (Absty, Repty) -> Bool)(a)) == a) && (∀ r : (Repty) -> Bool, (∃ x : Repty, r == R(x)) == (dest(mk(r)) == r)) → (∀ x : Repty, ∀ y : Repty, R(x, y) == (mk(R(x)) == mk(R(y)))) && (∀ P : (Absty) -> Bool, (∀ x : Repty, P(mk(R(x)))) == (∀ x : Absty, P(x))) && (∀ P : (Absty) -> Bool, (∃ x : Repty, P(mk(R(x)))) == (∃ x : Absty, P(x))) && (∀ x : Absty, mk(R(select(dest(x)))) == x)",
    ),
    tac,
  )
  lift_theorem_pth_c.set(pth)
}

///|
/// `lift_theorem`
#warnings("-unused_error_type")
pub fn lift_theorem(
  tybij : (Thm, Thm),
) -> (((Thm, Thm, Thm)) -> ((List[Thm]) -> ((Thm) -> Thm raise) raise) raise) raise {
  let pth = lift_theorem_pth_c.get()
  fn(
    equiv : (Thm, Thm, Thm),
  ) -> ((List[Thm]) -> ((Thm) -> Thm raise) raise) raise {
    let (refl_th, sym_th, trans_th) = equiv
    let tybij1 = @bool.gen_all(tybij.0)
    let tybij2 = @bool.gen_all(tybij.1)
    let cth = @lib.end_itlist(
      @bool.conj,
      List([refl_th, sym_th, trans_th, tybij1, tybij2]),
    )
    let ith = @drule.match_mp(pth)(cth)
    fn(trths : List[Thm]) -> ((Thm) -> Thm raise) raise {
      @simp.rewrite_rule(trths.prepend(ith))
    }
  }
}

///|
fn load_steps() -> Unit raise {
  init_select_lemma()
  init_lift_theorem_pth()
}
