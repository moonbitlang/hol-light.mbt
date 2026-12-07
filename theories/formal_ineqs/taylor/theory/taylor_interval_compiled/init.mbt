// Formal_ineqs/taylor/theory/taylor_interval-compiled.ml: the load steps are generated (taylor_interval_compiled.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Formal_ineqs/taylor/theory/taylor_interval-compiled.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @ssrnat.load()
  @ssrbool.load()
  @ssrnat.load()
  @interval_arith.load()
  @matan.load()
  @realanalysis.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/taylor/theory/taylor_interval-compiled failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Formal_ineqs/taylor/theory/taylor_interval-compiled")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/taylor/theory/taylor_interval-compiled.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Formal_ineqs/taylor/theory/taylor_interval-compiled.ml (once) as `needs` does: after what it needs itself, not
/// after the files its directory's make.ml loads before it.
pub fn load_alone() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @ssrbool.load()
  @ssrnat.load()
  @interval_arith.load()
  @matan.load()
  @realanalysis.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Formal_ineqs/taylor/theory/taylor_interval-compiled failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Formal_ineqs/taylor/theory/taylor_interval-compiled")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Formal_ineqs/taylor/theory/taylor_interval-compiled.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_10()
  step_34()
  step_35()
  step_57()
  step_61()
  step_62()
  step_63()
  step_97()
  step_137()
  step_138()
  step_139()
  step_140()
  step_144()
  step_195()
  step_196()
  step_201()
  step_204()
  step_205()
  step_206()
  step_207()
  step_208()
  step_213()
  step_242()
  step_332()
  step_344()
  step_347()
  step_348()
  step_349()
  step_350()
  step_351()
  step_352()
  step_371()
  step_372()
  step_373()
  step_374()
  step_375()
  step_377()
  step_385()
  step_386()
  step_387()
  step_388()
  step_389()
  step_390()
  step_397()
  step_398()
  step_419()
  step_420()
  step_421()
  step_446()
  step_447()
  step_448()
  step_449()
  step_450()
  step_451()
  step_452()
  step_453()
  step_454()
  step_456()
  step_460()
  step_461()
  step_462()
  step_463()
  step_464()
  step_500()
  step_507()
  step_508()
  step_509()
  step_572()
  step_728()
  step_729()
  step_733()
  step_734()
  step_735()
  step_736()
  step_749()
}
