// Multivariate/polytope.ml: the load steps are generated (polytope.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/polytope.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @paths.load()
  @paths.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/polytope failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/polytope")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/polytope.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_4()
  step_6()
  step_66()
  step_74()
  step_83()
  step_102()
  step_104()
  step_144()
  step_152()
  step_154()
  step_162()
  step_165()
  step_167()
  step_207()
  step_278()
  step_280()
  step_317()
  step_320()
  step_322()
  step_360()
  step_362()
  step_364()
  step_366()
}
