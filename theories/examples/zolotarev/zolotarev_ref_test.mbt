// Load-fidelity test for Examples/zolotarev.ml: replays tools/ocaml_ref/Examples_zolotarev_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Examples/zolotarev matches Examples/zolotarev.ml" {
  @testkit.force_prove("Examples/zolotarev")
  @zolotarev.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("zolotarev", () => sthm(@zolotarev.thm("zolotarev")))
  log.attempt("PERMUTES_ZOLOTAREV", () => sthm(@zolotarev.thm("PERMUTES_ZOLOTAREV")))
  log.attempt("PERMUTES_ZOLOTAREV_ALT", () => {
    sthm(@zolotarev.thm("PERMUTES_ZOLOTAREV_ALT"))
  })
  log.attempt("PERMUTATION_ZOLOTAREV", () => {
    sthm(@zolotarev.thm("PERMUTATION_ZOLOTAREV"))
  })
  log.attempt("ZOLATAREV_MOD", () => sthm(@zolotarev.thm("ZOLATAREV_MOD")))
  log.attempt("ZOLOTAREV_CONG", () => sthm(@zolotarev.thm("ZOLOTAREV_CONG")))
  log.attempt("zolotarevu", () => sthm(@zolotarev.thm("zolotarevu")))
  log.attempt("PERMUTES_ZOLOTAREVU", () => {
    sthm(@zolotarev.thm("PERMUTES_ZOLOTAREVU"))
  })
  log.attempt("PERMUTATION_ZOLOTAREVU", () => {
    sthm(@zolotarev.thm("PERMUTATION_ZOLOTAREVU"))
  })
  log.attempt("ZOLATAREVU_MOD", () => sthm(@zolotarev.thm("ZOLATAREVU_MOD")))
  log.attempt("ZOLOTAREVU_PRIMITIVE", () => {
    sthm(@zolotarev.thm("ZOLOTAREVU_PRIMITIVE"))
  })
  log.attempt("ZOLATAREV_EQ_ZOLATAREVU", () => {
    sthm(@zolotarev.thm("ZOLATAREV_EQ_ZOLATAREVU"))
  })
  log.attempt("ZOLOTAREV_1", () => sthm(@zolotarev.thm("ZOLOTAREV_1")))
  log.attempt("JACOBI_EQ_ZOLOTAREV_PRIMEPOW", () => {
    sthm(@zolotarev.thm("JACOBI_EQ_ZOLOTAREV_PRIMEPOW"))
  })
  log.attempt("JACOBI_EQ_ZOLOTAREV", () => {
    sthm(@zolotarev.thm("JACOBI_EQ_ZOLOTAREV"))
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
      #|zolotarev =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,num),fun(fun(num,num),bool)) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (\m:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#<:fun(num,fun(num,bool)) m:num) n:num)) ((#MOD:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) a:num) m:num)) n:num)) m:num)))))))
      #|PERMUTES_ZOLOTAREV =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%1:num. (#?:fun(fun(num,bool),bool) (\m:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%1:num) ((#<:fun(num,fun(num,bool)) m:num) n:num)) m:num)))))))))))
      #|PERMUTES_ZOLOTAREV_ALT =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%2:num. (#?:fun(fun(num,bool),bool) (\m:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%2:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) m:num)) ((#<:fun(num,fun(num,bool)) m:num) n:num))) m:num)))))))))))
      #|PERMUTATION_ZOLOTAREV =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (#permutation:fun(fun(num,num),bool) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))))))))
      #|ZOLATAREV_MOD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,num),fun(fun(num,num),bool)) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) ((#MOD:fun(num,fun(num,num)) a:num) n:num)) n:num))) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num)))))))
      #|ZOLOTAREV_CONG =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) a:num) b:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))) ((#=:fun(fun(num,num),fun(fun(num,num),bool)) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) b:num) n:num))))))))))
      #|zolotarevu =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,num),fun(fun(num,num),bool)) (#zolotarevu:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (\m:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#/\:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))) ((#MOD:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) a:num) m:num)) n:num)) m:num)))))))
      #|PERMUTES_ZOLOTAREVU =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#permutes:fun(fun(num,num),fun(fun(num,bool),bool)) (#zolotarevu:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%3:num. (#?:fun(fun(num,bool),bool) (\m:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%3:num) ((#/\:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num))) ((#<:fun(num,fun(num,bool)) m:num) n:num))) m:num)))))))))))
      #|PERMUTATION_ZOLOTAREVU =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (#permutation:fun(fun(num,num),bool) (#zolotarevu:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))))))))
      #|ZOLATAREVU_MOD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(fun(num,num),fun(fun(num,num),bool)) (#zolotarevu:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) ((#MOD:fun(num,fun(num,num)) a:num) n:num)) n:num))) (#zolotarevu:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num)))))))
      #|ZOLOTAREVU_PRIMITIVE =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (#?:fun(fun(num,bool),bool) (\g:num. ((#=:fun(num,fun(num,bool)) ((#order:fun(num,fun(num,num)) n:num) g:num)) (#phi:fun(num,num) n:num))))))) ((#=:fun(bool,fun(bool,bool)) (#evenperm:fun(fun(num,num),bool) (#zolotarevu:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num)))) (#?:fun(fun(num,bool),bool) (\x:num. (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) x:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) a:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))))))))))
      #|ZOLATAREV_EQ_ZOLATAREVU =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#=:fun(fun(num,num),fun(fun(num,num),bool)) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) p:num))) (#zolotarevu:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) p:num))))))))
      #|ZOLOTAREV_1 =  |- (#forall:fun(fun(num,bool),bool) (\a:num. ((#=:fun(fun(num,num),fun(fun(num,num),bool)) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) #I:fun(num,num))))
      #|JACOBI_EQ_ZOLOTAREV_PRIMEPOW =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) p:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) p:num))))) ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) (#jacobi:fun(prod(num,num),int) ((#,:fun(num,fun(num,prod(num,num))) a:num) ((#EXP:fun(num,fun(num,num)) p:num) k:num))))) (#sign:fun(fun(num,num),real) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) ((#EXP:fun(num,fun(num,num)) p:num) k:num))))))))))))
      #|JACOBI_EQ_ZOLOTAREV =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num)))) ((#=:fun(real,fun(real,bool)) (#real_of_int:fun(int,real) (#jacobi:fun(prod(num,num),int) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num)))) (#sign:fun(fun(num,num),real) (#zolotarev:fun(prod(num,num),fun(num,num)) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num)))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = zolotarevu zolotarev sign evenperm permutation swapseq three_cycle swap inverse permutes int_jacobi jacobi mobius real_multiplicative tau sigma multiplicative primefact order phi squarefree inverse_mod index ITER binom int_prime superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 289
      #|
    ),
  )
}
