// Multivariate/canal.ml: the load steps are generated (canal.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/canal.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @complexes.load()
  @floor.load()
  @iter.load()
  @integration.load()
  @complexes.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/canal failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/canal")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Multivariate/canal.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_95()
  step_96()
  step_113()
  step_114()
  step_115()
  step_232()
  step_281()
  step_282()
  step_283()
  step_284()
  step_285()
  step_286()
}
