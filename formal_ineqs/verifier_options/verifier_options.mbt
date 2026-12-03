// Translated from upstream Formal_ineqs/verifier_options.hl; edit this file directly.

///|
/// `report0`
pub fn report0(x1 : String) -> Unit {
  let s = x1
  @pp.std_formatter.print_string(s)
  {
    @pp.std_formatter.print_flush()
  }
}

///|
/// info_print_level
fn step_1() -> Unit {
  info_print_level_c.set(Ref::{ val: 1L })
}

///|
let info_print_level_c : @lib.Cell[Ref[Int64]] = @lib.Cell::new("info_print_level")

///|
/// `Verifier_options.info_print_level`
pub fn info_print_level() -> Ref[Int64] {
  info_print_level_c.get()
}

///|
fn load_steps() -> Unit {
  step_1()
}
