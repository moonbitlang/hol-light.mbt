// Translated from upstream Formal_ineqs/arith/arith_nat.hl; edit this file directly.

///|
/// mk_small_numeral_array
fn step_1() -> Unit {
  mk_small_numeral_array_c.set(@arith_num.mk_small_numeral_array)
}

///|
let mk_small_numeral_array_c : @lib.Cell[(Int64) -> @kernel.Term raise] = @lib.Cell::new("mk_small_numeral_array")

///|
/// `mk_small_numeral_array`
pub fn mk_small_numeral_array(x : Int64) -> @kernel.Term raise {
  (mk_small_numeral_array_c.get())(x)
}

///|
/// mk_numeral_array
fn step_2() -> Unit {
  mk_numeral_array_c.set(@arith_num.mk_numeral_array)
}

///|
let mk_numeral_array_c : @lib.Cell[(@num.Num) -> @kernel.Term raise] = @lib.Cell::new("mk_numeral_array")

///|
/// `mk_numeral_array`
pub fn mk_numeral_array(x : @num.Num) -> @kernel.Term raise {
  (mk_numeral_array_c.get())(x)
}

///|
/// NUMERAL_TO_NUM_CONV
fn step_3() -> Unit {
  numeral_to_num_conv_c.set(@arith_num.numeral_to_num_conv)
}

///|
let numeral_to_num_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUMERAL_TO_NUM_CONV")

///|
/// `NUMERAL_TO_NUM_CONV`
pub fn numeral_to_num_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (numeral_to_num_conv_c.get())(x)
}

///|
/// NUM_TO_NUMERAL_CONV
fn step_4() -> Unit {
  num_to_numeral_conv_c.set(@arith_num.num_to_numeral_conv)
}

///|
let num_to_numeral_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_TO_NUMERAL_CONV")

///|
/// `NUM_TO_NUMERAL_CONV`
pub fn num_to_numeral_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_to_numeral_conv_c.get())(x)
}

///|
/// raw_dest_hash
fn step_5() -> Unit {
  raw_dest_hash_c.set(@arith_num.raw_dest_hash)
}

///|
let raw_dest_hash_c : @lib.Cell[(@kernel.Term) -> @num.Num raise] = @lib.Cell::new("raw_dest_hash")

///|
/// `raw_dest_hash`
pub fn raw_dest_hash(x : @kernel.Term) -> @num.Num raise {
  (raw_dest_hash_c.get())(x)
}

///|
/// raw_suc_conv_hash
fn step_6() -> Unit {
  raw_suc_conv_hash_c.set(if @arith_options.cached().val {
    @arith_cache.raw_suc_conv_hash
  } else {
    @arith_num.raw_suc_conv_hash
  })
}

///|
let raw_suc_conv_hash_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_suc_conv_hash")

///|
/// `raw_suc_conv_hash`
pub fn raw_suc_conv_hash(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_suc_conv_hash_c.get())(x)
}

///|
/// NUM_SUC_HASH_CONV
fn step_7() -> Unit {
  num_suc_hash_conv_c.set(@arith_num.num_suc_hash_conv)
}

///|
let num_suc_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_SUC_HASH_CONV")

///|
/// `NUM_SUC_HASH_CONV`
pub fn num_suc_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_suc_hash_conv_c.get())(x)
}

///|
/// raw_eq0_hash_conv
fn step_8() -> Unit {
  raw_eq0_hash_conv_c.set(if @arith_options.cached().val {
    @arith_cache.raw_eq0_hash_conv
  } else {
    @arith_num.raw_eq0_hash_conv
  })
}

///|
let raw_eq0_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_eq0_hash_conv")

///|
/// `raw_eq0_hash_conv`
pub fn raw_eq0_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_eq0_hash_conv_c.get())(x)
}

///|
/// NUM_EQ0_HASH_CONV
fn step_9() -> Unit {
  num_eq0_hash_conv_c.set(@arith_num.num_eq0_hash_conv)
}

///|
let num_eq0_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_EQ0_HASH_CONV")

///|
/// `NUM_EQ0_HASH_CONV`
pub fn num_eq0_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_eq0_hash_conv_c.get())(x)
}

///|
/// raw_pre_hash_conv
fn step_10() -> Unit {
  raw_pre_hash_conv_c.set(if @arith_options.cached().val {
    @arith_cache.raw_pre_hash_conv
  } else {
    @arith_num.raw_pre_hash_conv
  })
}

///|
let raw_pre_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_pre_hash_conv")

///|
/// `raw_pre_hash_conv`
pub fn raw_pre_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_pre_hash_conv_c.get())(x)
}

///|
/// NUM_PRE_HASH_CONV
fn step_11() -> Unit {
  num_pre_hash_conv_c.set(@arith_num.num_pre_hash_conv)
}

///|
let num_pre_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_PRE_HASH_CONV")

///|
/// `NUM_PRE_HASH_CONV`
pub fn num_pre_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_pre_hash_conv_c.get())(x)
}

///|
/// raw_gt0_hash_conv
fn step_12() -> Unit {
  raw_gt0_hash_conv_c.set(if @arith_options.cached().val {
    @arith_cache.raw_gt0_hash_conv
  } else {
    @arith_num.raw_gt0_hash_conv
  })
}

///|
let raw_gt0_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_gt0_hash_conv")

///|
/// `raw_gt0_hash_conv`
pub fn raw_gt0_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_gt0_hash_conv_c.get())(x)
}

///|
/// NUM_GT0_HASH_CONV
fn step_13() -> Unit {
  num_gt0_hash_conv_c.set(@arith_num.num_gt0_hash_conv)
}

///|
let num_gt0_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_GT0_HASH_CONV")

///|
/// `NUM_GT0_HASH_CONV`
pub fn num_gt0_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_gt0_hash_conv_c.get())(x)
}

///|
/// raw_eq_hash_conv
fn step_14() -> Unit {
  raw_eq_hash_conv_c.set(@arith_num.raw_eq_hash_conv)
}

///|
let raw_eq_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_eq_hash_conv")

///|
/// `raw_eq_hash_conv`
pub fn raw_eq_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_eq_hash_conv_c.get())(x)
}

///|
/// NUM_EQ_HASH_CONV
fn step_15() -> Unit {
  num_eq_hash_conv_c.set(@arith_num.num_eq_hash_conv)
}

///|
let num_eq_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_EQ_HASH_CONV")

///|
/// `NUM_EQ_HASH_CONV`
pub fn num_eq_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_eq_hash_conv_c.get())(x)
}

///|
/// raw_lt_hash_conv
fn step_16() -> Unit {
  raw_lt_hash_conv_c.set(if @arith_options.cached().val {
    @arith_cache.raw_lt_hash_conv
  } else {
    @arith_num.raw_lt_hash_conv
  })
}

///|
let raw_lt_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_lt_hash_conv")

///|
/// `raw_lt_hash_conv`
pub fn raw_lt_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_lt_hash_conv_c.get())(x)
}

///|
/// raw_le_hash_conv
fn step_17() -> Unit {
  raw_le_hash_conv_c.set(if @arith_options.cached().val {
    @arith_cache.raw_le_hash_conv
  } else {
    @arith_num.raw_le_hash_conv
  })
}

///|
let raw_le_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_le_hash_conv")

///|
/// `raw_le_hash_conv`
pub fn raw_le_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_le_hash_conv_c.get())(x)
}

///|
/// NUM_LT_HASH_CONV
fn step_18() -> Unit {
  num_lt_hash_conv_c.set(@arith_num.num_lt_hash_conv)
}

///|
let num_lt_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_LT_HASH_CONV")

///|
/// `NUM_LT_HASH_CONV`
pub fn num_lt_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_lt_hash_conv_c.get())(x)
}

///|
/// NUM_LE_HASH_CONV
fn step_19() -> Unit {
  num_le_hash_conv_c.set(@arith_num.num_le_hash_conv)
}

///|
let num_le_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_LE_HASH_CONV")

///|
/// `NUM_LE_HASH_CONV`
pub fn num_le_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_le_hash_conv_c.get())(x)
}

///|
/// raw_add_conv_hash
fn step_20() -> Unit {
  raw_add_conv_hash_c.set(if @arith_options.cached().val {
    @arith_cache.raw_add_conv_hash
  } else {
    @arith_num.raw_add_conv_hash
  })
}

///|
let raw_add_conv_hash_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_add_conv_hash")

///|
/// `raw_add_conv_hash`
pub fn raw_add_conv_hash(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_add_conv_hash_c.get())(x)
}

///|
/// NUM_ADD_HASH_CONV
fn step_21() -> Unit {
  num_add_hash_conv_c.set(@arith_num.num_add_hash_conv)
}

///|
let num_add_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_ADD_HASH_CONV")

///|
/// `NUM_ADD_HASH_CONV`
pub fn num_add_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_add_hash_conv_c.get())(x)
}

///|
/// raw_sub_hash_conv
fn step_22() -> Unit {
  raw_sub_hash_conv_c.set(if @arith_options.cached().val {
    @arith_cache.raw_sub_hash_conv
  } else {
    @arith_num.raw_sub_hash_conv
  })
}

///|
let raw_sub_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_sub_hash_conv")

///|
/// `raw_sub_hash_conv`
pub fn raw_sub_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_sub_hash_conv_c.get())(x)
}

///|
/// raw_sub_and_le_hash_conv
fn step_23() -> Unit {
  raw_sub_and_le_hash_conv_c.set(if @arith_options.cached().val {
    fn(x1 : @kernel.Term) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise) {
      fn(x2 : @kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise {
        @arith_cache.raw_sub_and_le_hash_conv(x1, x2)
      }
    }
  } else {
    fn(x3 : @kernel.Term) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise) {
      fn(x4 : @kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise {
        @arith_num.raw_sub_and_le_hash_conv(x3, x4)
      }
    }
  })
}

///|
let raw_sub_and_le_hash_conv_c : @lib.Cell[(@kernel.Term) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise) raise] = @lib.Cell::new("raw_sub_and_le_hash_conv")

///|
/// `raw_sub_and_le_hash_conv`
pub fn raw_sub_and_le_hash_conv(x : @kernel.Term) -> ((@kernel.Term) -> (@kernel.Thm, @kernel.Thm) raise) raise {
  (raw_sub_and_le_hash_conv_c.get())(x)
}

///|
/// NUM_SUB_HASH_CONV
fn step_24() -> Unit {
  num_sub_hash_conv_c.set(@arith_num.num_sub_hash_conv)
}

///|
let num_sub_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_SUB_HASH_CONV")

///|
/// `NUM_SUB_HASH_CONV`
pub fn num_sub_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_sub_hash_conv_c.get())(x)
}

///|
/// raw_mul_conv_hash
fn step_25() -> Unit {
  raw_mul_conv_hash_c.set(if @arith_options.cached().val {
    @arith_cache.raw_mul_conv_hash
  } else {
    @arith_num.raw_mul_conv_hash
  })
}

///|
let raw_mul_conv_hash_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_mul_conv_hash")

///|
/// `raw_mul_conv_hash`
pub fn raw_mul_conv_hash(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_mul_conv_hash_c.get())(x)
}

///|
/// NUM_MULT_HASH_CONV
fn step_26() -> Unit {
  num_mult_hash_conv_c.set(@arith_num.num_mult_hash_conv)
}

///|
let num_mult_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_MULT_HASH_CONV")

///|
/// `NUM_MULT_HASH_CONV`
pub fn num_mult_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_mult_hash_conv_c.get())(x)
}

///|
/// raw_div_hash_conv
fn step_27() -> Unit {
  raw_div_hash_conv_c.set(if @arith_options.cached().val {
    @arith_cache.raw_div_hash_conv
  } else {
    @arith_num.raw_div_hash_conv
  })
}

///|
let raw_div_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_div_hash_conv")

///|
/// `raw_div_hash_conv`
pub fn raw_div_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_div_hash_conv_c.get())(x)
}

///|
/// NUM_DIV_HASH_CONV
fn step_28() -> Unit {
  num_div_hash_conv_c.set(@arith_num.num_div_hash_conv)
}

///|
let num_div_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_DIV_HASH_CONV")

///|
/// `NUM_DIV_HASH_CONV`
pub fn num_div_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_div_hash_conv_c.get())(x)
}

///|
/// raw_even_hash_conv
fn step_29() -> Unit {
  raw_even_hash_conv_c.set(if @arith_options.cached().val {
    @arith_cache.raw_even_hash_conv
  } else {
    @arith_num.raw_even_hash_conv
  })
}

///|
let raw_even_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_even_hash_conv")

///|
/// `raw_even_hash_conv`
pub fn raw_even_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_even_hash_conv_c.get())(x)
}

///|
/// raw_odd_hash_conv
fn step_30() -> Unit {
  raw_odd_hash_conv_c.set(if @arith_options.cached().val {
    @arith_cache.raw_odd_hash_conv
  } else {
    @arith_num.raw_odd_hash_conv
  })
}

///|
let raw_odd_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("raw_odd_hash_conv")

///|
/// `raw_odd_hash_conv`
pub fn raw_odd_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (raw_odd_hash_conv_c.get())(x)
}

///|
/// NUM_EVEN_HASH_CONV
fn step_31() -> Unit {
  num_even_hash_conv_c.set(@arith_num.num_even_hash_conv)
}

///|
let num_even_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_EVEN_HASH_CONV")

///|
/// `NUM_EVEN_HASH_CONV`
pub fn num_even_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_even_hash_conv_c.get())(x)
}

///|
/// NUM_ODD_HASH_CONV
fn step_32() -> Unit {
  num_odd_hash_conv_c.set(@arith_num.num_odd_hash_conv)
}

///|
let num_odd_hash_conv_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("NUM_ODD_HASH_CONV")

///|
/// `NUM_ODD_HASH_CONV`
pub fn num_odd_hash_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (num_odd_hash_conv_c.get())(x)
}

///|
/// NUMERALS_TO_NUM
fn step_33() -> Unit raise {
  let t5 = @equal.depth_conv(numeral_to_num_conv)
  let t7 = @simp.pure_rewrite_rule(@list.List([@arith_num.thm("NUM_THM")]))
  numerals_to_num_c.set(fn(x8 : @kernel.Thm) -> @kernel.Thm raise {
    t7(((x6 : @kernel.Thm) => @equal.conv_rule(t5, x6))(x8))
  })
}

///|
let numerals_to_num_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("NUMERALS_TO_NUM")

///|
/// `NUMERALS_TO_NUM`
pub fn numerals_to_num(x : @kernel.Thm) -> @kernel.Thm raise {
  (numerals_to_num_c.get())(x)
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
  step_20()
  step_21()
  step_22()
  step_23()
  step_24()
  step_25()
  step_26()
  step_27()
  step_28()
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
}
