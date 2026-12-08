// Tutorial/Inductive_datatypes.ml: the load steps are generated (Inductive_datatypes.mbt).

///|
// Keep this package dependency for theory initialization.
using @define {}

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Tutorial/Inductive_datatypes.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Tutorial/Inductive_datatypes failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Tutorial/Inductive_datatypes")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Tutorial/Inductive_datatypes.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_3()
  step_4()
  step_5()
  step_6()
  step_13()
}
