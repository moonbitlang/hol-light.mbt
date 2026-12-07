// 100/piseries.ml: the load steps are generated (piseries.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load 100/piseries.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @analysis.load()
  @transc.load()
  @floor.load()
  @poly.load()
  @machin.load()
  @iter.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading 100/piseries failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("100/piseries")
  load_steps() catch {
    e => abort("HOL Light: loading 100/piseries.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_6()
  step_57()
  step_60()
  step_61()
  step_63()
  step_65()
  step_79()
  step_80()
}
