// Translated from upstream Complex/complex_real.ml; edit this file directly.

///|
/// GROBNER_REAL_ARITH
fn step_1() -> Unit raise {
  let trans_conv : (@kernel.Term) -> @kernel.Thm raise = @simp.gen_rewrite_conv(fn(x1 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s2 = @equal.top_sweep_conv(x1)
    fn(x3 : @kernel.Term) -> @kernel.Thm raise {
      s2(x3)
    }
  }, @list.List([@equal.gsym(@complexnumbers.thm("CX_INJ")), @complexnumbers.thm("CX_POW"), @complexnumbers.thm("CX_MUL"), @complexnumbers.thm("CX_ADD"), @complexnumbers.thm("CX_NEG"), @complexnumbers.thm("CX_SUB")]))
  grobner_real_arith_c.set(fn(x4 : @kernel.Term) -> @kernel.Thm raise {
    let tm = x4
    let th = trans_conv(tm)
    let t5 = @complex_grobner.complex_arith(@kernel.rand(@kernel.concl(th)))
    @kernel.eq_mp(@equal.sym(th), t5)
  })
}

///|
let grobner_real_arith_c : @lib.Cell[(@kernel.Term) -> @kernel.Thm raise] = @lib.Cell::new("GROBNER_REAL_ARITH")

///|
/// `GROBNER_REAL_ARITH`
pub fn grobner_real_arith(x : @kernel.Term) -> @kernel.Thm raise {
  (grobner_real_arith_c.get())(x)
}

///|
fn load_steps() -> Unit raise {
  step_1()
}
