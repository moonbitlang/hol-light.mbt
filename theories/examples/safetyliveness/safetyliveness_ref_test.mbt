// Load-fidelity test for Examples/safetyliveness.ml: replays tools/ocaml_ref/Examples_safetyliveness_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Examples/safetyliveness matches Examples/safetyliveness.ml" {
  @testkit.force_prove("Examples/safetyliveness")
  @safetyliveness.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("safety", () => sthm(@safetyliveness.thm("safety")))
  log.attempt("liveness", () => sthm(@safetyliveness.thm("liveness")))
  log.attempt("SAFETY", () => sthm(@safetyliveness.thm("SAFETY")))
  log.attempt("LIVENESS", () => sthm(@safetyliveness.thm("LIVENESS")))
  log.attempt("SAFETY_LIVENESS_DECOMPOSITION", () => {
    sthm(@safetyliveness.thm("SAFETY_LIVENESS_DECOMPOSITION"))
  })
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
      #|safety =  |- (#forall:fun(fun(fun(fun(num,'S),bool),bool),bool) (\p:fun(fun(num,'S),bool). ((#=:fun(bool,fun(bool,bool)) (#safety:fun(fun(fun(num,'S),bool),bool) p:fun(fun(num,'S),bool))) (#forall:fun(fun(fun(num,'S),bool),bool) (\s:fun(num,'S). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (p:fun(fun(num,'S),bool) s:fun(num,'S)))) (#?:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(num,'S),bool),bool) (\s':fun(num,'S). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun('S,fun('S,bool)) (s:fun(num,'S) m:num)) (s':fun(num,'S) m:num)))))) (#~:fun(bool,bool) (p:fun(fun(num,'S),bool) s':fun(num,'S))))))))))))))
      #|liveness =  |- (#forall:fun(fun(fun(fun(num,'S),bool),bool),bool) (\p:fun(fun(num,'S),bool). ((#=:fun(bool,fun(bool,bool)) (#liveness:fun(fun(fun(num,'S),bool),bool) p:fun(fun(num,'S),bool))) (#forall:fun(fun(fun(num,'S),bool),bool) (\s:fun(num,'S). (#forall:fun(fun(num,bool),bool) (\n:num. (#?:fun(fun(fun(num,'S),bool),bool) (\s':fun(num,'S). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun('S,fun('S,bool)) (s:fun(num,'S) m:num)) (s':fun(num,'S) m:num)))))) (p:fun(fun(num,'S),bool) s':fun(num,'S))))))))))))
      #|SAFETY =  |- (#forall:fun(fun(fun(fun(num,'S),bool),bool),bool) (\p:fun(fun(num,'S),bool). ((#=:fun(bool,fun(bool,bool)) (#safety:fun(fun(fun(num,'S),bool),bool) p:fun(fun(num,'S),bool))) (#forall:fun(fun(fun(num,'S),bool),bool) (\s:fun(num,'S). ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (p:fun(fun(num,'S),bool) s:fun(num,'S)))) (#?:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(fun(num,'S),bool),bool) (\s':fun(num,'S). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun('S,fun('S,bool)) (s:fun(num,'S) m:num)) (s':fun(num,'S) m:num)))))) (#~:fun(bool,bool) (p:fun(fun(num,'S),bool) s':fun(num,'S))))))))))))))
      #|LIVENESS =  |- (#forall:fun(fun(fun(fun(num,'S),bool),bool),bool) (\p:fun(fun(num,'S),bool). ((#=:fun(bool,fun(bool,bool)) (#liveness:fun(fun(fun(num,'S),bool),bool) p:fun(fun(num,'S),bool))) (#forall:fun(fun(fun(num,'S),bool),bool) (\s:fun(num,'S). (#forall:fun(fun(num,bool),bool) (\n:num. (#?:fun(fun(fun(num,'S),bool),bool) (\s':fun(num,'S). ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\m:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) ((#=:fun('S,fun('S,bool)) (s:fun(num,'S) m:num)) (s':fun(num,'S) m:num)))))) (p:fun(fun(num,'S),bool) s':fun(num,'S))))))))))))
      #|SAFETY_LIVENESS_DECOMPOSITION =  |- (#forall:fun(fun(fun(fun(num,'S),bool),bool),bool) (\P:fun(fun(num,'S),bool). (#?:fun(fun(fun(fun(num,'S),bool),bool),bool) (\S:fun(fun(num,'S),bool). (#?:fun(fun(fun(fun(num,'S),bool),bool),bool) (\L:fun(fun(num,'S),bool). ((#/\:fun(bool,fun(bool,bool)) (#safety:fun(fun(fun(num,'S),bool),bool) S:fun(fun(num,'S),bool))) ((#/\:fun(bool,fun(bool,bool)) (#liveness:fun(fun(fun(num,'S),bool),bool) L:fun(fun(num,'S),bool))) (#forall:fun(fun(fun(num,'S),bool),bool) (\x:fun(num,'S). ((#=:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (S:fun(fun(num,'S),bool) x:fun(num,'S))) (L:fun(fun(num,'S),bool) x:fun(num,'S)))) (P:fun(fun(num,'S),bool) x:fun(num,'S)))))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = liveness safety superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 265
      #|
    ),
  )
}
