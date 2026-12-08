// Load-fidelity test for 100/cantor.ml: replays tools/ocaml_ref/100_cantor_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "100/cantor matches 100/cantor.ml" {
  @testkit.force_prove("100/cantor")
  @cantor.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("CANTOR_THM_INJ", () => sthm(@cantor.thm("CANTOR_THM_INJ")))
  log.attempt("CANTOR_THM_SURJ", () => sthm(@cantor.thm("CANTOR_THM_SURJ")))
  log.attempt("CANTOR_THM_INJ'", () => sthm(@cantor.thm("CANTOR_THM_INJ'")))
  log.attempt("CANTOR_LAWVERE", () => sthm(@cantor.thm("CANTOR_LAWVERE")))
  log.attempt("CANTOR", () => sthm(@cantor.thm("CANTOR")))
  log.attempt("CANTOR_TAYLOR", () => sthm(@cantor.thm("CANTOR_TAYLOR")))
  log.attempt("SURJECTIVE_COMPOSE", () => sthm(@cantor.thm("SURJECTIVE_COMPOSE")))
  log.attempt("INJECTIVE_SURJECTIVE_PREIMAGE", () => {
    sthm(@cantor.thm("INJECTIVE_SURJECTIVE_PREIMAGE"))
  })
  log.attempt("CANTOR_JOHNSTONE", () => sthm(@cantor.thm("CANTOR_JOHNSTONE")))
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
      #|CANTOR_THM_INJ =  |- (#~:fun(bool,bool) (#?:fun(fun(fun(fun('A,bool),'A),bool),bool) (\f:fun(fun('A,bool),'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\x:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\y:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) (f:fun(fun('A,bool),'A) x:fun('A,bool))) (f:fun(fun('A,bool),'A) y:fun('A,bool)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) x:fun('A,bool)) y:fun('A,bool))))))))))
      #|CANTOR_THM_SURJ =  |- (#~:fun(bool,bool) (#?:fun(fun(fun('A,fun('A,bool)),bool),bool) (\f:fun('A,fun('A,bool)). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#?:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun('A,fun('A,bool)) x:'A)) s:fun('A,bool)))))))))
      #|CANTOR_THM_INJ' =  |- (#~:fun(bool,bool) (#?:fun(fun(fun(fun('A,bool),'A),bool),bool) (\f:fun(fun('A,bool),'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\x:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\y:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) (f:fun(fun('A,bool),'A) x:fun('A,bool))) (f:fun(fun('A,bool),'A) y:fun('A,bool)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) x:fun('A,bool)) y:fun('A,bool))))))))))
      #|CANTOR_LAWVERE =  |- (#forall:fun(fun(fun('A,fun('A,'B)),bool),bool) (\h:fun('A,fun('A,'B)). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). (#?:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(fun('A,'B),fun(fun('A,'B),bool)) (h:fun('A,fun('A,'B)) x:'A)) f:fun('A,'B))))))) (#forall:fun(fun(fun('B,'B),bool),bool) (\n:fun('B,'B). (#?:fun(fun('B,bool),bool) (\x:'B. ((#=:fun('B,fun('B,bool)) (n:fun('B,'B) x:'B)) x:'B))))))))
      #|CANTOR =  |- (#forall:fun(fun(fun('A,fun('A,bool)),bool),bool) (\f:fun('A,fun('A,bool)). (#~:fun(bool,bool) (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#?:fun(fun('A,bool),bool) (\x:'A. ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (f:fun('A,fun('A,bool)) x:'A)) s:fun('A,bool)))))))))
      #|CANTOR_TAYLOR =  |- (#forall:fun(fun(fun(fun('A,bool),'A),bool),bool) (\f:fun(fun('A,bool),'A). (#~:fun(bool,bool) (#forall:fun(fun(fun('A,bool),bool),bool) (\x:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\y:fun('A,bool). ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('A,fun('A,bool)) (f:fun(fun('A,bool),'A) x:fun('A,bool))) (f:fun(fun('A,bool),'A) y:fun('A,bool)))) ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) x:fun('A,bool)) y:fun('A,bool))))))))))
      #|SURJECTIVE_COMPOSE =  |- ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?1,bool),bool) (\y:'?1. (#?:fun(fun('?2,bool),bool) (\x:'?2. ((#=:fun('?1,fun('?1,bool)) (f:fun('?2,'?1) x:'?2)) y:'?1)))))) (#forall:fun(fun('?3,bool),bool) (\z:'?3. (#?:fun(fun('?1,bool),bool) (\y:'?1. ((#=:fun('?3,fun('?3,bool)) (g:fun('?1,'?3) y:'?1)) z:'?3))))))) (#forall:fun(fun('?3,bool),bool) (\z:'?3. (#?:fun(fun('?2,bool),bool) (\x:'?2. ((#=:fun('?3,fun('?3,bool)) (((#o:fun(fun('?1,'?3),fun(fun('?2,'?1),fun('?2,'?3))) g:fun('?1,'?3)) f:fun('?2,'?1)) x:'?2)) z:'?3))))))
      #|INJECTIVE_SURJECTIVE_PREIMAGE =  |- (#forall:fun(fun(fun('A,'B),bool),bool) (\f:fun('A,'B). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('B,fun('B,bool)) (f:fun('A,'B) x:'A)) (f:fun('A,'B) y:'A))) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))))))) (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). (#?:fun(fun(fun('B,bool),bool),bool) (\s:fun('B,bool). ((#=:fun(fun('A,bool),fun(fun('A,bool),bool)) (#GSPEC:fun(fun('A,bool),fun('A,bool)) (\GEN%PVAR%1:'A. (#?:fun(fun('A,bool),bool) (\x:'A. (((#SETSPEC:fun('A,fun(bool,fun('A,bool))) GEN%PVAR%1:'A) ((#IN:fun('B,fun(fun('B,bool),bool)) (f:fun('A,'B) x:'A)) s:fun('B,bool))) x:'A)))))) t:fun('A,bool)))))))))
      #|CANTOR_JOHNSTONE =  |- (#forall:fun(fun(fun('B,'S),bool),bool) (\i:fun('B,'S). (#forall:fun(fun(fun('B,fun('S,bool)),bool),bool) (\f:fun('B,fun('S,bool)). (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('B,bool),bool) (\x:'B. (#forall:fun(fun('B,bool),bool) (\y:'B. ((#==>:fun(bool,fun(bool,bool)) ((#=:fun('S,fun('S,bool)) (i:fun('B,'S) x:'B)) (i:fun('B,'S) y:'B))) ((#=:fun('B,fun('B,bool)) x:'B) y:'B))))))) (#forall:fun(fun(fun('S,bool),bool),bool) (\s:fun('S,bool). (#?:fun(fun('B,bool),bool) (\z:'B. ((#=:fun(fun('S,bool),fun(fun('S,bool),bool)) (f:fun('B,fun('S,bool)) z:'B)) s:fun('S,bool))))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 263
      #|
    ),
  )
}
