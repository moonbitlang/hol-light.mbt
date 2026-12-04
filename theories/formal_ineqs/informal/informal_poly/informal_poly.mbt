// Translated from upstream Formal_ineqs/informal/informal_poly.hl; edit this file directly.

///|
/// `eval_interval_poly_f`
pub fn eval_interval_poly_f(x1 : Int64, x2 : @list.List[@informal_interval.Interval], x3 : @informal_interval.Interval) -> @informal_interval.Interval raise {
  let pp = x1
  let cs = x2
  let x_int = x3
  match cs {
    Empty => @informal_interval.zero_interval()
    More(first, tail=Empty) => first
    More(first_1, tail=rest) => {
      let r = eval_interval_poly_f(pp, rest, x_int)
      @informal_interval.add_interval(pp, first_1, @informal_interval.mul_interval(pp, x_int, r))
    }
  }
}

///|
/// eval_high_poly_f_pos_pos
fn step_1() -> Unit {
  let zero = @informal_float.mk_small_num_float(0L)
  let check_pos : (@informal_interval.Interval) -> Unit raise = fn(x4 : @informal_interval.Interval) -> Unit raise {
    let c = x4
    if @informal_interval.le_interval(zero, c) {
      ()
    } else {
      raise Failure("Informal_poly.eval_high_poly_f_pos_pos: negative coefficient")
    }
  }
  fn eval_high_poly_f_pos_pos_rec(x5 : Int64, x6 : @list.List[@informal_interval.Interval], x7 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
    let pp = x5
    let cs = x6
    let x = x7
    let _ = check_pos(@informal_interval.mk_interval(x, x))
    fn eval(x8 : @list.List[@informal_interval.Interval]) -> @informal_float.Ifloat raise {
      let cs_1 = x8
      match cs_1 {
        Empty => zero
        More(first, tail=Empty) => {
          let _ = check_pos(first)
          @informal_interval.dest_interval(first.0, first.1).1
        }
        More(first_1, tail=rest) => {
          let _ = check_pos(first_1)
          let (_, b) = @informal_interval.dest_interval(first_1.0, first_1.1)
          let r = eval(rest)
          let m = @informal_float.mul_float_hi(pp, x, r)
          @informal_float.add_float_hi(pp, b, m)
        }
      }
    }
    eval(cs)
  }
  eval_high_poly_f_pos_pos_c.set(fn(x9 : Int64) -> ((@list.List[@informal_interval.Interval]) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise) {
    fn(x10 : @list.List[@informal_interval.Interval]) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) {
      fn(x11 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
        eval_high_poly_f_pos_pos_rec(x9, x10, x11)
      }
    }
  })
}

///|
let eval_high_poly_f_pos_pos_c : @lib.Cell[(Int64) -> ((@list.List[@informal_interval.Interval]) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise) raise] = @lib.Cell::new("eval_high_poly_f_pos_pos")

///|
/// `eval_high_poly_f_pos_pos`
pub fn eval_high_poly_f_pos_pos(x : Int64) -> ((@list.List[@informal_interval.Interval]) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise) raise {
  (eval_high_poly_f_pos_pos_c.get())(x)
}

///|
/// eval_low_poly_f_pos_pos
fn step_2() -> Unit {
  let zero = @informal_float.mk_small_num_float(0L)
  let check_pos : (@informal_interval.Interval) -> Unit raise = fn(x12 : @informal_interval.Interval) -> Unit raise {
    let c = x12
    if @informal_interval.le_interval(zero, c) {
      ()
    } else {
      raise Failure("Informal_poly.eval_high_poly_f_pos_pos: negative coefficient")
    }
  }
  fn eval_low_poly_f_pos_pos_rec(x13 : Int64, x14 : @list.List[@informal_interval.Interval], x15 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
    let pp = x13
    let cs = x14
    let x = x15
    let _ = check_pos(@informal_interval.mk_interval(x, x))
    fn eval(x16 : @list.List[@informal_interval.Interval]) -> @informal_float.Ifloat raise {
      let cs_1 = x16
      match cs_1 {
        Empty => zero
        More(first, tail=Empty) => {
          let _ = check_pos(first)
          @informal_interval.dest_interval(first.0, first.1).0
        }
        More(first_1, tail=rest) => {
          let _ = check_pos(first_1)
          let (b, _) = @informal_interval.dest_interval(first_1.0, first_1.1)
          let r = eval(rest)
          let m = @informal_float.mul_float_lo(pp, x, r)
          @informal_float.add_float_lo(pp, b, m)
        }
      }
    }
    eval(cs)
  }
  eval_low_poly_f_pos_pos_c.set(fn(x17 : Int64) -> ((@list.List[@informal_interval.Interval]) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise) {
    fn(x18 : @list.List[@informal_interval.Interval]) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) {
      fn(x19 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
        eval_low_poly_f_pos_pos_rec(x17, x18, x19)
      }
    }
  })
}

///|
let eval_low_poly_f_pos_pos_c : @lib.Cell[(Int64) -> ((@list.List[@informal_interval.Interval]) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise) raise] = @lib.Cell::new("eval_low_poly_f_pos_pos")

///|
/// `eval_low_poly_f_pos_pos`
pub fn eval_low_poly_f_pos_pos(x : Int64) -> ((@list.List[@informal_interval.Interval]) -> ((@informal_float.Ifloat) -> @informal_float.Ifloat raise) raise) raise {
  (eval_low_poly_f_pos_pos_c.get())(x)
}

///|
/// `eval_pow2_high`
pub fn eval_pow2_high(x20 : Int64, x21 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x20
  let x = x21
  @informal_float.mul_float_hi(pp, x, x)
}

///|
/// `eval_pow2_low`
pub fn eval_pow2_low(x22 : Int64, x23 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x22
  let x = x23
  @informal_float.mul_float_lo(pp, x, x)
}

///|
/// `eval_pow4_high`
pub fn eval_pow4_high(x24 : Int64, x25 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x24
  let x = x25
  let a = @informal_float.mul_float_hi(pp, x, x)
  @informal_float.mul_float_hi(pp, a, a)
}

///|
/// `eval_pow4_low`
pub fn eval_pow4_low(x26 : Int64, x27 : @informal_float.Ifloat) -> @informal_float.Ifloat raise {
  let pp = x26
  let x = x27
  let a = @informal_float.mul_float_lo(pp, x, x)
  @informal_float.mul_float_lo(pp, a, a)
}

///|
/// `eval_pow2_pow4_high`
pub fn eval_pow2_pow4_high(x28 : Int64, x29 : @informal_float.Ifloat) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x28
  let x = x29
  let a = @informal_float.mul_float_hi(pp, x, x)
  (a, @informal_float.mul_float_hi(pp, a, a))
}

///|
/// `eval_pow2_pow4_low`
pub fn eval_pow2_pow4_low(x30 : Int64, x31 : @informal_float.Ifloat) -> ((@informal_float.Ifloat, @informal_float.Ifloat)) raise {
  let pp = x30
  let x = x31
  let a = @informal_float.mul_float_lo(pp, x, x)
  (a, @informal_float.mul_float_lo(pp, a, a))
}

///|
fn load_steps() -> Unit {
  step_1()
  step_2()
}
