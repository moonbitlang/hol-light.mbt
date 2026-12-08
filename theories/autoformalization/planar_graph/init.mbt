// Autoformalization/planar_graph.ml: the load steps are generated (planar_graph.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Autoformalization/planar_graph.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @binary.skip_load()
  @clifford.skip_load()
  @moretop.load()
  @rstc.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Autoformalization/planar_graph failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Autoformalization/planar_graph")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Autoformalization/planar_graph.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_330()
  step_331()
  step_332()
  step_1407()
  step_1408()
  step_1409()
  step_1410()
  step_1411()
  step_1412()
}
