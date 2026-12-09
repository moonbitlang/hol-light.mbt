// Jordan/misc_defs_and_lemmas.ml: the load steps are generated (misc_defs_and_lemmas.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Jordan/misc_defs_and_lemmas.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @tactics_ext2.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Jordan/misc_defs_and_lemmas failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Jordan/misc_defs_and_lemmas")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Jordan/misc_defs_and_lemmas.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
/// Load Jordan/misc_defs_and_lemmas.ml (once) as `needs` does: after what it needs itself, not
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
          "HOL Light: fast-loading Jordan/misc_defs_and_lemmas failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Jordan/misc_defs_and_lemmas")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Jordan/misc_defs_and_lemmas.ml failed: " +
        e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_1()
  step_97()
  step_99()
  step_112()
  step_113()
  step_114()
  step_115()
  step_117()
  step_118()
  step_120()
  step_121()
  step_158()
  step_159()
  step_160()
  step_161()
  step_162()
  step_163()
  step_164()
  step_165()
  step_166()
  step_167()
  step_168()
  step_169()
  step_170()
  step_171()
  step_172()
  step_173()
  step_174()
  step_175()
  step_176()
  step_177()
  step_178()
  @lib_ext.replay_local_definitions("euclid")
  step_191()
  step_192()
  step_195()
  @lib_ext.replay_local_definitions("trig")
  step_204()
  step_205()
}
