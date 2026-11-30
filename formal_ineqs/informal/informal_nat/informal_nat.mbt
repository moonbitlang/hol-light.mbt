// Translated from upstream Formal_ineqs/informal/informal_nat.hl; edit this file directly.

///|
/// `nat`
pub type Nat = @bigint.BigInt

///|
/// arith_base
fn step_1() -> Unit raise {
  arith_base_c.set(@arith_options.base().val)
}

///|
let arith_base_c : @lib.Cell[Int64] = @lib.Cell::new("arith_base")

///|
/// `Informal_nat.arith_base`
pub fn arith_base() -> Int64 {
  arith_base_c.get()
}

///|
/// `mk_nat`
pub fn mk_nat(x1 : @num.Num) -> @bigint.BigInt raise {
  let n = x1
  let result = @num.big_int_of_num(n)
  if (@num.sign_big_int(result) < 0L) {
    @num.zero_big_int
  } else {
    result
  }
}

///|
/// `mk_small_nat`
pub fn mk_small_nat(x2 : Int64) -> @bigint.BigInt raise {
  let n = x2
  if (n < 0L) {
    @num.zero_big_int
  } else {
    @num.big_int_of_int(n)
  }
}

///|
/// dest_nat
fn step_2() -> Unit raise {
  dest_nat_c.set(fn(x3 : @bigint.BigInt) -> @num.Num raise {
    @num.num_of_big_int(x3)
  })
}

///|
let dest_nat_c : @lib.Cell[(Nat) -> @num.Num raise] = @lib.Cell::new("dest_nat")

///|
/// `dest_nat`
pub fn dest_nat(x : Nat) -> @num.Num raise {
  (dest_nat_c.get())(x)
}

///|
/// eq_nat
fn step_3() -> Unit raise {
  eq_nat_c.set(fn(x4 : @bigint.BigInt) -> ((@bigint.BigInt) -> Bool raise) raise {
    fn(x5 : @bigint.BigInt) -> Bool raise {
      @num.eq_big_int(x4, x5)
    }
  })
}

///|
let eq_nat_c : @lib.Cell[(Nat) -> ((Nat) -> Bool raise) raise] = @lib.Cell::new("eq_nat")

///|
/// `eq_nat`
pub fn eq_nat(x : Nat) -> ((Nat) -> Bool raise) raise {
  (eq_nat_c.get())(x)
}

///|
/// suc_nat
fn step_4() -> Unit raise {
  suc_nat_c.set(fn(x6 : @bigint.BigInt) -> @bigint.BigInt raise {
    @num.succ_big_int(x6)
  })
}

///|
let suc_nat_c : @lib.Cell[(Nat) -> Nat raise] = @lib.Cell::new("suc_nat")

///|
/// `suc_nat`
pub fn suc_nat(x : Nat) -> Nat raise {
  (suc_nat_c.get())(x)
}

///|
/// `pre_nat`
pub fn pre_nat(x7 : @bigint.BigInt) -> @bigint.BigInt raise {
  let n = x7
  let result = @num.pred_big_int(n)
  if (@num.sign_big_int(result) < 0L) {
    @num.zero_big_int
  } else {
    result
  }
}

///|
/// `eq0_nat`
pub fn eq0_nat(x8 : @bigint.BigInt) -> Bool raise {
  let n = x8
  (@num.sign_big_int(n) == 0L)
}

///|
/// `gt0_nat`
pub fn gt0_nat(x9 : @bigint.BigInt) -> Bool raise {
  let n = x9
  (@num.sign_big_int(n) > 0L)
}

///|
/// lt_nat
fn step_5() -> Unit raise {
  lt_nat_c.set(fn(x10 : @bigint.BigInt) -> ((@bigint.BigInt) -> Bool raise) raise {
    fn(x11 : @bigint.BigInt) -> Bool raise {
      @num.lt_big_int(x10, x11)
    }
  })
}

///|
let lt_nat_c : @lib.Cell[(Nat) -> ((Nat) -> Bool raise) raise] = @lib.Cell::new("lt_nat")

///|
/// `lt_nat`
pub fn lt_nat(x : Nat) -> ((Nat) -> Bool raise) raise {
  (lt_nat_c.get())(x)
}

///|
/// le_nat
fn step_6() -> Unit raise {
  le_nat_c.set(fn(x12 : @bigint.BigInt) -> ((@bigint.BigInt) -> Bool raise) raise {
    fn(x13 : @bigint.BigInt) -> Bool raise {
      @num.le_big_int(x12, x13)
    }
  })
}

///|
let le_nat_c : @lib.Cell[(Nat) -> ((Nat) -> Bool raise) raise] = @lib.Cell::new("le_nat")

///|
/// `le_nat`
pub fn le_nat(x : Nat) -> ((Nat) -> Bool raise) raise {
  (le_nat_c.get())(x)
}

///|
/// add_nat
fn step_7() -> Unit raise {
  add_nat_c.set(fn(x14 : @bigint.BigInt) -> ((@bigint.BigInt) -> @bigint.BigInt raise) raise {
    fn(x15 : @bigint.BigInt) -> @bigint.BigInt raise {
      @num.add_big_int(x14, x15)
    }
  })
}

///|
let add_nat_c : @lib.Cell[(Nat) -> ((Nat) -> Nat raise) raise] = @lib.Cell::new("add_nat")

///|
/// `add_nat`
pub fn add_nat(x : Nat) -> ((Nat) -> Nat raise) raise {
  (add_nat_c.get())(x)
}

///|
/// `sub_nat`
pub fn sub_nat(x16 : @bigint.BigInt, x17 : @bigint.BigInt) -> @bigint.BigInt raise {
  let m = x16
  let n = x17
  let result = @num.sub_big_int(m, n)
  if (@num.sign_big_int(result) < 0L) {
    @num.zero_big_int
  } else {
    result
  }
}

///|
/// `sub_and_le_nat`
pub fn sub_and_le_nat(x18 : @bigint.BigInt, x19 : @bigint.BigInt) -> ((@bigint.BigInt, Bool)) raise {
  let m = x18
  let n = x19
  let result = @num.sub_big_int(m, n)
  if (@num.sign_big_int(result) >= 0L) {
    (result, true)
  } else {
    (@num.abs_big_int(result), false)
  }
}

///|
/// mul_nat
fn step_8() -> Unit raise {
  mul_nat_c.set(fn(x20 : @bigint.BigInt) -> ((@bigint.BigInt) -> @bigint.BigInt raise) raise {
    fn(x21 : @bigint.BigInt) -> @bigint.BigInt raise {
      @num.mult_big_int(x20, x21)
    }
  })
}

///|
let mul_nat_c : @lib.Cell[(Nat) -> ((Nat) -> Nat raise) raise] = @lib.Cell::new("mul_nat")

///|
/// `mul_nat`
pub fn mul_nat(x : Nat) -> ((Nat) -> Nat raise) raise {
  (mul_nat_c.get())(x)
}

///|
/// div_nat
fn step_9() -> Unit raise {
  div_nat_c.set(fn(x22 : @bigint.BigInt) -> ((@bigint.BigInt) -> @bigint.BigInt raise) raise {
    fn(x23 : @bigint.BigInt) -> @bigint.BigInt raise {
      @num.div_big_int(x22, x23)
    }
  })
}

///|
let div_nat_c : @lib.Cell[(Nat) -> ((Nat) -> Nat raise) raise] = @lib.Cell::new("div_nat")

///|
/// `div_nat`
pub fn div_nat(x : Nat) -> ((Nat) -> Nat raise) raise {
  (div_nat_c.get())(x)
}

///|
/// two_big_int
fn step_10() -> Unit raise {
  two_big_int_c.set(@num.big_int_of_int(2L))
}

///|
let two_big_int_c : @lib.Cell[@bigint.BigInt] = @lib.Cell::new("two_big_int")

///|
/// `two_big_int` (not in the signature of its module)
pub fn two_big_int() -> @bigint.BigInt {
  two_big_int_c.get()
}

///|
/// `even_nat`
pub fn even_nat(x24 : @bigint.BigInt) -> Bool raise {
  let n = x24
  (@num.sign_big_int(@num.mod_big_int(n, two_big_int())) == 0L)
}

///|
/// `odd_nat`
pub fn odd_nat(x25 : @bigint.BigInt) -> Bool raise {
  let n = x25
  (@num.sign_big_int(@num.mod_big_int(n, two_big_int())) > 0L)
}

///|
/// base_nat
fn step_11() -> Unit raise {
  base_nat_c.set(mk_small_nat(arith_base()))
}

///|
let base_nat_c : @lib.Cell[@bigint.BigInt] = @lib.Cell::new("base_nat")

///|
/// `base_nat` (not in the signature of its module)
pub fn base_nat() -> @bigint.BigInt {
  base_nat_c.get()
}

///|
/// normalize_nat
fn step_12() -> Unit raise {
  fn normalize(x26 : @bigint.BigInt, x27 : Int64) -> ((@bigint.BigInt, Int64)) raise {
    let n = x26
    let e = x27
    let (q, r) = @num.quomod_big_int(n, base_nat())
    if (@num.sign_big_int(r) > 0L) {
      (n, e)
    } else {
      normalize(q, (e + 1L))
    }
  }
  normalize_nat_c.set(fn(x28 : @bigint.BigInt) -> (@bigint.BigInt, Int64) raise {
    let n_1 = x28
    if (@num.sign_big_int(n_1) == 0L) {
      (n_1, 0L)
    } else {
      normalize(n_1, 0L)
    }
  })
}

///|
let normalize_nat_c : @lib.Cell[(Nat) -> (Nat, Int64) raise] = @lib.Cell::new("normalize_nat")

///|
/// `normalize_nat`
pub fn normalize_nat(x : Nat) -> ((Nat, Int64)) raise {
  (normalize_nat_c.get())(x)
}

///|
/// `denormalize_nat`
pub fn denormalize_nat(x29 : @bigint.BigInt, x30 : Int64) -> @bigint.BigInt raise {
  let (n, e) = (x29, x30)
  @num.mult_big_int(n, @num.power_int_positive_int(arith_base(), e))
}

///|
/// `lo_nat`
pub fn lo_nat(x31 : Int64) -> ((@bigint.BigInt) -> (@bigint.BigInt, Int64) raise) raise {
  let pp = x31
  let max = @num.power_int_positive_int(arith_base(), pp)
  fn lo(x33 : @bigint.BigInt, x34 : Int64) -> ((@bigint.BigInt, Int64)) raise {
    let m = x33
    let e = x34
    if @num.lt_big_int(m, max) {
      (m, e)
    } else {
      let q = @num.div_big_int(m, base_nat())
      lo(q, (e + 1L))
    }
  }
  fn(x35 : @bigint.BigInt) -> (@bigint.BigInt, Int64) raise {
    let m_1 = x35
    if (@num.sign_big_int(m_1) == 0L) {
      (m_1, 0L)
    } else {
      let (n1, e1) = lo(m_1, 0L)
      let (n, e2) = normalize_nat(n1)
      (n, (e1 + e2))
    }
  }
}

///|
/// `hi_nat`
pub fn hi_nat(x36 : Int64) -> ((@bigint.BigInt) -> (@bigint.BigInt, Int64) raise) raise {
  let pp = x36
  if (pp <= 0L) {
    raise Failure("hi_nat: pp <= 0")
  } else {
    let max = @num.power_int_positive_int(arith_base(), pp)
    fn hi(x38 : @bigint.BigInt, x39 : Int64) -> ((@bigint.BigInt, Int64)) raise {
      let m = x38
      let e = x39
      if @num.lt_big_int(m, max) {
        (m, e)
      } else {
        let (q, r) = @num.quomod_big_int(m, base_nat())
        if (@num.sign_big_int(r) == 0L) {
          hi(q, (e + 1L))
        } else {
          let t40 = (e + 1L)
          hi(@num.succ_big_int(q), t40)
        }
      }
    }
    fn(x41 : @bigint.BigInt) -> (@bigint.BigInt, Int64) raise {
      let m_1 = x41
      if (@num.sign_big_int(m_1) == 0L) {
        (m_1, 0L)
      } else {
        let (n1, e1) = hi(m_1, 0L)
        let (n, e2) = normalize_nat(n1)
        (n, (e1 + e2))
      }
    }
  }
}

///|
/// `hi_lt_nat`
pub fn hi_lt_nat(x42 : Int64, x43 : @bigint.BigInt) -> ((@bigint.BigInt, Int64)) raise {
  let pp = x42
  let m = x43
  let t44 = @num.succ_big_int(m)
  hi_nat(pp)(t44)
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
}
