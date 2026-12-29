// Load-fidelity test for Examples/holby.ml.

///|
using @testkit {sthm}

///|
test "Examples/holby matches Examples/holby.ml" {
  @holby.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("prop_1", () => sthm(@holby.thm("prop_1")))
  log.attempt("prop_2", () => sthm(@holby.thm("prop_2")))
  log.attempt("prop_3", () => sthm(@holby.thm("prop_3")))
  log.attempt("prop_4", () => sthm(@holby.thm("prop_4")))
  log.attempt("prop_5", () => sthm(@holby.thm("prop_5")))
  log.attempt("prop_6", () => sthm(@holby.thm("prop_6")))
  log.attempt("prop_7", () => sthm(@holby.thm("prop_7")))
  log.attempt("prop_8", () => sthm(@holby.thm("prop_8")))
  log.attempt("prop_9", () => sthm(@holby.thm("prop_9")))
  log.attempt("prop_10", () => sthm(@holby.thm("prop_10")))
  log.attempt("prop_11", () => sthm(@holby.thm("prop_11")))
  log.attempt("prop_12", () => sthm(@holby.thm("prop_12")))
  log.attempt("prop_13", () => sthm(@holby.thm("prop_13")))
  log.attempt("prop_14", () => sthm(@holby.thm("prop_14")))
  log.attempt("prop_15", () => sthm(@holby.thm("prop_15")))
  log.attempt("prop_16", () => sthm(@holby.thm("prop_16")))
  log.attempt("prop_17", () => sthm(@holby.thm("prop_17")))
  // END generated theorem list
  log.attempt("types", () => {
    @kernel.types().map(p => p.0 + "/" + p.1.to_string()).join(" ")
  })
  log.attempt("constants", () => @kernel.constants().map(c => c.0).join(" "))
  log.attempt("definitions", () => @kernel.definitions().length().to_string())
  // BEGIN EXTRA
  // END EXTRA
  @testkit.check_axioms()
  inspect(
    @testkit.normalize_times(log.contents_theory()),
    content=(
      #|prop_1 =  |- ((#=:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) p:bool) q:bool)) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) q:bool)) (#~:fun(bool,bool) p:bool)))
      #|prop_2 =  |- ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#~:fun(bool,bool) p:bool))) p:bool)
      #|prop_3 =  |- ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#==>:fun(bool,fun(bool,bool)) p:bool) q:bool))) ((#==>:fun(bool,fun(bool,bool)) q:bool) p:bool))
      #|prop_4 =  |- ((#=:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) p:bool)) q:bool)) ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) q:bool)) p:bool))
      #|prop_5 =  |- ((#==>:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) q:bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) r:bool))) ((#\/:fun(bool,fun(bool,bool)) p:bool) ((#==>:fun(bool,fun(bool,bool)) q:bool) r:bool)))
      #|prop_6 =  |- ((#\/:fun(bool,fun(bool,bool)) p:bool) (#~:fun(bool,bool) p:bool))
      #|prop_7 =  |- ((#\/:fun(bool,fun(bool,bool)) p:bool) (#~:fun(bool,bool) (#~:fun(bool,bool) (#~:fun(bool,bool) p:bool))))
      #|prop_8 =  |- ((#==>:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) p:bool) q:bool)) p:bool)) p:bool)
      #|prop_9 =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) q:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) p:bool)) q:bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) (#~:fun(bool,bool) q:bool))))) (#~:fun(bool,bool) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) q:bool)) (#~:fun(bool,bool) q:bool))))
      #|prop_10 =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) q:bool) r:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) r:bool) ((#/\:fun(bool,fun(bool,bool)) p:bool) q:bool))) ((#==>:fun(bool,fun(bool,bool)) p:bool) ((#/\:fun(bool,fun(bool,bool)) q:bool) r:bool))))) ((#=:fun(bool,fun(bool,bool)) p:bool) q:bool))
      #|prop_11 =  |- ((#=:fun(bool,fun(bool,bool)) p:bool) p:bool)
      #|prop_12 =  |- ((#=:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) p:bool) q:bool)) r:bool)) ((#=:fun(bool,fun(bool,bool)) p:bool) ((#=:fun(bool,fun(bool,bool)) q:bool) r:bool)))
      #|prop_13 =  |- ((#=:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) ((#/\:fun(bool,fun(bool,bool)) q:bool) r:bool))) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) q:bool)) ((#\/:fun(bool,fun(bool,bool)) p:bool) r:bool)))
      #|prop_14 =  |- ((#=:fun(bool,fun(bool,bool)) ((#=:fun(bool,fun(bool,bool)) p:bool) q:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) q:bool) (#~:fun(bool,bool) p:bool))) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) q:bool)) p:bool)))
      #|prop_15 =  |- ((#=:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) p:bool) q:bool)) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) p:bool)) q:bool))
      #|prop_16 =  |- ((#\/:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) p:bool) q:bool)) ((#==>:fun(bool,fun(bool,bool)) q:bool) p:bool))
      #|prop_17 =  |- ((#=:fun(bool,fun(bool,bool)) ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) p:bool) ((#==>:fun(bool,fun(bool,bool)) q:bool) r:bool))) s:bool)) ((#/\:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) p:bool)) ((#\/:fun(bool,fun(bool,bool)) q:bool) s:bool))) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) p:bool)) ((#\/:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) r:bool)) s:bool))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 263
      #|
    ),
  )
}
