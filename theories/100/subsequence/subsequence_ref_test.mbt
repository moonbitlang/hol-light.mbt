// Load-fidelity test for 100/subsequence.ml: replays tools/ocaml_ref/100_subsequence_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "100/subsequence matches 100/subsequence.ml" {
  @testkit.force_prove("100/subsequence")
  @subsequence.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("lemma", () => sthm(@subsequence.thm("lemma")))
  log.attempt("PIGEONHOLE_LEMMA", () => sthm(@subsequence.thm("PIGEONHOLE_LEMMA")))
  log.attempt("mono_on", () => sthm(@subsequence.thm("mono_on")))
  log.attempt("MONO_ON_SUBSET", () => sthm(@subsequence.thm("MONO_ON_SUBSET")))
  log.attempt("ERDOS_SZEKERES", () => sthm(@subsequence.thm("ERDOS_SZEKERES")))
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
      #|lemma =  |- (#forall:fun(fun(fun('?1,'?2),bool),bool) (\f:fun('?1,'?2). (#forall:fun(fun(fun('?1,bool),bool),bool) (\s:fun('?1,bool). ((#=:fun(fun('?1,bool),fun(fun('?1,bool),bool)) s:fun('?1,bool)) (#UNIONS:fun(fun(fun('?1,bool),bool),fun('?1,bool)) ((#IMAGE:fun(fun('?2,fun('?1,bool)),fun(fun('?2,bool),fun(fun('?1,bool),bool))) (\a:'?2. (#GSPEC:fun(fun('?1,bool),fun('?1,bool)) (\GEN%PVAR%1:'?1. (#?:fun(fun('?1,bool),bool) (\x:'?1. (((#SETSPEC:fun('?1,fun(bool,fun('?1,bool))) GEN%PVAR%1:'?1) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('?1,fun(fun('?1,bool),bool)) x:'?1) s:fun('?1,bool))) ((#=:fun('?2,fun('?2,bool)) (f:fun('?1,'?2) x:'?1)) a:'?2))) x:'?1))))))) ((#IMAGE:fun(fun('?1,'?2),fun(fun('?1,bool),fun('?2,bool))) f:fun('?1,'?2)) s:fun('?1,bool)))))))))
      #|PIGEONHOLE_LEMMA =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) s:fun('A,bool))) ((#<:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#CARD:fun(fun('B,bool),num) ((#IMAGE:fun(fun('A,'B),fun(fun('A,bool),fun('B,bool))) f:fun('A,'B)) s:fun('A,bool))))) (#CARD:fun(fun('A,bool),num) s:fun('A,bool))))) (#?:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). (#?:fun(fun('B,bool),bool) (\a:'B. ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) t:fun('A,bool)) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun('A,bool),fun(num,bool)) t:fun('A,bool)) n:num)) (#forall:fun(fun('A,bool),bool) (\x:'A. ((#==>:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) t:fun('A,bool))) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) a:'B)))))))))))))))))
      #|mono_on =  |- ((#=:fun(bool,fun(bool,bool)) (((#mono_on:fun(fun(num,real),fun(fun(real,fun(real,bool)),fun(fun(num,bool),bool))) f:fun(num,real)) r:fun(real,fun(real,bool))) s:fun(num,bool))) (#forall:fun(fun(num,bool),bool) (\i:num. (#forall:fun(fun(num,bool),bool) (\j:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) i:num) s:fun(num,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun(num,fun(fun(num,bool),bool)) j:num) s:fun(num,bool))) ((#<=:fun(num,fun(num,bool)) i:num) j:num)))) ((r:fun(real,fun(real,bool)) (f:fun(num,real) i:num)) (f:fun(num,real) j:num))))))))
      #|MONO_ON_SUBSET =  |- (#forall:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). (#forall:fun(fun(fun(num,bool),bool),bool) (\t:fun(num,bool). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(num,bool),fun(fun(num,bool),bool)) t:fun(num,bool)) s:fun(num,bool))) (((#mono_on:fun(fun(num,real),fun(fun(real,fun(real,bool)),fun(fun(num,bool),bool))) f:fun(num,real)) r:fun(real,fun(real,bool))) s:fun(num,bool)))) (((#mono_on:fun(fun(num,real),fun(fun(real,fun(real,bool)),fun(fun(num,bool),bool))) f:fun(num,real)) r:fun(real,fun(real,bool))) t:fun(num,bool)))))))
      #|ERDOS_SZEKERES =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#\/:fun(bool,fun(bool,bool)) (#?:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(num,bool),fun(fun(num,bool),bool)) s:fun(num,bool)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) m:num) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun(num,bool),fun(num,bool)) s:fun(num,bool)) ((#+:fun(num,fun(num,num)) m:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (((#mono_on:fun(fun(num,real),fun(fun(real,fun(real,bool)),fun(fun(num,bool),bool))) f:fun(num,real)) #real_le:fun(real,fun(real,bool))) s:fun(num,bool))))))) (#?:fun(fun(fun(num,bool),bool),bool) (\s:fun(num,bool). ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun(num,bool),fun(fun(num,bool),bool)) s:fun(num,bool)) ((#..:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) ((#+:fun(num,fun(num,num)) ((#*:fun(num,fun(num,num)) m:num) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#/\:fun(bool,fun(bool,bool)) ((#HAS_SIZE:fun(fun(num,bool),fun(num,bool)) s:fun(num,bool)) ((#+:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (((#mono_on:fun(fun(num,real),fun(fun(real,fun(real,bool)),fun(fun(num,bool),bool))) f:fun(num,real)) #real_ge:fun(real,fun(real,bool))) s:fun(num,bool)))))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = mono_on superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 264
      #|
    ),
  )
}
