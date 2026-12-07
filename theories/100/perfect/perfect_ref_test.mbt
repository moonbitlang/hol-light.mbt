// Load-fidelity test for 100/perfect.ml: replays tools/ocaml_ref/100_perfect_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "100/perfect matches 100/perfect.ml" {
  @testkit.force_prove("100/perfect")
  @perfect.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("sigma", () => sthm(@perfect.thm("sigma")))
  log.attempt("perfect", () => sthm(@perfect.thm("perfect")))
  log.attempt("ODD_POW2_MINUS1", () => sthm(@perfect.thm("ODD_POW2_MINUS1")))
  log.attempt("EVEN_ODD_DECOMP", () => sthm(@perfect.thm("EVEN_ODD_DECOMP")))
  log.attempt("FINITE_DIVISORS", () => sthm(@perfect.thm("FINITE_DIVISORS")))
  log.attempt("MULT_EQ_COPRIME", () => sthm(@perfect.thm("MULT_EQ_COPRIME")))
  log.attempt("COPRIME_ODD_POW2", () => sthm(@perfect.thm("COPRIME_ODD_POW2")))
  log.attempt("MULT_NSUM", () => sthm(@perfect.thm("MULT_NSUM")))
  log.attempt("SIGMA_0", () => sthm(@perfect.thm("SIGMA_0")))
  log.attempt("SIGMA_1", () => sthm(@perfect.thm("SIGMA_1")))
  log.attempt("SIGMA_LBOUND", () => sthm(@perfect.thm("SIGMA_LBOUND")))
  log.attempt("SIGMA_MULT", () => sthm(@perfect.thm("SIGMA_MULT")))
  log.attempt("SIGMA_PRIME", () => sthm(@perfect.thm("SIGMA_PRIME")))
  log.attempt("SIGMA_PRIME_EQ", () => sthm(@perfect.thm("SIGMA_PRIME_EQ")))
  log.attempt("SIGMA_POW2", () => sthm(@perfect.thm("SIGMA_POW2")))
  log.attempt("SIGMA_MULTIPLICATIVE", () => {
    sthm(@perfect.thm("SIGMA_MULTIPLICATIVE"))
  })
  log.attempt("PERFECT_EUCLID", () => sthm(@perfect.thm("PERFECT_EUCLID")))
  log.attempt("PERFECT_EULER", () => sthm(@perfect.thm("PERFECT_EULER")))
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
      #|sigma =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#sigma:fun(num,num) n:num)) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%1:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%1:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) (\i:num. i:num))))))
      #|perfect =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#perfect:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(num,fun(num,bool)) (#sigma:fun(num,num) n:num)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num))))))
      #|ODD_POW2_MINUS1 =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) k:num) (#NUMERAL:fun(num,num) #_0:num)))) (#ODD:fun(num,bool) ((#-:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|EVEN_ODD_DECOMP =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) (#?:fun(fun(num,bool),bool) (\r:num. (#?:fun(fun(num,bool),bool) (\s:num. ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) s:num)) ((#=:fun(num,fun(num,bool)) n:num) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) r:num)) s:num))))))))))
      #|FINITE_DIVISORS =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) (#FINITE:fun(fun(num,bool),bool) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%2:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%2:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))))))
      #|MULT_EQ_COPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\x:num. (#forall:fun(fun(num,bool),bool) (\y:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) a:num) b:num)) ((#*:fun(num,fun(num,num)) x:num) y:num))) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) x:num)))) (#?:fun(fun(num,bool),bool) (\d:num. ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) y:num) ((#*:fun(num,fun(num,num)) a:num) d:num))) ((#=:fun(num,fun(num,bool)) b:num) ((#*:fun(num,fun(num,num)) x:num) d:num))))))))))))))
      #|COPRIME_ODD_POW2 =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num)) n:num)))))))
      #|MULT_NSUM =  |- (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('B,bool),bool),bool) (\t:fun('B,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) (#FINITE:fun(fun('B,bool),bool) t:fun('B,bool)))) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) ((#nsum:fun(fun('A,bool),fun(fun('A,num),num)) s:fun('A,bool)) f:fun('A,num))) ((#nsum:fun(fun('B,bool),fun(fun('B,num),num)) t:fun('B,bool)) g:fun('B,num)))) ((#nsum:fun(fun(prod('A,'B),bool),fun(fun(prod('A,'B),num),num)) (#GSPEC:fun(fun(prod('A,'B),bool),fun(prod('A,'B),bool)) (\GEN%PVAR%3:prod('A,'B). (#?:fun(fun('A,bool),bool) (\x:'A. (#?:fun(fun('B,bool),bool) (\y:'B. (((#SETSPEC:fun(prod('A,'B),fun(bool,fun(prod('A,'B),bool))) GEN%PVAR%3:prod('A,'B)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#IN:fun('B,fun(fun('B,bool),bool)) y:'B) t:fun('B,bool)))) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))))))))) (#GABS:fun(fun(fun(prod('A,'B),num),bool),fun(prod('A,'B),num)) (\f:fun(prod('A,'B),num). (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#GEQ:fun(num,fun(num,bool)) (f:fun(prod('A,'B),num) ((#,:fun('A,fun('B,prod('A,'B))) x:'A) y:'B))) ((#*:fun(num,fun(num,num)) (f:fun('A,num) x:'A)) (g:fun('B,num) y:'B))))))))))))))))
      #|SIGMA_0 =  |- ((#=:fun(num,fun(num,bool)) (#sigma:fun(num,num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num))
      #|SIGMA_1 =  |- ((#=:fun(num,fun(num,bool)) (#sigma:fun(num,num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))
      #|SIGMA_LBOUND =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) ((#<=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#sigma:fun(num,num) n:num)))))
      #|SIGMA_MULT =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) a:num)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) b:num))) ((#<=:fun(num,fun(num,bool)) ((#+:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#+:fun(num,fun(num,num)) b:num) ((#*:fun(num,fun(num,num)) a:num) b:num)))) (#sigma:fun(num,num) ((#*:fun(num,fun(num,num)) a:num) b:num))))))))
      #|SIGMA_PRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#=:fun(num,fun(num,bool)) (#sigma:fun(num,num) p:num)) ((#+:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|SIGMA_PRIME_EQ =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#=:fun(num,fun(num,bool)) (#sigma:fun(num,num) p:num)) ((#+:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|SIGMA_POW2 =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#=:fun(num,fun(num,bool)) (#sigma:fun(num,num) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num))) ((#-:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#+:fun(num,fun(num,num)) k:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|SIGMA_MULTIPLICATIVE =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num))) ((#=:fun(num,fun(num,bool)) (#sigma:fun(num,num) ((#*:fun(num,fun(num,num)) a:num) b:num))) ((#*:fun(num,fun(num,num)) (#sigma:fun(num,num) a:num)) (#sigma:fun(num,num) b:num))))))))
      #|PERFECT_EUCLID =  |- (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) ((#-:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#perfect:fun(num,bool) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#-:fun(num,fun(num,num)) k:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#-:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|PERFECT_EULER =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#EVEN:fun(num,bool) n:num)) (#perfect:fun(num,bool) n:num))) (#?:fun(fun(num,bool),bool) (\k:num. ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) ((#-:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#=:fun(num,fun(num,bool)) n:num) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#-:fun(num,fun(num,num)) k:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#-:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) k:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = perfect sigma index superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 266
      #|
    ),
  )
}
