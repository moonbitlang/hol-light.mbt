// define.ml: the load steps are generated (define.mbt).

///|
// Keep this package dependency for theory initialization.
using @cart {}

///|
fn init {
  @theory.begin_theory("define")
  load_steps() catch {
    e => abort("HOL Light: loading define.ml failed: " + e.to_string())
  }
  @theory.end_theory()
}
