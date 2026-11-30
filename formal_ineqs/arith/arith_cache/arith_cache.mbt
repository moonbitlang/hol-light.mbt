// Translated from upstream Formal_ineqs/arith/arith_cache.hl; edit this file directly.

///|
/// cache_size
fn step_1() -> Unit raise {
  cache_size_c.set(if @arith_options.cached().val {
    @arith_options.init_cache_size().val
  } else {
    1L
  })
}

///|
let cache_size_c : @lib.Cell[Int64] = @lib.Cell::new("cache_size")

///|
/// `Arith_cache.cache_size`
pub fn cache_size() -> Int64 {
  cache_size_c.get()
}

///|
/// `my_add`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] my_add(x1 : @lib.OHashtbl[TA, TB], x2 : TA, x3 : TB) -> Unit raise {
  let h = x1
  let key = x2
  let v = x3
  let t4 = @arith_options.max_cache_size().val
  if (Int::to_int64(@lib.hashtbl_length(h)) >= t4) {
    @lib.hashtbl_clear(h)
  } else {
    ()
  }
  @lib.hashtbl_add(h, key, v)
}

///|
/// le_table
fn step_2() -> Unit raise {
  le_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let le_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("le_table")

///|
/// `Arith_cache.le_table`
pub fn le_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  le_table_c.get()
}

///|
/// add_table
fn step_3() -> Unit raise {
  add_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let add_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("add_table")

///|
/// `Arith_cache.add_table`
pub fn add_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  add_table_c.get()
}

///|
/// sub_table
fn step_4() -> Unit raise {
  sub_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let sub_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("sub_table")

///|
/// `Arith_cache.sub_table`
pub fn sub_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  sub_table_c.get()
}

///|
/// sub_le_table
fn step_5() -> Unit raise {
  sub_le_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let sub_le_table_c : @lib.Cell[@lib.OHashtbl[String, (@kernel.Thm, @kernel.Thm)]] = @lib.Cell::new("sub_le_table")

///|
/// `Arith_cache.sub_le_table`
pub fn sub_le_table() -> @lib.OHashtbl[String, (@kernel.Thm, @kernel.Thm)] {
  sub_le_table_c.get()
}

///|
/// mul_table
fn step_6() -> Unit raise {
  mul_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let mul_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("mul_table")

///|
/// `Arith_cache.mul_table`
pub fn mul_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  mul_table_c.get()
}

///|
/// div_table
fn step_7() -> Unit raise {
  div_table_c.set(@lib.hashtbl_create(@lib.int64_to_int(cache_size())))
}

///|
let div_table_c : @lib.Cell[@lib.OHashtbl[String, @kernel.Thm]] = @lib.Cell::new("div_table")

///|
/// `Arith_cache.div_table`
pub fn div_table() -> @lib.OHashtbl[String, @kernel.Thm] {
  div_table_c.get()
}

///|
/// suc_counter
fn step_8() -> Unit raise {
  suc_counter_c.set(Ref::{ val: 0L })
}

///|
let suc_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("suc_counter")

///|
/// `Arith_cache.suc_counter`
pub fn suc_counter() -> Ref[Int64] {
  suc_counter_c.get()
}

///|
/// eq0_counter
fn step_9() -> Unit raise {
  eq0_counter_c.set(Ref::{ val: 0L })
}

///|
let eq0_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("eq0_counter")

///|
/// `Arith_cache.eq0_counter`
pub fn eq0_counter() -> Ref[Int64] {
  eq0_counter_c.get()
}

///|
/// pre_counter
fn step_10() -> Unit raise {
  pre_counter_c.set(Ref::{ val: 0L })
}

///|
let pre_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("pre_counter")

///|
/// `Arith_cache.pre_counter`
pub fn pre_counter() -> Ref[Int64] {
  pre_counter_c.get()
}

///|
/// gt0_counter
fn step_11() -> Unit raise {
  gt0_counter_c.set(Ref::{ val: 0L })
}

///|
let gt0_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("gt0_counter")

///|
/// `Arith_cache.gt0_counter`
pub fn gt0_counter() -> Ref[Int64] {
  gt0_counter_c.get()
}

///|
/// lt_counter
fn step_12() -> Unit raise {
  lt_counter_c.set(Ref::{ val: 0L })
}

///|
let lt_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("lt_counter")

///|
/// `Arith_cache.lt_counter`
pub fn lt_counter() -> Ref[Int64] {
  lt_counter_c.get()
}

///|
/// le_counter
fn step_13() -> Unit raise {
  le_counter_c.set(Ref::{ val: 0L })
}

///|
let le_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("le_counter")

///|
/// `Arith_cache.le_counter`
pub fn le_counter() -> Ref[Int64] {
  le_counter_c.get()
}

///|
/// add_counter
fn step_14() -> Unit raise {
  add_counter_c.set(Ref::{ val: 0L })
}

///|
let add_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("add_counter")

///|
/// `Arith_cache.add_counter`
pub fn add_counter() -> Ref[Int64] {
  add_counter_c.get()
}

///|
/// sub_counter
fn step_15() -> Unit raise {
  sub_counter_c.set(Ref::{ val: 0L })
}

///|
let sub_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("sub_counter")

///|
/// `Arith_cache.sub_counter`
pub fn sub_counter() -> Ref[Int64] {
  sub_counter_c.get()
}

///|
/// sub_le_counter
fn step_16() -> Unit raise {
  sub_le_counter_c.set(Ref::{ val: 0L })
}

///|
let sub_le_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("sub_le_counter")

///|
/// `Arith_cache.sub_le_counter`
pub fn sub_le_counter() -> Ref[Int64] {
  sub_le_counter_c.get()
}

///|
/// mul_counter
fn step_17() -> Unit raise {
  mul_counter_c.set(Ref::{ val: 0L })
}

///|
let mul_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("mul_counter")

///|
/// `Arith_cache.mul_counter`
pub fn mul_counter() -> Ref[Int64] {
  mul_counter_c.get()
}

///|
/// div_counter
fn step_18() -> Unit raise {
  div_counter_c.set(Ref::{ val: 0L })
}

///|
let div_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("div_counter")

///|
/// `Arith_cache.div_counter`
pub fn div_counter() -> Ref[Int64] {
  div_counter_c.get()
}

///|
/// even_counter
fn step_19() -> Unit raise {
  even_counter_c.set(Ref::{ val: 0L })
}

///|
let even_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("even_counter")

///|
/// `Arith_cache.even_counter`
pub fn even_counter() -> Ref[Int64] {
  even_counter_c.get()
}

///|
/// odd_counter
fn step_20() -> Unit raise {
  odd_counter_c.set(Ref::{ val: 0L })
}

///|
let odd_counter_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("odd_counter")

///|
/// `Arith_cache.odd_counter`
pub fn odd_counter() -> Ref[Int64] {
  odd_counter_c.get()
}

///|
/// `reset_cache`
pub fn reset_cache(x5 : Unit) -> Unit raise {
  let _ = x5
  @lib.hashtbl_clear(le_table())
  @lib.hashtbl_clear(add_table())
  @lib.hashtbl_clear(sub_table())
  @lib.hashtbl_clear(sub_le_table())
  @lib.hashtbl_clear(mul_table())
  @lib.hashtbl_clear(div_table())
}

///|
/// `reset_stat`
pub fn reset_stat(x6 : Unit) -> Unit raise {
  let _ = x6
  {
    suc_counter().val = 0L
    ()
  }
  {
    eq0_counter().val = 0L
    ()
  }
  {
    pre_counter().val = 0L
    ()
  }
  {
    gt0_counter().val = 0L
    ()
  }
  {
    lt_counter().val = 0L
    ()
  }
  {
    le_counter().val = 0L
    ()
  }
  {
    add_counter().val = 0L
    ()
  }
  {
    sub_counter().val = 0L
    ()
  }
  {
    sub_le_counter().val = 0L
    ()
  }
  {
    mul_counter().val = 0L
    ()
  }
  {
    div_counter().val = 0L
    ()
  }
  {
    even_counter().val = 0L
    ()
  }
  {
    odd_counter().val = 0L
    ()
  }
}

///|
/// `print_stat`
pub fn print_stat(x7 : Unit) -> Unit raise {
  let _ = x7
  let t8 = pre_counter().val
  let suc_pre_str = (((("suc = " + Int64::to_string(suc_counter().val)) + "\npre = ") + Int64::to_string(t8)) + "\n")
  let t9 = gt0_counter().val
  let cmp0_str = (((("eq0 = " + Int64::to_string(eq0_counter().val)) + "\ngt0 = ") + Int64::to_string(t9)) + "\n")
  let lt_str = (("lt = " + Int64::to_string(lt_counter().val)) + "\n")
  let t10 = odd_counter().val
  let even_odd_str = (((("even = " + Int64::to_string(even_counter().val)) + "\nodd = ") + Int64::to_string(t10)) + "\n")
  let t11 = Int::to_int64(@lib.hashtbl_length(le_table()))
  let le_str = (((("le = " + Int64::to_string(le_counter().val)) + " (le_hash = ") + Int64::to_string(t11)) + ")\n")
  let t12 = Int::to_int64(@lib.hashtbl_length(add_table()))
  let add_str = (((("add = " + Int64::to_string(add_counter().val)) + " (add_hash = ") + Int64::to_string(t12)) + ")\n")
  let t13 = Int::to_int64(@lib.hashtbl_length(sub_table()))
  let sub_str = (((("sub = " + Int64::to_string(sub_counter().val)) + " (sub_hash = ") + Int64::to_string(t13)) + ")\n")
  let t14 = Int::to_int64(@lib.hashtbl_length(sub_le_table()))
  let sub_le_str = (((("sub_le = " + Int64::to_string(sub_le_counter().val)) + " (sub_le_hash = ") + Int64::to_string(t14)) + ")\n")
  let t15 = Int::to_int64(@lib.hashtbl_length(mul_table()))
  let mul_str = (((("mul = " + Int64::to_string(mul_counter().val)) + " (mul_hash = ") + Int64::to_string(t15)) + ")\n")
  let t16 = Int::to_int64(@lib.hashtbl_length(div_table()))
  let div_str = (((("div = " + Int64::to_string(div_counter().val)) + " (div_hash = ") + Int64::to_string(t16)) + ")\n")
  @pp.std_formatter.print_string((suc_pre_str + (cmp0_str + (lt_str + (even_odd_str + (le_str + (add_str + (sub_str + (sub_le_str + (mul_str + div_str))))))))))
}

///|
/// `num_tm_hash`
pub fn num_tm_hash(x17 : @kernel.Term) -> String raise {
  let tm = x17
  if @kernel.is_comb(tm) {
    let (b_tm, n_tm) = @kernel.dest_comb(tm)
    let str = (fn(x18 : (String, @kernel.HolType)) -> String raise {
      x18.0
    })(@kernel.dest_const(b_tm))
    (str + num_tm_hash(n_tm))
  } else {
    ""
  }
}

///|
/// `op_tm_hash`
pub fn op_tm_hash(x19 : @kernel.Term) -> String raise {
  let tm = x19
  let (lhs, tm2) = @kernel.dest_comb(tm)
  let tm1 = @kernel.rand(lhs)
  let t20 = ("x" + num_tm_hash(tm2))
  (num_tm_hash(tm1) + t20)
}

///|
/// `tm1_tm2_hash`
pub fn tm1_tm2_hash(x21 : @kernel.Term, x22 : @kernel.Term) -> String raise {
  let tm1 = x21
  let tm2 = x22
  let t23 = ("x" + num_tm_hash(tm2))
  (num_tm_hash(tm1) + t23)
}

///|
/// `raw_suc_conv_hash`
pub fn raw_suc_conv_hash(x24 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x24
  let _ = {
    suc_counter().val = (suc_counter().val) + 1L
    ()
  }
  @arith_num.raw_suc_conv_hash(tm)
}

///|
/// `raw_eq0_hash_conv`
pub fn raw_eq0_hash_conv(x25 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x25
  let _ = {
    eq0_counter().val = (eq0_counter().val) + 1L
    ()
  }
  @arith_num.raw_eq0_hash_conv(tm)
}

///|
/// `raw_pre_hash_conv`
pub fn raw_pre_hash_conv(x26 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x26
  let _ = {
    pre_counter().val = (pre_counter().val) + 1L
    ()
  }
  @arith_num.raw_pre_hash_conv(tm)
}

///|
/// `raw_gt0_hash_conv`
pub fn raw_gt0_hash_conv(x27 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x27
  let _ = {
    gt0_counter().val = (gt0_counter().val) + 1L
    ()
  }
  @arith_num.raw_gt0_hash_conv(tm)
}

///|
/// `raw_lt_hash_conv`
pub fn raw_lt_hash_conv(x28 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x28
  let _ = {
    lt_counter().val = (lt_counter().val) + 1L
    ()
  }
  @arith_num.raw_lt_hash_conv(tm)
}

///|
/// `raw_le_hash_conv`
pub fn raw_le_hash_conv(x29 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x29
  let _ = {
    le_counter().val = (le_counter().val) + 1L
    ()
  }
  let hash = op_tm_hash(tm)
  try {
    @lib.hashtbl_find(le_table(), hash)
  } catch {
    @lib.NotFound => {
      let result = @arith_num.raw_le_hash_conv(tm)
      let _ = my_add(le_table(), hash, result)
      result
    }
    e => raise e
  }
}

///|
/// `raw_add_conv_hash`
pub fn raw_add_conv_hash(x30 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x30
  let _ = {
    add_counter().val = (add_counter().val) + 1L
    ()
  }
  let hash = op_tm_hash(tm)
  try {
    @lib.hashtbl_find(add_table(), hash)
  } catch {
    @lib.NotFound => {
      let result = @arith_num.raw_add_conv_hash(tm)
      let _ = my_add(add_table(), hash, result)
      result
    }
    e => raise e
  }
}

///|
/// `raw_sub_hash_conv`
pub fn raw_sub_hash_conv(x31 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x31
  let _ = {
    sub_counter().val = (sub_counter().val) + 1L
    ()
  }
  let hash = op_tm_hash(tm)
  try {
    @lib.hashtbl_find(sub_table(), hash)
  } catch {
    @lib.NotFound => {
      let result = @arith_num.raw_sub_hash_conv(tm)
      let _ = my_add(sub_table(), hash, result)
      result
    }
    e => raise e
  }
}

///|
/// `raw_sub_and_le_hash_conv`
pub fn raw_sub_and_le_hash_conv(x32 : @kernel.Term, x33 : @kernel.Term) -> ((@kernel.Thm, @kernel.Thm)) raise {
  let tm1 = x32
  let tm2 = x33
  let _ = {
    sub_le_counter().val = (sub_le_counter().val) + 1L
    ()
  }
  let hash = tm1_tm2_hash(tm1, tm2)
  try {
    @lib.hashtbl_find(sub_le_table(), hash)
  } catch {
    @lib.NotFound => {
      let result = @arith_num.raw_sub_and_le_hash_conv(tm1, tm2)
      let _ = my_add(sub_le_table(), hash, result)
      result
    }
    e => raise e
  }
}

///|
/// `raw_mul_conv_hash`
pub fn raw_mul_conv_hash(x34 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x34
  let _ = {
    mul_counter().val = (mul_counter().val) + 1L
    ()
  }
  let hash = op_tm_hash(tm)
  try {
    @lib.hashtbl_find(mul_table(), hash)
  } catch {
    @lib.NotFound => {
      let result = @arith_num.raw_mul_conv_hash(tm)
      let _ = my_add(mul_table(), hash, result)
      result
    }
    e => raise e
  }
}

///|
/// `raw_div_hash_conv`
pub fn raw_div_hash_conv(x35 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x35
  let _ = {
    div_counter().val = (div_counter().val) + 1L
    ()
  }
  let hash = op_tm_hash(tm)
  try {
    @lib.hashtbl_find(div_table(), hash)
  } catch {
    @lib.NotFound => {
      let result = @arith_num.raw_div_hash_conv(tm)
      let _ = my_add(div_table(), hash, result)
      result
    }
    e => raise e
  }
}

///|
/// `raw_even_hash_conv`
pub fn raw_even_hash_conv(x36 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x36
  let _ = {
    even_counter().val = (even_counter().val) + 1L
    ()
  }
  @arith_num.raw_even_hash_conv(tm)
}

///|
/// `raw_odd_hash_conv`
pub fn raw_odd_hash_conv(x37 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x37
  let _ = {
    odd_counter().val = (odd_counter().val) + 1L
    ()
  }
  @arith_num.raw_odd_hash_conv(tm)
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
}
