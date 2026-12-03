// Formal_ineqs/tests/log.ml: the load steps are generated (log.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Formal_ineqs/tests/log.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @float_theory.load()
  @theory.begin_theory("Formal_ineqs/tests/log")
  load_steps()
  @theory.end_theory()
}

///|
/// Load Formal_ineqs/tests/log.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @theory.begin_theory("Formal_ineqs/tests/log")
  load_steps()
  @theory.end_theory()
}
