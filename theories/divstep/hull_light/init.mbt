// Divstep/hull_light.ml: the load steps are generated (hull_light.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Divstep/hull_light.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @idivstep.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Divstep/hull_light failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Divstep/hull_light")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Divstep/hull_light.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Divstep/hull_light.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Divstep/hull_light failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Divstep/hull_light")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Divstep/hull_light.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit {
  step_1()
  step_9()
  step_13()
  step_14()
  step_15()
  step_17()
  step_20()
  step_23()
  step_33()
  step_50()
  step_54()
  step_56()
  step_65()
  step_67()
  step_69()
  step_71()
  step_73()
}
