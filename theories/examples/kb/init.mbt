// Examples/kb.ml: the load steps are generated (kb.mbt).

///|
// Keep this package dependency for theory initialization.
using @define {}

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Examples/kb.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Examples/kb failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Examples/kb")
  load_steps() catch {
    e => abort("HOL Light: loading Examples/kb.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_6()
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
}
