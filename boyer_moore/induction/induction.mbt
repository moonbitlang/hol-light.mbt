// Translated from upstream Boyer_Moore/induction.ml; edit this file directly.

///|
/// CONV_OF_RCONV
fn step_1() -> Unit raise {
  fn get_bv(x1 : @kernel.Term) -> @kernel.Term raise {
    let tm = x1
    if @kernel.is_abs(tm) {
      @basics.bndvar(tm)
    } else {
      if @kernel.is_comb(tm) {
        try {
          get_bv(@kernel.rand(tm))
        } catch {
          Failure(_) => get_bv(@kernel.rator(tm))
          e => raise e
        }
      } else {
        raise Failure("")
      }
    }
  }
  conv_of_rconv_c.set(fn(x2 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let conv = x2
    fn(x3 : @kernel.Term) -> @kernel.Thm raise {
      let tm_1 = x3
      let v = get_bv(tm_1)
      let th1 = conv(tm_1)
      let t4 = @equal.rhs(@kernel.concl(th1))
      let th2 = @equal.once_depth_conv(@equal.gen_alpha_conv(v))(t4)
      @kernel.trans(th1, th2)
    }
  })
}

///|
let conv_of_rconv_c : @lib.Cell[(@equal.Conv) -> @equal.Conv raise] = @lib.Cell::new("CONV_OF_RCONV")

///|
/// `CONV_OF_RCONV`
pub fn conv_of_rconv(x : @equal.Conv) -> @equal.Conv raise {
  (conv_of_rconv_c.get())(x)
}

///|
/// CONV_OF_THM
fn step_2() -> Unit raise {
  conv_of_thm_c.set(fn(x5 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    conv_of_rconv(@simp.rewr_conv(x5))
  })
}

///|
let conv_of_thm_c : @lib.Cell[(@kernel.Thm) -> @equal.Conv raise] = @lib.Cell::new("CONV_OF_THM")

///|
/// `CONV_OF_THM`
pub fn conv_of_thm(x : @kernel.Thm) -> @equal.Conv raise {
  (conv_of_thm_c.get())(x)
}

///|
/// RIGHT_IMP_FORALL_CONV
fn step_3() -> Unit raise {
  right_imp_forall_conv_c.set(conv_of_thm(@theorems.right_imp_forall_thm()))
}

///|
let right_imp_forall_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("RIGHT_IMP_FORALL_CONV")

///|
/// `RIGHT_IMP_FORALL_CONV`
pub fn right_imp_forall_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (right_imp_forall_conv_c.get())(x)
}

///|
/// `is_rec_const_app`
pub fn is_rec_const_app(x6 : @kernel.Term) -> Bool raise {
  let tm = x6
  try {
    let (f, args) = @basics.strip_comb(tm)
    let (n, defs) = (fn(x8 : (String, @kernel.HolType)) -> (Int64, @list.List[(String, @kernel.Thm)]) raise {
      @environment.get_def((fn(x7 : (String, @kernel.HolType)) -> String raise {
        x7.0
      })(x8))
    })(@kernel.dest_const(f))
    if (n > 0L) {
      let t19 = Int::to_int64(@lib.length(args))
      ((fn(x18 : (String, @kernel.Thm)) -> Int64 raise {
        (fn(x16 : @kernel.Thm) -> Int64 raise {
          (fn(x14 : @kernel.Term) -> Int64 raise {
            (fn(x13 : @kernel.Term) -> Int64 raise {
              (fn(x11 : (@kernel.Term, @list.List[@kernel.Term])) -> Int64 raise {
                (fn(x9 : @list.List[@kernel.Term]) -> Int64 raise {
                  Int::to_int64(@lib.length(x9))
                })((fn(x10 : (@kernel.Term, @list.List[@kernel.Term])) -> @list.List[@kernel.Term] raise {
                  x10.1
                })(x11))
              })((fn(x12 : @kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
                @basics.strip_comb(x12)
              })(x13))
            })(@equal.lhs(x14))
          })((fn(x15 : @kernel.Thm) -> @kernel.Term raise {
            @kernel.concl(x15)
          })(x16))
        })((fn(x17 : (String, @kernel.Thm)) -> @kernel.Thm raise {
          x17.1
        })(x18))
      })(@lib.hd(defs)) == t19)
    } else {
      false
    }
  } catch {
    Failure(_) => false
    e => raise e
  }
}

///|
/// `possible_inductions`
pub fn possible_inductions(x20 : @kernel.Term) -> ((@list.List[@kernel.Term], @list.List[@kernel.Term])) raise {
  let tm = x20
  let apps = @support.find_bm_terms(is_rec_const_app, tm)
  let (rec_args, other_args) = @lib.list_split(@lib.map(fn(x21 : @kernel.Term) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
    let app = x21
    let (f, args) = @basics.strip_comb(app)
    let name = @kernel.dest_const(f).0
    let n = (fn(x22 : (Int64, @list.List[(String, @kernel.Thm)])) -> Int64 raise {
      x22.0
    })(@environment.get_def(name))
    @support.remove_el(n, args)
  }, apps))
  let vars = @lib.setify(@lib.filter(fn(x23 : @kernel.Term) -> Bool raise {
    @kernel.is_var(x23)
  }, rec_args))
  let others = @lib.setify(@lib.flat(other_args))
  @lib.partition(fn(x24 : @kernel.Term) -> Bool raise {
    let v = x24
    !@lib.mem(v, others)
  }, vars)
}

///|
/// `DEPTH_FORALL_CONV`
pub fn depth_forall_conv(x25 : (@kernel.Term) -> @kernel.Thm raise, x26 : @kernel.Term) -> @kernel.Thm raise {
  let conv = x25
  let tm = x26
  if @basics.is_forall(tm) {
    @equal.rand_conv(@equal.abs_conv((x27 : @kernel.Term) => depth_forall_conv(conv, x27)))(tm)
  } else {
    conv(tm)
  }
}

///|
/// `induction_heuristic`
pub fn induction_heuristic(x28 : @kernel.Term, x29 : Bool) -> ((@list.List[(@kernel.Term, Bool)], (@list.List[@kernel.Thm]) -> @kernel.Thm raise)) raise {
  let (tm, _) = (x28, x29)
  try {
    let (unflawed, flawed) = possible_inductions(tm)
    let var_ = try {
      @lib.hd(unflawed)
    } catch {
      Failure(_) => @lib.hd(flawed)
      e => raise e
    }
    let ty_name = @kernel.dest_type(@kernel.type_of(var_)).0
    let induct_thm = @shells.sys_shell_info(ty_name).induct
    let p = @kernel.mk_abs(var_, tm)
    let th1 = @bool.ispec(p, induct_thm)
    let th2 = @equal.conv_rule(@equal.once_depth_conv(fn(x30 : @kernel.Term) -> @kernel.Thm raise {
      let tm_1 = x30
      if (@kernel.rator(tm_1) == p) {
        @equal.beta_conv(tm_1)
      } else {
        raise Failure("")
      }
    }), th1)
    let new_goals = @support.conj_list(@kernel.rand(@kernel.rator(@kernel.concl(th2))))
    let ths = @lib.map(@equal.repeatc((x31 : @kernel.Term) => depth_forall_conv(right_imp_forall_conv, x31)), new_goals)
    let (varsl, tml) = @lib.list_split(@lib.map(fn(x35 : @kernel.Thm) -> (@list.List[@kernel.Term], @kernel.Term) raise {
      (fn(x33 : @kernel.Term) -> (@list.List[@kernel.Term], @kernel.Term) raise {
        (fn(x32 : @kernel.Term) -> (@list.List[@kernel.Term], @kernel.Term) raise {
          @basics.strip_forall(x32)
        })(@equal.rhs(x33))
      })((fn(x34 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x34)
      })(x35))
    }, ths))
    let proof : (@list.List[@kernel.Thm]) -> @kernel.Thm raise = fn(x36 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
      let thl = x36
      let thl_p = @lib.map((x37 : (@list.List[@kernel.Term], @kernel.Thm)) => @lib.uncurry(@bool.genl, x37), @support.lcombinep(varsl, thl))
      let thl_p_p = @lib.map(fn(x38 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
        let (eq, th) = x38
        @kernel.eq_mp(@equal.sym(eq), th)
      }, @support.lcombinep(ths, thl_p))
      @bool.spec(var_, @bool.mp(th2, @environment.list_conj(thl_p_p)))
    }
    (@lib.map(fn(x39 : @kernel.Term) -> (@kernel.Term, Bool) raise {
      let tm_2 = x39
      (tm_2, (@basics.is_imp(tm_2) && !@basics.is_neg(tm_2)))
    }, tml), (x40 : @list.List[@kernel.Thm]) => @waterfall.apply_fproof("induction_heuristic", proof, tml, x40))
  } catch {
    Failure(_) => raise Failure("induction_heuristic")
    e => raise e
  }
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
}
