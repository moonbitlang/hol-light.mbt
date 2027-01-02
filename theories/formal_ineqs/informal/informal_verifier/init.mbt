// Formal_ineqs/informal/informal_verifier.ml: the load steps are generated (informal_verifier.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Formal_ineqs/informal/informal_verifier.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @informal_taylor.load()
  @certificate.load()
  @verifier_options.load()
  load_self()
}

///|
/// Load Formal_ineqs/informal/informal_verifier.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @informal_taylor.load()
  @certificate.load()
  @verifier_options.load()
  load_self()
}

///|
fn load_self() -> Unit {
  @theory.begin_theory("Formal_ineqs/informal/informal_verifier")
  load_steps()
  @theory.end_theory()
}
