// Translated from upstream Rqe/basic.ml; edit this file directly.

///|
/// dest_beq
fn step_1() -> Unit raise {
  let t1 = @term_syntax.parse_term("(op_eq : (Bool, Bool) -> Bool)")
  dest_beq_c.set((x2 : @kernel.Term) => @basics.dest_binop(t1, x2))
}

///|
let dest_beq_c : @lib.Cell[(@kernel.Term) -> (@kernel.Term, @kernel.Term) raise] = @lib.Cell::new("dest_beq")

///|
/// `dest_beq`
pub fn dest_beq(x : @kernel.Term) -> ((@kernel.Term, @kernel.Term)) raise {
  (dest_beq_c.get())(x)
}

///|
/// t_tm
fn step_2() -> Unit raise {
  t_tm_c.set(@term_syntax.parse_term("true"))
}

///|
let t_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("t_tm")

///|
/// `t_tm`
pub fn t_tm() -> @kernel.Term {
  t_tm_c.get()
}

///|
/// f_tm
fn step_3() -> Unit raise {
  f_tm_c.set(@term_syntax.parse_term("false"))
}

///|
let f_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("f_tm")

///|
/// `f_tm`
pub fn f_tm() -> @kernel.Term {
  f_tm_c.get()
}

///|
/// Rqe/basic.ml:9
fn step_4() -> Unit {
  @printer.parse_as_infix("<>", (12L, "right"))
}

///|
/// NEQ
fn step_5() -> Unit raise {
  neq_c.set(@pair.new_definition(@term_syntax.parse_term("(op_lt_gt : (_, _) -> Bool)((x : _), (y : _)) == !(x == y)")))
}

///|
let neq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("NEQ")

///|
/// `NEQ`
pub fn neq() -> @kernel.Thm {
  neq_c.get()
}

///|
/// nqt
fn step_6() -> Unit raise {
  nqt_c.set(@term_syntax.parse_term("(op_lt_gt : (A, A) -> Bool)"))
}

///|
let nqt_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("nqt")

///|
/// `nqt`
pub fn nqt() -> @kernel.Term {
  nqt_c.get()
}

///|
/// `mk_neq`
pub fn mk_neq(x3 : @kernel.Term, x4 : @kernel.Term) -> @kernel.Term raise {
  let (l, r) = (x3, x4)
  try {
    let ty = @kernel.type_of(l)
    let nqt_p = @kernel.inst(@list.List([(ty, @kernel.aty)]), nqt())
    @kernel.mk_comb(@kernel.mk_comb(nqt_p, l), r)
  } catch {
    Failure(_) => raise Failure("mk_neq")
    e => raise e
  }
}

///|
/// IMP_AND_THM
fn step_7() -> Unit raise {
  imp_and_thm_c.set(@class.taut(@term_syntax.parse_term("((p : Bool) → (q : Bool) → (r : Bool)) == (p && q → r)")))
}

///|
let imp_and_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("IMP_AND_THM")

///|
/// `IMP_AND_THM`
pub fn imp_and_thm() -> @kernel.Thm {
  imp_and_thm_c.get()
}

///|
/// AND_IMP_THM
fn step_8() -> Unit raise {
  and_imp_thm_c.set(@class.taut(@term_syntax.parse_term("((p : Bool) && (q : Bool) → (r : Bool)) == (p → q → r)")))
}

///|
let and_imp_thm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("AND_IMP_THM")

///|
/// `AND_IMP_THM`
pub fn and_imp_thm() -> @kernel.Thm {
  and_imp_thm_c.get()
}

///|
/// `is_pos`
pub fn is_pos(x5 : @kernel.Term) -> Bool {
  let tm = x5
  !@basics.is_neg(tm)
}

///|
/// `CONJ_LIST`
pub fn conj_list(x6 : @list.List[@kernel.Thm]) -> @kernel.Thm raise {
  let thms = x6
  @lib.end_itlist(@bool.conj, thms)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
}
