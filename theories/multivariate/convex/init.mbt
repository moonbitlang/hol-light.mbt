// Multivariate/convex.ml: the load steps are generated (convex.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/convex.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @topology.load()
  @topology.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/convex failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/convex")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/convex.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_11()
  step_15()
  step_33()
  step_35()
  step_104()
  step_108()
  step_126()
  step_137()
  step_159()
  step_162()
  step_182()
  step_185()
  step_194()
  step_344()
  step_353()
  step_511()
  step_545()
  step_584()
  step_609()
  step_653()
  step_655()
  step_657()
  step_703()
  step_705()
  step_707()
  step_709()
  step_934()
  step_936()
}
