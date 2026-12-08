// Multivariate/vectors.ml: the load steps are generated (vectors.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/vectors.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @homology.load()
  @matroids.load()
  @misc.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/vectors failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/vectors")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/vectors.ml failed: " + e.to_string(),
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
  step_15()
  step_16()
  step_17()
  step_20()
  step_26()
  step_95()
  step_96()
  step_98()
  step_147()
  step_148()
  step_149()
  step_257()
  step_258()
  step_368()
  step_369()
  step_370()
  step_371()
  step_372()
  step_373()
  step_374()
  step_375()
  step_376()
  step_405()
  step_1185()
  step_1186()
  step_1187()
  step_1207()
  step_1208()
  step_1209()
  step_1216()
  step_1217()
  step_1218()
  step_1227()
  step_1228()
  step_1229()
  step_1231()
  step_1233()
  step_1234()
  step_1235()
  step_1236()
  step_1237()
  step_1238()
  step_1239()
  step_1240()
  step_1241()
  step_1242()
  step_1243()
  step_1244()
  step_1245()
  step_1246()
  step_1249()
}
