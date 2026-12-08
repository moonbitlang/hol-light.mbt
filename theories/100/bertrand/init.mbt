// 100/bertrand.ml: the load steps are generated (bertrand.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load 100/bertrand.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @prime.load()
  @pocklington.load()
  @analysis.load()
  @transc.load()
  @calc_real.load()
  @floor.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading 100/bertrand failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("100/bertrand")
  load_steps() catch {
    e => abort("HOL Light: loading 100/bertrand.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_2()
  step_9()
  step_10()
  step_22()
  step_23()
  step_32()
  step_33()
  step_34()
  step_46()
  step_77()
}
