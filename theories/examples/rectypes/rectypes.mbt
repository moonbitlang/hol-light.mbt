// Translated from upstream Examples/rectypes.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/rectypes")

///|
/// Examples/rectypes.ml:5
fn step_1() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `Term` { Var(A, B); App(Bool, `Termlist`) } enum `Termlist` { Empty; Consp(`Term`, `Termlist`) }"))
}

///|
/// Examples/rectypes.ml:8
fn step_2() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `List` { Nil; Cons(A, `List`) }"))
}

///|
/// Examples/rectypes.ml:10
fn step_3() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `Btree` { Leaf(A); Node(B, `Btree`, `Btree`) }"))
}

///|
/// Examples/rectypes.ml:12
fn step_4() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `Command` { Assign(Ind, `Expression`); If(`Expression`, `Command`); Ite(`Expression`, `Command`, `Command`); While(`Expression`, `Command`); Do(`Command`, `Expression`) } enum `Expression` { Constant(Num); Variable(Ind); Summ(`Expression`, `Expression`); Product(`Expression`, `Expression`) }"))
}

///|
/// Examples/rectypes.ml:22
fn step_5() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum Testa { empty_testa; cons_testa(Testa, Testb) } enum Testb { contentb(L, Testc) } enum Testc { connection(M, Testa) }"))
}

///|
/// Examples/rectypes.ml:26
fn step_6() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum Atexp { Varb(Ind); Let(Dec, Exp) } enum Exp { Exp1(Atexp); Exp2(Exp, Atexp); Exp3(Matching) } enum Matching { Match1(Rule); Matches(Rule, Matching) } enum Rule { Rule(Pat, Exp) } enum Dec { Val(Valbind); Local(Dec, Dec); Decs(Dec, Dec) } enum Valbind { Single(Pat, Exp); Multi(Pat, Exp, Valbind); Rec(Valbind) } enum Pat { Wild; Varpat(Ind) }"))
}

///|
/// Examples/rectypes.ml:34
fn step_7() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum Tri { ONE; TWO; THREE }"))
}

///|
/// Examples/rectypes.ml:40
fn step_8() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `T` { X1; X2; X3; X4; X5; X6; X7; X8; X9; X10; X11; X12; X13; X14; X15; X16; X17; X18; X19; X20; X21; X22; X23; X24; X25; X26; X27; X28; X29; X30; X31; X32; X33; X34 }"))
}

///|
/// Examples/rectypes.ml:45
fn step_9() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `TY1` { NoF__; Fk__(A, `TY2`) } enum `TY2` { Ta__(Bool); Td__(Bool); Tf__(`TY1`); Tk__(Bool); Tp__(Bool); App__(A, `TY1`, `TY2`, `TY3`); Pair__(`TY2`, `TY2`) } enum `TY3` { NoS__; Fresh__(`TY2`); Trustworthy__(A); PrivateKey__(A, B, C); PublicKey__(A, B, C); Conveyed__(A, `TY2`); Possesses__(A, `TY2`); Received__(A, `TY2`); Recognizes__(A, `TY2`); NeverMalFromSelf__(A, B, `TY2`); Sends__(A, `TY2`, B); SharedSecret__(A, `TY2`, B); Believes__(A, `TY3`); And__(`TY3`, `TY3`) }"))
}

///|
/// `term_INDUCTION`
pub fn term_induction() -> @kernel.Thm {
  thm_store.get("term_INDUCTION")
}

///|
/// `term_RECURSION`
pub fn term_recursion() -> @kernel.Thm {
  thm_store.get("term_RECURSION")
}

///|
/// term_INDUCTION, term_RECURSION
fn step_10() -> Unit raise {
  let (term_induction, term_recursion) = @lib.time(@ind_types.define_type, "enum `term` { Vari(Int); Fni(Int, List[`term`]) }")
  thm_store.set("term_INDUCTION", term_induction)
  thm_store.set("term_RECURSION", term_recursion)
}

///|
/// `bintree_INDUCTION`
pub fn bintree_induction() -> @kernel.Thm {
  thm_store.get("bintree_INDUCTION")
}

///|
/// `bintree_RECURSION`
pub fn bintree_recursion() -> @kernel.Thm {
  thm_store.get("bintree_RECURSION")
}

///|
/// bintree_INDUCTION, bintree_RECURSION
fn step_11() -> Unit raise {
  let (bintree_induction, bintree_recursion) = @lib.time(@ind_types.define_type, "enum Bintree { Leafb; Branchb((Bintree, Bintree)) }")
  thm_store.set("bintree_INDUCTION", bintree_induction)
  thm_store.set("bintree_RECURSION", bintree_recursion)
}

///|
/// `etree_INDUCTION`
pub fn etree_induction() -> @kernel.Thm {
  thm_store.get("etree_INDUCTION")
}

///|
/// `etree_RECURSION`
pub fn etree_recursion() -> @kernel.Thm {
  thm_store.get("etree_RECURSION")
}

///|
/// etree_INDUCTION, etree_RECURSION
fn step_12() -> Unit raise {
  let (etree_induction, etree_recursion) = @lib.time(@ind_types.define_type, "enum Etree { Terminal; Nonterminal(Sum[Num, Etree]) }")
  thm_store.set("etree_INDUCTION", etree_induction)
  thm_store.set("etree_RECURSION", etree_recursion)
}

///|
/// `ptree_INDUCTION`
pub fn ptree_induction() -> @kernel.Thm {
  thm_store.get("ptree_INDUCTION")
}

///|
/// `ptree_RECURSION`
pub fn ptree_recursion() -> @kernel.Thm {
  thm_store.get("ptree_RECURSION")
}

///|
/// ptree_INDUCTION, ptree_RECURSION
fn step_13() -> Unit raise {
  let (ptree_induction, ptree_recursion) = @lib.time(@ind_types.define_type, "enum Ptree { Only(Option[Ptree]) }")
  thm_store.set("ptree_INDUCTION", ptree_induction)
  thm_store.set("ptree_RECURSION", ptree_recursion)
}

///|
/// `mut_INDUCTION`
pub fn mut_induction() -> @kernel.Thm {
  thm_store.get("mut_INDUCTION")
}

///|
/// `mut_RECURSION`
pub fn mut_recursion() -> @kernel.Thm {
  thm_store.get("mut_RECURSION")
}

///|
/// mut_INDUCTION, mut_RECURSION
fn step_14() -> Unit raise {
  let (mut_induction, mut_recursion) = @lib.time(@ind_types.define_type, "enum Mutual { Mutual(A, Mutual, D, Otherone); Friend(D, Otherone) } enum Otherone { Great(C); Expectations(Mutual, Otherone) }")
  thm_store.set("mut_INDUCTION", mut_induction)
  thm_store.set("mut_RECURSION", mut_recursion)
}

///|
/// `groof_INDUCTION`
pub fn groof_induction() -> @kernel.Thm {
  thm_store.get("groof_INDUCTION")
}

///|
/// `groof_RECURSION`
pub fn groof_recursion() -> @kernel.Thm {
  thm_store.get("groof_RECURSION")
}

///|
/// groof_INDUCTION, groof_RECURSION
fn step_15() -> Unit raise {
  let (groof_induction, groof_recursion) = @lib.time(@ind_types.define_type, "enum Groof { Wu(Bool); Wibble(Mutual[A, Groof, L]); Wobble(Groof, Groof) }")
  thm_store.set("groof_INDUCTION", groof_induction)
  thm_store.set("groof_RECURSION", groof_recursion)
}

///|
/// `biterm_INDUCTION`
pub fn biterm_induction() -> @kernel.Thm {
  thm_store.get("biterm_INDUCTION")
}

///|
/// `biterm_RECURSION`
pub fn biterm_recursion() -> @kernel.Thm {
  thm_store.get("biterm_RECURSION")
}

///|
/// biterm_INDUCTION, biterm_RECURSION
fn step_16() -> Unit raise {
  let (biterm_induction, biterm_recursion) = @lib.time(@ind_types.define_type, "enum Biterm { Variab(Int); Fnapp(Sum[List[Biterm], List[Biterm]]) }")
  thm_store.set("biterm_INDUCTION", biterm_induction)
  thm_store.set("biterm_RECURSION", biterm_recursion)
}

///|
/// `triterm_INDUCTION`
pub fn triterm_induction() -> @kernel.Thm {
  thm_store.get("triterm_INDUCTION")
}

///|
/// `triterm_RECURSION`
pub fn triterm_recursion() -> @kernel.Thm {
  thm_store.get("triterm_RECURSION")
}

///|
/// triterm_INDUCTION, triterm_RECURSION
fn step_17() -> Unit raise {
  let (triterm_induction, triterm_recursion) = @lib.time(@ind_types.define_type, "enum Triterm { Var0(Int); Fun2(Sum[List[Triterm], List[Triterm]]); Fun1(List[Triterm]) }")
  thm_store.set("triterm_INDUCTION", triterm_induction)
  thm_store.set("triterm_RECURSION", triterm_recursion)
}

///|
/// `xtree_INDUCTION`
pub fn xtree_induction() -> @kernel.Thm {
  thm_store.get("xtree_INDUCTION")
}

///|
/// `xtree_RECURSION`
pub fn xtree_recursion() -> @kernel.Thm {
  thm_store.get("xtree_RECURSION")
}

///|
/// xtree_INDUCTION, xtree_RECURSION
fn step_18() -> Unit raise {
  let (xtree_induction, xtree_recursion) = @lib.time(@ind_types.define_type, "enum Xtree { Leafx(A); Branchx(List[Xtree]) }")
  thm_store.set("xtree_INDUCTION", xtree_induction)
  thm_store.set("xtree_RECURSION", xtree_recursion)
}

///|
/// `simper_INDUCTION`
pub fn simper_induction() -> @kernel.Thm {
  thm_store.get("simper_INDUCTION")
}

///|
/// `simper_RECURSION`
pub fn simper_recursion() -> @kernel.Thm {
  thm_store.get("simper_RECURSION")
}

///|
/// simper_INDUCTION, simper_RECURSION
fn step_19() -> Unit raise {
  let (simper_induction, simper_recursion) = @lib.time(@ind_types.define_type, "enum Simper { Leaves(A, B); Bough(Xtree[Simper]) }")
  thm_store.set("simper_INDUCTION", simper_induction)
  thm_store.set("simper_RECURSION", simper_recursion)
}

///|
/// `array_INDUCTION`
pub fn array_induction() -> @kernel.Thm {
  thm_store.get("array_INDUCTION")
}

///|
/// `array_RECURSION`
pub fn array_recursion() -> @kernel.Thm {
  thm_store.get("array_RECURSION")
}

///|
/// array_INDUCTION, array_RECURSION
fn step_20() -> Unit raise {
  let (array_induction, array_recursion) = @lib.time(@ind_types.define_type, "enum Array { Array(Num, List[A]) }")
  thm_store.set("array_INDUCTION", array_induction)
  thm_store.set("array_RECURSION", array_recursion)
}

///|
/// `value_INDUCTION`
pub fn value_induction() -> @kernel.Thm {
  thm_store.get("value_INDUCTION")
}

///|
/// `value_RECURSION`
pub fn value_recursion() -> @kernel.Thm {
  thm_store.get("value_RECURSION")
}

///|
/// value_INDUCTION, value_RECURSION
fn step_21() -> Unit raise {
  let (value_induction, value_recursion) = @lib.time(@ind_types.define_type, "enum Value { Integer(Num); Boolean(Bool); List_of(List[Value]); Tree_of(Xtree[Value]); Array_of(Array[Value]) }")
  thm_store.set("value_INDUCTION", value_induction)
  thm_store.set("value_RECURSION", value_recursion)
}

///|
/// `example_INDUCTION`
pub fn example_induction() -> @kernel.Thm {
  thm_store.get("example_INDUCTION")
}

///|
/// `example_RECURSION`
pub fn example_recursion() -> @kernel.Thm {
  thm_store.get("example_RECURSION")
}

///|
/// example_INDUCTION, example_RECURSION
fn step_22() -> Unit raise {
  let (example_induction, example_recursion) = @lib.time(@ind_types.define_type, "enum `command` { Assignment((List[Num], List[`expression`])); Sequence(List[`command`]) } enum `expression` { Numeral(Num); Plus((`expression`, `expression`)); Valof(`command`) }")
  thm_store.set("example_INDUCTION", example_induction)
  thm_store.set("example_RECURSION", example_recursion)
}

///|
/// `zonk_INDUCTION`
pub fn zonk_induction() -> @kernel.Thm {
  thm_store.get("zonk_INDUCTION")
}

///|
/// `zonk_RECURSION`
pub fn zonk_recursion() -> @kernel.Thm {
  thm_store.get("zonk_RECURSION")
}

///|
/// zonk_INDUCTION, zonk_RECURSION
fn step_23() -> Unit raise {
  let (zonk_induction, zonk_recursion) = @lib.time(@ind_types.define_type, "enum Zonk { Stonk((List[Mutual[Zonk, Pink, A]], Expression)); Tonk(Zonk, List[Pink]); Honk(Num) } enum Pink { Floyd((Zonk, Pink)); Purple(Num); Rain((A, Pink)) }")
  thm_store.set("zonk_INDUCTION", zonk_induction)
  thm_store.set("zonk_RECURSION", zonk_recursion)
}

///|
/// Examples/rectypes.ml:126
fn step_24() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `Size` { Byte; Word; Long }"))
}

///|
/// Examples/rectypes.ml:128
fn step_25() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `DataRegister` { RegD0; RegD1; RegD2; RegD3; RegD4; RegD5; RegD6; RegD7 }"))
}

///|
/// Examples/rectypes.ml:138
fn step_26() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `AddressRegister` { RegA0; RegA1; RegA2; RegA3; RegA4; RegA5; RegA6; RegA7 }"))
}

///|
/// Examples/rectypes.ml:148
fn step_27() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `DataOrAddressRegister` { data(DataRegister); address(AddressRegister) }"))
}

///|
/// Examples/rectypes.ml:152
fn step_28() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `Condition` { Hi; Ls; Cc; Cs; Ne; Eq; Vc; Vs; Pl; Mi; Ge; Lt; Gt; Le }"))
}

///|
/// Examples/rectypes.ml:168
fn step_29() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `AddressingMode` { immediate(Num); direct(DataOrAddressRegister); indirect(AddressRegister); postinc(AddressRegister); predec(AddressRegister); indirectdisp(Num, AddressRegister); indirectindex(Num, AddressRegister, DataOrAddressRegister, Size); absolute(Num); pcdisp(Num); pcindex(Num, DataOrAddressRegister, Size) }"))
}

///|
/// Examples/rectypes.ml:180
fn step_30() -> Unit raise {
  ignore(@lib.time(@ind_types.define_type, "enum `M68kInstruction` { ABCD(AddressingMode, AddressingMode); ADD(Size, AddressingMode, AddressingMode); ADDA(Size, AddressingMode, AddressRegister); ADDI(Size, Num, AddressingMode); ADDQ(Size, Num, AddressingMode); ADDX(Size, AddressingMode, AddressingMode); AND(Size, AddressingMode, AddressingMode); ANDI(Size, Num, AddressingMode); ANDItoCCR(Num); ANDItoSR(Num); ASL(Size, AddressingMode, DataRegister); ASLW(AddressingMode); ASR(Size, AddressingMode, DataRegister); ASRW(AddressingMode); Bcc(Condition, Size, Num); BTST(Size, AddressingMode, AddressingMode); BCHG(Size, AddressingMode, AddressingMode); BCLR(Size, AddressingMode, AddressingMode); BSET(Size, AddressingMode, AddressingMode); BRA(Size, Num); BSR(Size, Num); CHK(AddressingMode, DataRegister); CLR(Size, AddressingMode); CMP(Size, AddressingMode, DataRegister); CMPA(Size, AddressingMode, AddressRegister); CMPI(Size, Num, AddressingMode); CMPM(Size, AddressRegister, AddressRegister); DBT(DataRegister, Num); DBF(DataRegister, Num); DBcc(Condition, DataRegister, Num); DIVS(AddressingMode, DataRegister); DIVU(AddressingMode, DataRegister); EOR(Size, DataRegister, AddressingMode); EORI(Size, Num, AddressingMode); EORItoCCR(Num); EORItoSR(Num); EXG(DataOrAddressRegister, DataOrAddressRegister); EXT(Size, DataRegister); ILLEGAL; JMP(AddressingMode); JSR(AddressingMode); LEA(AddressingMode, AddressRegister); LINK(AddressRegister, Num); LSL(Size, AddressingMode, DataRegister); LSLW(AddressingMode); LSR(Size, AddressingMode, DataRegister); LSRW(AddressingMode); MOVE(Size, AddressingMode, AddressingMode); MOVEtoCCR(AddressingMode); MOVEtoSR(AddressingMode); MOVEfromSR(AddressingMode); MOVEtoUSP(AddressingMode); MOVEfromUSP(AddressingMode); MOVEA(Size, AddressingMode, AddressRegister); MOVEMto(Size, AddressingMode, List[DataOrAddressRegister]); MOVEMfrom(Size, List[DataOrAddressRegister], AddressingMode); MOVEP(Size, AddressingMode, AddressingMode); MOVEQ(Num, DataRegister); MULS(AddressingMode, DataRegister); MULU(AddressingMode, DataRegister); NBCD(AddressingMode); NEG(Size, AddressingMode); NEGX(Size, AddressingMode); NOP; NOT(Size, AddressingMode); OR(Size, AddressingMode, AddressingMode); ORI(Size, Num, AddressingMode); ORItoCCR(Num); ORItoSR(Num); PEA(AddressingMode); RESET; ROL(Size, AddressingMode, DataRegister); ROLW(AddressingMode); ROR(Size, AddressingMode, DataRegister); RORW(AddressingMode); ROXL(Size, AddressingMode, DataRegister); ROXLW(AddressingMode); ROXR(Size, AddressingMode, DataRegister); ROXRW(AddressingMode); RTE; RTR; RTS; SBCD(AddressingMode, AddressingMode); ST(AddressingMode); SF(AddressingMode); Scc(Condition, AddressingMode); STOP(Num); SUB(Size, AddressingMode, AddressingMode); SUBA(Size, AddressingMode, AddressingMode); SUBI(Size, Num, AddressingMode); SUBQ(Size, Num, AddressingMode); SUBX(Size, AddressingMode, AddressingMode); SWAP(DataRegister); TAS(AddressingMode); TRAP(Num); TRAPV; TST(Size, AddressingMode); UNLK(AddressRegister) }"))
}

///|
/// `string_INDUCTION`
pub fn string_induction() -> @kernel.Thm {
  thm_store.get("string_INDUCTION")
}

///|
/// `string_RECURSION`
pub fn string_recursion() -> @kernel.Thm {
  thm_store.get("string_RECURSION")
}

///|
/// string_INDUCTION, string_RECURSION
fn step_31() -> Unit raise {
  let (string_induction, string_recursion) = @lib.time(@ind_types.define_type, "enum String { EMPTY_STRING; CONS_STRING(Num, String) }")
  thm_store.set("string_INDUCTION", string_induction)
  thm_store.set("string_RECURSION", string_recursion)
}

///|
/// `strid_INDUCTION`
pub fn strid_induction() -> @kernel.Thm {
  thm_store.get("strid_INDUCTION")
}

///|
/// `strid_RECURSION`
pub fn strid_recursion() -> @kernel.Thm {
  thm_store.get("strid_RECURSION")
}

///|
/// strid_INDUCTION, strid_RECURSION
fn step_32() -> Unit raise {
  let (strid_induction, strid_recursion) = @lib.time(@ind_types.define_type, "enum Strid { STRID(String) } enum Var { VAR(String) } enum Con { CON(String) } enum Scon { SCINT(Int); SCSTR(String) } enum Excon { EXCON(String) } enum Label { LABEL(String) }")
  thm_store.set("strid_INDUCTION", strid_induction)
  thm_store.set("strid_RECURSION", strid_recursion)
}

///|
/// `nonemptylist_INDUCTION`
pub fn nonemptylist_induction() -> @kernel.Thm {
  thm_store.get("nonemptylist_INDUCTION")
}

///|
/// `nonemptylist_RECURSION`
pub fn nonemptylist_recursion() -> @kernel.Thm {
  thm_store.get("nonemptylist_RECURSION")
}

///|
/// nonemptylist_INDUCTION, nonemptylist_RECURSION
fn step_33() -> Unit raise {
  let (nonemptylist_induction, nonemptylist_recursion) = @lib.time(@ind_types.define_type, "enum Nonemptylist { Head_and_tail(A, List[A]) }")
  thm_store.set("nonemptylist_INDUCTION", nonemptylist_induction)
  thm_store.set("nonemptylist_RECURSION", nonemptylist_recursion)
}

///|
/// `long_INDUCTION`
pub fn long_induction() -> @kernel.Thm {
  thm_store.get("long_INDUCTION")
}

///|
/// `long_RECURSION`
pub fn long_recursion() -> @kernel.Thm {
  thm_store.get("long_RECURSION")
}

///|
/// long_INDUCTION, long_RECURSION
fn step_34() -> Unit raise {
  let (long_induction, long_recursion) = @lib.time(@ind_types.define_type, "enum Long { BASE(A); QUALIFIED(Strid, Long) }")
  thm_store.set("long_INDUCTION", long_induction)
  thm_store.set("long_RECURSION", long_recursion)
}

///|
/// `myra_INDUCTION`
pub fn myra_induction() -> @kernel.Thm {
  thm_store.get("myra_INDUCTION")
}

///|
/// `myra_RECURSION`
pub fn myra_recursion() -> @kernel.Thm {
  thm_store.get("myra_RECURSION")
}

///|
/// myra_INDUCTION, myra_RECURSION
fn step_35() -> Unit raise {
  let (myra_induction, myra_recursion) = @lib.time(@ind_types.define_type, "enum Atpat_e { WILDCARDatpat_e; SCONatpat_e(Scon); VARatpat_e(Var); CONatpat_e(Long[Con]); EXCONatpat_e(Long[Excon]); RECORDatpat_e(Option[Patrow_e]); PARatpat_e(Pat_e) } enum Patrow_e { DOTDOTDOT_e; PATROW_e(Label, Pat_e, Option[Patrow_e]) } enum Pat_e { ATPATpat_e(Atpat_e); CONpat_e(Long[Con], Atpat_e); EXCONpat_e(Long[Excon], Atpat_e); LAYEREDpat_e(Var, Pat_e) } enum Conbind_e { CONBIND_e(Con, Option[Conbind_e]) } enum Datbind_e { DATBIND_e(Conbind_e, Option[Datbind_e]) } enum Exbind_e { EXBIND1_e(Excon, Option[Exbind_e]); EXBIND2_e(Excon, Long[Excon], Option[Exbind_e]) } enum Atexp_e { SCONatexp_e(Scon); VARatexp_e(Long[Var]); CONatexp_e(Long[Con]); EXCONatexp_e(Long[Excon]); RECORDatexp_e(Option[Exprow_e]); LETatexp_e(Dec_e, Exp_e); PARatexp_e(Exp_e) } enum Exprow_e { EXPROW_e(Label, Exp_e, Option[Exprow_e]) } enum Exp_e { ATEXPexp_e(Atexp_e); APPexp_e(Exp_e, Atexp_e); HANDLEexp_e(Exp_e, Match_e); RAISEexp_e(Exp_e); FNexp_e(Match_e) } enum Match_e { MATCH_e(Mrule_e, Option[Match_e]) } enum Mrule_e { MRULE_e(Pat_e, Exp_e) } enum Dec_e { VALdec_e(Valbind_e); DATATYPEdec_e(Datbind_e); ABSTYPEdec_e(Datbind_e, Dec_e); EXCEPTdec_e(Exbind_e); LOCALdec_e(Dec_e, Dec_e); OPENdec_e(Nonemptylist[Long[Strid]]); EMPTYdec_e; SEQdec_e(Dec_e, Dec_e) } enum Valbind_e { PLAINvalbind_e(Pat_e, Exp_e, Option[Valbind_e]); RECvalbind_e(Valbind_e) }")
  thm_store.set("myra_INDUCTION", myra_induction)
  thm_store.set("myra_RECURSION", myra_recursion)
}

///|
/// `daryl_INDUCTION`
pub fn daryl_induction() -> @kernel.Thm {
  thm_store.get("daryl_INDUCTION")
}

///|
/// `daryl_RECURSION`
pub fn daryl_recursion() -> @kernel.Thm {
  thm_store.get("daryl_RECURSION")
}

///|
/// daryl_INDUCTION, daryl_RECURSION
fn step_36() -> Unit raise {
  let (daryl_induction, daryl_recursion) = @lib.time(@ind_types.define_type, "enum `Source_text` { `module`(String, List[String], List[`Module_item`]); Source_textMeta(String) } enum `Module_item` { declaration(`Declaration`); initial(`Statement`); always(`Statement`); assign(`Lvalue`, `Exprn`); Module_itemMeta(String) } enum `Declaration` { reg_declaration(Option[`Range`], List[String]); net_declaration(Option[`Range`], List[String]); input_declaration(Option[`Range`], List[String]); output_declaration(Option[`Range`], List[String]); DeclarationMeta(String) } enum `Range` { range(`Exprn`, `Exprn`); RangeMeta(String) } enum `Statement` { clock_statement(`Clock`, `Statement_or_null`); blocking_assignment(`Lvalue`, `Exprn`); non_blocking_assignment(`Lvalue`, `Exprn`); conditional_statement(`Exprn`, `Statement_or_null`, Option[`Statement_or_null`]); case_statement(`Exprn`, List[`Case_item`]); while_loop(`Exprn`, `Statement`); repeat_loop(`Exprn`, `Statement`); for_loop(`Lvalue`, `Exprn`, `Exprn`, `Lvalue`, `Exprn`, `Statement`); forever_loop(`Statement`); disable(String); seq_block(Option[String], List[`Statement`]); StatementMeta(String) } enum `Statement_or_null` { statement(`Statement`); null_statement; Statement_or_nullMeta(String) } enum `Clock` { posedge(String); negedge(String); clock(String); ClockMeta(String) } enum `Case_item` { case_item(List[`Exprn`], `Statement_or_null`); default_case_item(`Statement_or_null`); Case_itemMeta(String) } enum `Exprn` { plus(`Exprn`, `Exprn`); minus(`Exprn`, `Exprn`); lshift(`Exprn`, `Exprn`); rshift(`Exprn`, `Exprn`); lt(`Exprn`, `Exprn`); leq(`Exprn`, `Exprn`); gt(`Exprn`, `Exprn`); geq(`Exprn`, `Exprn`); logeq(`Exprn`, `Exprn`); logneq(`Exprn`, `Exprn`); caseeq(`Exprn`, `Exprn`); caseneq(`Exprn`, `Exprn`); bitand(`Exprn`, `Exprn`); bitxor(`Exprn`, `Exprn`); bitor(`Exprn`, `Exprn`); logand(`Exprn`, `Exprn`); logor(`Exprn`, `Exprn`); conditional(`Exprn`, `Exprn`, `Exprn`); positive(`Primary`); negative(`Primary`); lognot(`Primary`); bitnot(`Primary`); reducand(`Primary`); reducxor(`Primary`); reducor(`Primary`); reducnand(`Primary`); reducxnor(`Primary`); reducnor(`Primary`); primary(`Primary`); ExpressionMeta(String) } enum `Primary` { primary_number(`Number`); primary_IDENTIFIER(String); primary_bit_select(String, `Exprn`); primary_part_select(String, `Exprn`, `Exprn`); primary_gen_bit_select(`Exprn`, `Exprn`); primary_gen_part_select(`Exprn`, `Exprn`, `Exprn`); primary_concatenation(`Concatenation`); primary_multiple_concatenation(`Multiple_concatenation`); brackets(`Exprn`); PrimaryMeta(String) } enum `Lvalue` { lvalue(String); lvalue_bit_select(String, `Exprn`); lvalue_part_select(String, `Exprn`, `Exprn`); lvalue_concatenation(`Concatenation`); LvalueMeta(String) } enum `Number` { decimal(String); based(Option[String], String); NumberMeta(String) } enum `Concatenation` { concatenation(List[`Exprn`]); ConcatenationMeta(String) } enum `Multiple_concatenation` { multiple_concatenation(`Exprn`, List[`Exprn`]); Multiple_concatenationMeta(String) } enum Meta { Meta_Source_text(`Source_text`); Meta_Module_item(`Module_item`); Meta_Declaration(`Declaration`); Meta_Range(`Range`); Meta_Statement(`Statement`); Meta_Statement_or_null(`Statement_or_null`); Meta_Clock(`Clock`); Meta_Case_item(`Case_item`); Meta_Expression(`Exprn`); Meta_Primary(`Primary`); Meta_Lvalue(`Lvalue`); Meta_Number(`Number`); Meta_Concatenation(`Concatenation`); Meta_Multiple_concatenation(`Multiple_concatenation`) }")
  thm_store.set("daryl_INDUCTION", daryl_induction)
  thm_store.set("daryl_RECURSION", daryl_recursion)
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
}
