// impconv.ml: the load steps are generated (impconv.mbt).

///|
// Keep this package dependency for theory initialization.
using @quot {}

///|
fn init {
  @theory.begin_theory("impconv")
  load_steps() catch {
    e => abort("HOL Light: loading impconv.ml failed: " + e.to_string())
  }
  @theory.end_theory()
}
