// Translated from upstream Rqe/pdivides.ml; edit this file directly.

///|
/// `PDIVIDES`
pub fn pdivides_v1(x1 : @list.List[@kernel.Term], x2 : @list.List[@kernel.Thm], x3 : @kernel.Term, x4 : @kernel.Term) -> ((@kernel.Term, @kernel.Thm)) raise {
  let vars = x1
  let sgns = x2
  let p = x3
  let q = x4
  let t5 = @poly_ext.head(vars, q)
  let s_thm = @signs.findsign(vars)(sgns)(t5)
  let (op, _, _) = @rqe_lib.get_binop(@kernel.concl(s_thm))
  if (op == @rqe_real.req()) {
    raise Failure("PDIVIDES : head coefficient is zero")
  } else {
    let div_thm = @poly_ext.pdivide(vars)(p)(q)
    let (asx, pqr) = @kernel.dest_eq(@kernel.concl(div_thm))
    let (pq, r) = @rqe_real.dest_plus(pqr)
    let (_, _) = @rqe_real.dest_mult(pq)
    let (ak, _) = @rqe_real.dest_mult(asx)
    let (_, k) = @rqe_real.dest_pow(ak)
    let k_p = @nums.dest_small_numeral(k)
    if ((op == @rqe_real.rgt()) || @rqe_lib.even(k_p)) {
      (r, div_thm)
    } else {
      if (@rqe_lib.odd(k_p) && (op == @rqe_real.rlt())) {
        let par_thm = @rqe_num.parity_conv(k)
        let mp_thm = @rqe_tactics_ext.match_mpl(@list.List([@pdivides_thms.neg_odd_lem(), div_thm, par_thm]))
        let mp_thm1 = @equal.conv_rule(@equal.land_conv(@equal.land_conv(@equal.land_conv(@poly_ext.poly_neg_conv))), mp_thm)
        let mp_thm2 = @equal.conv_rule(@equal.rand_conv(@equal.land_conv(@equal.land_conv(@poly_ext.poly_neg_conv))), mp_thm1)
        let mp_thm3 = @equal.conv_rule(@equal.rand_conv(@equal.rand_conv(@poly_ext.poly_neg_conv)), mp_thm2)
        let ret = (fn(x8 : @kernel.Term) -> @kernel.Term raise {
          (fn(x7 : @kernel.Term) -> @kernel.Term raise {
            (fn(x6 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
              x6.1
            })(@rqe_real.dest_plus(x7))
          })(@equal.rhs(x8))
        })((fn(x9 : @kernel.Thm) -> @kernel.Term raise {
          @kernel.concl(x9)
        })(mp_thm3))
        (ret, mp_thm3)
      } else {
        if (@rqe_lib.odd(k_p) && (op == @rqe_real.rneq())) {
          let par_thm_1 = @rqe_num.parity_conv(k)
          let mp_thm_1 = @rqe_tactics_ext.match_mpl(@list.List([@pdivides_thms.mul_odd_lem(), div_thm, par_thm_1]))
          let mp_thm1_1 = @equal.conv_rule(@equal.land_conv(@equal.land_conv(@equal.land_conv(@poly_ext.polynate_conv(vars)))), mp_thm_1)
          let mp_thm2_1 = @equal.conv_rule(@equal.rand_conv(@equal.land_conv(@poly_ext.polynate_conv(vars))), mp_thm1_1)
          let mp_thm3_1 = @equal.conv_rule(@equal.rand_conv(@equal.rand_conv(@poly_ext.poly_mul_conv(vars))), mp_thm2_1)
          let ret_1 = (fn(x12 : @kernel.Term) -> @kernel.Term raise {
            (fn(x11 : @kernel.Term) -> @kernel.Term raise {
              (fn(x10 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
                x10.1
              })(@rqe_real.dest_plus(x11))
            })(@equal.rhs(x12))
          })((fn(x13 : @kernel.Thm) -> @kernel.Term raise {
            @kernel.concl(x13)
          })(mp_thm3_1))
          (ret_1, mp_thm3_1)
        } else {
          raise Failure("PDIVIDES: 1")
        }
      }
    }
  }
}

///|
/// `PDIVIDES`
pub fn pdivides(x14 : @list.List[@kernel.Term], x15 : @list.List[@kernel.Thm], x16 : @kernel.Term, x17 : @kernel.Term) -> ((@kernel.Term, @kernel.Thm)) raise {
  let vars = x14
  let sgns = x15
  let mat_thm = x16
  let div_thms = x17
  let start_time = {
    (@lib.cpu_time.val)()
  }
  let res = pdivides_v1(vars, sgns, mat_thm, div_thms)
  @rqe_lib.op_plus_dot_eq(@timers.pdivides_timer(), (({
    (@lib.cpu_time.val)()
  }) - start_time))
  res
}

///|
fn load_steps() -> Unit raise {
  ()
}
