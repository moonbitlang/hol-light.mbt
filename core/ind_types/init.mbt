// ind_types.ml: the load steps are generated (ind_types.mbt).

///|
// Keep this package dependency for theory initialization.
using @grobner {}

///|
fn add_to_rectype_net(th : @kernel.Thm) -> Unit raise {
  let canon = @simp.mk_rewrites(false, th, @list.List([]))
  basic_rectype_net().val = @lib.itlist(
    (
      t : @kernel.Thm,
      net : @nets.Net[@simp.GconvOf[(@kernel.Term) -> @kernel.Thm raise]],
    ) => @simp.net_of_thm(true, t, net),
    canon,
    basic_rectype_net().val,
  )
}

///|
fn init {
  @theory.begin_theory("ind_types")
  load_steps() catch {
    e => abort("HOL Light: loading ind_types.ml failed: " + e.to_string())
  }
  @theory.end_theory()
  @theory.on_rectype_thm.val = Some(add_to_rectype_net)
}
