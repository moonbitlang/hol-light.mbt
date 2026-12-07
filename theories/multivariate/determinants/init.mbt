// Multivariate/determinants.ml: the load steps are generated (determinants.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/determinants.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @vectors.load()
  @vectors.load()
  @permutations.load()
  @floor.load()
  @products.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/determinants failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/determinants")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/determinants.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_245()
  step_300()
  step_318()
  step_319()
  step_320()
  step_321()
  step_322()
  step_323()
  step_325()
  step_329()
  step_330()
  step_331()
}
