// Translated from upstream Boyer_Moore/environment.ml; edit this file directly.

///|
/// my_gen_terms
fn step_1() -> Unit raise {
  my_gen_terms_c.set(Ref::{ val: @list.List([]) })
}

///|
let my_gen_terms_c : @lib.Cell[Ref[@list.List[@kernel.Term]]] = @lib.Cell::new("my_gen_terms")

///|
/// `my_gen_terms`
pub fn my_gen_terms() -> Ref[@list.List[@kernel.Term]] {
  my_gen_terms_c.get()
}

///|
/// bm_steps
fn step_2() -> Unit raise {
  bm_steps_c.set(Ref::{ val: (0L, 0L) })
}

///|
let bm_steps_c : @lib.Cell[Ref[(Int64, Int64)]] = @lib.Cell::new("bm_steps")

///|
/// `bm_steps`
pub fn bm_steps() -> Ref[(Int64, Int64)] {
  bm_steps_c.get()
}

///|
/// `GSPEC`
pub fn gspec(x1 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x1
  let (wl, w) = @kernel.dest_thm(th)
  if @basics.is_forall(w) {
    gspec(@bool.spec(@basics.genvar(@kernel.type_of(@basics.dest_forall(w).0)), th))
  } else {
    th
  }
}

///|
/// LIST_CONJ
fn step_3() -> Unit raise {
  list_conj_c.set((x2 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x2))
}

///|
let list_conj_c : @lib.Cell[(@list.List[@kernel.Thm]) -> @kernel.Thm raise] = @lib.Cell::new("LIST_CONJ")

///|
/// `LIST_CONJ`
pub fn list_conj(x : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  (list_conj_c.get())(x)
}

///|
/// `CONJ_LIST`
pub fn conj_list(x3 : Int64, x4 : @kernel.Thm) -> @list.List[@kernel.Thm] raise {
  let n = x3
  let th = x4
  try {
    if (n == 1L) {
      @list.List([th])
    } else {
      let t5 = @bool.conjunct2(th)
      let t6 = conj_list((n - 1L), t5)
      t6.prepend(@bool.conjunct1(th))
    }
  } catch {
    Failure(_) => raise Failure("CONJ_LIST")
    e => raise e
  }
}

///|
/// system_defs
fn step_4() -> Unit raise {
  system_defs_c.set(Ref::{ val: @list.List([]) })
}

///|
let system_defs_c : @lib.Cell[Ref[@list.List[(String, (Int64, @list.List[(String, @kernel.Thm)]))]]] = @lib.Cell::new("system_defs")

///|
/// `system_defs`
pub fn system_defs() -> Ref[@list.List[(String, (Int64, @list.List[(String, @kernel.Thm)]))]] {
  system_defs_c.get()
}

///|
/// `new_def`
pub fn new_def(x7 : @kernel.Thm) -> Unit raise {
  let th = x7
  try {
    let make_into_eqn : (@kernel.Thm) -> @kernel.Thm raise = fn(x8 : @kernel.Thm) -> @kernel.Thm raise {
      let th_1 = x8
      let tm = @kernel.concl(th_1)
      if @basics.is_eq(tm) {
        th_1
      } else {
        if @basics.is_neg(tm) {
          @bool.eqf_intro(th_1)
        } else {
          @bool.eqt_intro(th_1)
        }
      }
    }
    let get_constructor : (@kernel.Thm) -> ((String, Int64), String) raise = fn(x9 : @kernel.Thm) -> ((String, Int64), String) raise {
      let th_2 = x9
      let tm_1 = @equal.lhs(@kernel.concl(th_2))
      let (f, args) = @basics.strip_comb(tm_1)
      let name = @kernel.dest_const(f).0
      let bools = @support.number_list(@lib.map(fn(x10 : @kernel.Term) -> Bool raise {
        @kernel.is_var(x10)
      }, args))
      let i_1 = @lib.itlist(fn(x11 : (Bool, Int64), x12 : Int64) -> Int64 raise {
        let (b, i) = x11
        let n = x12
        if (!b && (n == 0L)) {
          i
        } else {
          if b {
            n
          } else {
            raise Failure("")
          }
        }
      }, bools, 0L)
      if (i_1 == 0L) {
        ((name, i_1), "")
      } else {
        ((name, i_1), @kernel.dest_const(@basics.strip_comb(@lib.el(@lib.int64_to_int((i_1 - 1L)), args)).0).0)
      }
    }
    match @kernel.dest_thm(th) {
      (Empty, tm_2) => {
        let ths = conj_list(Int::to_int64(@lib.length(@support.conj_list(tm_2))), th)
        let ths_p = @lib.map(@bool.spec_all, ths)
        let eqs = @lib.map(make_into_eqn, ths_p)
        let constructs = @lib.map(get_constructor, eqs)
        let (xl, yl) = @support.hashi(fn(x13 : @list.List[(String, Int64)]) -> @list.List[(String, Int64)] raise {
          @lib.setify(x13)
        }, @lib.list_split(constructs))
        let (name_1, i_2) = if (Int::to_int64(@lib.length(xl)) == 1L) {
          @lib.hd(xl)
        } else {
          raise Failure("")
        }
        let t14 = system_defs().val
        {
          system_defs().val = t14.prepend((name_1, (i_2, @lib.list_combine(yl, eqs))))
          ()
        }
      }
      _ => raise @lib.MatchFailure("tscript.ml:86")
    }
  } catch {
    Failure(_) => raise Failure("new_def")
    e => raise e
  }
}

///|
/// `defs`
pub fn defs(x15 : Unit) -> @list.List[@list.List[@kernel.Thm]] raise {
  let _ = x15
  @lib.map(fn(x21 : (String, (Int64, @list.List[(String, @kernel.Thm)]))) -> @list.List[@kernel.Thm] raise {
    (fn(x19 : (Int64, @list.List[(String, @kernel.Thm)])) -> @list.List[@kernel.Thm] raise {
      ((x17 : @list.List[(String, @kernel.Thm)]) => @lib.map(fn(x16 : (String, @kernel.Thm)) -> @kernel.Thm raise {
        x16.1
      }, x17))((fn(x18 : (Int64, @list.List[(String, @kernel.Thm)])) -> @list.List[(String, @kernel.Thm)] raise {
        x18.1
      })(x19))
    })((fn(x20 : (String, (Int64, @list.List[(String, @kernel.Thm)]))) -> (Int64, @list.List[(String, @kernel.Thm)]) raise {
      x20.1
    })(x21))
  }, system_defs().val)
}

///|
/// `defs_names`
pub fn defs_names(x22 : Unit) -> @list.List[String] raise {
  let _ = x22
  @lib.map(fn(x23 : (String, (Int64, @list.List[(String, @kernel.Thm)]))) -> String raise {
    x23.0
  }, system_defs().val)
}

///|
/// `get_def`
pub fn get_def(x24 : String) -> ((Int64, @list.List[(String, @kernel.Thm)])) raise {
  let name = x24
  try {
    @lib.assoc(name, system_defs().val)
  } catch {
    Failure(_) => raise Failure("get_def")
    e => raise e
  }
}

///|
/// system_rewrites
fn step_5() -> Unit raise {
  system_rewrites_c.set(Ref::{ val: @list.List([]) })
}

///|
let system_rewrites_c : @lib.Cell[Ref[@list.List[(@kernel.Thm, @kernel.Thm)]]] = @lib.Cell::new("system_rewrites")

///|
/// `system_rewrites`
pub fn system_rewrites() -> Ref[@list.List[(@kernel.Thm, @kernel.Thm)]] {
  system_rewrites_c.get()
}

///|
/// CONJ_IMP_IMP_IMP
fn step_6() -> Unit raise {
  let t27 = @simp.rewrite_tac(@list.List([]))
  let t26 = @class.bool_cases_tac(@term_syntax.parse_term("(z : Bool)"))
  let t25 = @class.bool_cases_tac(@term_syntax.parse_term("(y : Bool)"))
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(x : Bool)")), t25), t26), t27)
  conj_imp_imp_imp_c.set(@tactics.prove(@term_syntax.parse_term("((x : Bool) && (y : Bool) → (z : Bool)) == (x → y → z)"), t28))
}

///|
let conj_imp_imp_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("CONJ_IMP_IMP_IMP")

///|
/// `CONJ_IMP_IMP_IMP`
pub fn conj_imp_imp_imp() -> @kernel.Thm {
  conj_imp_imp_imp_c.get()
}

///|
/// `CONJ_UNDISCH`
pub fn conj_undisch(x29 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x29
  try {
    let th_p = @equal.conv_rule(@simp.rewr_conv(conj_imp_imp_imp()), th)
    let th_p_p = @bool.undisch(th_p)
    conj_undisch(th_p_p)
  } catch {
    Failure(_) => {
      try {
        if !@basics.is_neg(@kernel.concl(th)) {
          @bool.undisch(th)
        } else {
          raise Failure("")
        }
      } catch {
        Failure(_) => raise Failure("CONJ_UNDISCH")
        e => raise e
      }
    }
    e => raise e
  }
}

///|
/// `new_rewrite_rule`
pub fn new_rewrite_rule(x30 : @kernel.Thm) -> Unit raise {
  let th = x30
  try {
    if @basics.is_conj(@kernel.concl(th)) {
      ignore(@lib.map(new_rewrite_rule, @bool.conjuncts_rule(th)))
      ()
    } else {
      match @kernel.dest_thm(th) {
        (Empty, tm) => {
          let th_p = gspec(@bool.gen_all(th))
          let th_p_p = try {
            conj_undisch(th_p)
          } catch {
            Failure(_) => th_p
            e => raise e
          }
          let tm_p_p = @kernel.concl(th_p_p)
          let th_p_p_p = if @basics.is_eq(tm_p_p) {
            th_p_p
          } else {
            if @basics.is_neg(tm_p_p) {
              @bool.eqf_intro(th_p_p)
            } else {
              @bool.eqt_intro(th_p_p)
            }
          }
          {
            system_rewrites().val = (system_rewrites().val).prepend((th, th_p_p_p))
            ()
          }
        }
        _ => raise @lib.MatchFailure("tscript.ml:176")
      }
    }
  } catch {
    Failure(_) => raise Failure("new_rewrite_rule")
    e => raise e
  }
}

///|
/// `rewrite_rules`
pub fn rewrite_rules(x31 : Unit) -> @list.List[@kernel.Thm] raise {
  let _ = x31
  @lib.map(fn(x32 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
    x32.0
  }, system_rewrites().val)
}

///|
/// system_gen_lemmas
fn step_7() -> Unit raise {
  system_gen_lemmas_c.set(Ref::{ val: @list.List([]) })
}

///|
let system_gen_lemmas_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("system_gen_lemmas")

///|
/// `system_gen_lemmas`
pub fn system_gen_lemmas() -> Ref[@list.List[@kernel.Thm]] {
  system_gen_lemmas_c.get()
}

///|
/// `new_gen_lemma`
pub fn new_gen_lemma(x33 : @kernel.Thm) -> Unit raise {
  let th = x33
  if @list.List::is_empty(@kernel.hyp(th)) {
    {
      system_gen_lemmas().val = (system_gen_lemmas().val).prepend(th)
      ()
    }
  } else {
    raise Failure("new_gen_lemma")
  }
}

///|
/// `gen_lemmas`
pub fn gen_lemmas(x34 : Unit) -> @list.List[@kernel.Thm] raise {
  let _ = x34
  system_gen_lemmas().val
}

///|
/// `max_var_depth`
pub fn max_var_depth(x35 : @kernel.Term) -> Int64 raise {
  let tm = x35
  if @kernel.is_var(tm) {
    1L
  } else {
    if (@nums.is_numeral(tm) || (@kernel.is_const(tm) || (@support.is_t(tm) || @support.is_f(tm)))) {
      0L
    } else {
      try {
        let (f, args) = @basics.strip_comb(tm)
        let fn_ = (fn(x36 : (String, @kernel.HolType)) -> String raise {
          x36.0
        })(@kernel.dest_const(f))
        let t37 = @shells.all_accessors(())
        let t38 = @shells.all_constructors(())
        let l = @lib.flat(@list.List([defs_names(()), t38, t37]))
        if @lib.mem(fn_, l) {
          let x = @lib.itlist(fn(x41 : Int64, x42 : Int64) -> Int64 raise {
            let s43 = (fn(x39 : Int64) -> ((Int64) -> Int64 raise) raise {
              fn(x40 : Int64) -> Int64 raise {
                if (x39 >= x40) {
                  x39
                } else {
                  x40
                }
              }
            })(x41)
            s43(x42)
          }, @lib.map(max_var_depth, args), 0L)
          if (x > 0L) {
            (x + 1L)
          } else {
            0L
          }
        } else {
          @lib.itlist(fn(x46 : Int64, x47 : Int64) -> Int64 raise {
            let s48 = (fn(x44 : Int64) -> ((Int64) -> Int64 raise) raise {
              fn(x45 : Int64) -> Int64 raise {
                if (x44 >= x45) {
                  x44
                } else {
                  x45
                }
              }
            })(x46)
            s48(x47)
          }, @lib.map(max_var_depth, args), 0L)
        }
      } catch {
        Failure(_) => 0L
        e => raise e
      }
    }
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
}
