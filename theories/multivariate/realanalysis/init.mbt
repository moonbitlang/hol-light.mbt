// Multivariate/realanalysis.ml: the load steps are generated (realanalysis.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/realanalysis.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @transcendentals.load()
  @binomial.load()
  @polytope.load()
  @measure.load()
  @transcendentals.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/realanalysis failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/realanalysis")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/realanalysis.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_12()
  step_74()
  step_229()
  step_232()
  step_235()
  step_237()
  step_301()
  step_337()
  step_362()
  step_363()
  step_364()
  step_424()
  step_426()
  step_565()
  step_566()
  step_567()
  step_568()
  step_569()
  step_570()
  step_583()
  step_585()
  step_598()
  step_625()
  step_626()
  step_697()
  step_698()
  step_699()
  step_714()
  step_776()
  step_791()
  step_809()
  step_810()
  step_811()
  step_812()
  step_1167()
  step_1229()
  step_1240()
  step_1265()
  step_1360()
}
