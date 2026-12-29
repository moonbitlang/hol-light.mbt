// Load-fidelity and behaviour test for quot.ml.

///|
using @testkit {sthm}

///|
test "quot matches quot.ml" {
  let log = @testkit.Log::new()
  log.capture_reports()
  let tm = @term_syntax.parse_term
  let rw = (ths : Array[@kernel.Thm]) => @simp.rewrite_tac(@list.List(ths))
  let meson = @meson.meson_tac(@list.List([])) catch { e => fail("\{e}") }
  try {
    let beq = @drule.new_definition(
      tm("(BEQ : (Bool, Bool) -> Bool)((x : Bool), (y : Bool)) == (x == y)"),
    )
    let refl_th = @tactics.prove(tm("∀ x : Bool, BEQ(x, x)"), rw([beq]))
    let sym_th = @tactics.prove(
      tm("∀ x : Bool, ∀ y : Bool, BEQ(x, y) == BEQ(y, x)"),
      @tactics.then_tac(rw([beq]), meson),
    )
    let trans_th = @tactics.prove(
      tm(
        "∀ x : Bool, ∀ y : Bool, ∀ z : Bool, BEQ(x, y) && BEQ(y, z) → BEQ(x, z)",
      ),
      @tactics.then_tac(rw([beq]), meson),
    )
    let q = @quot.define_quotient_type(
      "qbool",
      ("mk_qbool", "dest_qbool"),
      tm("BEQ"),
    )
    log.attempt("define", () => sthm(q.0) + " ;; " + sthm(q.1))
    let wth = @tactics.prove(
      tm("∀ x : Bool, ∀ y : Bool, BEQ(x, y) → BEQ(!x, !y)"),
      @tactics.then_tac(rw([beq]), meson),
    )
    let lf = @quot.lift_function(q.1)((refl_th, trans_th))("qnot")(wth)
    log.attempt("lift_function", () => sthm(lf.0) + " ;; " + sthm(lf.1))
    let th = @tactics.prove(tm("∀ x : Bool, BEQ(!!x, x)"), rw([beq]))
    log.attempt("lift_theorem", () => {
      sthm(
        @quot.lift_theorem(q)((refl_th, sym_th, trans_th))(
          @list.singleton(lf.1),
        )(th),
      )
    })
  } catch {
    e => fail("setup: \{e}")
  }
  log.attempt("define_again", () => {
    let q2 = @quot.define_quotient_type(
      "qbool",
      ("mk_qbool", "dest_qbool"),
      tm("BEQ"),
    )
    sthm(q2.0)
  })
  log.attempt("types", () => @kernel.types().map(p => p.0).join(" "))
  log.attempt("constants", () => @kernel.constants().map(c => c.0).join(" "))
  inspect(
    log.contents_theory(),
    content=(
      #|define =  |- ((#=:fun(qbool,fun(qbool,bool)) (#mk_qbool:fun(fun(bool,bool),qbool) (#dest_qbool:fun(qbool,fun(bool,bool)) a:qbool))) a:qbool) ;;  |- ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(bool,bool),bool) (\x:bool. ((#=:fun(fun(bool,bool),fun(fun(bool,bool),bool)) r:fun(bool,bool)) (#BEQ:fun(bool,fun(bool,bool)) x:bool))))) ((#=:fun(fun(bool,bool),fun(fun(bool,bool),bool)) (#dest_qbool:fun(qbool,fun(bool,bool)) (#mk_qbool:fun(fun(bool,bool),qbool) r:fun(bool,bool)))) r:fun(bool,bool)))
      #|lift_function =  |- ((#=:fun(qbool,fun(qbool,bool)) (#qnot:fun(qbool,qbool) x:qbool)) (#mk_qbool:fun(fun(bool,bool),qbool) (\u:bool. (#?:fun(fun(bool,bool),bool) (\x:bool. ((#/\:fun(bool,fun(bool,bool)) ((#BEQ:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) x:bool)) u:bool)) ((#dest_qbool:fun(qbool,fun(bool,bool)) x:qbool) x:bool))))))) ;;  |- ((#=:fun(qbool,fun(qbool,bool)) (#mk_qbool:fun(fun(bool,bool),qbool) (#BEQ:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) x:bool)))) (#qnot:fun(qbool,qbool) (#mk_qbool:fun(fun(bool,bool),qbool) (#BEQ:fun(bool,fun(bool,bool)) x:bool))))
      #|lift_theorem =  |- (#forall:fun(fun(qbool,bool),bool) (\x:qbool. ((#=:fun(qbool,fun(qbool,bool)) (#qnot:fun(qbool,qbool) (#qnot:fun(qbool,qbool) x:qbool))) x:qbool)))
      #|define_again ! new_basic_type_definition: Constant(s) already in use
      #|types = qbool 1 bool fun
      #|constants = qnot dest_qbool mk_qbool BEQ hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|
    ),
  )
}
