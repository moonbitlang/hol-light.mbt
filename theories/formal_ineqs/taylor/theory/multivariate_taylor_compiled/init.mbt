// Formal_ineqs/taylor/theory/multivariate_taylor-compiled.ml: the load steps are generated (multivariate_taylor_compiled.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Formal_ineqs/taylor/theory/multivariate_taylor-compiled.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @taylor_interval_compiled.load()
  @ssrbool.load()
  @ssrnat.load()
  @taylor_interval_compiled.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/taylor/theory/multivariate_taylor-compiled failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory(
    "Formal_ineqs/taylor/theory/multivariate_taylor-compiled",
  )
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/taylor/theory/multivariate_taylor-compiled.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Formal_ineqs/taylor/theory/multivariate_taylor-compiled.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @ssrbool.load()
  @ssrnat.load()
  @taylor_interval_compiled.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/taylor/theory/multivariate_taylor-compiled failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory(
    "Formal_ineqs/taylor/theory/multivariate_taylor-compiled",
  )
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/taylor/theory/multivariate_taylor-compiled.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_2()
  step_7()
  step_14()
  step_15()
  step_16()
  step_21()
  step_24()
  step_35()
  step_39()
  step_60()
  step_88()
  step_89()
  step_101()
  step_102()
  step_113()
  step_114()
  step_118()
  step_149()
  step_150()
  step_152()
  step_164()
  step_165()
  step_243()
  step_244()
  step_245()
  step_246()
  step_247()
  step_249()
  step_252()
  step_285()
  step_310()
  step_311()
  step_312()
  step_315()
  step_329()
  step_351()
  step_352()
  step_356()
  step_372()
  step_422()
  step_423()
  step_426()
  step_427()
  step_428()
  step_429()
  step_432()
  step_469()
  step_496()
  step_497()
  step_498()
  step_499()
  step_502()
  step_516()
  step_538()
  step_582()
  step_583()
  step_584()
  step_585()
  step_586()
  step_587()
  step_598()
  step_601()
  step_602()
  step_603()
  step_604()
  step_605()
  step_606()
  step_607()
  step_608()
  step_609()
  step_625()
  step_647()
  step_648()
  step_649()
  step_654()
  step_655()
  step_684()
}
