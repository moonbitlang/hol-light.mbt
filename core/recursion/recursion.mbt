// Translated from upstream recursion.ml; edit this file directly.

///|
fn prove_raw_recursive_functions_exist(
  ax : @kernel.Thm,
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  let rawcls = @basics.conjuncts(tm)
  let spcls = rawcls.map(t => @basics.strip_forall(t).1)
  let lpats = spcls.map(t => @basics.strip_comb(@equal.lhand(t)))
  let ufns = @lib.itlist(
    (p : (@kernel.Term, _), acc) => @lib.insert(p.0, acc),
    lpats,
    Default::default(),
  )
  let axth = @bool.spec_all(ax)
  let (exvs, axbody) = @basics.strip_exists(@kernel.concl(axth))
  let axcls = @basics.conjuncts(axbody)
  fn f(t : @kernel.Term) -> String raise {
    @kernel.dest_const(
      @lib.repeat(
        @kernel.rator,
        @kernel.rand(@equal.lhand(@basics.strip_forall(t).1)),
      ),
    ).0
  }
  let ax_by_name = axcls.map(t => (f(t), t))
  fn findax(s : String) -> @kernel.Term raise {
    @lib.assoc(s, ax_by_name)
  }
  let raxs = lpats.map(p => {
    findax(@kernel.dest_const(@lib.repeat(@kernel.rator, @lib.hd(p.1))).0)
  })
  let axfns = raxs.map(t => {
    @lib.repeat(@kernel.rator, @equal.lhand(@basics.strip_forall(t).1))
  })
  let urfns = exvs.map(v => {
    @lib.assocd(v, @lib.setify(@lib.zip(axfns, lpats.map(p => p.0))), v)
  })
  let axtm = @bool.list_mk_exists(exvs, @bool.list_mk_conj(raxs))
  let urtm = @bool.list_mk_exists(urfns, tm)
  let insts = @drule.term_match(Default::default(), axtm, urtm)
  let ixth = @drule.instantiate_rule(insts, axth)
  let (ixvs, ixbody) = @basics.strip_exists(@kernel.concl(ixth))
  let ixtm = @basics.subst(@lib.zip(urfns, ixvs), ixbody)
  let ixths = @bool.conjuncts_rule(@kernel.assume_rule(ixtm))
  let rixths = rawcls.map(t => {
    @lib.find(th => @basics.aconv(t, @kernel.concl(th)), ixths)
  })
  let rixth = @lib.itlist(
    @bool.simple_exists,
    ufns,
    @lib.end_itlist(@bool.conj, rixths),
  )
  @bool.prove_hyp(ixth, @lib.itlist(@bool.simple_choose, urfns, rixth))
}

///|
fn canonize(t : @kernel.Term) -> @kernel.Thm raise {
  let (avs, bod) = @basics.strip_forall(t)
  let (l, r) = @kernel.dest_eq(bod)
  let (fn_, args) = @basics.strip_comb(l)
  let rarg = @lib.hd(args)
  let vargs = @lib.tl(args)
  let l_p = @kernel.mk_comb(fn_, rarg)
  let r_p = @basics.list_mk_abs(vargs, r)
  let fvs = @kernel.frees(rarg)
  let def = @kernel.assume_rule(
    @bool.list_mk_forall(fvs, @basics.mk_eq(l_p, r_p)),
  )
  let spec_def = @bool.specl(fvs, def)
  @bool.genl(avs, @ind_defs.right_betas(vargs)(spec_def))
}

///|
fn prove_canon_recursive_functions_exist(
  ax : @kernel.Thm,
  tm : @kernel.Term,
) -> @kernel.Thm raise {
  let ths = @basics.conjuncts(tm).map(canonize)
  let atm = @bool.list_mk_conj(ths.map(th => @lib.hd(@kernel.hyp(th))))
  let aths = @bool.conjuncts_rule(@kernel.assume_rule(atm))
  let rth = @lib.end_itlist(@bool.conj, @lib.map2(@bool.prove_hyp, aths, ths))
  let eth = prove_raw_recursive_functions_exist(ax, atm)
  let evs = @basics.strip_exists(@kernel.concl(eth)).0
  @bool.prove_hyp(
    eth,
    @lib.itlist(
      @bool.simple_choose,
      evs,
      @lib.itlist(@bool.simple_exists, evs, rth),
    ),
  )
}

///|
fn reshuffle(
  fn_ : @kernel.Term,
  args : @list.List[@kernel.Term],
  acc : @list.List[@kernel.Thm],
) -> @list.List[@kernel.Thm] raise {
  let (vargs, nvargs) = @lib.partition(@kernel.is_var, args)
  let args_p = nvargs.concat(vargs)
  if args == args_p {
    acc
  } else {
    let gvs = args.map(t => @basics.genvar(@kernel.type_of(t)))
    let pairs = @lib.zip(args, gvs)
    let gvs_p = args_p.map(t => @lib.assoc(t, pairs))
    let fn_ty = @kernel.type_of(fn_)
    let lty = @lib.itlist(
      (t, ty) => @basics.mk_fun_ty(@kernel.type_of(t), ty),
      gvs_p,
      @lib.funpow(
        gvs.length(),
        ty => @lib.hd(@lib.tl(@kernel.dest_type(ty).1)),
        fn_ty,
      ),
    )
    let fn_p = @basics.genvar(lty)
    let def_ = @basics.mk_eq(
      fn_,
      @basics.list_mk_abs(gvs, @basics.list_mk_comb(fn_p, gvs_p)),
    )
    acc.prepend(@kernel.assume_rule(def_))
  }
}

///|
fn scrub_def(t : @kernel.Term, th : @kernel.Thm) -> @kernel.Thm raise {
  let (l, r) = @kernel.dest_eq(t)
  let r_refl = @kernel.refl(r)
  @bool.mp(
    @kernel.inst_rule(@list.singleton((r, l)), @bool.disch(t, th)),
    r_refl,
  )
}

///|
/// `prove_recursive_functions_exist`
#warnings("-unused_error_type")
pub fn prove_recursive_functions_exist(
  ax : @kernel.Thm,
) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  fn(tm : @kernel.Term) -> @kernel.Thm raise {
    let rawcls = @basics.conjuncts(tm)
    let spcls = rawcls.map(t => @basics.strip_forall(t).1)
    let lpats = spcls.map(t => @basics.strip_comb(@equal.lhand(t)))
    let ufns = @lib.itlist(
      (p : (@kernel.Term, _), acc) => @lib.insert(p.0, acc),
      lpats,
      Default::default(),
    )
    let uxargs = ufns.map(u => @lib.assoc(u, lpats))
    let trths = @lib.itlist2(reshuffle, ufns, uxargs, Default::default())
    let tth = @simp.gen_rewrite_conv(
      @equal.redepth_conv,
      trths.prepend(@theorems.thm("BETA_THM")),
    )(tm)
    let rhs = @kernel.rand(@kernel.concl(tth))
    let eth = prove_canon_recursive_functions_exist(ax, rhs)
    let (evs, ebod) = @basics.strip_exists(@kernel.concl(eth))
    let ebod_th = @kernel.assume_rule(ebod)
    let fth = @lib.itlist(
      @bool.simple_exists,
      ufns,
      @kernel.eq_mp(@equal.sym(tth), ebod_th),
    )
    let gth = @lib.itlist(scrub_def, trths.map(@kernel.concl), fth)
    @bool.prove_hyp(eth, @lib.itlist(@bool.simple_choose, evs, gth))
  }
}

///|
let the_recursive_definitions : Ref[@list.List[@kernel.Thm]] = Ref::{
  val: Default::default(),
}

///|
fn find_redefinition(tm : @kernel.Term, th : @kernel.Thm) -> @kernel.Thm raise {
  let th_p = @drule.part_match(t => t, th)(tm)
  let concl = @kernel.concl(th)
  ignore(@drule.part_match(t => t, th_p)(concl))
  th_p
}

///|
/// `new_recursive_definition`
#warnings("-unused_error_type")
pub fn new_recursive_definition(
  ax : @kernel.Thm,
) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  fn(tm : @kernel.Term) -> @kernel.Thm raise {
    try {
      let defs = the_recursive_definitions.val
      let th = @lib.tryfind(th => find_redefinition(tm, th), defs)
      @lib.warn(true, "Benign redefinition of recursive function")
      th
    } catch {
      Failure(_) => {
        let rawcls = @basics.conjuncts(tm)
        let spcls = rawcls.map(t => @basics.strip_forall(t).1)
        let lpats = spcls.map(t => @basics.strip_comb(@equal.lhand(t)))
        let ufns = @lib.itlist(
          (p : (@kernel.Term, _), acc) => @lib.insert(p.0, acc),
          lpats,
          Default::default(),
        )
        let fvs = rawcls.map(t => @lib.subtract(@kernel.frees(t), ufns))
        let gcls = @lib.map2(@bool.list_mk_forall, fvs, rawcls)
        let gtm = @bool.list_mk_conj(gcls)
        let eth = prove_recursive_functions_exist(ax)(gtm)
        let (evs, _) = @basics.strip_exists(@kernel.concl(eth))
        let dth = @nums.new_specification(evs.map(v => @kernel.dest_var(v).0))(
          eth,
        )
        let dths = @lib.map2(@bool.specl, fvs, @bool.conjuncts_rule(dth))
        let th = @lib.end_itlist(@bool.conj, dths)
        the_recursive_definitions.val = the_recursive_definitions.val.prepend(
          th,
        )
        th
      }
      e => raise e
    }
  }
}
