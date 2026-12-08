// Load-fidelity test for Tutorial/Number_theory.ml: replays tools/ocaml_ref/Tutorial_Number_theory_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Tutorial/Number_theory matches Tutorial/Number_theory.ml" {
  @testkit.force_prove("Tutorial/Number_theory")
  @Number_theory.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("CONG_TRIVIAL", () => sthm(@Number_theory.thm("CONG_TRIVIAL")))
  log.attempt("DIVIDES_FACT_PRIME", () => {
    sthm(@Number_theory.thm("DIVIDES_FACT_PRIME"))
  })
  log.attempt("DIVIDES_BINOM_PRIME", () => {
    sthm(@Number_theory.thm("DIVIDES_BINOM_PRIME"))
  })
  log.attempt("DIVIDES_NSUM", () => sthm(@Number_theory.thm("DIVIDES_NSUM")))
  log.attempt("FLT_LEMMA", () => sthm(@Number_theory.thm("FLT_LEMMA")))
  log.attempt("FERMAT_LITTLE", () => sthm(@Number_theory.thm("FERMAT_LITTLE")))
  log.attempt("FERMAT_LITTLE_COPRIME", () => {
    sthm(@Number_theory.thm("FERMAT_LITTLE_COPRIME"))
  })
  log.attempt("FERMAT_LITTLE_VARIANT", () => {
    sthm(@Number_theory.thm("FERMAT_LITTLE_VARIANT"))
  })
  log.attempt("RSA", () => sthm(@Number_theory.thm("RSA")))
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
      #|CONG_TRIVIAL =  |- (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) n:num) x:num)) ((#num_divides:fun(num,fun(num,bool)) n:num) y:num))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) x:num) y:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))))))
      #|DIVIDES_FACT_PRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) (#FACT:fun(num,num) n:num))) ((#<=:fun(num,fun(num,bool)) p:num) n:num)))))))
      #|DIVIDES_BINOM_PRIME =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) n:num)) ((#<:fun(num,fun(num,bool)) n:num) p:num)))) ((#num_divides:fun(num,fun(num,bool)) p:num) (#binom:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) p:num) n:num))))))))
      #|DIVIDES_NSUM =  |- (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) m:num) i:num)) ((#<=:fun(num,fun(num,bool)) i:num) n:num))) ((#num_divides:fun(num,fun(num,bool)) p:num) (f:fun(num,num) i:num)))))) ((#num_divides:fun(num,fun(num,bool)) p:num) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) ((#..:fun(num,fun(num,fun(num,bool))) m:num) n:num)) f:fun(num,num))))))))
      #|FLT_LEMMA =  |- (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) ((#+:fun(num,fun(num,num)) a:num) b:num)) p:num)) ((#+:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) a:num) p:num)) ((#EXP:fun(num,fun(num,num)) b:num) p:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) p:num)))))))))
      #|FERMAT_LITTLE =  |- (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) p:num)) a:num) (#num_mod:fun(num,fun(num,fun(num,bool))) p:num)))))))
      #|FERMAT_LITTLE_COPRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) p:num)))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) p:num)))))))
      #|FERMAT_LITTLE_VARIANT =  |- (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) ((#+:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#*:fun(num,fun(num,num)) m:num) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) a:num) (#num_mod:fun(num,fun(num,fun(num,bool))) p:num)))))))
      #|RSA =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) q:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) p:num) q:num))) ((#/\:fun(bool,fun(bool,bool)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#*:fun(num,fun(num,num)) d:num) e:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) ((#*:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#-:fun(num,fun(num,num)) q:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) plaintext:num) ((#*:fun(num,fun(num,num)) p:num) q:num))) ((#=:fun(num,fun(num,bool)) ciphertext:num) ((#MOD:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) plaintext:num) e:num)) ((#*:fun(num,fun(num,num)) p:num) q:num))))))))) ((#=:fun(num,fun(num,bool)) plaintext:num) ((#MOD:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) ciphertext:num) d:num)) ((#*:fun(num,fun(num,num)) p:num) q:num))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = binom primefact order phi squarefree inverse_mod ITER index superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 271
      #|
    ),
  )
}
