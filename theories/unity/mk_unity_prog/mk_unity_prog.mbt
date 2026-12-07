// Translated from upstream Unity/mk_unity_prog.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Unity/mk_unity_prog")

///|
/// NUM
fn step_1() -> Unit raise {
  num_c.set(@term_syntax.parse_type("Num"))
}

///|
let num_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("NUM")

///|
/// `NUM`
pub fn num() -> @kernel.HolType {
  num_c.get()
}

///|
/// BOOL
fn step_2() -> Unit raise {
  bool_c.set(@term_syntax.parse_type("Bool"))
}

///|
let bool_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("BOOL")

///|
/// `BOOL`
pub fn bool() -> @kernel.HolType {
  bool_c.get()
}

///|
/// `VAR_TP`
pub fn var_tp(x1 : String) -> @kernel.HolType {
  let s = x1
  @kernel.mk_vartype(s)
}

///|
/// `LST`
pub fn lst(x2 : @kernel.HolType) -> @kernel.HolType raise {
  let t = x2
  @kernel.mk_type("list", @list.List([t]))
}

///|
/// `PRD`
pub fn prd(x3 : @kernel.HolType, x4 : @kernel.HolType) -> @kernel.HolType raise {
  let (l, r) = (x3, x4)
  @kernel.mk_type("prod", @list.List([l, r]))
}

///|
/// `FUN`
pub fn fun(x5 : @kernel.HolType, x6 : @kernel.HolType) -> @kernel.HolType raise {
  let (l, r) = (x5, x6)
  @kernel.mk_type("fun", @list.List([l, r]))
}

///|
/// `FNC`
pub fn fnc(x7 : (@kernel.HolType, @list.List[@kernel.HolType])) -> @kernel.HolType raise {
  match x7 {
    (l, Empty) => l
    (l_1, More(r, tail=rs)) => fun(l_1, fnc((r, rs)))
  }
}

///|
/// LOC
fn step_3() -> Unit {
  loc_c.set(var_tp("Loc"))
}

///|
let loc_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("LOC")

///|
/// `LOC`
pub fn loc() -> @kernel.HolType {
  loc_c.get()
}

///|
/// VAL
fn step_4() -> Unit {
  val_c.set(var_tp("Val"))
}

///|
let val_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("VAL")

///|
/// `VAL`
pub fn val() -> @kernel.HolType {
  val_c.get()
}

///|
/// STA
fn step_5() -> Unit raise {
  sta_c.set(fun(loc(), val()))
}

///|
let sta_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("STA")

///|
/// `STA`
pub fn sta() -> @kernel.HolType {
  sta_c.get()
}

///|
/// ACT
fn step_6() -> Unit raise {
  act_c.set(fun(sta(), sta()))
}

///|
let act_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("ACT")

///|
/// `ACT`
pub fn act() -> @kernel.HolType {
  act_c.get()
}

///|
/// INT
fn step_7() -> Unit raise {
  int_c.set(lst(act()))
}

///|
let int_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("INT")

///|
/// `INT`
pub fn int() -> @kernel.HolType {
  int_c.get()
}

///|
/// `XPR`
pub fn xpr(x8 : @kernel.HolType) -> @kernel.HolType raise {
  let t = x8
  fun(sta(), t)
}

///|
/// `ASG`
pub fn asg(x9 : @kernel.HolType) -> @kernel.HolType raise {
  let t = x9
  fnc((xpr(t), @list.List([sta(), sta(), sta()])))
}

///|
/// `VAR`
pub fn var_(x10 : @kernel.HolType) -> @kernel.HolType raise {
  let t = x10
  let t11 = asg(t)
  prd(xpr(t), t11)
}

///|
/// PAR
fn step_8() -> Unit raise {
  par_c.set(fnc((sta(), @list.List([sta(), sta()]))))
}

///|
let par_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("PAR")

///|
/// `PAR`
pub fn par() -> @kernel.HolType {
  par_c.get()
}

///|
/// SEQ
fn step_9() -> Unit raise {
  let t12 = fun(num(), prd(int(), num()))
  let t13 = fun(fun(val(), num()), t12)
  seq_c.set(fun(loc(), fun(fun(num(), val()), t13)))
}

///|
let seq_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("SEQ")

///|
/// `SEQ`
pub fn seq() -> @kernel.HolType {
  seq_c.get()
}

///|
/// t
fn step_10() -> Unit {
  t_c.set(@kernel.mk_vartype("T"))
}

///|
let t_c : @lib.Cell[@kernel.HolType] = @lib.Cell::new("t")

///|
/// `t`
pub fn t() -> @kernel.HolType {
  t_c.get()
}

///|
/// v
fn step_11() -> Unit raise {
  v_c.set(@kernel.mk_var("v", var_(t())))
}

///|
let v_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("v")

///|
/// `v`
pub fn v() -> @kernel.Term {
  v_c.get()
}

///|
/// Unity/mk_unity_prog.ml:255
fn step_12() -> Unit raise {
  @preterm.new_type_abbrev("stype", @term_syntax.parse_type("(Loc) -> Val"))
}

///|
/// Unity/mk_unity_prog.ml:257
fn step_13() -> Unit raise {
  @preterm.new_type_abbrev("vtype", @term_syntax.parse_type("((Stype) -> T, ((Stype) -> T, Stype, Stype) -> Stype)"))
}

///|
/// Unity/mk_unity_prog.ml:259
fn step_14() -> Unit raise {
  @preterm.new_type_abbrev("vindex_type", @term_syntax.parse_type("((Stype, I) -> T, ((Stype, I) -> T, Stype, Stype) -> Stype)"))
}

///|
/// Unity/mk_unity_prog.ml:261
fn step_15() -> Unit raise {
  @preterm.new_type_abbrev("vpair_type", @term_syntax.parse_type("((Stype) -> (A, B), ((Stype) -> (A, B), Stype, Stype) -> Stype)"))
}

///|
/// Unity/mk_unity_prog.ml:263
fn step_16() -> Unit raise {
  @preterm.new_type_abbrev("seq_type", @term_syntax.parse_type("(Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[(Stype) -> Stype], Num)"))
}

///|
/// VAR_EXP
fn step_17() -> Unit raise {
  thm_store.set("VAR_EXP", @pair.new_definition(@term_syntax.parse_term("(VAR_EXP : ((((Loc) -> Val) -> T, (((Loc) -> Val) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val), (Loc) -> Val) -> T)((v : (((Loc) -> Val) -> T, (((Loc) -> Val) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val))) == FST(v)")))
}

///|
/// `VAR_EXP`
pub fn var_exp() -> @kernel.Thm {
  thm_store.get("VAR_EXP")
}

///|
/// VAR_ASG
fn step_18() -> Unit raise {
  thm_store.set("VAR_ASG", @pair.new_definition(@term_syntax.parse_term("(VAR_ASG : ((((Loc) -> Val) -> T, (((Loc) -> Val) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val), ((Loc) -> Val) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((v : (((Loc) -> Val) -> T, (((Loc) -> Val) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val))) == SND(v)")))
}

///|
/// `VAR_ASG`
pub fn var_asg() -> @kernel.Thm {
  thm_store.get("VAR_ASG")
}

///|
/// loc
fn step_19() -> Unit {
  loc_v1_c.set(@kernel.mk_var("loc", loc()))
}

///|
let loc_v1_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("loc")

///|
/// `loc`
pub fn loc_v1() -> @kernel.Term {
  loc_v1_c.get()
}

///|
/// s
fn step_20() -> Unit {
  s_c.set(@kernel.mk_var("s", sta()))
}

///|
let s_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("s")

///|
/// `s`
pub fn s() -> @kernel.Term {
  s_c.get()
}

///|
/// s0
fn step_21() -> Unit {
  s0_c.set(@kernel.mk_var("s0", sta()))
}

///|
let s0_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("s0")

///|
/// `s0`
pub fn s0() -> @kernel.Term {
  s0_c.get()
}

///|
/// ds
fn step_22() -> Unit raise {
  ds_c.set(@kernel.mk_var("ds", fun(val(), t())))
}

///|
let ds_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("ds")

///|
/// `ds`
pub fn ds() -> @kernel.Term {
  ds_c.get()
}

///|
/// mk
fn step_23() -> Unit raise {
  mk_c.set(@kernel.mk_var("mk", fun(t(), val())))
}

///|
let mk_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("mk")

///|
/// `mk`
pub fn mk() -> @kernel.Term {
  mk_c.get()
}

///|
/// e
fn step_24() -> Unit raise {
  e_c.set(@kernel.mk_var("e", xpr(t())))
}

///|
let e_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("e")

///|
/// `e`
pub fn e() -> @kernel.Term {
  e_c.get()
}

///|
/// LOC_EXP
fn step_25() -> Unit raise {
  thm_store.set("LOC_EXP", @pair.new_definition(@term_syntax.parse_term("(LOC_EXP : (Loc, (Val) -> T, (Loc) -> Val) -> T)((loc : Loc), (ds : (Val) -> T), (s : (Loc) -> Val)) == ds(s(loc))")))
}

///|
/// `LOC_EXP`
pub fn loc_exp() -> @kernel.Thm {
  thm_store.get("LOC_EXP")
}

///|
/// LOC_ASG
fn step_26() -> Unit raise {
  thm_store.set("LOC_ASG", @pair.new_definition(@term_syntax.parse_term("(LOC_ASG : (Loc, (T) -> Val, ((Loc) -> Val) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((loc : Loc), (mk : (T) -> Val), (e : ((Loc) -> Val) -> T), (s0 : (Loc) -> Val), (s : (Loc) -> Val), (l : Loc)) == (if l == loc { mk(e(s0)) } else { s(l) })")))
}

///|
/// `LOC_ASG`
pub fn loc_asg() -> @kernel.Thm {
  thm_store.get("LOC_ASG")
}

///|
/// LOC_VAR
fn step_27() -> Unit raise {
  thm_store.set("LOC_VAR", @pair.new_definition(@term_syntax.parse_term("(LOC_VAR : (Loc, (T) -> Val, (Val) -> T) -> (((Loc) -> Val) -> T, (((Loc) -> Val) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val))((loc : Loc), (mk : (T) -> Val), (ds : (Val) -> T)) == (LOC_EXP(loc, ds), LOC_ASG(loc, mk))")))
}

///|
/// `LOC_VAR`
pub fn loc_var() -> @kernel.Thm {
  thm_store.get("LOC_VAR")
}

///|
/// INDEX_EXP
fn step_28() -> Unit raise {
  thm_store.set("INDEX_EXP", @pair.new_definition(@term_syntax.parse_term("(INDEX_EXP : (((Loc) -> Val, I) -> T, ((Loc) -> Val) -> I, (Loc) -> Val) -> T)((a : ((Loc) -> Val, I) -> T), (i : ((Loc) -> Val) -> I), (s : (Loc) -> Val)) == a(s, i(s))")))
}

///|
/// `INDEX_EXP`
pub fn index_exp() -> @kernel.Thm {
  thm_store.get("INDEX_EXP")
}

///|
/// UPD_INDEX
fn step_29() -> Unit raise {
  thm_store.set("UPD_INDEX", @pair.new_definition(@term_syntax.parse_term("(UPD_INDEX : (I, T, (I) -> T, I) -> T)((i : I), (c : T), (a : (I) -> T), (j : I)) == (if j == i { c } else { a(j) })")))
}

///|
/// `UPD_INDEX`
pub fn upd_index() -> @kernel.Thm {
  thm_store.get("UPD_INDEX")
}

///|
/// UPD_INDEX_EXP
fn step_30() -> Unit raise {
  thm_store.set("UPD_INDEX_EXP", @pair.new_definition(@term_syntax.parse_term("(UPD_INDEX_EXP : (I, T, ((Loc) -> Val, I) -> T, (Loc) -> Val, I) -> T)((i : I), (c : T), (a : ((Loc) -> Val, I) -> T), (s : (Loc) -> Val)) == UPD_INDEX(i, c, a(s))")))
}

///|
/// `UPD_INDEX_EXP`
pub fn upd_index_exp() -> @kernel.Thm {
  thm_store.get("UPD_INDEX_EXP")
}

///|
/// VAR_INDEX_ASG
fn step_31() -> Unit raise {
  thm_store.set("VAR_INDEX_ASG", @pair.new_definition(@term_syntax.parse_term("(VAR_INDEX_ASG : (((Loc) -> Val) -> I, (((Loc) -> Val, I) -> T, (((Loc) -> Val, I) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val), ((Loc) -> Val) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((i : ((Loc) -> Val) -> I), (v : (((Loc) -> Val, I) -> T, (((Loc) -> Val, I) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)), (e : ((Loc) -> Val) -> T), (s0 : (Loc) -> Val), (s : (Loc) -> Val)) == VAR_ASG(v, UPD_INDEX_EXP(i(s0), e(s0), VAR_EXP(v)), s0, s)")))
}

///|
/// `VAR_INDEX_ASG`
pub fn var_index_asg() -> @kernel.Thm {
  thm_store.get("VAR_INDEX_ASG")
}

///|
/// VAR_INDEX_EXP
fn step_32() -> Unit raise {
  thm_store.set("VAR_INDEX_EXP", @pair.new_definition(@term_syntax.parse_term("(VAR_INDEX_EXP : (((Loc) -> Val) -> I, (((Loc) -> Val, I) -> T, (((Loc) -> Val, I) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val), (Loc) -> Val) -> T)((i : ((Loc) -> Val) -> I), (v : (((Loc) -> Val, I) -> T, (((Loc) -> Val, I) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)), (s : (Loc) -> Val)) == VAR_EXP(v, s, i(s))")))
}

///|
/// `VAR_INDEX_EXP`
pub fn var_index_exp() -> @kernel.Thm {
  thm_store.get("VAR_INDEX_EXP")
}

///|
/// VAR_INDEXVAR
fn step_33() -> Unit raise {
  thm_store.set("VAR_INDEXVAR", @pair.new_definition(@term_syntax.parse_term("(VAR_INDEXVAR : (((Loc) -> Val) -> I, (((Loc) -> Val, I) -> T, (((Loc) -> Val, I) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)) -> (((Loc) -> Val) -> T, (((Loc) -> Val) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val))((i : ((Loc) -> Val) -> I), (v : (((Loc) -> Val, I) -> T, (((Loc) -> Val, I) -> T, (Loc) -> Val, (Loc) -> Val, Loc) -> Val))) == (VAR_INDEX_EXP(i, v), VAR_INDEX_ASG(i, v))")))
}

///|
/// `VAR_INDEXVAR`
pub fn var_indexvar() -> @kernel.Thm {
  thm_store.get("VAR_INDEXVAR")
}

///|
/// LIST_EXP_term
fn step_34() -> Unit raise {
  list_exp_term_c.set(@term_syntax.parse_term("(LIST_EXP : (List[((Loc) -> Val) -> T], (Loc) -> Val) -> List[T])(NIL, (s : (Loc) -> Val)) == NIL && LIST_EXP(CONS((e : ((Loc) -> Val) -> T), (t : List[((Loc) -> Val) -> T])), s) == CONS(e(s), LIST_EXP(t, s))"))
}

///|
let list_exp_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("LIST_EXP_term")

///|
/// `LIST_EXP_term`
pub fn list_exp_term() -> @kernel.Term {
  list_exp_term_c.get()
}

///|
/// LIST_EXP
fn step_35() -> Unit raise {
  thm_store.set("LIST_EXP", @recursion.new_recursive_definition(@ind_types.list_recursion())(list_exp_term()))
}

///|
/// `LIST_EXP`
pub fn list_exp() -> @kernel.Thm {
  thm_store.get("LIST_EXP")
}

///|
/// s_FST
fn step_36() -> Unit raise {
  thm_store.set("s_FST", @pair.new_definition(@term_syntax.parse_term("(s_FST : ((Sta) -> (A, B), Sta) -> A)((e : (Sta) -> (A, B)), (s : Sta)) == FST(e(s))")))
}

///|
/// `s_FST`
pub fn s_fst() -> @kernel.Thm {
  thm_store.get("s_FST")
}

///|
/// s_SND
fn step_37() -> Unit raise {
  thm_store.set("s_SND", @pair.new_definition(@term_syntax.parse_term("(s_SND : ((Sta) -> (A, B), Sta) -> B)((e : (Sta) -> (A, B)), (s : Sta)) == SND(e(s))")))
}

///|
/// `s_SND`
pub fn s_snd() -> @kernel.Thm {
  thm_store.get("s_SND")
}

///|
/// UPD_FST
fn step_38() -> Unit raise {
  thm_store.set("UPD_FST", @pair.new_definition(@term_syntax.parse_term("(UPD_FST : (A, (Sta) -> (A, B), Sta) -> (A, B))((c : A), (p : (Sta) -> (A, B)), (s : Sta)) == (c, SND(p(s)))")))
}

///|
/// `UPD_FST`
pub fn upd_fst() -> @kernel.Thm {
  thm_store.get("UPD_FST")
}

///|
/// UPD_SND
fn step_39() -> Unit raise {
  thm_store.set("UPD_SND", @pair.new_definition(@term_syntax.parse_term("(UPD_SND : (B, (Sta) -> (A, B), Sta) -> (A, B))((c : B), (p : (Sta) -> (A, B)), (s : Sta)) == (FST(p(s)), c)")))
}

///|
/// `UPD_SND`
pub fn upd_snd() -> @kernel.Thm {
  thm_store.get("UPD_SND")
}

///|
/// VAR_FST_ASG
fn step_40() -> Unit raise {
  thm_store.set("VAR_FST_ASG", @pair.new_definition(@term_syntax.parse_term("(VAR_FST_ASG : ((((Loc) -> Val) -> (A, B), (((Loc) -> Val) -> (A, B), (Loc) -> Val, (Loc) -> Val, Loc) -> Val), ((Loc) -> Val) -> A, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((v : (((Loc) -> Val) -> (A, B), (((Loc) -> Val) -> (A, B), (Loc) -> Val, (Loc) -> Val, Loc) -> Val)), (e : ((Loc) -> Val) -> A), (s0 : (Loc) -> Val), (s : (Loc) -> Val)) == VAR_ASG(v, UPD_FST(e(s0), VAR_EXP(v)), s0, s)")))
}

///|
/// `VAR_FST_ASG`
pub fn var_fst_asg() -> @kernel.Thm {
  thm_store.get("VAR_FST_ASG")
}

///|
/// VAR_SND_ASG
fn step_41() -> Unit raise {
  thm_store.set("VAR_SND_ASG", @pair.new_definition(@term_syntax.parse_term("(VAR_SND_ASG : ((((Loc) -> Val) -> (A, B), (((Loc) -> Val) -> (A, B), (Loc) -> Val, (Loc) -> Val, Loc) -> Val), ((Loc) -> Val) -> B, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((v : (((Loc) -> Val) -> (A, B), (((Loc) -> Val) -> (A, B), (Loc) -> Val, (Loc) -> Val, Loc) -> Val)), (e : ((Loc) -> Val) -> B), (s0 : (Loc) -> Val), (s : (Loc) -> Val)) == VAR_ASG(v, UPD_SND(e(s0), VAR_EXP(v)), s0, s)")))
}

///|
/// `VAR_SND_ASG`
pub fn var_snd_asg() -> @kernel.Thm {
  thm_store.get("VAR_SND_ASG")
}

///|
/// FST_VAR
fn step_42() -> Unit raise {
  thm_store.set("FST_VAR", @pair.new_definition(@term_syntax.parse_term("(FST_VAR : ((((Loc) -> Val) -> (A, B), (((Loc) -> Val) -> (A, B), (Loc) -> Val, (Loc) -> Val, Loc) -> Val)) -> (((Loc) -> Val) -> A, (((Loc) -> Val) -> A, (Loc) -> Val, (Loc) -> Val, Loc) -> Val))((v : (((Loc) -> Val) -> (A, B), (((Loc) -> Val) -> (A, B), (Loc) -> Val, (Loc) -> Val, Loc) -> Val))) == (s_FST(VAR_EXP(v)), VAR_FST_ASG(v))")))
}

///|
/// `FST_VAR`
pub fn fst_var() -> @kernel.Thm {
  thm_store.get("FST_VAR")
}

///|
/// SND_VAR
fn step_43() -> Unit raise {
  thm_store.set("SND_VAR", @pair.new_definition(@term_syntax.parse_term("(SND_VAR : ((((Loc) -> Val) -> (A, B), (((Loc) -> Val) -> (A, B), (Loc) -> Val, (Loc) -> Val, Loc) -> Val)) -> (((Loc) -> Val) -> B, (((Loc) -> Val) -> B, (Loc) -> Val, (Loc) -> Val, Loc) -> Val))((v : (((Loc) -> Val) -> (A, B), (((Loc) -> Val) -> (A, B), (Loc) -> Val, (Loc) -> Val, Loc) -> Val))) == (s_SND(VAR_EXP(v)), VAR_SND_ASG(v))")))
}

///|
/// `SND_VAR`
pub fn snd_var() -> @kernel.Thm {
  thm_store.get("SND_VAR")
}

///|
/// PAR_PAR
fn step_44() -> Unit raise {
  thm_store.set("PAR_PAR", @pair.new_definition(@term_syntax.parse_term("(PAR_PAR : (((Loc) -> Val, (Loc) -> Val, Loc) -> Val, ((Loc) -> Val, (Loc) -> Val, Loc) -> Val, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((p1 : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val), (p2 : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val), (s0 : (Loc) -> Val), (s : (Loc) -> Val)) == p2(s0, p1(s0, s))")))
}

///|
/// `PAR_PAR`
pub fn par_par() -> @kernel.Thm {
  thm_store.get("PAR_PAR")
}

///|
/// LIST_PAR_term
fn step_45() -> Unit raise {
  list_par_term_c.set(@term_syntax.parse_term("(LIST_PAR : (List[((Loc) -> Val, (Loc) -> Val, Loc) -> Val], (Loc) -> Val, (Loc) -> Val, Loc) -> Val)(NIL, (s0 : (Loc) -> Val), (s : (Loc) -> Val)) == s && LIST_PAR(CONS((h : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val), (t : List[((Loc) -> Val, (Loc) -> Val, Loc) -> Val])), s0, s) == LIST_PAR(t, s0, h(s0, s))"))
}

///|
let list_par_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("LIST_PAR_term")

///|
/// `LIST_PAR_term`
pub fn list_par_term() -> @kernel.Term {
  list_par_term_c.get()
}

///|
/// LIST_PAR
fn step_46() -> Unit raise {
  thm_store.set("LIST_PAR", @recursion.new_recursive_definition(@ind_types.list_recursion())(list_par_term()))
}

///|
/// `LIST_PAR`
pub fn list_par() -> @kernel.Thm {
  thm_store.get("LIST_PAR")
}

///|
/// PAR_ATOM
fn step_47() -> Unit raise {
  thm_store.set("PAR_ATOM", @pair.new_definition(@term_syntax.parse_term("(PAR_ATOM : (((Loc) -> Val, (Loc) -> Val, Loc) -> Val, (Loc) -> Val, Loc) -> Val)((p : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val), (s : (Loc) -> Val)) == p(s, s)")))
}

///|
/// `PAR_ATOM`
pub fn par_atom() -> @kernel.Thm {
  thm_store.get("PAR_ATOM")
}

///|
/// WHEN_PAR
fn step_48() -> Unit raise {
  thm_store.set("WHEN_PAR", @pair.new_definition(@term_syntax.parse_term("(WHEN_PAR : (((Loc) -> Val, (Loc) -> Val, Loc) -> Val, ((Loc) -> Val) -> Bool, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((p : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val), (g : ((Loc) -> Val) -> Bool), (s0 : (Loc) -> Val), (s : (Loc) -> Val)) == (if g(s0) { p(s0, s) } else { s })")))
}

///|
/// `WHEN_PAR`
pub fn when_par() -> @kernel.Thm {
  thm_store.get("WHEN_PAR")
}

///|
/// IF_PAR
fn step_49() -> Unit raise {
  thm_store.set("IF_PAR", @pair.new_definition(@term_syntax.parse_term("(IF_PAR : (((Loc) -> Val, (Loc) -> Val, Loc) -> Val, ((Loc) -> Val, (Loc) -> Val, Loc) -> Val, ((Loc) -> Val) -> Bool, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((p1 : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val), (p2 : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val), (g : ((Loc) -> Val) -> Bool), (s0 : (Loc) -> Val), (s : (Loc) -> Val)) == (if g(s0) { p1(s0, s) } else { p2(s0, s) })")))
}

///|
/// `IF_PAR`
pub fn if_par() -> @kernel.Thm {
  thm_store.get("IF_PAR")
}

///|
/// ID_PAR
fn step_50() -> Unit raise {
  thm_store.set("ID_PAR", @pair.new_definition(@term_syntax.parse_term("(ID_PAR : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val)((s0 : (Loc) -> Val), (s : (Loc) -> Val)) == s")))
}

///|
/// `ID_PAR`
pub fn id_par() -> @kernel.Thm {
  thm_store.get("ID_PAR")
}

///|
/// ITER_PAR0_term
fn step_51() -> Unit raise {
  iter_par0_term_c.set(@term_syntax.parse_term("(ITER_PAR0 : (Num, Num, (Num) -> Bool, (Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((low : Num), 0, (f : (Num) -> Bool), (fi : (Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)) == ID_PAR && ITER_PAR0(low, SUC((n : Num)), f, fi) == (if f(low) { PAR_PAR(fi(low), ITER_PAR0(SUC(low), n, f, fi)) } else { ITER_PAR0(SUC(low), n, f, fi) })"))
}

///|
let iter_par0_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("ITER_PAR0_term")

///|
/// `ITER_PAR0_term`
pub fn iter_par0_term() -> @kernel.Term {
  iter_par0_term_c.get()
}

///|
/// ITER_PAR0
fn step_52() -> Unit raise {
  thm_store.set("ITER_PAR0", @recursion.new_recursive_definition(@nums.num_recursion())(iter_par0_term()))
}

///|
/// `ITER_PAR0`
pub fn iter_par0() -> @kernel.Thm {
  thm_store.get("ITER_PAR0")
}

///|
/// ITER_PAR
fn step_53() -> Unit raise {
  thm_store.set("ITER_PAR", @pair.new_definition(@term_syntax.parse_term("(ITER_PAR : (Num, Num, (Num) -> Bool, (Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)((low : Num), (high : Num), (f : (Num) -> Bool), (fi : (Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)) == ITER_PAR0(low, 1 + high - low, f, fi)")))
}

///|
/// `ITER_PAR`
pub fn iter_par() -> @kernel.Thm {
  thm_store.get("ITER_PAR")
}

///|
/// K_DEF
fn step_54() -> Unit raise {
  thm_store.set("K_DEF", @pair.new_definition(@term_syntax.parse_term("(K : (_, _) -> _)((x : _), (y : _)) == x")))
}

///|
/// `K_DEF`
pub fn k_def() -> @kernel.Thm {
  thm_store.get("K_DEF")
}

///|
/// ASG_ACT
fn step_55() -> Unit raise {
  thm_store.set("ASG_ACT", @pair.new_definition(@term_syntax.parse_term("(ASG_ACT : (((Loc) -> Val, (Loc) -> Val, Loc) -> Val, Loc, (Num) -> Val, (Val) -> Num, Num, (Loc) -> Val, Loc) -> Val)((par : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val), (pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == PAR_ATOM(WHEN_PAR(LIST_PAR([par, LOC_ASG(pc, mk, K(SUC(l0)))]), op_eq_star(LOC_EXP(pc, ds), K(l0))))")))
}

///|
/// `ASG_ACT`
pub fn asg_act() -> @kernel.Thm {
  thm_store.get("ASG_ACT")
}

///|
/// TST_ACT
fn step_56() -> Unit raise {
  thm_store.set("TST_ACT", @pair.new_definition(@term_syntax.parse_term("(TST_ACT : (((Loc) -> Val) -> Bool, Num, Loc, (Num) -> Val, (Val) -> Num, Num, (Loc) -> Val, Loc) -> Val)((g : ((Loc) -> Val) -> Bool), (l : Num), (pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == PAR_ATOM(WHEN_PAR(LOC_ASG(pc, mk, op_eq_gt_star(g, K(SUC(l0)), K(l))), op_eq_star(LOC_EXP(pc, ds), K(l0))))")))
}

///|
/// `TST_ACT`
pub fn tst_act() -> @kernel.Thm {
  thm_store.get("TST_ACT")
}

///|
/// GTO_ACT
fn step_57() -> Unit raise {
  thm_store.set("GTO_ACT", @pair.new_definition(@term_syntax.parse_term("(GTO_ACT : (Num, Loc, (Num) -> Val, (Val) -> Num, Num, (Loc) -> Val, Loc) -> Val)((l : Num), (pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == PAR_ATOM(WHEN_PAR(LOC_ASG(pc, mk, K(l)), op_eq_star(LOC_EXP(pc, ds), K(l0))))")))
}

///|
/// `GTO_ACT`
pub fn gto_act() -> @kernel.Thm {
  thm_store.get("GTO_ACT")
}

///|
/// PAR_SEQ
fn step_58() -> Unit raise {
  thm_store.set("PAR_SEQ", @pair.new_definition(@term_syntax.parse_term("(PAR_SEQ : (((Loc) -> Val, (Loc) -> Val, Loc) -> Val, Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))((par : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val), (pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == ([ASG_ACT(par, pc, mk, ds, l0)], SUC(l0))")))
}

///|
/// `PAR_SEQ`
pub fn par_seq() -> @kernel.Thm {
  thm_store.get("PAR_SEQ")
}

///|
/// ID_SEQ
fn step_59() -> Unit raise {
  thm_store.set("ID_SEQ", @pair.new_definition(@term_syntax.parse_term("(ID_SEQ : (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[_], Num))((pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == (NIL, l0)")))
}

///|
/// `ID_SEQ`
pub fn id_seq() -> @kernel.Thm {
  thm_store.get("ID_SEQ")
}

///|
/// SEQ_SEQ
fn step_60() -> Unit raise {
  thm_store.set("SEQ_SEQ", @pair.new_definition(@term_syntax.parse_term("(SEQ_SEQ : ((Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num), (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num), Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))((s1 : (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num)), (s2 : (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num)), (pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == LET((b1 : (List[((Loc) -> Val, Loc) -> Val], Num)) => LET_END(LET((b2 : (List[((Loc) -> Val, Loc) -> Val], Num)) => LET_END((APPEND(FST(b1), FST(b2)), SND(b2))), s2(pc, mk, ds, SND(b1)))), s1(pc, mk, ds, l0))")))
}

///|
/// `SEQ_SEQ`
pub fn seq_seq() -> @kernel.Thm {
  thm_store.get("SEQ_SEQ")
}

///|
/// ITER_SEQ0_term
fn step_61() -> Unit raise {
  iter_seq0_term_c.set(@term_syntax.parse_term("(ITER_SEQ0 : (Num, Num, (Num) -> Bool, (Num, Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num), Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))((low : Num), 0, (f : (Num) -> Bool), (fi : (Num, Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))) == ID_SEQ && ITER_SEQ0(low, SUC((n : Num)), f, fi) == (if f(low) { SEQ_SEQ(fi(low), ITER_SEQ0(SUC(low), n, f, fi)) } else { ITER_SEQ0(SUC(low), n, f, fi) })"))
}

///|
let iter_seq0_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("ITER_SEQ0_term")

///|
/// `ITER_SEQ0_term`
pub fn iter_seq0_term() -> @kernel.Term {
  iter_seq0_term_c.get()
}

///|
/// ITER_SEQ0
fn step_62() -> Unit raise {
  thm_store.set("ITER_SEQ0", @recursion.new_recursive_definition(@nums.num_recursion())(iter_seq0_term()))
}

///|
/// `ITER_SEQ0`
pub fn iter_seq0() -> @kernel.Thm {
  thm_store.get("ITER_SEQ0")
}

///|
/// ITER_SEQ
fn step_63() -> Unit raise {
  thm_store.set("ITER_SEQ", @pair.new_definition(@term_syntax.parse_term("(ITER_SEQ : (Num, Num, (Num) -> Bool, (Num, Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num), Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))((low : Num), (high : Num), (f : (Num) -> Bool), (fi : (Num, Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))) == ITER_SEQ0(low, 1 + high - low, f, fi)")))
}

///|
/// `ITER_SEQ`
pub fn iter_seq() -> @kernel.Thm {
  thm_store.get("ITER_SEQ")
}

///|
/// LIST_SEQ_term
fn step_64() -> Unit raise {
  list_seq_term_c.set(@term_syntax.parse_term("(LIST_SEQ : (List[(Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num)], Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))(NIL, (pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == (NIL, l0) && LIST_SEQ(CONS((sa : (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num)), (sas : List[(Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num)])), pc, mk, ds, l0) == LET((b1 : (List[((Loc) -> Val, Loc) -> Val], Num)) => LET_END(LET((bs : (List[((Loc) -> Val, Loc) -> Val], Num)) => LET_END((APPEND(FST(b1), FST(bs)), SND(bs))), LIST_SEQ(sas, pc, mk, ds, SND(b1)))), sa(pc, mk, ds, l0))"))
}

///|
let list_seq_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("LIST_SEQ_term")

///|
/// `LIST_SEQ_term`
pub fn list_seq_term() -> @kernel.Term {
  list_seq_term_c.get()
}

///|
/// LIST_SEQ
fn step_65() -> Unit raise {
  thm_store.set("LIST_SEQ", @recursion.new_recursive_definition(@ind_types.list_recursion())(list_seq_term()))
}

///|
/// `LIST_SEQ`
pub fn list_seq() -> @kernel.Thm {
  thm_store.get("LIST_SEQ")
}

///|
/// IF1_SEQ
fn step_66() -> Unit raise {
  thm_store.set("IF1_SEQ", @pair.new_definition(@term_syntax.parse_term("(IF1_SEQ : (((Loc) -> Val) -> Bool, (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num), Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))((g : ((Loc) -> Val) -> Bool), (sa : (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num)), (pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == LET((b1 : (List[((Loc) -> Val, Loc) -> Val], Num)) => LET_END(LET((a1 : ((Loc) -> Val, Loc) -> Val) => LET_END((CONS(a1, FST(b1)), SND(b1))), TST_ACT(g, SND(b1), pc, mk, ds, l0))), sa(pc, mk, ds, SUC(l0)))")))
}

///|
/// `IF1_SEQ`
pub fn if1_seq() -> @kernel.Thm {
  thm_store.get("IF1_SEQ")
}

///|
/// IF2_SEQ
fn step_67() -> Unit raise {
  thm_store.set("IF2_SEQ", @pair.new_definition(@term_syntax.parse_term("(IF2_SEQ : (((Loc) -> Val) -> Bool, (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num), (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num), Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))((g : ((Loc) -> Val) -> Bool), (sa1 : (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num)), (sa2 : (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num)), (pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == LET((b1 : (List[((Loc) -> Val, Loc) -> Val], Num)) => LET_END(LET((b2 : (List[((Loc) -> Val, Loc) -> Val], Num)) => LET_END(LET((a1 : ((Loc) -> Val, Loc) -> Val) => LET_END(LET((a2 : ((Loc) -> Val, Loc) -> Val) => LET_END((APPEND(CONS(a1, FST(b1)), CONS(a2, FST(b2))), SND(b2))), GTO_ACT(SND(b2), pc, mk, ds, SND(b1)))), TST_ACT(g, SUC(SND(b1)), pc, mk, ds, l0))), sa2(pc, mk, ds, SUC(SND(b1))))), sa1(pc, mk, ds, SUC(l0)))")))
}

///|
/// `IF2_SEQ`
pub fn if2_seq() -> @kernel.Thm {
  thm_store.get("IF2_SEQ")
}

///|
/// WHL_SEQ
fn step_68() -> Unit raise {
  thm_store.set("WHL_SEQ", @pair.new_definition(@term_syntax.parse_term("(WHL_SEQ : (((Loc) -> Val) -> Bool, (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num), Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num))((g : ((Loc) -> Val) -> Bool), (sa : (Loc, (Num) -> Val, (Val) -> Num, Num) -> (List[((Loc) -> Val, Loc) -> Val], Num)), (pc : Loc), (mk : (Num) -> Val), (ds : (Val) -> Num), (l0 : Num)) == LET((b1 : (List[((Loc) -> Val, Loc) -> Val], Num)) => LET_END(LET((a1 : ((Loc) -> Val, Loc) -> Val) => LET_END(LET((a2 : ((Loc) -> Val, Loc) -> Val) => LET_END((APPEND(CONS(a1, FST(b1)), [a2]), SUC(SND(b1)))), GTO_ACT(l0, pc, mk, ds, SND(b1)))), TST_ACT(g, SUC(SND(b1)), pc, mk, ds, l0))), sa(pc, mk, ds, SUC(l0)))")))
}

///|
/// `WHL_SEQ`
pub fn whl_seq() -> @kernel.Thm {
  thm_store.get("WHL_SEQ")
}

///|
/// PAR_INT
fn step_69() -> Unit raise {
  thm_store.set("PAR_INT", @pair.new_definition(@term_syntax.parse_term("(PAR_INT : (((Loc) -> Val, (Loc) -> Val, Loc) -> Val) -> List[((Loc) -> Val, Loc) -> Val])((par : ((Loc) -> Val, (Loc) -> Val, Loc) -> Val)) == [PAR_ATOM(par)]")))
}

///|
/// `PAR_INT`
pub fn par_int() -> @kernel.Thm {
  thm_store.get("PAR_INT")
}

///|
/// INT_INT
fn step_70() -> Unit raise {
  thm_store.set("INT_INT", @pair.new_definition(@term_syntax.parse_term("(INT_INT : (List[((Loc) -> Val, Loc) -> Val], List[((Loc) -> Val, Loc) -> Val]) -> List[((Loc) -> Val, Loc) -> Val])((i1 : List[((Loc) -> Val, Loc) -> Val]), (i2 : List[((Loc) -> Val, Loc) -> Val])) == APPEND(i1, i2)")))
}

///|
/// `INT_INT`
pub fn int_int() -> @kernel.Thm {
  thm_store.get("INT_INT")
}

///|
/// LIST_INT_term
fn step_71() -> Unit raise {
  list_int_term_c.set(@term_syntax.parse_term("(LIST_INT : (List[List[((Loc) -> Val, Loc) -> Val]]) -> List[((Loc) -> Val, Loc) -> Val])(NIL) == NIL && LIST_INT(CONS((h : List[((Loc) -> Val, Loc) -> Val]), (t : List[List[((Loc) -> Val, Loc) -> Val]]))) == APPEND(h, LIST_INT(t))"))
}

///|
let list_int_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("LIST_INT_term")

///|
/// `LIST_INT_term`
pub fn list_int_term() -> @kernel.Term {
  list_int_term_c.get()
}

///|
/// LIST_INT
fn step_72() -> Unit raise {
  thm_store.set("LIST_INT", @recursion.new_recursive_definition(@ind_types.list_recursion())(list_int_term()))
}

///|
/// `LIST_INT`
pub fn list_int() -> @kernel.Thm {
  thm_store.get("LIST_INT")
}

///|
/// ID_INT
fn step_73() -> Unit raise {
  thm_store.set("ID_INT", @pair.new_definition(@term_syntax.parse_term("(ID_INT : List[((Loc) -> Val, Loc) -> Val]) == NIL")))
}

///|
/// `ID_INT`
pub fn id_int() -> @kernel.Thm {
  thm_store.get("ID_INT")
}

///|
/// ITER_INT0_term
fn step_74() -> Unit raise {
  iter_int0_term_c.set(@term_syntax.parse_term("(ITER_INT0 : (Num, Num, (Num) -> Bool, (Num) -> List[((Loc) -> Val, Loc) -> Val]) -> List[((Loc) -> Val, Loc) -> Val])((low : Num), 0, (f : (Num) -> Bool), (fi : (Num) -> List[((Loc) -> Val, Loc) -> Val])) == ID_INT && ITER_INT0(low, SUC((n : Num)), f, fi) == (if f(low) { INT_INT(fi(low), ITER_INT0(SUC(low), n, f, fi)) } else { ITER_INT0(SUC(low), n, f, fi) })"))
}

///|
let iter_int0_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("ITER_INT0_term")

///|
/// `ITER_INT0_term`
pub fn iter_int0_term() -> @kernel.Term {
  iter_int0_term_c.get()
}

///|
/// ITER_INT0
fn step_75() -> Unit raise {
  thm_store.set("ITER_INT0", @recursion.new_recursive_definition(@nums.num_recursion())(iter_int0_term()))
}

///|
/// `ITER_INT0`
pub fn iter_int0() -> @kernel.Thm {
  thm_store.get("ITER_INT0")
}

///|
/// ITER_INT
fn step_76() -> Unit raise {
  thm_store.set("ITER_INT", @pair.new_definition(@term_syntax.parse_term("(ITER_INT : (Num, Num, (Num) -> Bool, (Num) -> List[((Loc) -> Val, Loc) -> Val]) -> List[((Loc) -> Val, Loc) -> Val])((low : Num), (high : Num), (f : (Num) -> Bool), (fi : (Num) -> List[((Loc) -> Val, Loc) -> Val])) == ITER_INT0(low, 1 + high - low, f, fi)")))
}

///|
/// `ITER_INT`
pub fn iter_int() -> @kernel.Thm {
  thm_store.get("ITER_INT")
}

///|
/// AT_LBL
fn step_77() -> Unit raise {
  thm_store.set("AT_LBL", @pair.new_definition(@term_syntax.parse_term("(AT_LBL : ((Val) -> Num, Loc, (Num, Num), (Loc) -> Val) -> Bool)((ds : (Val) -> Num), (pc : Loc), (label : (Num, Num))) == op_eq_star(LOC_EXP(pc, ds), K(FST(label)))")))
}

///|
/// `AT_LBL`
pub fn at_lbl() -> @kernel.Thm {
  thm_store.get("AT_LBL")
}

///|
/// AFTER_LBL
fn step_78() -> Unit raise {
  thm_store.set("AFTER_LBL", @pair.new_definition(@term_syntax.parse_term("(AFTER_LBL : ((Val) -> Num, Loc, (Num, Num), (Loc) -> Val) -> Bool)((ds : (Val) -> Num), (pc : Loc), (label : (Num, Num))) == op_eq_star(LOC_EXP(pc, ds), K(SND(label)))")))
}

///|
/// `AFTER_LBL`
pub fn after_lbl() -> @kernel.Thm {
  thm_store.get("AFTER_LBL")
}

///|
/// BEFORE_LBL
fn step_79() -> Unit raise {
  thm_store.set("BEFORE_LBL", @pair.new_definition(@term_syntax.parse_term("(BEFORE_LBL : ((Val) -> Num, Loc, (Num, Num), (Loc) -> Val) -> Bool)((ds : (Val) -> Num), (pc : Loc), (label : (Num, Num))) == op_lt_star(LOC_EXP(pc, ds), K(FST(label)))")))
}

///|
/// `BEFORE_LBL`
pub fn before_lbl() -> @kernel.Thm {
  thm_store.get("BEFORE_LBL")
}

///|
/// INSIDE_LBL
fn step_80() -> Unit raise {
  thm_store.set("INSIDE_LBL", @pair.new_definition(@term_syntax.parse_term("(INSIDE_LBL : ((Val) -> Num, Loc, (Num, Num), (Loc) -> Val) -> Bool)((ds : (Val) -> Num), (pc : Loc), (label : (Num, Num))) == op_slash_bslash_star(op_gt_eq_star(LOC_EXP(pc, ds), K(FST(label))), op_lt_star(LOC_EXP(pc, ds), K(SND(label))))")))
}

///|
/// `INSIDE_LBL`
pub fn inside_lbl() -> @kernel.Thm {
  thm_store.get("INSIDE_LBL")
}

///|
/// FOLLOW_LBL
fn step_81() -> Unit raise {
  thm_store.set("FOLLOW_LBL", @pair.new_definition(@term_syntax.parse_term("(FOLLOW_LBL : ((Val) -> Num, Loc, (Num, Num), (Loc) -> Val) -> Bool)((ds : (Val) -> Num), (pc : Loc), (label : (Num, Num))) == op_gt_eq_star(LOC_EXP(pc, ds), K(SND(label)))")))
}

///|
/// `FOLLOW_LBL`
pub fn follow_lbl() -> @kernel.Thm {
  thm_store.get("FOLLOW_LBL")
}

///|
/// AT_ABS
fn step_82() -> Unit raise {
  thm_store.set("AT_ABS", @pair.new_definition(@term_syntax.parse_term("(AT_ABS : (((Loc) -> Val) -> Num, Num, Num, (Loc) -> Val) -> Bool)((pc : ((Loc) -> Val) -> Num), (l : Num), (u : Num)) == op_eq_star(pc, K(l))")))
}

///|
/// `AT_ABS`
pub fn at_abs() -> @kernel.Thm {
  thm_store.get("AT_ABS")
}

///|
/// AT_REL
fn step_83() -> Unit raise {
  thm_store.set("AT_REL", @pair.new_definition(@term_syntax.parse_term("(AT_REL : ((((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val), (Num, Num), (Loc) -> Val) -> Bool)((pc : (((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)), (label : (Num, Num))) == op_eq_star(VAR_EXP(pc), K(FST(label)))")))
}

///|
/// `AT_REL`
pub fn at_rel() -> @kernel.Thm {
  thm_store.get("AT_REL")
}

///|
/// AFTER_ABS
fn step_84() -> Unit raise {
  thm_store.set("AFTER_ABS", @pair.new_definition(@term_syntax.parse_term("(AFTER_ABS : (((Loc) -> Val) -> Num, Num, Num, (Loc) -> Val) -> Bool)((pc : ((Loc) -> Val) -> Num), (l : Num), (u : Num)) == op_eq_star(pc, K(u))")))
}

///|
/// `AFTER_ABS`
pub fn after_abs() -> @kernel.Thm {
  thm_store.get("AFTER_ABS")
}

///|
/// AFTER_REL
fn step_85() -> Unit raise {
  thm_store.set("AFTER_REL", @pair.new_definition(@term_syntax.parse_term("(AFTER_REL : ((((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val), (Num, Num), (Loc) -> Val) -> Bool)((pc : (((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)), (label : (Num, Num))) == op_eq_star(VAR_EXP(pc), K(SND(label)))")))
}

///|
/// `AFTER_REL`
pub fn after_rel() -> @kernel.Thm {
  thm_store.get("AFTER_REL")
}

///|
/// BEFORE_ABS
fn step_86() -> Unit raise {
  thm_store.set("BEFORE_ABS", @pair.new_definition(@term_syntax.parse_term("(BeforeAbs : (((Loc) -> Val) -> Num, Num, Num, (Loc) -> Val) -> Bool)((pc : ((Loc) -> Val) -> Num), (l : Num), (u : Num)) == op_lt_star(pc, K(l))")))
}

///|
/// `BEFORE_ABS`
pub fn before_abs() -> @kernel.Thm {
  thm_store.get("BEFORE_ABS")
}

///|
/// BEFORE_REL
fn step_87() -> Unit raise {
  thm_store.set("BEFORE_REL", @pair.new_definition(@term_syntax.parse_term("(BEFORE_REL : ((((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val), (Num, Num), (Loc) -> Val) -> Bool)((pc : (((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)), (label : (Num, Num))) == op_lt_star(VAR_EXP(pc), K(FST(label)))")))
}

///|
/// `BEFORE_REL`
pub fn before_rel() -> @kernel.Thm {
  thm_store.get("BEFORE_REL")
}

///|
/// INSIDE_ABS
fn step_88() -> Unit raise {
  thm_store.set("INSIDE_ABS", @pair.new_definition(@term_syntax.parse_term("(INSIDE_ABS : (((Loc) -> Val) -> Num, Num, Num, (Loc) -> Val) -> Bool)((pc : ((Loc) -> Val) -> Num), (l : Num), (u : Num)) == op_slash_bslash_star(op_gt_eq_star(pc, K(l)), op_lt_star(pc, K(u)))")))
}

///|
/// `INSIDE_ABS`
pub fn inside_abs() -> @kernel.Thm {
  thm_store.get("INSIDE_ABS")
}

///|
/// INSIDE_REL
fn step_89() -> Unit raise {
  thm_store.set("INSIDE_REL", @pair.new_definition(@term_syntax.parse_term("(INSIDE_REL : ((((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val), (Num, Num), (Loc) -> Val) -> Bool)((pc : (((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)), (label : (Num, Num))) == op_slash_bslash_star(op_gt_eq_star(VAR_EXP(pc), K(FST(label))), op_lt_star(VAR_EXP(pc), K(SND(label))))")))
}

///|
/// `INSIDE_REL`
pub fn inside_rel() -> @kernel.Thm {
  thm_store.get("INSIDE_REL")
}

///|
/// FOLLOW_ABS
fn step_90() -> Unit raise {
  thm_store.set("FOLLOW_ABS", @pair.new_definition(@term_syntax.parse_term("(FollowAbs : (((Loc) -> Val) -> Num, Num, Num, (Loc) -> Val) -> Bool)((pc : ((Loc) -> Val) -> Num), (l : Num), (u : Num)) == op_gt_eq_star(pc, K(l))")))
}

///|
/// `FOLLOW_ABS`
pub fn follow_abs() -> @kernel.Thm {
  thm_store.get("FOLLOW_ABS")
}

///|
/// FOLLOW_REL
fn step_91() -> Unit raise {
  thm_store.set("FOLLOW_REL", @pair.new_definition(@term_syntax.parse_term("(FOLLOW_REL : ((((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val), (Num, Num), (Loc) -> Val) -> Bool)((pc : (((Loc) -> Val) -> Num, (((Loc) -> Val) -> Num, (Loc) -> Val, (Loc) -> Val, Loc) -> Val)), (label : (Num, Num))) == op_gt_eq_star(VAR_EXP(pc), K(SND(label)))")))
}

///|
/// `FOLLOW_REL`
pub fn follow_rel() -> @kernel.Thm {
  thm_store.get("FOLLOW_REL")
}

///|
/// RESTRICTED_UNLESS_STMT
fn step_92() -> Unit raise {
  thm_store.set("RESTRICTED_UNLESS_STMT", @pair.new_definition(@term_syntax.parse_term("(RESTRICTED_UNLESS_STMT : ((State) -> Bool, (State) -> Bool, (State) -> Bool, (State) -> State) -> Bool)((v : (State) -> Bool), (p : (State) -> Bool), (q : (State) -> Bool), (st : (State) -> State)) == (∀ s : State, p(s) && v(s) && !q(s) → p(st(s)) || q(st(s)))")))
}

///|
/// `RESTRICTED_UNLESS_STMT`
pub fn restricted_unless_stmt() -> @kernel.Thm {
  thm_store.get("RESTRICTED_UNLESS_STMT")
}

///|
/// RESTRICTED_UNLESS_term
fn step_93() -> Unit raise {
  restricted_unless_term_c.set(@term_syntax.parse_term("(RESTRICTED_UNLESS : ((State) -> Bool, (State) -> Bool, (State) -> Bool, List[(State) -> State]) -> Bool)((v : (State) -> Bool), (p : (State) -> Bool), (q : (State) -> Bool), NIL) == true && RESTRICTED_UNLESS(v, p, q, CONS((st : (State) -> State), (Pr : List[(State) -> State]))) == (RESTRICTED_UNLESS_STMT(v, p, q, st) && RESTRICTED_UNLESS(v, p, q, Pr))"))
}

///|
let restricted_unless_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("RESTRICTED_UNLESS_term")

///|
/// `RESTRICTED_UNLESS_term`
pub fn restricted_unless_term() -> @kernel.Term {
  restricted_unless_term_c.get()
}

///|
/// RESTRICTED_UNLESS
fn step_94() -> Unit raise {
  thm_store.set("RESTRICTED_UNLESS", @recursion.new_recursive_definition(@ind_types.list_recursion())(restricted_unless_term()))
}

///|
/// `RESTRICTED_UNLESS`
pub fn restricted_unless() -> @kernel.Thm {
  thm_store.get("RESTRICTED_UNLESS")
}

///|
/// RESTRICTED_STABLE_STMT
fn step_95() -> Unit raise {
  thm_store.set("RESTRICTED_STABLE_STMT", @pair.new_definition(@term_syntax.parse_term("(RESTRICTED_STABLE_STMT : ((State) -> Bool, (State) -> Bool, (State) -> State) -> Bool)((v : (State) -> Bool), (p : (State) -> Bool), (st : (State) -> State)) == (∀ s : State, p(s) && v(s) → p(st(s)))")))
}

///|
/// `RESTRICTED_STABLE_STMT`
pub fn restricted_stable_stmt() -> @kernel.Thm {
  thm_store.get("RESTRICTED_STABLE_STMT")
}

///|
/// RESTRICTED_STABLE_term
fn step_96() -> Unit raise {
  restricted_stable_term_c.set(@term_syntax.parse_term("(RESTRICTED_STABLE : ((State) -> Bool, (State) -> Bool, List[(State) -> State]) -> Bool)((v : (State) -> Bool), (p : (State) -> Bool), NIL) == true && RESTRICTED_STABLE(v, p, CONS((st : (State) -> State), (Pr : List[(State) -> State]))) == (RESTRICTED_STABLE_STMT(v, p, st) && RESTRICTED_STABLE(v, p, Pr))"))
}

///|
let restricted_stable_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("RESTRICTED_STABLE_term")

///|
/// `RESTRICTED_STABLE_term`
pub fn restricted_stable_term() -> @kernel.Term {
  restricted_stable_term_c.get()
}

///|
/// RESTRICTED_STABLE
fn step_97() -> Unit raise {
  thm_store.set("RESTRICTED_STABLE", @recursion.new_recursive_definition(@ind_types.list_recursion())(restricted_stable_term()))
}

///|
/// `RESTRICTED_STABLE`
pub fn restricted_stable() -> @kernel.Thm {
  thm_store.get("RESTRICTED_STABLE")
}

///|
/// RESTRICTED_EXISTS_TRANSITION_STMT
fn step_98() -> Unit raise {
  thm_store.set("RESTRICTED_EXISTS_TRANSITION_STMT", @pair.new_definition(@term_syntax.parse_term("(RESTRICTED_EXISTS_TRANSITION_STMT : ((State) -> Bool, (State) -> Bool, (State) -> Bool, (State) -> State) -> Bool)((v : (State) -> Bool), (p : (State) -> Bool), (q : (State) -> Bool), (st : (State) -> State)) == (∀ s : State, p(s) && v(s) && !q(s) → q(st(s)))")))
}

///|
/// `RESTRICTED_EXISTS_TRANSITION_STMT`
pub fn restricted_exists_transition_stmt() -> @kernel.Thm {
  thm_store.get("RESTRICTED_EXISTS_TRANSITION_STMT")
}

///|
/// RESTRICTED_EXISTS_TRANSITION_term
fn step_99() -> Unit raise {
  restricted_exists_transition_term_c.set(@term_syntax.parse_term("(RESTRICTED_EXISTS_TRANSITION : ((State) -> Bool, (State) -> Bool, (State) -> Bool, List[(State) -> State]) -> Bool)((v : (State) -> Bool), (p : (State) -> Bool), (q : (State) -> Bool), NIL) == false && RESTRICTED_EXISTS_TRANSITION(v, p, q, CONS((st : (State) -> State), (Pr : List[(State) -> State]))) == (RESTRICTED_EXISTS_TRANSITION_STMT(v, p, q, st) || RESTRICTED_EXISTS_TRANSITION(v, p, q, Pr))"))
}

///|
let restricted_exists_transition_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("RESTRICTED_EXISTS_TRANSITION_term")

///|
/// `RESTRICTED_EXISTS_TRANSITION_term`
pub fn restricted_exists_transition_term() -> @kernel.Term {
  restricted_exists_transition_term_c.get()
}

///|
/// RESTRICTED_EXISTS_TRANSITION
fn step_100() -> Unit raise {
  thm_store.set("RESTRICTED_EXISTS_TRANSITION", @recursion.new_recursive_definition(@ind_types.list_recursion())(restricted_exists_transition_term()))
}

///|
/// `RESTRICTED_EXISTS_TRANSITION`
pub fn restricted_exists_transition() -> @kernel.Thm {
  thm_store.get("RESTRICTED_EXISTS_TRANSITION")
}

///|
/// RESTRICTED_ENSURES
fn step_101() -> Unit raise {
  thm_store.set("RESTRICTED_ENSURES", @pair.new_definition(@term_syntax.parse_term("(RESTRICTED_ENSURES : ((State) -> Bool, (State) -> Bool, (State) -> Bool, List[(State) -> State]) -> Bool)((v : (State) -> Bool), (p : (State) -> Bool), (q : (State) -> Bool), (Pr : List[(State) -> State])) == (RESTRICTED_UNLESS(v, p, q, Pr) && RESTRICTED_EXISTS_TRANSITION(v, p, q, Pr))")))
}

///|
/// `RESTRICTED_ENSURES`
pub fn restricted_ensures() -> @kernel.Thm {
  thm_store.get("RESTRICTED_ENSURES")
}

///|
/// RESTRICTED_LEADSTO
fn step_102() -> Unit raise {
  thm_store.set("RESTRICTED_LEADSTO", @pair.new_definition(@term_syntax.parse_term("(RESTRICTED_LEADSTO : ((State) -> Bool, (State) -> Bool, (State) -> Bool, List[(State) -> State]) -> Bool)((v : (State) -> Bool), (p : (State) -> Bool), (q : (State) -> Bool), (Pr : List[(State) -> State])) == LEADSTO(op_slash_bslash_star(p, v), q, Pr)")))
}

///|
/// `RESTRICTED_LEADSTO`
pub fn restricted_leadsto() -> @kernel.Thm {
  thm_store.get("RESTRICTED_LEADSTO")
}

///|
/// VALID
fn step_103() -> Unit raise {
  thm_store.set("VALID", @pair.new_definition(@term_syntax.parse_term("(VALID : ((State) -> Bool) -> Bool)((p : (State) -> Bool)) == (∀ s : State, p(s))")))
}

///|
/// `VALID`
pub fn valid() -> @kernel.Thm {
  thm_store.get("VALID")
}

///|
/// TRIPLE_term
fn step_104() -> Unit raise {
  triple_term_c.set(@term_syntax.parse_term("(TRIPLE : ((State) -> Bool, (State) -> Bool, List[(State) -> State]) -> Bool)((p : (State) -> Bool), (q : (State) -> Bool), NIL) == true && TRIPLE(p, q, CONS((st : (State) -> State), (Pr : List[(State) -> State]))) == ((∀ s : State, p(s) → q(st(s))) && TRIPLE(p, q, Pr))"))
}

///|
let triple_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("TRIPLE_term")

///|
/// `TRIPLE_term`
pub fn triple_term() -> @kernel.Term {
  triple_term_c.get()
}

///|
/// RESTRICTED_TRIPLE
fn step_105() -> Unit raise {
  thm_store.set("RESTRICTED_TRIPLE", @recursion.new_recursive_definition(@ind_types.list_recursion())(triple_term()))
}

///|
/// `RESTRICTED_TRIPLE`
pub fn restricted_triple() -> @kernel.Thm {
  thm_store.get("RESTRICTED_TRIPLE")
}

///|
/// SUMMA0_term
fn step_106() -> Unit raise {
  summa0_term_c.set(@term_syntax.parse_term("(SUMMA0 : (Num, Num, (Num) -> Bool, (Num) -> Num) -> Num)((lwb : Num), 0, (f : (Num) -> Bool), (b : (Num) -> Num)) == 0 && SUMMA0(lwb, SUC((n : Num)), f, b) == (if f(lwb) { b(lwb) } else { 0 }) + SUMMA0(SUC(lwb), n, f, b)"))
}

///|
let summa0_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("SUMMA0_term")

///|
/// `SUMMA0_term`
pub fn summa0_term() -> @kernel.Term {
  summa0_term_c.get()
}

///|
/// SUMMA0
fn step_107() -> Unit raise {
  thm_store.set("SUMMA0", @recursion.new_recursive_definition(@nums.num_recursion())(summa0_term()))
}

///|
/// `SUMMA0`
pub fn summa0() -> @kernel.Thm {
  thm_store.get("SUMMA0")
}

///|
/// SUMMA
fn step_108() -> Unit raise {
  thm_store.set("SUMMA", @pair.new_definition(@term_syntax.parse_term("(SUMMA : (Num, Num, (Num) -> Bool, (Num) -> Num) -> Num)((lwb : Num), (upb : Num), (f : (Num) -> Bool), (b : (Num) -> Num)) == SUMMA0(lwb, 1 + upb - lwb, f, b)")))
}

///|
/// `SUMMA`
pub fn summa() -> @kernel.Thm {
  thm_store.get("SUMMA")
}

///|
/// SUMMA_S
fn step_109() -> Unit raise {
  thm_store.set("SUMMA_S", @pair.new_definition(@term_syntax.parse_term("(SUMMA_S : ((State) -> Num, (State) -> Num, (Num, State) -> Bool, (Num, State) -> Num, State) -> Num)((lwb : (State) -> Num), (upb : (State) -> Num), (f : (Num, State) -> Bool), (b : (Num, State) -> Num), (s : State)) == SUMMA(lwb(s), upb(s), (i : Num) => f(i, s), (i : Num) => b(i, s))")))
}

///|
/// `SUMMA_S`
pub fn summa_s() -> @kernel.Thm {
  thm_store.get("SUMMA_S")
}

///|
/// MULTA0_term
fn step_110() -> Unit raise {
  multa0_term_c.set(@term_syntax.parse_term("(MULTA0 : (Num, Num, (Num) -> Bool, (Num) -> Num) -> Num)((lwb : Num), 0, (f : (Num) -> Bool), (b : (Num) -> Num)) == 1 && MULTA0(lwb, SUC((n : Num)), f, b) == (if f(lwb) { b(lwb) } else { 1 }) * MULTA0(SUC(lwb), n, f, b)"))
}

///|
let multa0_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("MULTA0_term")

///|
/// `MULTA0_term`
pub fn multa0_term() -> @kernel.Term {
  multa0_term_c.get()
}

///|
/// MULTA0
fn step_111() -> Unit raise {
  thm_store.set("MULTA0", @recursion.new_recursive_definition(@nums.num_recursion())(multa0_term()))
}

///|
/// `MULTA0`
pub fn multa0() -> @kernel.Thm {
  thm_store.get("MULTA0")
}

///|
/// MULTA
fn step_112() -> Unit raise {
  thm_store.set("MULTA", @pair.new_definition(@term_syntax.parse_term("(MULTA : (Num, Num, (Num) -> Bool, (Num) -> Num) -> Num)((lwb : Num), (upb : Num), (f : (Num) -> Bool), (b : (Num) -> Num)) == MULTA0(lwb, 1 + upb - lwb, f, b)")))
}

///|
/// `MULTA`
pub fn multa() -> @kernel.Thm {
  thm_store.get("MULTA")
}

///|
/// MULTA_S
fn step_113() -> Unit raise {
  thm_store.set("MULTA_S", @pair.new_definition(@term_syntax.parse_term("(MULTA_S : ((State) -> Num, (State) -> Num, (Num, State) -> Bool, (Num, State) -> Num, State) -> Num)((lwb : (State) -> Num), (upb : (State) -> Num), (f : (Num, State) -> Bool), (b : (Num, State) -> Num), (s : State)) == MULTA(lwb(s), upb(s), (i : Num) => f(i, s), (i : Num) => b(i, s))")))
}

///|
/// `MULTA_S`
pub fn multa_s() -> @kernel.Thm {
  thm_store.get("MULTA_S")
}

///|
/// CONJA0_term
fn step_114() -> Unit raise {
  conja0_term_c.set(@term_syntax.parse_term("(CONJA0 : (Num, Num, (Num) -> Bool, (Num) -> Bool) -> Bool)((lwb : Num), 0, (f : (Num) -> Bool), (b : (Num) -> Bool)) == true && CONJA0(lwb, SUC((n : Num)), f, b) == ((if f(lwb) { b(lwb) } else { true }) && CONJA0(SUC(lwb), n, f, b))"))
}

///|
let conja0_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("CONJA0_term")

///|
/// `CONJA0_term`
pub fn conja0_term() -> @kernel.Term {
  conja0_term_c.get()
}

///|
/// CONJA0
fn step_115() -> Unit raise {
  thm_store.set("CONJA0", @recursion.new_recursive_definition(@nums.num_recursion())(conja0_term()))
}

///|
/// `CONJA0`
pub fn conja0() -> @kernel.Thm {
  thm_store.get("CONJA0")
}

///|
/// CONJA
fn step_116() -> Unit raise {
  thm_store.set("CONJA", @pair.new_definition(@term_syntax.parse_term("(CONJA : (Num, Num, (Num) -> Bool, (Num) -> Bool) -> Bool)((lwb : Num), (upb : Num), (f : (Num) -> Bool), (b : (Num) -> Bool)) == CONJA0(lwb, 1 + upb - lwb, f, b)")))
}

///|
/// `CONJA`
pub fn conja() -> @kernel.Thm {
  thm_store.get("CONJA")
}

///|
/// CONJA_S
fn step_117() -> Unit raise {
  thm_store.set("CONJA_S", @pair.new_definition(@term_syntax.parse_term("(CONJA_S : ((State) -> Num, (State) -> Num, (Num, State) -> Bool, (Num, State) -> Bool, State) -> Bool)((lwb : (State) -> Num), (upb : (State) -> Num), (f : (Num, State) -> Bool), (b : (Num, State) -> Bool), (s : State)) == CONJA(lwb(s), upb(s), (i : Num) => f(i, s), (i : Num) => b(i, s))")))
}

///|
/// `CONJA_S`
pub fn conja_s() -> @kernel.Thm {
  thm_store.get("CONJA_S")
}

///|
/// DISJA0_term
fn step_118() -> Unit raise {
  disja0_term_c.set(@term_syntax.parse_term("(DISJA0 : (Num, Num, (Num) -> Bool, (Num) -> Bool) -> Bool)((lwb : Num), 0, (f : (Num) -> Bool), (b : (Num) -> Bool)) == false && DISJA0(lwb, SUC((n : Num)), f, b) == ((if f(lwb) { b(lwb) } else { false }) || DISJA0(SUC(lwb), n, f, b))"))
}

///|
let disja0_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("DISJA0_term")

///|
/// `DISJA0_term`
pub fn disja0_term() -> @kernel.Term {
  disja0_term_c.get()
}

///|
/// DISJA0
fn step_119() -> Unit raise {
  thm_store.set("DISJA0", @recursion.new_recursive_definition(@nums.num_recursion())(disja0_term()))
}

///|
/// `DISJA0`
pub fn disja0() -> @kernel.Thm {
  thm_store.get("DISJA0")
}

///|
/// DISJA
fn step_120() -> Unit raise {
  thm_store.set("DISJA", @pair.new_definition(@term_syntax.parse_term("(DISJA : (Num, Num, (Num) -> Bool, (Num) -> Bool) -> Bool)((lwb : Num), (upb : Num), (f : (Num) -> Bool), (b : (Num) -> Bool)) == DISJA0(lwb, 1 + upb - lwb, f, b)")))
}

///|
/// `DISJA`
pub fn disja() -> @kernel.Thm {
  thm_store.get("DISJA")
}

///|
/// DISJA_S
fn step_121() -> Unit raise {
  thm_store.set("DISJA_S", @pair.new_definition(@term_syntax.parse_term("(DISJA_S : ((State) -> Num, (State) -> Num, (Num, State) -> Bool, (Num, State) -> Bool, State) -> Bool)((lwb : (State) -> Num), (upb : (State) -> Num), (f : (Num, State) -> Bool), (b : (Num, State) -> Bool), (s : State)) == DISJA(lwb(s), upb(s), (i : Num) => f(i, s), (i : Num) => b(i, s))")))
}

///|
/// `DISJA_S`
pub fn disja_s() -> @kernel.Thm {
  thm_store.get("DISJA_S")
}

///|
/// MEMBER_term
fn step_122() -> Unit raise {
  member_term_c.set(@term_syntax.parse_term("(MEMBER : (A, List[A]) -> Bool)((x : A), NIL) == false && MEMBER(x, CONS((h : A), (t : List[A]))) == (x == h || MEMBER(x, t))"))
}

///|
let member_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("MEMBER_term")

///|
/// `MEMBER_term`
pub fn member_term() -> @kernel.Term {
  member_term_c.get()
}

///|
/// MEMBER
fn step_123() -> Unit raise {
  thm_store.set("MEMBER", @recursion.new_recursive_definition(@ind_types.list_recursion())(member_term()))
}

///|
/// `MEMBER`
pub fn member_() -> @kernel.Thm {
  thm_store.get("MEMBER")
}

///|
/// UNIQUE_term
fn step_124() -> Unit raise {
  unique_term_c.set(@term_syntax.parse_term("(UNIQUE : (List[A]) -> Bool)(NIL) == true && UNIQUE(CONS((h : A), (t : List[A]))) == (!MEMBER(h, t) && UNIQUE(t))"))
}

///|
let unique_term_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("UNIQUE_term")

///|
/// `UNIQUE_term`
pub fn unique_term() -> @kernel.Term {
  unique_term_c.get()
}

///|
/// UNIQUE
fn step_125() -> Unit raise {
  thm_store.set("UNIQUE", @recursion.new_recursive_definition(@ind_types.list_recursion())(unique_term()))
}

///|
/// `UNIQUE`
pub fn unique() -> @kernel.Thm {
  thm_store.get("UNIQUE")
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
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
  step_15()
  step_16()
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
  step_22()
  step_23()
  step_24()
  step_25()
  step_26()
  step_27()
  step_28()
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
}
