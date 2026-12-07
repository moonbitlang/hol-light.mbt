// Translated from upstream 100/heron.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/heron")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// 100/heron.ml:7
fn step_1() -> Unit raise {
  @realax.prioritize_real(())
}

///|
/// SQRT_ELIM_TAC
fn step_2() -> Unit raise {
  let sqrt_tm = @term_syntax.parse_term("sqrt")
  let is_sqrt : (@kernel.Term) -> Bool raise = fn(x1 : @kernel.Term) -> Bool raise {
    let tm = x1
    (@kernel.is_comb(tm) && (@kernel.rator(tm) == sqrt_tm))
  }
  sqrt_elim_tac_c.set(fn(x2 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let (asl, w) = x2
    let stms = @lib.setify(@basics.find_terms(is_sqrt, w))
    let gvs = @lib.map(fn(x5 : @kernel.Term) -> @kernel.Term {
      (fn(x3 : @kernel.HolType) -> @kernel.Term {
        @basics.genvar(x3)
      })((fn(x4 : @kernel.Term) -> @kernel.HolType {
        @kernel.type_of(x4)
      })(x5))
    }, stms)
    let t17 = @tactics.every(@lib.map2(fn(x14 : @kernel.Term, x15 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s = x14
      let v = x15
      @tactics.spec_tac(s, v)
    }, stms, gvs))
    @tactics.then_tac(@tactics.map_every(fn(x13 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x12 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x6 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
          let s7 = @tactics.mp_tac(x6)
          fn(x8 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
            s7(x8)
          }
        })((fn(x11 : @kernel.Term) -> @kernel.Thm raise {
          (fn(x9 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
            fn(x10 : @kernel.Thm) -> @kernel.Thm raise {
              @bool.spec(x9, x10)
            }
          })(x11)(@real.thm("SQRT_POW_2"))
        })(x12))
      })(@kernel.rand(x13))
    }, stms), t17)((asl, w))
  })
}

///|
let sqrt_elim_tac_c : @lib.Cell[((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise] = @lib.Cell::new("SQRT_ELIM_TAC")

///|
/// `SQRT_ELIM_TAC`
pub fn sqrt_elim_tac(x : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  (sqrt_elim_tac_c.get())(x)
}

///|
/// HERON
fn step_3() -> Unit raise {
  let t28 = @tactics.conv_tac(@calc_rat.real_ring)
  let t27 = @simp.simp_tac(@list.List([@realarith.thm("REAL_LE_SQUARE"), @realarith.thm("REAL_LE_ADD")]))
  let t26 = @simp.simp_tac(@list.List([@vectors.thm("VECTOR_SUB_COMPONENT"), @calc_num.thm("ARITH"), @cart.thm("DIMINDEX_2")]))
  let t25 = @simp.rewrite_tac(@list.List([@vectors.thm("dot"), @vectors.thm("SUM_2"), @cart.thm("DIMINDEX_2")]))
  let t24 = @simp.rewrite_tac(@list.List([@vectors.thm("dist"), @vectors.thm("vector_norm")]))
  let t23 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_DIV"), @real.thm("REAL_POW2_ABS")]))
  let t22 = @simp.simp_tac(@list.List([@real.thm("REAL_LE_DIV"), @real.thm("REAL_ABS_POS"), @realarith.thm("REAL_POS")]))
  let t21 = @tactics.match_mp_tac(@real.thm("SQRT_UNIQUE"))
  let t20 = @tactics.conv_tac(@equal.sym_conv)
  let t19 = @simp.rewrite_tac(@list.List([@measure.thm("MEASURE_TRIANGLE")]))
  let t18 = @simp.rewrite_tac(@list.List([@pair.thm("LET_DEF"), @pair.thm("LET_END_DEF")]))
  let t29 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t18), t19), t20), t21), t22), t23), t24), t25), t26), sqrt_elim_tac), t27), t28)
  thm_store.set("HERON", @tactics.prove(@term_syntax.parse_term("∀ A : Cart[Real, 2], ∀ B : Cart[Real, 2], ∀ C : Cart[Real, 2], LET((a : Real) => (b : Real) => (c : Real) => LET_END(LET((s : Real) => LET_END(measure(hull(convex, {A, B, C})) == sqrt(s * ((s - a) * ((s - b) * (s - c))))), (a + (b + c)) / real_of_num(2))), distance((C, B)), distance((A, C)), distance((B, A)))"), t29))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
}
