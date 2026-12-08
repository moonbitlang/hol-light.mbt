// Load-fidelity test for Library/modmul_group.ml: replays tools/ocaml_ref/Library_modmul_group_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Library/modmul_group matches Library/modmul_group.ml" {
  @testkit.force_prove("Library/modmul_group")
  @modmul_group.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("MULT_EQ_2", () => sthm(@modmul_group.thm("MULT_EQ_2")))
  log.attempt("modmul_group", () => sthm(@modmul_group.thm("modmul_group")))
  log.attempt("MODMUL_GROUP", () => sthm(@modmul_group.thm("MODMUL_GROUP")))
  log.attempt("FINITE_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("FINITE_MODMUL_GROUP"))
  })
  log.attempt("ORDER_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("ORDER_MODMUL_GROUP"))
  })
  log.attempt("HAS_SIZE_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("HAS_SIZE_MODMUL_GROUP"))
  })
  log.attempt("ABELIAN_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("ABELIAN_MODMUL_GROUP"))
  })
  log.attempt("TRIVIAL_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("TRIVIAL_MODMUL_GROUP"))
  })
  log.attempt("GROUP_HOMOMORPHISM_PROD_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("GROUP_HOMOMORPHISM_PROD_MODMUL_GROUP"))
  })
  log.attempt("GROUP_ISOMORPHISM_PROD_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("GROUP_ISOMORPHISM_PROD_MODMUL_GROUP"))
  })
  log.attempt("ISOMORPHIC_GROUP_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("ISOMORPHIC_GROUP_MODMUL_GROUP"))
  })
  log.attempt("GROUP_POW_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("GROUP_POW_MODMUL_GROUP"))
  })
  log.attempt("GROUP_ELEMENT_ORDER_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("GROUP_ELEMENT_ORDER_MODMUL_GROUP"))
  })
  log.attempt("CYCLIC_MODMUL_GROUP", () => {
    sthm(@modmul_group.thm("CYCLIC_MODMUL_GROUP"))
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
      #|MULT_EQ_2 =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) m:num) n:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|modmul_group =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(group(num),fun(group(num),bool)) (#modmul_group:fun(num,group(num)) n:num)) (((#COND:fun(bool,fun(group(num),fun(group(num),group(num)))) ((#<=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#singleton_group:fun(num,group(num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#group:fun(prod(fun(num,bool),prod(num,prod(fun(num,num),fun(num,fun(num,num))))),group(num)) ((#,:fun(fun(num,bool),fun(prod(num,prod(fun(num,num),fun(num,fun(num,num)))),prod(fun(num,bool),prod(num,prod(fun(num,num),fun(num,fun(num,num))))))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%1:num. (#?:fun(fun(num,bool),bool) (\m:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%1:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)))) m:num)))))) ((#,:fun(num,fun(prod(fun(num,num),fun(num,fun(num,num))),prod(num,prod(fun(num,num),fun(num,fun(num,num)))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#,:fun(fun(num,num),fun(fun(num,fun(num,num)),prod(fun(num,num),fun(num,fun(num,num))))) (#inverse_mod:fun(num,fun(num,num)) n:num)) (\a:num. (\b:num. ((#MOD:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) a:num) b:num)) n:num)))))))))))
      #|MODMUL_GROUP =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#group_carrier:fun(group(num),fun(num,bool)) (#modmul_group:fun(num,group(num)) n:num))) (((#COND:fun(bool,fun(fun(num,bool),fun(fun(num,bool),fun(num,bool)))) ((#<=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#INSERT:fun(num,fun(fun(num,bool),fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) #EMPTY:fun(num,bool))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%2:num. (#?:fun(fun(num,bool),bool) (\m:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%2:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) m:num) n:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num)))) m:num)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#group_id:fun(group(num),num) (#modmul_group:fun(num,group(num)) n:num))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,num),fun(fun(num,num),bool)) (#group_inv:fun(group(num),fun(num,num)) (#modmul_group:fun(num,group(num)) n:num))) (#inverse_mod:fun(num,fun(num,num)) n:num))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,fun(num,num)),fun(fun(num,fun(num,num)),bool)) (#group_mul:fun(group(num),fun(num,fun(num,num))) (#modmul_group:fun(num,group(num)) n:num))) (((#COND:fun(bool,fun(fun(num,fun(num,num)),fun(fun(num,fun(num,num)),fun(num,fun(num,num))))) ((#<=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (\a:num. (\b:num. (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (\a:num. (\b:num. ((#MOD:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) a:num) b:num)) n:num))))))))))
      #|FINITE_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#FINITE:fun(fun(num,bool),bool) (#group_carrier:fun(group(num),fun(num,bool)) (#modmul_group:fun(num,group(num)) n:num)))))
      #|ORDER_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#group_carrier:fun(group(num),fun(num,bool)) (#modmul_group:fun(num,group(num)) n:num)))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#phi:fun(num,num) n:num)))))
      #|HAS_SIZE_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#HAS_SIZE:fun(fun(num,bool),fun(num,bool)) (#group_carrier:fun(group(num),fun(num,bool)) (#modmul_group:fun(num,group(num)) n:num))) (#phi:fun(num,num) n:num)))))
      #|ABELIAN_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#abelian_group:fun(group(num),bool) (#modmul_group:fun(num,group(num)) n:num))))
      #|TRIVIAL_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#trivial_group:fun(group(num),bool) (#modmul_group:fun(num,group(num)) n:num))) ((#<=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|GROUP_HOMOMORPHISM_PROD_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num))) ((#group_homomorphism:fun(prod(group(num),group(prod(num,num))),fun(fun(num,prod(num,num)),bool)) ((#,:fun(group(num),fun(group(prod(num,num)),prod(group(num),group(prod(num,num))))) (#modmul_group:fun(num,group(num)) ((#*:fun(num,fun(num,num)) m:num) n:num))) ((#prod_group:fun(group(num),fun(group(num),group(prod(num,num)))) (#modmul_group:fun(num,group(num)) m:num)) (#modmul_group:fun(num,group(num)) n:num)))) (\a:num. ((#,:fun(num,fun(num,prod(num,num))) ((#MOD:fun(num,fun(num,num)) a:num) m:num)) ((#MOD:fun(num,fun(num,num)) a:num) n:num)))))))))
      #|GROUP_ISOMORPHISM_PROD_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) m:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num))))) ((#group_isomorphism:fun(prod(group(num),group(prod(num,num))),fun(fun(num,prod(num,num)),bool)) ((#,:fun(group(num),fun(group(prod(num,num)),prod(group(num),group(prod(num,num))))) (#modmul_group:fun(num,group(num)) ((#*:fun(num,fun(num,num)) m:num) n:num))) ((#prod_group:fun(group(num),fun(group(num),group(prod(num,num)))) (#modmul_group:fun(num,group(num)) m:num)) (#modmul_group:fun(num,group(num)) n:num)))) (\a:num. ((#,:fun(num,fun(num,prod(num,num))) ((#MOD:fun(num,fun(num,num)) a:num) m:num)) ((#MOD:fun(num,fun(num,num)) a:num) n:num)))))))))
      #|ISOMORPHIC_GROUP_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num))) ((#isomorphic_group:fun(group(prod(num,num)),fun(group(num),bool)) ((#prod_group:fun(group(num),fun(group(num),group(prod(num,num)))) (#modmul_group:fun(num,group(num)) m:num)) (#modmul_group:fun(num,group(num)) n:num))) (#modmul_group:fun(num,group(num)) ((#*:fun(num,fun(num,num)) m:num) n:num))))))))
      #|GROUP_POW_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#=:fun(num,fun(num,bool)) (((#group_pow:fun(group(num),fun(num,fun(num,num))) (#modmul_group:fun(num,group(num)) n:num)) a:num) k:num)) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#MOD:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) a:num) k:num)) n:num)))))))))
      #|GROUP_ELEMENT_ORDER_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) a:num) (#group_carrier:fun(group(num),fun(num,bool)) (#modmul_group:fun(num,group(num)) n:num)))) ((#=:fun(num,fun(num,bool)) ((#group_element_order:fun(group(num),fun(num,num)) (#modmul_group:fun(num,group(num)) n:num)) a:num)) ((#order:fun(num,fun(num,num)) n:num) a:num)))))))
      #|CYCLIC_MODMUL_GROUP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#cyclic_group:fun(group(num),bool) (#modmul_group:fun(num,group(num)) n:num))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#?:fun(fun(num,bool),bool) (\p:num. (#?:fun(fun(num,bool),bool) (\k:num. ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) p:num)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) ((#EXP:fun(num,fun(num,num)) p:num) k:num))) ((#=:fun(num,fun(num,bool)) n:num) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#EXP:fun(num,fun(num,num)) p:num) k:num)))))))))))))))))
      #|types = group/1 frag/1 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = modmul_group mobius real_multiplicative tau sigma multiplicative primefact order phi squarefree inverse_mod ITER binom int_prime short_exact_sequence group_exactness solvable_group free_abelian_group pgroup integer_mod_group integer_group finitely_generated_group cyclic_group group_element_order trivial_homomorphism group_image group_kernel quotient_group group_normalizer group_centralizer group_conjugate normal_subgroup_of left_coset right_coset group_orbit group_stabilizer group_action group_setmul group_setinv isomorphic_group group_automorphism group_isomorphism group_isomorphisms group_endomorphism group_epimorphism group_monomorphism group_homomorphism sum_group product_group prod_group subgroup_generated subgroup_of group_conjugation group_sum group_product group_nmul group_add group_neg abelian_group group_zpow group_pow group_div opposite_group trivial_group singleton_group group_mul group_inv group_id group_carrier group_operations group index ^_c *_c +_c ordinal linseg inseg properly strictly antichain chain wqoset woset toset poset qoset fld frag_extend frag_sub frag_add frag_cmul frag_neg frag_of frag_0 frag_support dest_frag mk_frag superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 357
      #|
    ),
  )
}
