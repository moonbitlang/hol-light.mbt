// Translated from upstream Rqe/timers.ml; edit this file directly.

///|
/// testform_timer
fn step_1() -> Unit {
  testform_timer_c.set(Ref::{ val: 0.0 })
}

///|
let testform_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("testform_timer")

///|
/// `testform_timer`
pub fn testform_timer() -> Ref[Double] {
  testform_timer_c.get()
}

///|
/// combine_testforms_timer
fn step_2() -> Unit {
  combine_testforms_timer_c.set(Ref::{ val: 0.0 })
}

///|
let combine_testforms_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("combine_testforms_timer")

///|
/// `combine_testforms_timer`
pub fn combine_testforms_timer() -> Ref[Double] {
  combine_testforms_timer_c.get()
}

///|
/// condense_timer
fn step_3() -> Unit {
  condense_timer_c.set(Ref::{ val: 0.0 })
}

///|
let condense_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("condense_timer")

///|
/// `condense_timer`
pub fn condense_timer() -> Ref[Double] {
  condense_timer_c.get()
}

///|
/// inferisign_timer
fn step_4() -> Unit {
  inferisign_timer_c.set(Ref::{ val: 0.0 })
}

///|
let inferisign_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("inferisign_timer")

///|
/// `inferisign_timer`
pub fn inferisign_timer() -> Ref[Double] {
  inferisign_timer_c.get()
}

///|
/// matinsert_timer
fn step_5() -> Unit {
  matinsert_timer_c.set(Ref::{ val: 0.0 })
}

///|
let matinsert_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("matinsert_timer")

///|
/// `matinsert_timer`
pub fn matinsert_timer() -> Ref[Double] {
  matinsert_timer_c.get()
}

///|
/// inferpsign_timer
fn step_6() -> Unit {
  inferpsign_timer_c.set(Ref::{ val: 0.0 })
}

///|
let inferpsign_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("inferpsign_timer")

///|
/// `inferpsign_timer`
pub fn inferpsign_timer() -> Ref[Double] {
  inferpsign_timer_c.get()
}

///|
/// remove_column1_timer
fn step_7() -> Unit {
  remove_column1_timer_c.set(Ref::{ val: 0.0 })
}

///|
let remove_column1_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("remove_column1_timer")

///|
/// `remove_column1_timer`
pub fn remove_column1_timer() -> Ref[Double] {
  remove_column1_timer_c.get()
}

///|
/// add_infinities_timer
fn step_8() -> Unit {
  add_infinities_timer_c.set(Ref::{ val: 0.0 })
}

///|
let add_infinities_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("add_infinities_timer")

///|
/// `add_infinities_timer`
pub fn add_infinities_timer() -> Ref[Double] {
  add_infinities_timer_c.get()
}

///|
/// remove_infinities_timer
fn step_9() -> Unit {
  remove_infinities_timer_c.set(Ref::{ val: 0.0 })
}

///|
let remove_infinities_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("remove_infinities_timer")

///|
/// `remove_infinities_timer`
pub fn remove_infinities_timer() -> Ref[Double] {
  remove_infinities_timer_c.get()
}

///|
/// pdivides_timer
fn step_10() -> Unit {
  pdivides_timer_c.set(Ref::{ val: 0.0 })
}

///|
let pdivides_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("pdivides_timer")

///|
/// `pdivides_timer`
pub fn pdivides_timer() -> Ref[Double] {
  pdivides_timer_c.get()
}

///|
/// duplicate_columns_timer
fn step_11() -> Unit {
  duplicate_columns_timer_c.set(Ref::{ val: 0.0 })
}

///|
let duplicate_columns_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("duplicate_columns_timer")

///|
/// `duplicate_columns_timer`
pub fn duplicate_columns_timer() -> Ref[Double] {
  duplicate_columns_timer_c.get()
}

///|
/// unmonicize_mat_timer
fn step_12() -> Unit {
  unmonicize_mat_timer_c.set(Ref::{ val: 0.0 })
}

///|
let unmonicize_mat_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("unmonicize_mat_timer")

///|
/// `unmonicize_mat_timer`
pub fn unmonicize_mat_timer() -> Ref[Double] {
  unmonicize_mat_timer_c.get()
}

///|
/// swap_head_col_timer
fn step_13() -> Unit {
  swap_head_col_timer_c.set(Ref::{ val: 0.0 })
}

///|
let swap_head_col_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("swap_head_col_timer")

///|
/// `swap_head_col_timer`
pub fn swap_head_col_timer() -> Ref[Double] {
  swap_head_col_timer_c.get()
}

///|
/// replace_pol_timer
fn step_14() -> Unit {
  replace_pol_timer_c.set(Ref::{ val: 0.0 })
}

///|
let replace_pol_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("replace_pol_timer")

///|
/// `replace_pol_timer`
pub fn replace_pol_timer() -> Ref[Double] {
  replace_pol_timer_c.get()
}

///|
/// unfactor_mat_timer
fn step_15() -> Unit {
  unfactor_mat_timer_c.set(Ref::{ val: 0.0 })
}

///|
let unfactor_mat_timer_c : @lib.Cell[Ref[Double]] = @lib.Cell::new("unfactor_mat_timer")

///|
/// `unfactor_mat_timer`
pub fn unfactor_mat_timer() -> Ref[Double] {
  unfactor_mat_timer_c.get()
}

///|
/// `reset_timers`
pub fn reset_timers(x1 : Unit) -> Unit {
  let _ = x1
  {
    testform_timer().val = 0.0
    ()
  }
  {
    combine_testforms_timer().val = 0.0
    ()
  }
  {
    condense_timer().val = 0.0
    ()
  }
  {
    inferisign_timer().val = 0.0
    ()
  }
  {
    matinsert_timer().val = 0.0
    ()
  }
  {
    inferpsign_timer().val = 0.0
    ()
  }
  {
    remove_column1_timer().val = 0.0
    ()
  }
  {
    add_infinities_timer().val = 0.0
    ()
  }
  {
    remove_infinities_timer().val = 0.0
    ()
  }
  {
    pdivides_timer().val = 0.0
    ()
  }
  {
    duplicate_columns_timer().val = 0.0
    ()
  }
  {
    unmonicize_mat_timer().val = 0.0
    ()
  }
  {
    swap_head_col_timer().val = 0.0
    ()
  }
  {
    replace_pol_timer().val = 0.0
    ()
  }
  {
    unfactor_mat_timer().val = 0.0
    ()
  }
}

///|
/// `print_timers`
pub fn print_timers(x2 : Unit) -> Unit {
  let _ = x2
  @pp.std_formatter.print_string("\n----------TIMERS---------\n\n")
  @pp.std_formatter.print_string("TESTFORM: ")
  @pp.std_formatter.print_string(@lib.string_of_float(testform_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("COMBINE_TESTFORMS: ")
  @pp.std_formatter.print_string(@lib.string_of_float(combine_testforms_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("CONDENSE: ")
  @pp.std_formatter.print_string(@lib.string_of_float(condense_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("INFERISIGN: ")
  @pp.std_formatter.print_string(@lib.string_of_float(inferisign_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("MATINSERT: ")
  @pp.std_formatter.print_string(@lib.string_of_float(matinsert_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("INFERPSIGN: ")
  @pp.std_formatter.print_string(@lib.string_of_float(inferpsign_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("REMOVE_COLUMN1: ")
  @pp.std_formatter.print_string(@lib.string_of_float(remove_column1_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("ADD_INFINITIES: ")
  @pp.std_formatter.print_string(@lib.string_of_float(add_infinities_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("REMOVE_INFINITIES: ")
  @pp.std_formatter.print_string(@lib.string_of_float(remove_infinities_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("PDIVIDES: ")
  @pp.std_formatter.print_string(@lib.string_of_float(pdivides_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("DUPLICATE_COLUMNS: ")
  @pp.std_formatter.print_string(@lib.string_of_float(duplicate_columns_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("UNMONICIZE_MAT: ")
  @pp.std_formatter.print_string(@lib.string_of_float(unmonicize_mat_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("SWAP_HEAD_COL: ")
  @pp.std_formatter.print_string(@lib.string_of_float(swap_head_col_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("REPLACE_POL: ")
  @pp.std_formatter.print_string(@lib.string_of_float(replace_pol_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("UNFACTOR_MAT: ")
  @pp.std_formatter.print_string(@lib.string_of_float(unfactor_mat_timer().val))
  @pp.std_formatter.print_string("\n")
  @pp.std_formatter.print_string("\n-------------------------\n")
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
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
  step_15()
}
