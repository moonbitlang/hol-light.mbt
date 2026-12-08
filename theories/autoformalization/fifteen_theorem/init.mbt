// Autoformalization/fifteen_theorem.ml: the load steps are generated (fifteen_theorem.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Autoformalization/fifteen_theorem.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @isum.load()
  @three_squares.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Autoformalization/fifteen_theorem failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Autoformalization/fifteen_theorem")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Autoformalization/fifteen_theorem.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_957()
  step_958()
  step_1038()
}
