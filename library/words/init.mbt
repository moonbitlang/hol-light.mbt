// Library/words.ml: the load steps are generated (words.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Library/words.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @bdd.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Library/words failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Library/words")
  load_steps() catch {
    e => abort("HOL Light: loading Library/words.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_15()
  step_16()
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
  step_22()
  step_63()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_216()
  step_251()
  step_491()
  step_492()
  step_493()
  step_494()
  step_495()
  step_496()
  step_497()
  step_498()
  step_594()
  step_828()
  step_844()
  step_845()
  step_851()
  step_852()
  step_853()
  step_854()
  step_855()
  step_856()
  step_857()
  step_858()
  step_859()
  step_860()
  step_861()
  step_862()
  step_863()
  step_864()
  step_865()
  step_866()
  step_867()
  step_868()
  step_869()
  step_870()
  step_871()
  step_872()
  step_873()
  step_874()
  step_875()
  step_876()
  step_877()
  step_878()
  step_879()
  step_880()
  step_881()
  step_882()
  step_883()
  step_884()
  step_885()
  step_886()
  step_887()
  step_888()
  step_889()
  step_890()
  step_891()
  step_892()
  step_893()
  step_894()
  step_895()
  step_896()
  step_897()
  step_898()
  step_899()
  step_900()
  step_901()
  step_902()
  step_903()
  step_904()
  step_905()
  step_906()
  step_907()
  step_908()
  step_909()
  step_910()
  step_911()
  step_912()
  step_913()
  step_914()
  step_915()
  step_916()
  step_917()
  step_924()
  step_925()
  step_926()
  step_927()
  step_928()
  step_929()
  step_930()
  step_931()
  step_932()
  step_933()
  step_934()
  step_935()
  step_936()
}
