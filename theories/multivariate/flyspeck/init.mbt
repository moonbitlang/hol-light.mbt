// Multivariate/flyspeck.ml: the load steps are generated (flyspeck.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/flyspeck.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @realanalysis.load()
  @polytope.load()
  @realanalysis.load()
  @geom.load()
  @cross.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/flyspeck failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/flyspeck")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/flyspeck.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_25()
  step_26()
  step_30()
  step_33()
  step_42()
  step_63()
  step_70()
  step_71()
  step_144()
  step_146()
  step_157()
  step_169()
  step_171()
  step_178()
  step_180()
  step_212()
  step_214()
  step_246()
  step_248()
  step_332()
  step_333()
  step_356()
  step_357()
  step_358()
}
