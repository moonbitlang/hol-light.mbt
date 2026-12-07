// Multivariate/integration.ml: the load steps are generated (integration.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/integration.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @clifford.load()
  @products.load()
  @floor.load()
  @derivatives.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/integration failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/integration")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/integration.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_42()
  step_82()
  step_83()
  step_109()
  step_116()
  step_117()
  step_118()
  step_406()
  step_465()
  step_572()
  step_618()
  step_795()
  step_816()
  step_863()
  step_865()
  step_867()
  step_870()
}
