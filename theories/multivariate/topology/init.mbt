// Multivariate/topology.ml: the load steps are generated (topology.mbt).

///|
let loaded : Ref[Bool] = Ref::{ val: false, }

///|
/// Load Multivariate/topology.ml (once), after the files it needs.
pub fn load() -> Unit {
  if loaded.val {
    return
  }
  loaded.val = true
  @determinants.load()
  @card.load()
  @iter.load()
  @metric.load()
  @determinants.load()
  if @theory.fast_load.val {
    let hit = thm_store.try_fast_load(load_hooks) catch {
      e =>
        abort(
          "HOL Light: fast-loading Multivariate/topology failed: " + e.to_string(),
        )
    }
    if hit {
      return
    }
  }
  thm_store.mark_proof_start()
  @theory.begin_theory("Multivariate/topology")
  load_steps() catch {
    e =>
      abort(
        "HOL Light: loading Multivariate/topology.ml failed: " + e.to_string(),
      )
  }
  @theory.end_theory()
  thm_store.mark_proof_end()
}

///|
fn load_hooks() -> Unit raise {
  step_91()
  step_95()
  step_99()
  step_142()
  step_144()
  step_146()
  step_148()
  step_157()
  step_158()
  step_159()
  step_172()
  step_174()
  step_176()
  step_215()
  step_384()
  step_429()
  step_476()
  step_543()
  step_616()
  step_621()
  step_755()
  step_776()
  step_777()
  step_915()
  step_918()
  step_922()
  step_925()
  step_1103()
  step_1105()
  step_1119()
  step_1123()
  step_1164()
  step_1166()
  step_1182()
  step_1184()
  step_1323()
  step_1325()
  step_1354()
  step_1356()
  step_1362()
  step_1364()
  step_1394()
  step_1450()
  step_1469()
  step_1528()
  step_1529()
  step_1531()
  step_1562()
  step_1566()
  step_1610()
  step_1612()
  step_1614()
  step_1616()
  step_1618()
  step_1620()
  step_1622()
  step_1624()
  step_1688()
  step_1692()
  step_1695()
  step_1700()
  step_1702()
  step_1712()
  step_1714()
  step_1716()
  step_1859()
  step_2009()
  step_2025()
  step_2027()
  step_2075()
  step_2078()
  step_2080()
  step_2229()
  step_2231()
  step_2262()
  step_2265()
  step_2353()
  step_2355()
  step_2408()
  step_2409()
  step_2411()
  step_2413()
  step_2415()
  step_2417()
  step_2460()
  step_2512()
  step_2514()
}
