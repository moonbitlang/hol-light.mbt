// Formal_ineqs/misc/misc_functions.ml: the load steps are generated (misc_functions.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Formal_ineqs/misc/misc_functions.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @arith_options.load()
  @theory.begin_theory("Formal_ineqs/misc/misc_functions")
  load_steps()
  @theory.end_theory()
}

///|
/// Load Formal_ineqs/misc/misc_functions.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @theory.begin_theory("Formal_ineqs/misc/misc_functions")
  load_steps()
  @theory.end_theory()
}
