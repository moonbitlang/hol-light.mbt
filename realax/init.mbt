// realax.ml: the load steps are generated (realax.mbt).

///|
// Keep this package dependency for theory initialization.
using @lists {}

///|
fn init {
  @theory.begin_theory("realax")
  load_steps() catch {
    e => abort("HOL Light: loading realax.ml failed: " + e.to_string())
  }
  @theory.end_theory()
}
