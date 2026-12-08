// Load-fidelity test for Examples/cong.ml: replays tools/ocaml_ref/Examples_cong_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Examples/cong matches Examples/cong.ml" {
  @testkit.force_prove("Examples/cong")
  @cong.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("CONG", () => sthm(@cong.thm("CONG")))
  log.attempt("CONG_MOD_0", () => sthm(@cong.thm("CONG_MOD_0")))
  log.attempt("CONG_REFL", () => sthm(@cong.thm("CONG_REFL")))
  log.attempt("CONG_SYM", () => sthm(@cong.thm("CONG_SYM")))
  log.attempt("CONG_TRANS", () => sthm(@cong.thm("CONG_TRANS")))
  log.attempt("CONG_ADD", () => sthm(@cong.thm("CONG_ADD")))
  log.attempt("CONG_NEG", () => sthm(@cong.thm("CONG_NEG")))
  log.attempt("CONG_SUB", () => sthm(@cong.thm("CONG_SUB")))
  log.attempt("CONG_MUL", () => sthm(@cong.thm("CONG_MUL")))
  log.attempt("CONG_MOD_NEG", () => sthm(@cong.thm("CONG_MOD_NEG")))
  log.attempt("CONG_MOD_ABS", () => sthm(@cong.thm("CONG_MOD_ABS")))
  log.attempt("CONG_MULTIPLE", () => sthm(@cong.thm("CONG_MULTIPLE")))
  log.attempt("CONG_SELF", () => sthm(@cong.thm("CONG_SELF")))
  log.attempt("CONG_SELF_ABS", () => sthm(@cong.thm("CONG_SELF_ABS")))
  log.attempt("CONG_MOD_1", () => sthm(@cong.thm("CONG_MOD_1")))
  log.attempt("CONG_REP_POS_POS", () => sthm(@cong.thm("CONG_REP_POS_POS")))
  log.attempt("CONG_REP_POS", () => sthm(@cong.thm("CONG_REP_POS")))
  log.attempt("CONG_REP_MIN", () => sthm(@cong.thm("CONG_REP_MIN")))
  log.attempt("CONG_REP_MIN_ABS", () => sthm(@cong.thm("CONG_REP_MIN_ABS")))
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
  @testkit.check_axioms()
  inspect(
    @testkit.normalize_times(log.contents_theory()),
    content=(
      #|CONG =  |- ((#=:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (#?:fun(fun(int,bool),bool) (\q:int. ((#=:fun(int,fun(int,bool)) ((#int_sub:fun(int,fun(int,int)) x:int) y:int)) ((#int_mul:fun(int,fun(int,int)) q:int) n:int)))))
      #|CONG_MOD_0 =  |- ((#=:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(int,fun(int,bool)) x:int) y:int))
      #|CONG_REFL =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x:int. (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) x:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))))))
      #|CONG_SYM =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. ((#==>:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) y:int) x:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))
      #|CONG_TRANS =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\z:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) y:int) z:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) z:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))))
      #|CONG_ADD =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x1:int. (#forall:fun(fun(int,bool),bool) (\x2:int. (#forall:fun(fun(int,bool),bool) (\y1:int. (#forall:fun(fun(int,bool),bool) (\y2:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x1:int) x2:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) y1:int) y2:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) ((#int_add:fun(int,fun(int,int)) x1:int) y1:int)) ((#int_add:fun(int,fun(int,int)) x2:int) y2:int)) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))))))
      #|CONG_NEG =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x1:int. (#forall:fun(fun(int,bool),bool) (\x2:int. ((#==>:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x1:int) x2:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) (#int_neg:fun(int,int) x1:int)) (#int_neg:fun(int,int) x2:int)) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))
      #|CONG_SUB =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x1:int. (#forall:fun(fun(int,bool),bool) (\x2:int. (#forall:fun(fun(int,bool),bool) (\y1:int. (#forall:fun(fun(int,bool),bool) (\y2:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x1:int) x2:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) y1:int) y2:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) ((#int_sub:fun(int,fun(int,int)) x1:int) y1:int)) ((#int_sub:fun(int,fun(int,int)) x2:int) y2:int)) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))))))
      #|CONG_MUL =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x1:int. (#forall:fun(fun(int,bool),bool) (\x2:int. (#forall:fun(fun(int,bool),bool) (\y1:int. (#forall:fun(fun(int,bool),bool) (\y2:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x1:int) x2:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) y1:int) y2:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) ((#int_mul:fun(int,fun(int,int)) x1:int) y1:int)) ((#int_mul:fun(int,fun(int,int)) x2:int) y2:int)) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))))))
      #|CONG_MOD_NEG =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) (#int_neg:fun(int,int) n:int)))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))
      #|CONG_MOD_ABS =  |- (#forall:fun(fun(int,bool),bool) (\x:int. (#forall:fun(fun(int,bool),bool) (\y:int. (#forall:fun(fun(int,bool),bool) (\n:int. ((#=:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) (#int_abs:fun(int,int) n:int)))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))
      #|CONG_MULTIPLE =  |- (#forall:fun(fun(int,bool),bool) (\m:int. (#forall:fun(fun(int,bool),bool) (\n:int. (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) ((#int_mul:fun(int,fun(int,int)) m:int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))))))
      #|CONG_SELF =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))))
      #|CONG_SELF_ABS =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) (#int_abs:fun(int,int) n:int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))))
      #|CONG_MOD_1 =  |- (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))
      #|CONG_REP_POS_POS =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) x:int)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num)))))) (#?:fun(fun(int,bool),bool) (\y:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) y:int) (#int_abs:fun(int,int) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))))
      #|CONG_REP_POS =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) (#?:fun(fun(int,bool),bool) (\y:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))) y:int)) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) y:int) (#int_abs:fun(int,int) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))))
      #|CONG_REP_MIN =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) (#?:fun(fun(int,bool),bool) (\y:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) (#int_neg:fun(int,int) (#int_abs:fun(int,int) n:int))) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) y:int))) ((#/\:fun(bool,fun(bool,bool)) ((#int_lt:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) y:int)) (#int_abs:fun(int,int) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int)))))))))))
      #|CONG_REP_MIN_ABS =  |- (#forall:fun(fun(int,bool),bool) (\n:int. (#forall:fun(fun(int,bool),bool) (\x:int. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(int,fun(int,bool)) n:int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) #_0:num))))) (#?:fun(fun(int,bool),bool) (\y:int. ((#/\:fun(bool,fun(bool,bool)) ((#int_le:fun(int,fun(int,bool)) ((#int_mul:fun(int,fun(int,int)) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#int_abs:fun(int,int) y:int))) (#int_abs:fun(int,int) n:int))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) x:int) y:int) (#int_mod:fun(int,fun(int,fun(int,bool))) n:int))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 263
      #|
    ),
  )
}
