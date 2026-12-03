// Translated from upstream Formal_ineqs/arith_options.hl; edit this file directly.

///|
/// base
fn step_1() -> Unit {
  base_c.set(Ref::{ val: 200L })
}

///|
let base_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("base")

///|
/// `Arith_options.base`
pub fn base() -> Ref[Int64] {
  base_c.get()
}

///|
/// cached
fn step_2() -> Unit {
  cached_c.set(Ref::{ val: true })
}

///|
let cached_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("cached")

///|
/// `Arith_options.cached`
pub fn cached() -> Ref[Bool] {
  cached_c.get()
}

///|
/// init_cache_size
fn step_3() -> Unit {
  init_cache_size_c.set(Ref::{ val: 10000L })
}

///|
let init_cache_size_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("init_cache_size")

///|
/// `Arith_options.init_cache_size`
pub fn init_cache_size() -> Ref[Int64] {
  init_cache_size_c.get()
}

///|
/// max_cache_size
fn step_4() -> Unit {
  max_cache_size_c.set(Ref::{ val: 20000L })
}

///|
let max_cache_size_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("max_cache_size")

///|
/// `Arith_options.max_cache_size`
pub fn max_cache_size() -> Ref[Int64] {
  max_cache_size_c.get()
}

///|
/// min_exp
fn step_5() -> Unit {
  min_exp_c.set(Ref::{ val: 50L })
}

///|
let min_exp_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("min_exp")

///|
/// `Arith_options.min_exp`
pub fn min_exp() -> Ref[Int64] {
  min_exp_c.get()
}

///|
/// float_cached
fn step_6() -> Unit {
  float_cached_c.set(Ref::{ val: true })
}

///|
let float_cached_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("float_cached")

///|
/// `Arith_options.float_cached`
pub fn float_cached() -> Ref[Bool] {
  float_cached_c.get()
}

///|
/// float_log
fn step_7() -> Unit {
  float_log_c.set(Ref::{ val: false })
}

///|
let float_log_c : @lib.Cell[Ref[Bool]] = @lib.Cell::new("float_log")

///|
/// `Arith_options.float_log`
pub fn float_log() -> Ref[Bool] {
  float_log_c.get()
}

///|
fn load_steps() -> Unit {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
}
