// Unity/aux_definitions.ml: the load steps are generated (aux_definitions.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Unity/aux_definitions.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @hol88.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Unity/aux_definitions failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Unity/aux_definitions")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Unity/aux_definitions.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Unity/aux_definitions.ml (once) as `needs` does: after what it needs itself, not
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
          "HOL Light: fast-loading Unity/aux_definitions failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Unity/aux_definitions")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Unity/aux_definitions.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_2()
  step_4()
  step_5()
}
