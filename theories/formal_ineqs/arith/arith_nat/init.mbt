// Formal_ineqs/arith/arith_nat.ml: the load steps are generated (arith_nat.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Formal_ineqs/arith/arith_nat.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @arith_cache.load()
  @arith_options.load()
  load_self()
}

///|
/// Load Formal_ineqs/arith/arith_nat.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @arith_options.load()
  @arith_cache.load()
  load_self()
}

///|
fn load_self() -> Unit {
  @theory.begin_theory("Formal_ineqs/arith/arith_nat")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/arith/arith_nat.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
}
