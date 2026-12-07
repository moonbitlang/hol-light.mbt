// Multivariate/cvectors.ml: the load steps are generated (cvectors.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/cvectors.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @complexes.load()
  @complexes.load()
  @cross.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/cvectors failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/cvectors")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/cvectors.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_14()
  step_39()
  step_49()
  step_67()
  step_73()
  step_74()
  step_81()
  step_197()
  step_198()
  step_213()
  step_214()
  step_250()
}
