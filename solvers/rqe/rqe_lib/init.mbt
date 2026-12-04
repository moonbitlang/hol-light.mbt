// Rqe/rqe_lib.ml: the load steps are generated (rqe_lib.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Rqe/rqe_lib.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @analysis.load()
  @poly.load()
  @theory.begin_theory("Rqe/rqe_lib")
  load_steps()
  @theory.end_theory()
}

///|
/// Load Rqe/rqe_lib.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @theory.begin_theory("Rqe/rqe_lib")
  load_steps()
  @theory.end_theory()
}
