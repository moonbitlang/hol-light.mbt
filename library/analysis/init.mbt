// Library/analysis.ml: the load steps are generated (analysis.mbt).

///|
// Keep this package dependency for theory initialization.
using @define {}

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Library/analysis.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Library/analysis failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Library/analysis")
  load_steps() catch {
    e =>
      abort("HOL Light: loading Library/analysis.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
  step_16()
  step_41()
  step_42()
  step_43()
  step_44()
  step_250()
  step_251()
  step_252()
  step_253()
  step_290()
  step_291()
  step_292()
  step_293()
  step_294()
  step_345()
  step_350()
  step_351()
  step_377()
  step_378()
  step_380()
  step_462()
  step_463()
  step_464()
  step_465()
  step_467()
  step_553()
}
