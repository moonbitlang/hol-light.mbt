// Permutation/permutation.ml in its directory's load order: the test block of
// permutation/permutation/permutation_ref_test.mbt (tools/ocaml_ref/chain_test.py), with the same golden
// (tools/ocaml_ref/Permutation_permutation_ref.expected).

///|
test "Permutation/permutation matches Permutation/permutation.ml" {
  @testkit.release_output()
  @testkit.force_prove("Permutation/permutation")
  @permutation.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("REVPERM", () => sthm(@permutation.thm("REVPERM")))
  log.attempt("MEM_REVPERM", () => sthm(@permutation.thm("MEM_REVPERM")))
  log.attempt("LIST_UNIQ_REVPERM", () => sthm(@permutation.thm("LIST_UNIQ_REVPERM")))
  log.attempt("DELETE1_REVPERM", () => sthm(@permutation.thm("DELETE1_REVPERM")))
  log.attempt("COUNT_REVPERM", () => sthm(@permutation.thm("COUNT_REVPERM")))
  log.attempt("SET_OF_LIST_REVPERM", () => {
    sthm(@permutation.thm("SET_OF_LIST_REVPERM"))
  })
  log.attempt("PERMUTATION", () => sthm(@permutation.thm("PERMUTATION")))
  log.attempt("PERMUTATION_NIL", () => sthm(@permutation.thm("PERMUTATION_NIL")))
  log.attempt("PERMUTATION_LIST_UNIQ", () => {
    sthm(@permutation.thm("PERMUTATION_LIST_UNIQ"))
  })
  log.attempt("PERMUTATION_MEM", () => sthm(@permutation.thm("PERMUTATION_MEM")))
  log.attempt("PERMUTATION_COUNT", () => sthm(@permutation.thm("PERMUTATION_COUNT")))
  log.attempt("LIST_UNIQ_PERMUTED_SET_OF_LIST", () => {
    sthm(@permutation.thm("LIST_UNIQ_PERMUTED_SET_OF_LIST"))
  })
  log.attempt("PERMUTED_LENGTH_MEM", () => {
    sthm(@permutation.thm("PERMUTED_LENGTH_MEM"))
  })
  log.attempt("PERMUTATION_SET_OF_LIST", () => {
    sthm(@permutation.thm("PERMUTATION_SET_OF_LIST"))
  })
  log.attempt("MEM_PERMUTATION", () => sthm(@permutation.thm("MEM_PERMUTATION")))
  log.attempt("LIST_UNIQ_MEM_PERMUTATION", () => {
    sthm(@permutation.thm("LIST_UNIQ_MEM_PERMUTATION"))
  })
  log.attempt("PERMUTATION_UNIQ_LT", () => {
    sthm(@permutation.thm("PERMUTATION_UNIQ_LT"))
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
      #|REVPERM =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(list(num),fun(list(num),bool)) (#REVPERM:fun(num,list(num)) (#NUMERAL:fun(num,num) #_0:num))) #NIL:list(num))) ((#=:fun(list(num),fun(list(num),bool)) (#REVPERM:fun(num,list(num)) (#SUC:fun(num,num) n:num))) ((#CONS:fun(num,fun(list(num),list(num))) n:num) (#REVPERM:fun(num,list(num)) n:num))))
      #|MEM_REVPERM =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\m:num. ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun(num,fun(list(num),bool)) m:num) (#REVPERM:fun(num,list(num)) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))))))
      #|LIST_UNIQ_REVPERM =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#LIST_UNIQ:fun(list(num),bool) (#REVPERM:fun(num,list(num)) n:num))))
      #|DELETE1_REVPERM =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(list(num),fun(list(num),bool)) ((#DELETE1:fun(num,fun(list(num),list(num))) n:num) (#REVPERM:fun(num,list(num)) (#SUC:fun(num,num) n:num)))) (#REVPERM:fun(num,list(num)) n:num))))
      #|COUNT_REVPERM =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\i:num. ((#=:fun(num,fun(num,bool)) ((#COUNT:fun(num,fun(list(num),num)) i:num) (#REVPERM:fun(num,list(num)) n:num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) i:num) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|SET_OF_LIST_REVPERM =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#set_of_list:fun(list(num),fun(num,bool)) (#REVPERM:fun(num,list(num)) n:num))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%1:num. (#?:fun(fun(num,bool),bool) (\m:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%1:num) ((#<:fun(num,fun(num,bool)) m:num) n:num)) m:num))))))))
      #|PERMUTATION =  |- (#forall:fun(fun(list(num),bool),bool) (\l:list(num). ((#=:fun(bool,fun(bool,bool)) (#PERMUTATION:fun(list(num),bool) l:list(num))) ((#PERMUTED:fun(list(num),fun(list(num),bool)) (#REVPERM:fun(num,list(num)) (#LENGTH:fun(list(num),num) l:list(num)))) l:list(num)))))
      #|PERMUTATION_NIL =  |- (#PERMUTATION:fun(list(num),bool) #NIL:list(num))
      #|PERMUTATION_LIST_UNIQ =  |- (#forall:fun(fun(list(num),bool),bool) (\l:list(num). ((#==>:fun(bool,fun(bool,bool)) (#PERMUTATION:fun(list(num),bool) l:list(num))) (#LIST_UNIQ:fun(list(num),bool) l:list(num)))))
      #|PERMUTATION_MEM =  |- (#forall:fun(fun(list(num),bool),bool) (\l:list(num). ((#==>:fun(bool,fun(bool,bool)) (#PERMUTATION:fun(list(num),bool) l:list(num))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun(num,fun(list(num),bool)) i:num) l:list(num))) ((#<:fun(num,fun(num,bool)) i:num) (#LENGTH:fun(list(num),num) l:list(num)))))))))
      #|PERMUTATION_COUNT =  |- (#forall:fun(fun(list(num),bool),bool) (\l:list(num). ((#=:fun(bool,fun(bool,bool)) (#PERMUTATION:fun(list(num),bool) l:list(num))) (#forall:fun(fun(num,bool),bool) (\x:num. ((#=:fun(num,fun(num,bool)) ((#COUNT:fun(num,fun(list(num),num)) x:num) l:list(num))) (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) x:num) (#LENGTH:fun(list(num),num) l:list(num)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num))))))))
      #|LIST_UNIQ_PERMUTED_SET_OF_LIST =  |- (#forall:fun(fun(list('?1),bool),bool) (\l1:list('?1). (#forall:fun(fun(list('?1),bool),bool) (\l2:list('?1). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LIST_UNIQ:fun(list('?1),bool) l1:list('?1))) (#LIST_UNIQ:fun(list('?1),bool) l2:list('?1)))) ((#=:fun(bool,fun(bool,bool)) ((#PERMUTED:fun(list('?1),fun(list('?1),bool)) l1:list('?1)) l2:list('?1))) ((#=:fun(fun('?1,bool),fun(fun('?1,bool),bool)) (#set_of_list:fun(list('?1),fun('?1,bool)) l1:list('?1))) (#set_of_list:fun(list('?1),fun('?1,bool)) l2:list('?1)))))))))
      #|PERMUTED_LENGTH_MEM =  |- (#forall:fun(fun(list('A),bool),bool) (\l:list('A). (#forall:fun(fun(list('A),bool),bool) (\l':list('A). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LIST_UNIQ:fun(list('A),bool) l:list('A))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (#LENGTH:fun(list('A),num) l:list('A))) (#LENGTH:fun(list('A),num) l':list('A)))) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(bool,fun(bool,bool)) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l:list('A))) ((#MEM:fun('A,fun(list('A),bool)) x:'A) l':list('A)))))))) ((#PERMUTED:fun(list('A),fun(list('A),bool)) l:list('A)) l':list('A)))))))
      #|PERMUTATION_SET_OF_LIST =  |- (#forall:fun(fun(list(num),bool),bool) (\l:list(num). ((#=:fun(bool,fun(bool,bool)) (#PERMUTATION:fun(list(num),bool) l:list(num))) ((#=:fun(fun(num,bool),fun(fun(num,bool),bool)) (#set_of_list:fun(list(num),fun(num,bool)) l:list(num))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%2:num. (#?:fun(fun(num,bool),bool) (\n:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%2:num) ((#<:fun(num,fun(num,bool)) n:num) (#LENGTH:fun(list(num),num) l:list(num)))) n:num)))))))))
      #|MEM_PERMUTATION =  |- (#forall:fun(fun(list(num),bool),bool) (\l:list(num). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) n:num) (#LENGTH:fun(list(num),num) l:list(num)))) ((#MEM:fun(num,fun(list(num),bool)) n:num) l:list(num)))))) (#PERMUTATION:fun(list(num),bool) l:list(num)))))
      #|LIST_UNIQ_MEM_PERMUTATION =  |- (#forall:fun(fun(list(num),bool),bool) (\l:list(num). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#LIST_UNIQ:fun(list(num),bool) l:list(num))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(num,fun(list(num),bool)) n:num) l:list(num))) ((#<:fun(num,fun(num,bool)) n:num) (#LENGTH:fun(list(num),num) l:list(num)))))))) (#PERMUTATION:fun(list(num),bool) l:list(num)))))
      #|PERMUTATION_UNIQ_LT =  |- (#forall:fun(fun(list(num),bool),bool) (\l:list(num). ((#=:fun(bool,fun(bool,bool)) (#PERMUTATION:fun(list(num),bool) l:list(num))) ((#/\:fun(bool,fun(bool,bool)) (#LIST_UNIQ:fun(list(num),bool) l:list(num))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#MEM:fun(num,fun(list(num),bool)) n:num) l:list(num))) ((#<:fun(num,fun(num,bool)) n:num) (#LENGTH:fun(list(num),num) l:list(num))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = PERMUTATION REVPERM PERMUTED LIST_UNIQ COUNT DELETE1 superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 269
      #|
    ),
  )
}
