// Formal_ineqs/lib/ssrfun.hl in its directory's load order: the test block of
// formal_ineqs/lib/ssrfun/ssrfun_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Formal_ineqs_lib_ssrfun_ref.expected).

///|
test "Formal_ineqs/lib/ssrfun matches Formal_ineqs/lib/ssrfun.ml" {
  @testkit.release_output()
  @ssrfun.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  for th in ["Formal_ineqs/lib/ssrfun"] {
    log.show_theory_output(th)
  }
  log.show_theory_trace("Formal_ineqs/lib/ssrfun")
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("Ssrfun.oapp", () => sthm(@ssrfun.thm("oapp")))
  log.attempt("Ssrfun.odflt", () => sthm(@ssrfun.thm("odflt")))
  log.attempt("Ssrfun.obind", () => sthm(@ssrfun.thm("obind")))
  log.attempt("Ssrfun.omap", () => sthm(@ssrfun.thm("omap")))
  log.attempt("Ssrfun.pcomp", () => sthm(@ssrfun.thm("pcomp")))
  log.attempt("Ssrfun.odflt_alt", () => sthm(@ssrfun.thm("odflt_alt")))
  log.attempt("Ssrfun.obind_alt", () => sthm(@ssrfun.thm("obind_alt")))
  log.attempt("Ssrfun.omap_alt", () => sthm(@ssrfun.thm("omap_alt")))
  log.attempt("Ssrfun.eq_sym", () => sthm(@ssrfun.thm("eq_sym")))
  log.attempt("Ssrfun.eq_trans", () => sthm(@ssrfun.thm("eq_trans")))
  log.attempt("Ssrfun.f_equal", () => sthm(@ssrfun.thm("f_equal")))
  log.attempt("Ssrfun.f_equal2", () => sthm(@ssrfun.thm("f_equal2")))
  log.attempt("Ssrfun.erefl", () => sthm(@ssrfun.thm("erefl")))
  log.attempt("Ssrfun.esym", () => sthm(@ssrfun.thm("esym")))
  log.attempt("Ssrfun.etrans", () => sthm(@ssrfun.thm("etrans")))
  log.attempt("Ssrfun.congr1", () => sthm(@ssrfun.thm("congr1")))
  log.attempt("Ssrfun.congr2", () => sthm(@ssrfun.thm("congr2")))
  log.attempt("Ssrfun.eq_ext", () => sthm(@ssrfun.thm("eq_ext")))
  log.attempt("Ssrfun.injective", () => sthm(@ssrfun.thm("injective")))
  log.attempt("Ssrfun.cancel", () => sthm(@ssrfun.thm("cancel")))
  log.attempt("Ssrfun.pcancel", () => sthm(@ssrfun.thm("pcancel")))
  log.attempt("Ssrfun.ocancel", () => sthm(@ssrfun.thm("ocancel")))
  log.attempt("Ssrfun.can_pcan", () => sthm(@ssrfun.thm("can_pcan#v1")))
  log.attempt("Ssrfun.pcan_inj", () => sthm(@ssrfun.thm("pcan_inj#v1")))
  log.attempt("Ssrfun.can_inj", () => sthm(@ssrfun.thm("can_inj#v1")))
  log.attempt("Ssrfun.canLR", () => sthm(@ssrfun.thm("canLR#v1")))
  log.attempt("Ssrfun.canRL", () => sthm(@ssrfun.thm("canRL#v1")))
  log.attempt("Ssrfun.some_inj", () => sthm(@ssrfun.thm("some_inj")))
  log.attempt("Ssrfun.inj_id", () => sthm(@ssrfun.thm("inj_id#v1")))
  log.attempt("Ssrfun.inj_can_sym", () => sthm(@ssrfun.thm("inj_can_sym#v1")))
  log.attempt("Ssrfun.inj_comp", () => sthm(@ssrfun.thm("inj_comp#v1")))
  log.attempt("Ssrfun.can_comp", () => sthm(@ssrfun.thm("can_comp#v1")))
  log.attempt("Ssrfun.pcan_pcomp", () => sthm(@ssrfun.thm("pcan_pcomp#v1")))
  log.attempt("Ssrfun.eq_inj", () => sthm(@ssrfun.thm("eq_inj#v1")))
  log.attempt("Ssrfun.eq_can", () => sthm(@ssrfun.thm("eq_can#v1")))
  log.attempt("Ssrfun.inj_can_eq", () => sthm(@ssrfun.thm("inj_can_eq#v1")))
  log.attempt("Ssrfun.bijective", () => sthm(@ssrfun.thm("bijective")))
  log.attempt("Ssrfun.bij_inj", () => sthm(@ssrfun.thm("bij_inj#v1")))
  log.attempt("Ssrfun.bij_can_sym", () => sthm(@ssrfun.thm("bij_can_sym#v1")))
  log.attempt("Ssrfun.bij_can_eq", () => sthm(@ssrfun.thm("bij_can_eq#v1")))
  log.attempt("Ssrfun.eq_bij", () => sthm(@ssrfun.thm("eq_bij#v1")))
  log.attempt("Ssrfun.bij_comp", () => sthm(@ssrfun.thm("bij_comp#v1")))
  log.attempt("Ssrfun.bij_can_bij", () => sthm(@ssrfun.thm("bij_can_bij#v1")))
  log.attempt("Ssrfun.involutive", () => sthm(@ssrfun.thm("involutive")))
  log.attempt("Ssrfun.inv_inj", () => sthm(@ssrfun.thm("inv_inj#v1")))
  log.attempt("Ssrfun.inv_bij", () => sthm(@ssrfun.thm("inv_bij#v1")))
  log.attempt("Ssrfun.left_inverse", () => sthm(@ssrfun.thm("left_inverse")))
  log.attempt("Ssrfun.right_inverse", () => sthm(@ssrfun.thm("right_inverse")))
  log.attempt("Ssrfun.left_injective", () => sthm(@ssrfun.thm("left_injective")))
  log.attempt("Ssrfun.right_injective", () => sthm(@ssrfun.thm("right_injective")))
  log.attempt("Ssrfun.right_id", () => sthm(@ssrfun.thm("right_id")))
  log.attempt("Ssrfun.left_zero", () => sthm(@ssrfun.thm("left_zero")))
  log.attempt("Ssrfun.right_commutative", () => {
    sthm(@ssrfun.thm("right_commutative"))
  })
  log.attempt("Ssrfun.left_distributive", () => {
    sthm(@ssrfun.thm("left_distributive"))
  })
  log.attempt("Ssrfun.right_loop", () => sthm(@ssrfun.thm("right_loop")))
  log.attempt("Ssrfun.rev_right_loop", () => sthm(@ssrfun.thm("rev_right_loop")))
  log.attempt("Ssrfun.left_id", () => sthm(@ssrfun.thm("left_id")))
  log.attempt("Ssrfun.right_zero", () => sthm(@ssrfun.thm("right_zero")))
  log.attempt("Ssrfun.left_commutative", () => sthm(@ssrfun.thm("left_commutative")))
  log.attempt("Ssrfun.right_distributive", () => {
    sthm(@ssrfun.thm("right_distributive"))
  })
  log.attempt("Ssrfun.left_loop", () => sthm(@ssrfun.thm("left_loop")))
  log.attempt("Ssrfun.rev_left_loop", () => sthm(@ssrfun.thm("rev_left_loop")))
  log.attempt("Ssrfun.self_inverse", () => sthm(@ssrfun.thm("self_inverse")))
  log.attempt("Ssrfun.commutative", () => sthm(@ssrfun.thm("commutative")))
  log.attempt("Ssrfun.idempotent", () => sthm(@ssrfun.thm("idempotent")))
  log.attempt("Ssrfun.associative", () => sthm(@ssrfun.thm("associative")))
  // END generated theorem list
  let _ = @term_syntax.parse_term
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).to_array().join(" ")
  })
  log.attempt("constants", () => {
    @kernel.constants().map(c => c.0).to_array().join(" ")
  })
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  // END EXTRA
  log.probe_counters()
  @testkit.check_axioms()
  inspect(
    @testkit.normalize_times(log.contents()),
    content=(
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Warning: inventing type variables
      #|Formal_ineqs/lib/ssrfun quotations (72):
      #|  \226\136\128 f : (_) -> _, \226\136\128 x : _, \226\136\128 y : _, (oapp : ((_) -> _, _, Option[_]) -> _)(f, x, SOME(y)) == f(y) && oapp(f, x, NONE) == x
      #|  (odflt : (_, Option[_]) -> _) == oapp(I)
      #|  (obind : ((_) -> Option[_], Option[_]) -> Option[_])((f : (_) -> Option[_])) == oapp(f, NONE)
      #|  (omap : ((_) -> _, Option[_]) -> Option[_])((f : (_) -> _)) == obind((x : _) => SOME(f(x)))
      #|  (pcomp : ((_) -> Option[_], (_) -> Option[_], _) -> Option[_])((f : (_) -> Option[_]), (g : (_) -> Option[_]), (x : _)) == obind(f, g(x))
      #|  (\226\136\128 y : _, odflt((x : _), SOME(y)) == y) && odflt(x, NONE) == x
      #|  obind((f : (_) -> Option[_]), NONE) == NONE && (\226\136\128 x : _, obind(f, SOME(x)) == f(x))
      #|  omap((f : (_) -> _), NONE) == NONE && (\226\136\128 x : _, omap(f, SOME(x)) == SOME(f(x)))
      #|  (x : _) == (y : _) \226\134\146 y == x
      #|  (x : _) == (y : _) \226\134\146 y == (z : _) \226\134\146 x == z
      #|  (x : _) == (y : _) \226\134\146 (f : (_) -> _)(x) == f(y)
      #|  (x1 : _) == (y1 : _) \226\134\146 (x2 : _) == (y2 : _) \226\134\146 (f : (_, _) -> _)(x1, x2) == f(y1, y2)
      #|  (\226\136\128 x : _, (f : (_) -> _)(x) == (g : (_) -> _)(x)) == (f == g)
      #|  :(A) -> R
      #|  (injective : ((_) -> _) -> Bool)((f : (_) -> _)) == (\226\136\128 x1 : _, \226\136\128 x2 : _, f(x1) == f(x2) \226\134\146 x1 == x2)
      #|  (cancel : ((_) -> _, (_) -> _) -> Bool)((f : (_) -> _), (g : (_) -> _)) == (\226\136\128 x : _, g(f(x)) == x)
      #|  (pcancel : ((_) -> _, (_) -> Option[_]) -> Bool)((f : (_) -> _), (g : (_) -> Option[_])) == (\226\136\128 x : _, g(f(x)) == SOME(x))
      #|  (ocancel : ((_) -> Option[_], (_) -> _) -> Bool)((g : (_) -> Option[_]), (h : (_) -> _)) == (\226\136\128 x : _, oapp(h, x, g(x)) == x)
      #|  cancel((f : (_) -> _), (g : (_) -> _)) \226\134\146 pcancel(f, (y : _) => SOME(g(y)))
      #|  pcancel((f : (_) -> _), (g : (_) -> Option[_])) \226\134\146 injective(f)
      #|  cancel((f : (_) -> _), (g : (_) -> _)) \226\134\146 injective(f)
      #|  cancel((f : (_) -> _), (g : (_) -> _)) \226\134\146 (x : _) == f((y : _)) \226\134\146 g(x) == y
      #|  cancel((f : (_) -> _), (g : (_) -> _)) \226\134\146 f((x : _)) == (y : _) \226\134\146 x == g(y)
      #|  (injective : ((_) -> Option[_]) -> Bool)((SOME : (_) -> Option[_]))
      #|  :(B) -> A
      #|  :(B) -> A
      #|  :(C) -> B
      #|  (injective : ((_) -> _) -> Bool)((I : (_) -> _))
      #|  cancel((f : (_) -> _), (f' : (_) -> _)) \226\134\146 injective(f') \226\134\146 cancel(f', f)
      #|  injective((f : (_) -> _)) \226\134\146 injective((h : (_) -> _)) \226\134\146 injective(o(f, h))
      #|  cancel((f : (_) -> _), (f' : (_) -> _)) \226\134\146 cancel((h : (_) -> _), (h' : (_) -> _)) \226\134\146 cancel(o(f, h), o(h', f'))
      #|  pcancel((f : (_) -> _), (f' : (_) -> Option[_])) \226\134\146 pcancel((h : (_) -> _), (h' : (_) -> Option[_])) \226\134\146 pcancel(o(f, h), pcomp(h', f'))
      #|  injective((f : (_) -> _)) \226\134\146 (\226\136\128 x : _, f(x) == (g : (_) -> _)(x)) \226\134\146 injective(g)
      #|  cancel((f : (_) -> _), (f' : (_) -> _)) \226\134\146 (\226\136\128 x : _, f(x) == (g : (_) -> _)(x)) \226\134\146 (\226\136\128 x : _, f'(x) == (g' : (_) -> _)(x)) \226\134\146 cancel(g, g')
      #|  cancel((f : (_) -> _), (f' : (_) -> _)) \226\134\146 injective(f') \226\134\146 cancel((g : (_) -> _), f') \226\134\146 f == g
      #|  :(B) -> A
      #|  (bijective : ((_) -> _) -> Bool)((f : (_) -> _)) == (\226\136\131 g : (_) -> _, cancel(f, g) && cancel(g, f))
      #|  bijective((f : (_) -> _))
      #|  injective((f : (_) -> _))
      #|  cancel((f' : (_) -> _), (f : (_) -> _)) == cancel(f, f')
      #|  cancel((f : (_) -> _), (f' : (_) -> _)) \226\134\146 cancel(f, (f'' : (_) -> _)) \226\134\146 f' == f''
      #|  :(BB) -> AA
      #|  :(CC) -> BB
      #|  bijective((f : (_) -> _)) \226\134\146 (\226\136\128 g : (_) -> _, (\226\136\128 x : _, f(x) == g(x)) \226\134\146 bijective(g))
      #|  o((r : (_) -> _), (g : (_) -> _))
      #|  bijective((f : (_) -> _)) \226\134\146 bijective((h : (_) -> _)) \226\134\146 bijective(o(f, h))
      #|  bijective((f : (_) -> _)) \226\134\146 (\226\136\128 f' : (_) -> _, cancel(f, f') \226\134\146 bijective(f'))
      #|  :(A) -> A
      #|  (involutive : ((_) -> _) -> Bool)((f : (_) -> _)) == cancel(f, f)
      #|  involutive((f : (_) -> _))
      #|  injective((f : (_) -> _))
      #|  bijective((f : (_) -> _))
      #|  (left_inverse : (_, (Real) -> Real, (Real, Real) -> _) -> Bool)((e : _), inv, (op : (Real, Real) -> _)) == (\226\136\128 x : Real, op(inv(x), x) == e)
      #|  (right_inverse : (_, (Real) -> Real, (Real, Real) -> _) -> Bool)((e : _), inv, (op : (Real, Real) -> _)) == (\226\136\128 x : Real, op(x, inv(x)) == e)
      #|  (left_injective : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (\226\136\128 x : _, injective((y : _) => op(y, x)))
      #|  (right_injective : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (\226\136\128 y : _, injective(op(y)))
      #|  (right_id : (_, (_, _) -> _) -> Bool)((e : _), (op : (_, _) -> _)) == (\226\136\128 x : _, op(x, e) == x)
      #|  (left_zero : (_, (_, _) -> _) -> Bool)((z : _), (op : (_, _) -> _)) == (\226\136\128 x : _, op(z, x) == z)
      #|  (right_commutative : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (\226\136\128 x : _, \226\136\128 y : _, \226\136\128 z : _, op(op(x, y), z) == op(op(x, z), y))
      #|  (left_distributive : ((_, _) -> _, (_, _) -> _) -> Bool)((op : (_, _) -> _), (add : (_, _) -> _)) == (\226\136\128 x : _, \226\136\128 y : _, \226\136\128 z : _, op(add(x, y), z) == add(op(x, z), op(y, z)))
      #|  (right_loop : ((Real) -> Real, (_, Real) -> _) -> Bool)(inv, (op : (_, Real) -> _)) == (\226\136\128 y : Real, cancel((x : _) => op(x, y), (x : _) => op(x, inv(y))))
      #|  (rev_right_loop : ((Real) -> Real, (_, Real) -> _) -> Bool)(inv, (op : (_, Real) -> _)) == (\226\136\128 y : Real, cancel((x : _) => op(x, inv(y)), (x : _) => op(x, y)))
      #|  (left_id : (_, (_, _) -> _) -> Bool)((e : _), (op : (_, _) -> _)) == (\226\136\128 x : _, op(e, x) == x)
      #|  (right_zero : (_, (_, _) -> _) -> Bool)((z : _), (op : (_, _) -> _)) == (\226\136\128 x : _, op(x, z) == z)
      #|  (left_commutative : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (\226\136\128 x : _, \226\136\128 y : _, \226\136\128 z : _, op(x, op(y, z)) == op(y, op(x, z)))
      #|  (right_distributive : ((_, _) -> _, (_, _) -> _) -> Bool)((op : (_, _) -> _), (add : (_, _) -> _)) == (\226\136\128 x : _, \226\136\128 y : _, \226\136\128 z : _, op(x, add(y, z)) == add(op(x, y), op(x, z)))
      #|  (left_loop : ((Real) -> Real, (Real, _) -> _) -> Bool)(inv, (op : (Real, _) -> _)) == (\226\136\128 x : Real, cancel(op(x), op(inv(x))))
      #|  (rev_left_loop : ((Real) -> Real, (Real, _) -> _) -> Bool)(inv, (op : (Real, _) -> _)) == (\226\136\128 x : Real, cancel(op(inv(x)), op(x)))
      #|  (self_inverse : (_, (_, _) -> _) -> Bool)((e : _), (op : (_, _) -> _)) == (\226\136\128 x : _, op(x, x) == e)
      #|  (commutative : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (\226\136\128 x : _, \226\136\128 y : _, op(x, y) == op(y, x))
      #|  (idempotent : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (\226\136\128 x : _, op(x, x) == x)
      #|  (associative : ((_, _) -> _) -> Bool)((op : (_, _) -> _)) == (\226\136\128 x : _, \226\136\128 y : _, \226\136\128 z : _, op(x, op(y, z)) == op(op(x, y), z))
      #|Ssrfun.oapp =  |- (#forall:fun(fun(fun('?1,'?2),bool),bool) (\f:fun('?1,'?2). (#forall:fun(fun('?2,bool),bool) (\x:'?2. (#forall:fun(fun('?1,bool),bool) (\y:'?1. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun('?2,fun('?2,bool)) (((#oapp:fun(fun('?1,'?2),fun('?2,fun(option('?1),'?2))) f:fun('?1,'?2)) x:'?2) (#SOME:fun('?1,option('?1)) y:'?1))) (f:fun('?1,'?2) y:'?1))) ((#=:fun('?2,fun('?2,bool)) (((#oapp:fun(fun('?1,'?2),fun('?2,fun(option('?1),'?2))) f:fun('?1,'?2)) x:'?2) #NONE:option('?1))) x:'?2))))))))
      #|Ssrfun.odflt =  |- ((#=:fun(fun('?3,fun(option('?3),'?3)),fun(fun('?3,fun(option('?3),'?3)),bool)) #odflt:fun('?3,fun(option('?3),'?3))) (#oapp:fun(fun('?3,'?3),fun('?3,fun(option('?3),'?3))) #I:fun('?3,'?3)))
      #|Ssrfun.obind =  |- (#forall:fun(fun(fun('?4,option('?5)),bool),bool) (\f:fun('?4,option('?5)). ((#=:fun(fun(option('?4),option('?5)),fun(fun(option('?4),option('?5)),bool)) (#obind:fun(fun('?4,option('?5)),fun(option('?4),option('?5))) f:fun('?4,option('?5)))) ((#oapp:fun(fun('?4,option('?5)),fun(option('?5),fun(option('?4),option('?5)))) f:fun('?4,option('?5))) #NONE:option('?5)))))
      #|Ssrfun.omap =  |- (#forall:fun(fun(fun('?6,'?7),bool),bool) (\f:fun('?6,'?7). ((#=:fun(fun(option('?6),option('?7)),fun(fun(option('?6),option('?7)),bool)) (#omap:fun(fun('?6,'?7),fun(option('?6),option('?7))) f:fun('?6,'?7))) (#obind:fun(fun('?6,option('?7)),fun(option('?6),option('?7))) (\x:'?6. (#SOME:fun('?7,option('?7)) (f:fun('?6,'?7) x:'?6)))))))
      #|Ssrfun.pcomp =  |- (#forall:fun(fun(fun('?8,option('?9)),bool),bool) (\f:fun('?8,option('?9)). (#forall:fun(fun(fun('?10,option('?8)),bool),bool) (\g:fun('?10,option('?8)). (#forall:fun(fun('?10,bool),bool) (\x:'?10. ((#=:fun(option('?9),fun(option('?9),bool)) (((#pcomp:fun(fun('?8,option('?9)),fun(fun('?10,option('?8)),fun('?10,option('?9)))) f:fun('?8,option('?9))) g:fun('?10,option('?8))) x:'?10)) ((#obind:fun(fun('?8,option('?9)),fun(option('?8),option('?9))) f:fun('?8,option('?9))) (g:fun('?10,option('?8)) x:'?10)))))))))
      #|Ssrfun.odflt_alt =  |- (#forall:fun(fun('?11,bool),bool) (\x:'?11. ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?11,bool),bool) (\y:'?11. ((#=:fun('?11,fun('?11,bool)) ((#odflt:fun('?11,fun(option('?11),'?11)) x:'?11) (#SOME:fun('?11,option('?11)) y:'?11))) y:'?11)))) ((#=:fun('?11,fun('?11,bool)) ((#odflt:fun('?11,fun(option('?11),'?11)) x:'?11) #NONE:option('?11))) x:'?11))))
      #|Ssrfun.obind_alt =  |- (#forall:fun(fun(fun('?12,option('?13)),bool),bool) (\f:fun('?12,option('?13)). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(option('?13),fun(option('?13),bool)) ((#obind:fun(fun('?12,option('?13)),fun(option('?12),option('?13))) f:fun('?12,option('?13))) #NONE:option('?12))) #NONE:option('?13))) (#forall:fun(fun('?12,bool),bool) (\x:'?12. ((#=:fun(option('?13),fun(option('?13),bool)) ((#obind:fun(fun('?12,option('?13)),fun(option('?12),option('?13))) f:fun('?12,option('?13))) (#SOME:fun('?12,option('?12)) x:'?12))) (f:fun('?12,option('?13)) x:'?12)))))))
      #|Ssrfun.omap_alt =  |- (#forall:fun(fun(fun('?14,'?15),bool),bool) (\f:fun('?14,'?15). ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(option('?15),fun(option('?15),bool)) ((#omap:fun(fun('?14,'?15),fun(option('?14),option('?15))) f:fun('?14,'?15)) #NONE:option('?14))) #NONE:option('?15))) (#forall:fun(fun('?14,bool),bool) (\x:'?14. ((#=:fun(option('?15),fun(option('?15),bool)) ((#omap:fun(fun('?14,'?15),fun(option('?14),option('?15))) f:fun('?14,'?15)) (#SOME:fun('?14,option('?14)) x:'?14))) (#SOME:fun('?15,option('?15)) (f:fun('?14,'?15) x:'?14))))))))
      #|Ssrfun.eq_sym =  |- (#forall:fun(fun('?16,bool),bool) (\x:'?16. (#forall:fun(fun('?16,bool),bool) (\y:'?16. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?16,fun('?16,bool)) x:'?16) y:'?16)) ((#=:fun('?16,fun('?16,bool)) y:'?16) x:'?16))))))
      #|Ssrfun.eq_trans =  |- (#forall:fun(fun('?17,bool),bool) (\x:'?17. (#forall:fun(fun('?17,bool),bool) (\y:'?17. (#forall:fun(fun('?17,bool),bool) (\z:'?17. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?17,fun('?17,bool)) x:'?17) y:'?17)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?17,fun('?17,bool)) y:'?17) z:'?17)) ((#=:fun('?17,fun('?17,bool)) x:'?17) z:'?17)))))))))
      #|Ssrfun.f_equal =  |- (#forall:fun(fun(fun('?18,'?19),bool),bool) (\f:fun('?18,'?19). (#forall:fun(fun('?18,bool),bool) (\x:'?18. (#forall:fun(fun('?18,bool),bool) (\y:'?18. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?18,fun('?18,bool)) x:'?18) y:'?18)) ((#=:fun('?19,fun('?19,bool)) (f:fun('?18,'?19) x:'?18)) (f:fun('?18,'?19) y:'?18)))))))))
      #|Ssrfun.f_equal2 =  |- (#forall:fun(fun(fun('?20,fun('?21,'?22)),bool),bool) (\f:fun('?20,fun('?21,'?22)). (#forall:fun(fun('?20,bool),bool) (\x1:'?20. (#forall:fun(fun('?20,bool),bool) (\y1:'?20. (#forall:fun(fun('?21,bool),bool) (\x2:'?21. (#forall:fun(fun('?21,bool),bool) (\y2:'?21. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?20,fun('?20,bool)) x1:'?20) y1:'?20)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?21,fun('?21,bool)) x2:'?21) y2:'?21)) ((#=:fun('?22,fun('?22,bool)) ((f:fun('?20,fun('?21,'?22)) x1:'?20) x2:'?21)) ((f:fun('?20,fun('?21,'?22)) y1:'?20) y2:'?21))))))))))))))
      #|Ssrfun.erefl =  |- (#forall:fun(fun('?16,bool),bool) (\x:'?16. (#forall:fun(fun('?16,bool),bool) (\y:'?16. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?16,fun('?16,bool)) x:'?16) y:'?16)) ((#=:fun('?16,fun('?16,bool)) y:'?16) x:'?16))))))
      #|Ssrfun.esym =  |- (#forall:fun(fun('?16,bool),bool) (\x:'?16. (#forall:fun(fun('?16,bool),bool) (\y:'?16. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?16,fun('?16,bool)) x:'?16) y:'?16)) ((#=:fun('?16,fun('?16,bool)) y:'?16) x:'?16))))))
      #|Ssrfun.etrans =  |- (#forall:fun(fun('?17,bool),bool) (\x:'?17. (#forall:fun(fun('?17,bool),bool) (\y:'?17. (#forall:fun(fun('?17,bool),bool) (\z:'?17. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?17,fun('?17,bool)) x:'?17) y:'?17)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?17,fun('?17,bool)) y:'?17) z:'?17)) ((#=:fun('?17,fun('?17,bool)) x:'?17) z:'?17)))))))))
      #|Ssrfun.congr1 =  |- (#forall:fun(fun(fun('?18,'?19),bool),bool) (\f:fun('?18,'?19). (#forall:fun(fun('?18,bool),bool) (\x:'?18. (#forall:fun(fun('?18,bool),bool) (\y:'?18. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?18,fun('?18,bool)) x:'?18) y:'?18)) ((#=:fun('?19,fun('?19,bool)) (f:fun('?18,'?19) x:'?18)) (f:fun('?18,'?19) y:'?18)))))))))
      #|Ssrfun.congr2 =  |- (#forall:fun(fun(fun('?20,fun('?21,'?22)),bool),bool) (\f:fun('?20,fun('?21,'?22)). (#forall:fun(fun('?20,bool),bool) (\x1:'?20. (#forall:fun(fun('?20,bool),bool) (\y1:'?20. (#forall:fun(fun('?21,bool),bool) (\x2:'?21. (#forall:fun(fun('?21,bool),bool) (\y2:'?21. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?20,fun('?20,bool)) x1:'?20) y1:'?20)) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?21,fun('?21,bool)) x2:'?21) y2:'?21)) ((#=:fun('?22,fun('?22,bool)) ((f:fun('?20,fun('?21,'?22)) x1:'?20) x2:'?21)) ((f:fun('?20,fun('?21,'?22)) y1:'?20) y2:'?21))))))))))))))
      #|Ssrfun.eq_ext =  |- (#forall:fun(fun(fun('?23,'?24),bool),bool) (\f:fun('?23,'?24). (#forall:fun(fun(fun('?23,'?24),bool),bool) (\g:fun('?23,'?24). ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun('?23,bool),bool) (\x:'?23. ((#=:fun('?24,fun('?24,bool)) (f:fun('?23,'?24) x:'?23)) (g:fun('?23,'?24) x:'?23))))) ((#=:fun(fun('?23,'?24),fun(fun('?23,'?24),bool)) f:fun('?23,'?24)) g:fun('?23,'?24)))))))
      #|Ssrfun.injective =  |- (#forall:fun(fun(fun('?25,'?26),bool),bool) (\f:fun('?25,'?26). ((#=:fun(bool,fun(bool,bool)) (#injective:fun(fun('?25,'?26),bool) f:fun('?25,'?26))) (#forall:fun(fun('?25,bool),bool) (\x1:'?25. (#forall:fun(fun('?25,bool),bool) (\x2:'?25. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('?26,fun('?26,bool)) (f:fun('?25,'?26) x1:'?25)) (f:fun('?25,'?26) x2:'?25))) ((#=:fun('?25,fun('?25,bool)) x1:'?25) x2:'?25)))))))))
      #|Ssrfun.cancel =  |- (#forall:fun(fun(fun('?27,'?28),bool),bool) (\g:fun('?27,'?28). (#forall:fun(fun(fun('?28,'?27),bool),bool) (\f:fun('?28,'?27). ((#=:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('?28,'?27),fun(fun('?27,'?28),bool)) f:fun('?28,'?27)) g:fun('?27,'?28))) (#forall:fun(fun('?28,bool),bool) (\x:'?28. ((#=:fun('?28,fun('?28,bool)) (g:fun('?27,'?28) (f:fun('?28,'?27) x:'?28))) x:'?28))))))))
      #|Ssrfun.pcancel =  |- (#forall:fun(fun(fun('?29,option('?30)),bool),bool) (\g:fun('?29,option('?30)). (#forall:fun(fun(fun('?30,'?29),bool),bool) (\f:fun('?30,'?29). ((#=:fun(bool,fun(bool,bool)) ((#pcancel:fun(fun('?30,'?29),fun(fun('?29,option('?30)),bool)) f:fun('?30,'?29)) g:fun('?29,option('?30)))) (#forall:fun(fun('?30,bool),bool) (\x:'?30. ((#=:fun(option('?30),fun(option('?30),bool)) (g:fun('?29,option('?30)) (f:fun('?30,'?29) x:'?30))) (#SOME:fun('?30,option('?30)) x:'?30)))))))))
      #|Ssrfun.ocancel =  |- (#forall:fun(fun(fun('?31,'?32),bool),bool) (\h:fun('?31,'?32). (#forall:fun(fun(fun('?32,option('?31)),bool),bool) (\g:fun('?32,option('?31)). ((#=:fun(bool,fun(bool,bool)) ((#ocancel:fun(fun('?32,option('?31)),fun(fun('?31,'?32),bool)) g:fun('?32,option('?31))) h:fun('?31,'?32))) (#forall:fun(fun('?32,bool),bool) (\x:'?32. ((#=:fun('?32,fun('?32,bool)) (((#oapp:fun(fun('?31,'?32),fun('?32,fun(option('?31),'?32))) h:fun('?31,'?32)) x:'?32) (g:fun('?32,option('?31)) x:'?32))) x:'?32))))))))
      #|Ssrfun.can_pcan =  |- (#forall:fun(fun(fun('A,'R),bool),bool) (\f:fun('A,'R). (#forall:fun(fun(fun('R,'A),bool),bool) (\g:fun('R,'A). ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('A,'R),fun(fun('R,'A),bool)) f:fun('A,'R)) g:fun('R,'A))) ((#pcancel:fun(fun('A,'R),fun(fun('R,option('A)),bool)) f:fun('A,'R)) (\y:'R. (#SOME:fun('A,option('A)) (g:fun('R,'A) y:'R)))))))))
      #|Ssrfun.pcan_inj =  |- (#forall:fun(fun(fun('A,'R),bool),bool) (\f:fun('A,'R). (#forall:fun(fun(fun('R,option('A)),bool),bool) (\g:fun('R,option('A)). ((#==>:fun(bool,fun(bool,bool)) ((#pcancel:fun(fun('A,'R),fun(fun('R,option('A)),bool)) f:fun('A,'R)) g:fun('R,option('A)))) (#injective:fun(fun('A,'R),bool) f:fun('A,'R)))))))
      #|Ssrfun.can_inj =  |- (#forall:fun(fun(fun('A,'R),bool),bool) (\f:fun('A,'R). (#forall:fun(fun(fun('R,'A),bool),bool) (\g:fun('R,'A). ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('A,'R),fun(fun('R,'A),bool)) f:fun('A,'R)) g:fun('R,'A))) (#injective:fun(fun('A,'R),bool) f:fun('A,'R)))))))
      #|Ssrfun.canLR =  |- (#forall:fun(fun(fun('A,'R),bool),bool) (\f:fun('A,'R). (#forall:fun(fun(fun('R,'A),bool),bool) (\g:fun('R,'A). (#forall:fun(fun('R,bool),bool) (\x:'R. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('A,'R),fun(fun('R,'A),bool)) f:fun('A,'R)) g:fun('R,'A))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('R,fun('R,bool)) x:'R) (f:fun('A,'R) y:'A))) ((#=:fun('A,fun('A,bool)) (g:fun('R,'A) x:'R)) y:'A)))))))))))
      #|Ssrfun.canRL =  |- (#forall:fun(fun(fun('A,'R),bool),bool) (\f:fun('A,'R). (#forall:fun(fun(fun('R,'A),bool),bool) (\g:fun('R,'A). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('R,bool),bool) (\y:'R. ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('A,'R),fun(fun('R,'A),bool)) f:fun('A,'R)) g:fun('R,'A))) ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('R,fun('R,bool)) (f:fun('A,'R) x:'A)) y:'R)) ((#=:fun('A,fun('A,bool)) x:'A) (g:fun('R,'A) y:'R))))))))))))
      #|Ssrfun.some_inj =  |- (#injective:fun(fun('?33,option('?33)),bool) #SOME:fun('?33,option('?33)))
      #|Ssrfun.inj_id =  |- (#injective:fun(fun('?34,'?34),bool) #I:fun('?34,'?34))
      #|Ssrfun.inj_can_sym =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). (#forall:fun(fun(fun('A,'B),bool),bool) (\f':fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('B,'A),fun(fun('A,'B),bool)) f:fun('B,'A)) f':fun('A,'B))) ((#==>:fun(bool,fun(bool,bool)) (#injective:fun(fun('A,'B),bool) f':fun('A,'B))) ((#cancel:fun(fun('A,'B),fun(fun('B,'A),bool)) f':fun('A,'B)) f:fun('B,'A))))))))
      #|Ssrfun.inj_comp =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). (#forall:fun(fun(fun('C,'B),bool),bool) (\h:fun('C,'B). ((#==>:fun(bool,fun(bool,bool)) (#injective:fun(fun('B,'A),bool) f:fun('B,'A))) ((#==>:fun(bool,fun(bool,bool)) (#injective:fun(fun('C,'B),bool) h:fun('C,'B))) (#injective:fun(fun('C,'A),bool) ((#o:fun(fun('B,'A),fun(fun('C,'B),fun('C,'A))) f:fun('B,'A)) h:fun('C,'B)))))))))
      #|Ssrfun.can_comp =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). (#forall:fun(fun(fun('C,'B),bool),bool) (\h:fun('C,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\f':fun('A,'B). (#forall:fun(fun(fun('B,'C),bool),bool) (\h':fun('B,'C). ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('B,'A),fun(fun('A,'B),bool)) f:fun('B,'A)) f':fun('A,'B))) ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('C,'B),fun(fun('B,'C),bool)) h:fun('C,'B)) h':fun('B,'C))) ((#cancel:fun(fun('C,'A),fun(fun('A,'C),bool)) ((#o:fun(fun('B,'A),fun(fun('C,'B),fun('C,'A))) f:fun('B,'A)) h:fun('C,'B))) ((#o:fun(fun('B,'C),fun(fun('A,'B),fun('A,'C))) h':fun('B,'C)) f':fun('A,'B)))))))))))))
      #|Ssrfun.pcan_pcomp =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). (#forall:fun(fun(fun('C,'B),bool),bool) (\h:fun('C,'B). (#forall:fun(fun(fun('A,option('B)),bool),bool) (\f':fun('A,option('B)). (#forall:fun(fun(fun('B,option('C)),bool),bool) (\h':fun('B,option('C)). ((#==>:fun(bool,fun(bool,bool)) ((#pcancel:fun(fun('B,'A),fun(fun('A,option('B)),bool)) f:fun('B,'A)) f':fun('A,option('B)))) ((#==>:fun(bool,fun(bool,bool)) ((#pcancel:fun(fun('C,'B),fun(fun('B,option('C)),bool)) h:fun('C,'B)) h':fun('B,option('C)))) ((#pcancel:fun(fun('C,'A),fun(fun('A,option('C)),bool)) ((#o:fun(fun('B,'A),fun(fun('C,'B),fun('C,'A))) f:fun('B,'A)) h:fun('C,'B))) ((#pcomp:fun(fun('B,option('C)),fun(fun('A,option('B)),fun('A,option('C)))) h':fun('B,option('C))) f':fun('A,option('B))))))))))))))
      #|Ssrfun.eq_inj =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). (#forall:fun(fun(fun('B,'A),bool),bool) (\g:fun('B,'A). ((#==>:fun(bool,fun(bool,bool)) (#injective:fun(fun('B,'A),bool) f:fun('B,'A))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('B,bool),bool) (\x:'B. ((#=:fun('A,fun('A,bool)) (f:fun('B,'A) x:'B)) (g:fun('B,'A) x:'B))))) (#injective:fun(fun('B,'A),bool) g:fun('B,'A))))))))
      #|Ssrfun.eq_can =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). (#forall:fun(fun(fun('B,'A),bool),bool) (\g:fun('B,'A). (#forall:fun(fun(fun('A,'B),bool),bool) (\f':fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\g':fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('B,'A),fun(fun('A,'B),bool)) f:fun('B,'A)) f':fun('A,'B))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('B,bool),bool) (\x:'B. ((#=:fun('A,fun('A,bool)) (f:fun('B,'A) x:'B)) (g:fun('B,'A) x:'B))))) ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun('B,fun('B,bool)) (f':fun('A,'B) x:'A)) (g':fun('A,'B) x:'A))))) ((#cancel:fun(fun('B,'A),fun(fun('A,'B),bool)) g:fun('B,'A)) g':fun('A,'B)))))))))))))
      #|Ssrfun.inj_can_eq =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). (#forall:fun(fun(fun('B,'A),bool),bool) (\g:fun('B,'A). (#forall:fun(fun(fun('A,'B),bool),bool) (\f':fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('B,'A),fun(fun('A,'B),bool)) f:fun('B,'A)) f':fun('A,'B))) ((#==>:fun(bool,fun(bool,bool)) (#injective:fun(fun('A,'B),bool) f':fun('A,'B))) ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('B,'A),fun(fun('A,'B),bool)) g:fun('B,'A)) f':fun('A,'B))) ((#=:fun(fun('B,'A),fun(fun('B,'A),bool)) f:fun('B,'A)) g:fun('B,'A)))))))))))
      #|Ssrfun.bijective =  |- (#forall:fun(fun(fun('?35,'?36),bool),bool) (\f:fun('?35,'?36). ((#=:fun(bool,fun(bool,bool)) (#bijective:fun(fun('?35,'?36),bool) f:fun('?35,'?36))) (#?:fun(fun(fun('?36,'?35),bool),bool) (\g:fun('?36,'?35). ((#/\:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('?35,'?36),fun(fun('?36,'?35),bool)) f:fun('?35,'?36)) g:fun('?36,'?35))) ((#cancel:fun(fun('?36,'?35),fun(fun('?35,'?36),bool)) g:fun('?36,'?35)) f:fun('?35,'?36))))))))
      #|Ssrfun.bij_inj =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). ((#==>:fun(bool,fun(bool,bool)) (#bijective:fun(fun('B,'A),bool) f:fun('B,'A))) (#injective:fun(fun('B,'A),bool) f:fun('B,'A)))))
      #|Ssrfun.bij_can_sym =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). ((#==>:fun(bool,fun(bool,bool)) (#bijective:fun(fun('B,'A),bool) f:fun('B,'A))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f':fun('A,'B). ((#=:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('A,'B),fun(fun('B,'A),bool)) f':fun('A,'B)) f:fun('B,'A))) ((#cancel:fun(fun('B,'A),fun(fun('A,'B),bool)) f:fun('B,'A)) f':fun('A,'B))))))))
      #|Ssrfun.bij_can_eq =  |- (#forall:fun(fun(fun('B,'A),bool),bool) (\f:fun('B,'A). ((#==>:fun(bool,fun(bool,bool)) (#bijective:fun(fun('B,'A),bool) f:fun('B,'A))) (#forall:fun(fun(fun('A,'B),bool),bool) (\f':fun('A,'B). (#forall:fun(fun(fun('A,'B),bool),bool) (\f'':fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('B,'A),fun(fun('A,'B),bool)) f:fun('B,'A)) f':fun('A,'B))) ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('B,'A),fun(fun('A,'B),bool)) f:fun('B,'A)) f'':fun('A,'B))) ((#=:fun(fun('A,'B),fun(fun('A,'B),bool)) f':fun('A,'B)) f'':fun('A,'B)))))))))))
      #|Ssrfun.eq_bij =  |- (#forall:fun(fun(fun('BB,'AA),bool),bool) (\f:fun('BB,'AA). ((#==>:fun(bool,fun(bool,bool)) (#bijective:fun(fun('BB,'AA),bool) f:fun('BB,'AA))) (#forall:fun(fun(fun('BB,'AA),bool),bool) (\g:fun('BB,'AA). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('BB,bool),bool) (\x:'BB. ((#=:fun('AA,fun('AA,bool)) (f:fun('BB,'AA) x:'BB)) (g:fun('BB,'AA) x:'BB))))) (#bijective:fun(fun('BB,'AA),bool) g:fun('BB,'AA))))))))
      #|Ssrfun.bij_comp =  |- (#forall:fun(fun(fun('BB,'AA),bool),bool) (\f:fun('BB,'AA). (#forall:fun(fun(fun('CC,'BB),bool),bool) (\h:fun('CC,'BB). ((#==>:fun(bool,fun(bool,bool)) (#bijective:fun(fun('BB,'AA),bool) f:fun('BB,'AA))) ((#==>:fun(bool,fun(bool,bool)) (#bijective:fun(fun('CC,'BB),bool) h:fun('CC,'BB))) (#bijective:fun(fun('CC,'AA),bool) ((#o:fun(fun('BB,'AA),fun(fun('CC,'BB),fun('CC,'AA))) f:fun('BB,'AA)) h:fun('CC,'BB)))))))))
      #|Ssrfun.bij_can_bij =  |- (#forall:fun(fun(fun('BB,'AA),bool),bool) (\f:fun('BB,'AA). ((#==>:fun(bool,fun(bool,bool)) (#bijective:fun(fun('BB,'AA),bool) f:fun('BB,'AA))) (#forall:fun(fun(fun('AA,'BB),bool),bool) (\f':fun('AA,'BB). ((#==>:fun(bool,fun(bool,bool)) ((#cancel:fun(fun('BB,'AA),fun(fun('AA,'BB),bool)) f:fun('BB,'AA)) f':fun('AA,'BB))) (#bijective:fun(fun('AA,'BB),bool) f':fun('AA,'BB))))))))
      #|Ssrfun.involutive =  |- (#forall:fun(fun(fun('?37,'?37),bool),bool) (\f:fun('?37,'?37). ((#=:fun(bool,fun(bool,bool)) (#involutive:fun(fun('?37,'?37),bool) f:fun('?37,'?37))) ((#cancel:fun(fun('?37,'?37),fun(fun('?37,'?37),bool)) f:fun('?37,'?37)) f:fun('?37,'?37)))))
      #|Ssrfun.inv_inj =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) (#involutive:fun(fun('A,'A),bool) f:fun('A,'A))) (#injective:fun(fun('A,'A),bool) f:fun('A,'A)))))
      #|Ssrfun.inv_bij =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). ((#==>:fun(bool,fun(bool,bool)) (#involutive:fun(fun('A,'A),bool) f:fun('A,'A))) (#bijective:fun(fun('A,'A),bool) f:fun('A,'A)))))
      #|Ssrfun.left_inverse =  |- (#forall:fun(fun(fun(real,fun(real,'?38)),bool),bool) (\op:fun(real,fun(real,'?38)). (#forall:fun(fun('?38,bool),bool) (\e:'?38. ((#=:fun(bool,fun(bool,bool)) (((#left_inverse:fun('?38,fun(fun(real,real),fun(fun(real,fun(real,'?38)),bool))) e:'?38) #real_inv:fun(real,real)) op:fun(real,fun(real,'?38)))) (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun('?38,fun('?38,bool)) ((op:fun(real,fun(real,'?38)) (#real_inv:fun(real,real) x:real)) x:real)) e:'?38))))))))
      #|Ssrfun.right_inverse =  |- (#forall:fun(fun(fun(real,fun(real,'?39)),bool),bool) (\op:fun(real,fun(real,'?39)). (#forall:fun(fun('?39,bool),bool) (\e:'?39. ((#=:fun(bool,fun(bool,bool)) (((#right_inverse:fun('?39,fun(fun(real,real),fun(fun(real,fun(real,'?39)),bool))) e:'?39) #real_inv:fun(real,real)) op:fun(real,fun(real,'?39)))) (#forall:fun(fun(real,bool),bool) (\x:real. ((#=:fun('?39,fun('?39,bool)) ((op:fun(real,fun(real,'?39)) x:real) (#real_inv:fun(real,real) x:real))) e:'?39))))))))
      #|Ssrfun.left_injective =  |- (#forall:fun(fun(fun('?40,fun('?41,'?42)),bool),bool) (\op:fun('?40,fun('?41,'?42)). ((#=:fun(bool,fun(bool,bool)) (#left_injective:fun(fun('?40,fun('?41,'?42)),bool) op:fun('?40,fun('?41,'?42)))) (#forall:fun(fun('?41,bool),bool) (\x:'?41. (#injective:fun(fun('?40,'?42),bool) (\y:'?40. ((op:fun('?40,fun('?41,'?42)) y:'?40) x:'?41))))))))
      #|Ssrfun.right_injective =  |- (#forall:fun(fun(fun('?43,fun('?44,'?45)),bool),bool) (\op:fun('?43,fun('?44,'?45)). ((#=:fun(bool,fun(bool,bool)) (#right_injective:fun(fun('?43,fun('?44,'?45)),bool) op:fun('?43,fun('?44,'?45)))) (#forall:fun(fun('?43,bool),bool) (\y:'?43. (#injective:fun(fun('?44,'?45),bool) (op:fun('?43,fun('?44,'?45)) y:'?43)))))))
      #|Ssrfun.right_id =  |- (#forall:fun(fun(fun('?46,fun('?47,'?46)),bool),bool) (\op:fun('?46,fun('?47,'?46)). (#forall:fun(fun('?47,bool),bool) (\e:'?47. ((#=:fun(bool,fun(bool,bool)) ((#right_id:fun('?47,fun(fun('?46,fun('?47,'?46)),bool)) e:'?47) op:fun('?46,fun('?47,'?46)))) (#forall:fun(fun('?46,bool),bool) (\x:'?46. ((#=:fun('?46,fun('?46,bool)) ((op:fun('?46,fun('?47,'?46)) x:'?46) e:'?47)) x:'?46))))))))
      #|Ssrfun.left_zero =  |- (#forall:fun(fun(fun('?48,fun('?49,'?48)),bool),bool) (\op:fun('?48,fun('?49,'?48)). (#forall:fun(fun('?48,bool),bool) (\z:'?48. ((#=:fun(bool,fun(bool,bool)) ((#left_zero:fun('?48,fun(fun('?48,fun('?49,'?48)),bool)) z:'?48) op:fun('?48,fun('?49,'?48)))) (#forall:fun(fun('?49,bool),bool) (\x:'?49. ((#=:fun('?48,fun('?48,bool)) ((op:fun('?48,fun('?49,'?48)) z:'?48) x:'?49)) z:'?48))))))))
      #|Ssrfun.right_commutative =  |- (#forall:fun(fun(fun('?50,fun('?51,'?50)),bool),bool) (\op:fun('?50,fun('?51,'?50)). ((#=:fun(bool,fun(bool,bool)) (#right_commutative:fun(fun('?50,fun('?51,'?50)),bool) op:fun('?50,fun('?51,'?50)))) (#forall:fun(fun('?50,bool),bool) (\x:'?50. (#forall:fun(fun('?51,bool),bool) (\y:'?51. (#forall:fun(fun('?51,bool),bool) (\z:'?51. ((#=:fun('?50,fun('?50,bool)) ((op:fun('?50,fun('?51,'?50)) ((op:fun('?50,fun('?51,'?50)) x:'?50) y:'?51)) z:'?51)) ((op:fun('?50,fun('?51,'?50)) ((op:fun('?50,fun('?51,'?50)) x:'?50) z:'?51)) y:'?51)))))))))))
      #|Ssrfun.left_distributive =  |- (#forall:fun(fun(fun('?52,fun('?52,'?52)),bool),bool) (\add:fun('?52,fun('?52,'?52)). (#forall:fun(fun(fun('?52,fun('?53,'?52)),bool),bool) (\op:fun('?52,fun('?53,'?52)). ((#=:fun(bool,fun(bool,bool)) ((#left_distributive:fun(fun('?52,fun('?53,'?52)),fun(fun('?52,fun('?52,'?52)),bool)) op:fun('?52,fun('?53,'?52))) add:fun('?52,fun('?52,'?52)))) (#forall:fun(fun('?52,bool),bool) (\x:'?52. (#forall:fun(fun('?52,bool),bool) (\y:'?52. (#forall:fun(fun('?53,bool),bool) (\z:'?53. ((#=:fun('?52,fun('?52,bool)) ((op:fun('?52,fun('?53,'?52)) ((add:fun('?52,fun('?52,'?52)) x:'?52) y:'?52)) z:'?53)) ((add:fun('?52,fun('?52,'?52)) ((op:fun('?52,fun('?53,'?52)) x:'?52) z:'?53)) ((op:fun('?52,fun('?53,'?52)) y:'?52) z:'?53))))))))))))))
      #|Ssrfun.right_loop =  |- (#forall:fun(fun(fun('?54,fun(real,'?54)),bool),bool) (\op:fun('?54,fun(real,'?54)). ((#=:fun(bool,fun(bool,bool)) ((#right_loop:fun(fun(real,real),fun(fun('?54,fun(real,'?54)),bool)) #real_inv:fun(real,real)) op:fun('?54,fun(real,'?54)))) (#forall:fun(fun(real,bool),bool) (\y:real. ((#cancel:fun(fun('?54,'?54),fun(fun('?54,'?54),bool)) (\x:'?54. ((op:fun('?54,fun(real,'?54)) x:'?54) y:real))) (\x:'?54. ((op:fun('?54,fun(real,'?54)) x:'?54) (#real_inv:fun(real,real) y:real)))))))))
      #|Ssrfun.rev_right_loop =  |- (#forall:fun(fun(fun('?55,fun(real,'?55)),bool),bool) (\op:fun('?55,fun(real,'?55)). ((#=:fun(bool,fun(bool,bool)) ((#rev_right_loop:fun(fun(real,real),fun(fun('?55,fun(real,'?55)),bool)) #real_inv:fun(real,real)) op:fun('?55,fun(real,'?55)))) (#forall:fun(fun(real,bool),bool) (\y:real. ((#cancel:fun(fun('?55,'?55),fun(fun('?55,'?55),bool)) (\x:'?55. ((op:fun('?55,fun(real,'?55)) x:'?55) (#real_inv:fun(real,real) y:real)))) (\x:'?55. ((op:fun('?55,fun(real,'?55)) x:'?55) y:real))))))))
      #|Ssrfun.left_id =  |- (#forall:fun(fun(fun('?56,fun('?57,'?57)),bool),bool) (\op:fun('?56,fun('?57,'?57)). (#forall:fun(fun('?56,bool),bool) (\e:'?56. ((#=:fun(bool,fun(bool,bool)) ((#left_id:fun('?56,fun(fun('?56,fun('?57,'?57)),bool)) e:'?56) op:fun('?56,fun('?57,'?57)))) (#forall:fun(fun('?57,bool),bool) (\x:'?57. ((#=:fun('?57,fun('?57,bool)) ((op:fun('?56,fun('?57,'?57)) e:'?56) x:'?57)) x:'?57))))))))
      #|Ssrfun.right_zero =  |- (#forall:fun(fun(fun('?58,fun('?59,'?59)),bool),bool) (\op:fun('?58,fun('?59,'?59)). (#forall:fun(fun('?59,bool),bool) (\z:'?59. ((#=:fun(bool,fun(bool,bool)) ((#right_zero:fun('?59,fun(fun('?58,fun('?59,'?59)),bool)) z:'?59) op:fun('?58,fun('?59,'?59)))) (#forall:fun(fun('?58,bool),bool) (\x:'?58. ((#=:fun('?59,fun('?59,bool)) ((op:fun('?58,fun('?59,'?59)) x:'?58) z:'?59)) z:'?59))))))))
      #|Ssrfun.left_commutative =  |- (#forall:fun(fun(fun('?60,fun('?61,'?61)),bool),bool) (\op:fun('?60,fun('?61,'?61)). ((#=:fun(bool,fun(bool,bool)) (#left_commutative:fun(fun('?60,fun('?61,'?61)),bool) op:fun('?60,fun('?61,'?61)))) (#forall:fun(fun('?60,bool),bool) (\x:'?60. (#forall:fun(fun('?60,bool),bool) (\y:'?60. (#forall:fun(fun('?61,bool),bool) (\z:'?61. ((#=:fun('?61,fun('?61,bool)) ((op:fun('?60,fun('?61,'?61)) x:'?60) ((op:fun('?60,fun('?61,'?61)) y:'?60) z:'?61))) ((op:fun('?60,fun('?61,'?61)) y:'?60) ((op:fun('?60,fun('?61,'?61)) x:'?60) z:'?61))))))))))))
      #|Ssrfun.right_distributive =  |- (#forall:fun(fun(fun('?62,fun('?62,'?62)),bool),bool) (\add:fun('?62,fun('?62,'?62)). (#forall:fun(fun(fun('?63,fun('?62,'?62)),bool),bool) (\op:fun('?63,fun('?62,'?62)). ((#=:fun(bool,fun(bool,bool)) ((#right_distributive:fun(fun('?63,fun('?62,'?62)),fun(fun('?62,fun('?62,'?62)),bool)) op:fun('?63,fun('?62,'?62))) add:fun('?62,fun('?62,'?62)))) (#forall:fun(fun('?63,bool),bool) (\x:'?63. (#forall:fun(fun('?62,bool),bool) (\y:'?62. (#forall:fun(fun('?62,bool),bool) (\z:'?62. ((#=:fun('?62,fun('?62,bool)) ((op:fun('?63,fun('?62,'?62)) x:'?63) ((add:fun('?62,fun('?62,'?62)) y:'?62) z:'?62))) ((add:fun('?62,fun('?62,'?62)) ((op:fun('?63,fun('?62,'?62)) x:'?63) y:'?62)) ((op:fun('?63,fun('?62,'?62)) x:'?63) z:'?62))))))))))))))
      #|Ssrfun.left_loop =  |- (#forall:fun(fun(fun(real,fun('?64,'?64)),bool),bool) (\op:fun(real,fun('?64,'?64)). ((#=:fun(bool,fun(bool,bool)) ((#left_loop:fun(fun(real,real),fun(fun(real,fun('?64,'?64)),bool)) #real_inv:fun(real,real)) op:fun(real,fun('?64,'?64)))) (#forall:fun(fun(real,bool),bool) (\x:real. ((#cancel:fun(fun('?64,'?64),fun(fun('?64,'?64),bool)) (op:fun(real,fun('?64,'?64)) x:real)) (op:fun(real,fun('?64,'?64)) (#real_inv:fun(real,real) x:real))))))))
      #|Ssrfun.rev_left_loop =  |- (#forall:fun(fun(fun(real,fun('?65,'?65)),bool),bool) (\op:fun(real,fun('?65,'?65)). ((#=:fun(bool,fun(bool,bool)) ((#rev_left_loop:fun(fun(real,real),fun(fun(real,fun('?65,'?65)),bool)) #real_inv:fun(real,real)) op:fun(real,fun('?65,'?65)))) (#forall:fun(fun(real,bool),bool) (\x:real. ((#cancel:fun(fun('?65,'?65),fun(fun('?65,'?65),bool)) (op:fun(real,fun('?65,'?65)) (#real_inv:fun(real,real) x:real))) (op:fun(real,fun('?65,'?65)) x:real)))))))
      #|Ssrfun.self_inverse =  |- (#forall:fun(fun(fun('?66,fun('?66,'?67)),bool),bool) (\op:fun('?66,fun('?66,'?67)). (#forall:fun(fun('?67,bool),bool) (\e:'?67. ((#=:fun(bool,fun(bool,bool)) ((#self_inverse:fun('?67,fun(fun('?66,fun('?66,'?67)),bool)) e:'?67) op:fun('?66,fun('?66,'?67)))) (#forall:fun(fun('?66,bool),bool) (\x:'?66. ((#=:fun('?67,fun('?67,bool)) ((op:fun('?66,fun('?66,'?67)) x:'?66) x:'?66)) e:'?67))))))))
      #|Ssrfun.commutative =  |- (#forall:fun(fun(fun('?68,fun('?68,'?69)),bool),bool) (\op:fun('?68,fun('?68,'?69)). ((#=:fun(bool,fun(bool,bool)) (#commutative:fun(fun('?68,fun('?68,'?69)),bool) op:fun('?68,fun('?68,'?69)))) (#forall:fun(fun('?68,bool),bool) (\x:'?68. (#forall:fun(fun('?68,bool),bool) (\y:'?68. ((#=:fun('?69,fun('?69,bool)) ((op:fun('?68,fun('?68,'?69)) x:'?68) y:'?68)) ((op:fun('?68,fun('?68,'?69)) y:'?68) x:'?68)))))))))
      #|Ssrfun.idempotent =  |- (#forall:fun(fun(fun('?70,fun('?70,'?70)),bool),bool) (\op:fun('?70,fun('?70,'?70)). ((#=:fun(bool,fun(bool,bool)) (#idempotent:fun(fun('?70,fun('?70,'?70)),bool) op:fun('?70,fun('?70,'?70)))) (#forall:fun(fun('?70,bool),bool) (\x:'?70. ((#=:fun('?70,fun('?70,bool)) ((op:fun('?70,fun('?70,'?70)) x:'?70) x:'?70)) x:'?70))))))
      #|Ssrfun.associative =  |- (#forall:fun(fun(fun('?71,fun('?71,'?71)),bool),bool) (\op:fun('?71,fun('?71,'?71)). ((#=:fun(bool,fun(bool,bool)) (#associative:fun(fun('?71,fun('?71,'?71)),bool) op:fun('?71,fun('?71,'?71)))) (#forall:fun(fun('?71,bool),bool) (\x:'?71. (#forall:fun(fun('?71,bool),bool) (\y:'?71. (#forall:fun(fun('?71,bool),bool) (\z:'?71. ((#=:fun('?71,fun('?71,bool)) ((op:fun('?71,fun('?71,'?71)) x:'?71) ((op:fun('?71,fun('?71,'?71)) y:'?71) z:'?71))) ((op:fun('?71,fun('?71,'?71)) ((op:fun('?71,fun('?71,'?71)) x:'?71) y:'?71)) z:'?71)))))))))))
      #|types = multivector/1 matroid/1 group/1 frag/1 metric/1 net/1 topology/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = associative idempotent commutative self_inverse rev_left_loop left_loop right_distributive left_commutative right_zero left_id rev_right_loop right_loop left_distributive right_commutative left_zero right_id right_injective left_injective right_inverse left_inverse involutive bijective ocancel pcancel cancel injective pcomp omap obind odflt oapp ssreflect_eq error_mul_f1 error_mul_f2 list_sum2 list_sum ddmatan dmatan matan halfatn4 halfatn poly_f_odd poly_f_even poly_f real_zero l_seq TABLE REVERSE_TABLE mod_plus arith_base float_num min_exp interval_gt interval_neg interval_pos interval_not_zero iabs bounded_on_int bounded_on interval_arith num_exp D199 D198 D197 D196 D195 D194 D193 D192 D191 D190 D189 D188 D187 D186 D185 D184 D183 D182 D181 D180 D179 D178 D177 D176 D175 D174 D173 D172 D171 D170 D169 D168 D167 D166 D165 D164 D163 D162 D161 D160 D159 D158 D157 D156 D155 D154 D153 D152 D151 D150 D149 D148 D147 D146 D145 D144 D143 D142 D141 D140 D139 D138 D137 D136 D135 D134 D133 D132 D131 D130 D129 D128 D127 D126 D125 D124 D123 D122 D121 D120 D119 D118 D117 D116 D115 D114 D113 D112 D111 D110 D109 D108 D107 D106 D105 D104 D103 D102 D101 D100 D99 D98 D97 D96 D95 D94 D93 D92 D91 D90 D89 D88 D87 D86 D85 D84 D83 D82 D81 D80 D79 D78 D77 D76 D75 D74 D73 D72 D71 D70 D69 D68 D67 D66 D65 D64 D63 D62 D61 D60 D59 D58 D57 D56 D55 D54 D53 D52 D51 D50 D49 D48 D47 D46 D45 D44 D43 D42 D41 D40 D39 D38 D37 D36 D35 D34 D33 D32 D31 D30 D29 D28 D27 D26 D25 D24 D23 D22 D21 D20 D19 D18 D17 D16 D15 D14 D13 D12 D11 D10 D9 D8 D7 D6 D5 D4 D3 D2 D1 D0 NUM200 real_variation has_bounded_real_variation_on real_lebesgue_measurable real_measurable_on bernoulli vector_polynomial_function real_polynomial_function bernstein slice real_measure real_measurable has_real_measure absolutely_real_integrable_on real_negligible real_integral real_integrable_on has_real_integral real_log_convex_on log_convex_on real_convex_on open_real_segment closed_real_segment has_liminf has_limsup real_differentiable_on higher_real_derivative real_derivative real_differentiable has_real_derivative real_uniformly_continuous_on real_continuous_on real_continuous atreal binom rpow root acs asn cacs casn atn catn unwinding cpow clog tan ctan rotate2d Arg pi log cos sin exp csin ccos cexp analytic_on holomorphic_on higher_complex_derivative complex_derivative complex_differentiable has_complex_derivative cproduct real csqrt cnj complex_pow complex_div complex_inv complex_mul ii Cx complex Im Re lebesgue_measurable measurable_on measure measurable has_measure path_length rectifiable_path absolutely_continuous_on absolutely_setcontinuous_on vector_variation has_bounded_variation_on equiintegrable_on absolutely_integrable_on has_bounded_setvariation_on set_variation negligible division_points lifted operative integral integrable_on has_integral has_integral_compact_interval fine tagged_division_of tagged_partial_division_of division_of gauge content interval_lowerbound interval_upperbound reversion outermorphism seqiterate inner outer geom_mul Product grade multivector multivec mbasis lambdas $$ codeset setcode dest_multivector mk_multivector binarysum bitset vector_derivative has_vector_derivative jacobian frechet_derivative differentiable_on differentiable has_derivative interval_bij ENR ANR AR retract_of retraction brouwer_degree brouwer_degree1 triangulation simplicial_complex simplex polyhedron polytope edge_of facet_of extreme_point_of exposed_face_of face_of covering_space dimension contractible homotopy_equivalent fundamental_group simply_connected homotopic_loops homotopic_paths outside inside path_connected path_components path_component linepath subpath shiftpath arc simple_path ++ reversepath path_image pathfinish pathstart path barycentre relative_frontier relative_interior starlike epigraph convex_cone polar_dual aff_dim convex_on coplanar affine_dependent conic convex affine analytic borel_measurable_on baire borel fsigma gdelta locally hausdist setdist closest_point summable infsum sums homeomorphic homeomorphism is_interval diameter components connected_component uniformly_continuous_on continuous_on continuous complete cauchy compact bounded condensation_point_of lim --> in_direction at_neginfinity at_posinfinity at_infinity at frontier closure interior limit_point_of connected open_segment closed_segment manhattan sphere cball ball closed euclidean_metric euclidean open reflect_along rotoinversion_matrix rotation_matrix orthogonal_matrix orthogonal_transformation positive_definite positive_semidefinite diagonal_matrix cofactor det trace sign evenperm permutation swapseq three_cycle swap inverse permutes closed_interval open_interval midpoint between collinear infnorm matrix_inv rank columnvector rowvector euclidean_matroid dim independent dependent span subspace pushin dropout indicator drop lift onorm matrix invertible normal_matrix symmetric_matrix columns rows column row transp mat vector_matrix_mul matrix_vector_mul matrix_mul matrix_sub matrix_add matrix_neg %% adjoint bilinear linear orthogonal basis vsum distance vector_norm dot vec % vector_neg vector_sub vector_add matroid_dim matroid_finite_dim matroid_dimension matroid_finite_dimensional submatroid matroid_subspace matroid_dependent matroid_basis matroid_independent matroid_spanning matroid_span matroid_set dest_matroid matroid brouwer_degree2 reduced_homology_group hom_relboundary hom_induced hom_boundary homology_group relative_homology_group relcycle_group chain_group singular_subdivision simplicial_subdivision simplicial_vertex simplicial_cone simplex_cone simplicial_chain simplicial_simplex oriented_simplex chain_map simplex_map homologous_rel singular_relboundary singular_relcycle mod_subset chain_boundary singular_chain singular_face singular_simplex simplicial_face standard_simplex short_exact_sequence group_exactness solvable_group free_abelian_group pgroup integer_mod_group integer_group finitely_generated_group cyclic_group group_element_order trivial_homomorphism group_image group_kernel quotient_group group_normalizer group_centralizer group_conjugate normal_subgroup_of left_coset right_coset group_orbit group_stabilizer group_action group_setmul group_setinv isomorphic_group group_automorphism group_isomorphism group_isomorphisms group_endomorphism group_epimorphism group_monomorphism group_homomorphism sum_group product_group prod_group subgroup_generated subgroup_of group_conjugation group_sum group_product group_nmul group_add group_neg abelian_group group_zpow group_pow group_div opposite_group trivial_group singleton_group group_mul group_inv group_id group_carrier group_operations group index frag_extend frag_sub frag_add frag_cmul frag_neg frag_of frag_0 frag_support dest_frag mk_frag cantor_set cantor_map cantor_term cantor_space dimension_le sigma_locally_finite_in paracompact_space cfunspace funspace nsphere euclidean_space capped_metric fccoverable_in ulc_space fccoverable_space mdiameter cauchy_continuous_map uniformly_continuous_map lipschitz_continuous_map prod_metric completely_metrizable_space contractible_space homotopy_equivalent_space homotopic_with alexandroff_compactification kification k_space quasi_components_of quasi_component_of locally_connected_space locally_connected_at weakly_locally_connected_at locally_path_connected_space locally_path_connected_at weakly_locally_path_connected_at completely_regular_space normal_space path_components_of path_component_of path_connected_in path_connected_space path_in real_summable real_infsum real_sums reallim ---> topcontinuous_at totally_bounded_in mcomplete cauchy_in limit atpointof real_compact real_bounded real_euclidean_metric euclideanreal real_closed real_open locally_compact_space regular_space kolmogorov_quotient t0_space neighbourhood_base_of neighbourhood_base_at monotone_map connected_components_of connected_component_of separated_between connected_in connected_space metrizable_space discrete_metric mbounded msphere mcball mtopology submetric mball mdist mspace dest_metric metric is_metric_space borel_measurable_map borel_in gdelta_in fsigma_in sequentially trivial_limit eventually within netlimit netlimits netfilter dest_net mk_net separable_space first_countable second_countable lindelof_space perfect_map proper_map kc_space hausdorff_space t1_space separated_in compact_space compact_in retract_of_space retraction_map section_map retraction_maps embedding_map homeomorphic_space homeomorphic_maps homeomorphic_map sum_topology product_topology prod_topology quotient_map closed_map open_map continuous_map locally_finite_in frontier_of interior_of closure_of derived_set_of hereditarily subtopology discrete_space discrete_topology closed_in topspace open_in topology istopology ITER suslin suslin_operation relative_to from hull matrify vectorize closed_real_interval open_real_interval is_realinterval frac floor rational ^_c *_c +_c ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _100531 _dest_tybit1 _mk_tybit1 mktybit0 _100512 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _22943 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 1100
      #|Warning: inventing type variables
      #|counter_tyvar = zz_counter:'?72
      #|counter_genvar = _3718946:bool
      #|
    ),
  )
}
