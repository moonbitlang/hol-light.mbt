// Jordan/jordan_curve_theorem.ml: the load steps are generated (jordan_curve_theorem.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Jordan/jordan_curve_theorem.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @metric_spaces.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Jordan/jordan_curve_theorem failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Jordan/jordan_curve_theorem")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Jordan/jordan_curve_theorem.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Jordan/jordan_curve_theorem.ml (once) as `needs` does: after what it needs itself, not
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
          "HOL Light: fast-loading Jordan/jordan_curve_theorem failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Jordan/jordan_curve_theorem")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Jordan/jordan_curve_theorem.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_4()
  step_5()
  step_6()
  step_8()
  step_9()
  step_10()
  step_967()
  step_968()
  step_969()
  step_970()
  step_978()
  step_979()
  step_980()
  step_993()
  step_994()
  step_999()
  step_1000()
  step_1001()
  step_1002()
  step_1054()
  step_1105()
  step_1106()
  step_1329()
  step_1330()
  step_1364()
  step_1365()
  step_1366()
  step_1448()
  step_1449()
  step_1480()
  step_1482()
  @lib_ext.replay_local_definitions("jordan")
}
