// Multivariate/transcendentals.ml: the load steps are generated (transcendentals.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/transcendentals.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @canal.load()
  @measure.load()
  @canal.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/transcendentals failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/transcendentals")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/transcendentals.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_15()
  step_90()
  step_94()
  step_312()
  step_313()
  step_348()
  step_410()
  step_435()
  step_441()
  step_457()
  step_459()
  step_483()
  step_535()
  step_551()
  step_699()
}
