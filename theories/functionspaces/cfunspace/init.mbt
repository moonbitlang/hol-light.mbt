// Functionspaces/cfunspace.ml: the load steps are generated (cfunspace.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Functionspaces/cfunspace.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @utils.load()
  @utils.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Functionspaces/cfunspace failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Functionspaces/cfunspace")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Functionspaces/cfunspace.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Functionspaces/cfunspace.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @utils.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Functionspaces/cfunspace failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Functionspaces/cfunspace")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Functionspaces/cfunspace.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_12()
  step_13()
  step_14()
  step_21()
  step_22()
  step_23()
  step_31()
  step_32()
  step_33()
  step_36()
  step_105()
  step_106()
  step_108()
  step_125()
  step_160()
  step_161()
  step_162()
  step_172()
  step_175()
  step_176()
  step_266()
  step_267()
  step_268()
  step_271()
  step_273()
  step_276()
  step_283()
  step_284()
  step_288()
  step_289()
  step_290()
  step_299()
  step_304()
  step_348()
  step_349()
  step_350()
  step_352()
  step_354()
  step_356()
  step_358()
  step_360()
  step_362()
  step_364()
  step_366()
  step_388()
  step_389()
  step_390()
  step_412()
  step_413()
  step_414()
  step_416()
  step_418()
  step_420()
  step_422()
  step_424()
  step_426()
  step_429()
  step_431()
}
