// Library/transc.ml: the load steps are generated (transc.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Library/transc.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @analysis.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Library/transc failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Library/transc")
  load_steps() catch {
    e => abort("HOL Light: loading Library/transc.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_25()
  step_26()
  step_29()
  step_34()
  step_48()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_113()
  step_176()
  step_208()
  step_223()
  step_228()
  step_229()
  step_316()
  step_317()
  step_323()
  step_333()
}
