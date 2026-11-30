// Translated from upstream Formal_ineqs/verifier/m_verifier_build.hl; edit this file directly.

///|
/// `verification_funs`
pub(all) struct VerificationFuns {
  taylor : (Int64) -> ((Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise
  f : (Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise
  df : (Int64) -> ((Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise
  ddf : (Int64) -> ((Int64) -> ((Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise
  diff2_f : (@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise
}

///|
/// `mk_verification_functions_poly`
pub fn mk_verification_functions_poly(x1 : Int64, x2 : @kernel.Term) -> ((VerificationFuns, @informal_verifier.VerificationFuns)) raise {
  let pp0 = x1
  let poly_tm = x2
  let (x_tm, body_tm) = @kernel.dest_abs(poly_tm)
  let new_f = poly_tm
  let n = @m_taylor.get_dim(x_tm)
  let _ = if (@verifier_options.info_print_level().val <= 1L) {
    true
  } else {
    @verifier_options.report0((("Computing partial derivatives (" + Int64::to_string(n)) + ")..."))
    true
  }
  let partials = @lib.map(fn(x3 : Int64) -> @kernel.Thm raise {
    let i = x3
    let _ = if (@verifier_options.info_print_level().val <= 1L) {
      true
    } else {
      @verifier_options.report0((" " + Int64::to_string(i)))
      true
    }
    @m_taylor.gen_partial_poly(i)(new_f)
  }, @lib.range(1L, n))
  let get_partial : (Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x4 : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let i_1 = x4
    fn(x5 : @kernel.Thm) -> @kernel.Thm raise {
      let eq_th = x5
      let t6 = @kernel.rand(@kernel.concl(eq_th))
      let partial_i = @m_taylor.gen_partial_poly(i_1)(t6)
      let pi = (fn(x7 : @kernel.Term) -> @kernel.Term raise {
        @kernel.rator(@equal.lhand(x7))
      })((fn(x8 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x8)
      })(partial_i))
      let t9 = @kernel.trans(@equal.ap_term(pi, eq_th), partial_i)
      @simp.rewrite_rule(@list.List([@equal.gsym(@multivariate_taylor_compiled.partial2())]))(t9)
    }
  }
  let partials2 = @lib.map(fn(x10 : Int64) -> @list.List[@kernel.Thm] raise {
    let j = x10
    let th = @lib.list_nth(partials, @lib.int64_to_int((j - 1L)))
    @lib.map(fn(x11 : Int64) -> @kernel.Thm raise {
      let i_2 = x11
      let _ = if (@verifier_options.info_print_level().val <= 1L) {
        true
      } else {
        @verifier_options.report0((((" " + Int64::to_string(j)) + ",") + Int64::to_string(i_2)))
        true
      }
      get_partial(i_2)(th)
    }, @lib.range(1L, j))
  }, @lib.range(1L, n))
  let _ = if (@verifier_options.info_print_level().val <= 1L) {
    true
  } else {
    @verifier_options.report0(" done\n")
    true
  }
  let diff_th = @m_taylor.gen_diff_poly(new_f)
  let lin_th = @m_taylor.gen_lin_approx_poly_thm(new_f, diff_th, partials)
  let diff2_th = @m_taylor.gen_diff2c_domain_poly(new_f)
  let second_th = @m_taylor.gen_second_bounded_poly_thm(new_f, partials2)
  let replace_numeral : (Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(x12 : Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let i_3 = x12
    fn(x13 : @kernel.Thm) -> @kernel.Thm raise {
      let th_1 = x13
      let t14 = @nums.mk_small_numeral(i_3)
      let t15 = @simp.rewrite_rule(@list.List([@arith_num.num_thm()]))
      let num_eq = t15(@arith_nat.numeral_to_num_conv(t14))
      @simp.gen_rewrite_rule(fn(x26 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
        (fn(x22 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          (fn(x16 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s17 = @equal.land_conv(x16)
            fn(x18 : @kernel.Term) -> @kernel.Thm raise {
              s17(x18)
            }
          })((fn(x19 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
            let s20 = @equal.rator_conv(x19)
            fn(x21 : @kernel.Term) -> @kernel.Thm raise {
              s20(x21)
            }
          })(x22))
        })((fn(x23 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s24 = @equal.depth_conv(x23)
          fn(x25 : @kernel.Term) -> @kernel.Thm raise {
            s24(x25)
          }
        })(x26))
      }, @list.List([num_eq]))(th_1)
    }
  }
  let eval0 : (Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise = @m_taylor.mk_eval_function(pp0, new_f)
  let eval1 = @lib.map(fn(x27 : Int64) -> ((Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise {
    let i_4 = x27
    let d_th = @lib.list_nth(partials, @lib.int64_to_int((i_4 - 1L)))
    let eq_th_1 = replace_numeral(i_4)(d_th)
    @m_taylor.mk_eval_function_eq(pp0, eq_th_1)
  }, @lib.range(1L, n))
  let eval2 = @lib.map(fn(x29 : Int64) -> @list.List[(Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise] raise {
    let i_5 = x29
    @lib.map(fn(x30 : Int64) -> ((Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise {
      let j_1 = x30
      let t32 = @lib.int64_to_int((j_1 - 1L))
      let d2_th = @lib.list_nth(@lib.list_nth(partials2, @lib.int64_to_int((i_5 - 1L))), t32)
      let eq_th_p = replace_numeral(i_5)(d2_th)
      let eq_th_2 = replace_numeral(j_1)(eq_th_p)
      @m_taylor.mk_eval_function_eq(pp0, eq_th_2)
    }, @lib.range(1L, i_5))
  }, @lib.range(1L, n))
  let diff2_f : (@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise = fn(x35 : @kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    fn(x36 : @kernel.Term) -> @kernel.Thm raise {
      ((x33 : @kernel.Term, x34 : @kernel.Term) => @m_taylor.eval_diff2_poly(diff2_th, x33, x34))(x35, x36)
    }
  }
  let eval_f : (Int64) -> ((Int64) -> ((@kernel.Thm) -> @kernel.Thm raise) raise) raise = @m_taylor.eval_m_taylor(pp0, diff2_th, lin_th, second_th)
  (VerificationFuns::{ taylor: eval_f, f: eval0, df: fn(x37 : Int64) -> ((Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise {
    let i_6 = x37
    @lib.list_nth(eval1, @lib.int64_to_int((i_6 - 1L)))
  }, ddf: fn(x39 : Int64) -> ((Int64) -> ((Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise) raise {
    let i_7 = x39
    fn(x40 : Int64) -> ((Int64) -> ((@kernel.Term) -> ((@kernel.Term) -> @kernel.Thm raise) raise) raise) raise {
      let j_2 = x40
      let t42 = @lib.int64_to_int((i_7 - 1L))
      @lib.list_nth(@lib.list_nth(eval2, @lib.int64_to_int((j_2 - 1L))), t42)
    }
  }, diff2_f: diff2_f }, @informal_verifier.mk_verification_functions_poly(pp0, new_f, partials, partials2))
}

///|
fn load_steps() -> Unit raise {
  ()
}
