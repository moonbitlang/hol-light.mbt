// Multivariate/measure.ml: the load steps are generated (measure.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/measure.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @integration.load()
  @card.load()
  @permutations.load()
  @integration.load()
  @determinants.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/measure failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/measure")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/measure.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_2()
  step_116()
  step_118()
  step_121()
  step_123()
  step_234()
  step_237()
  step_241()
  step_243()
  step_275()
  step_397()
  step_399()
}
