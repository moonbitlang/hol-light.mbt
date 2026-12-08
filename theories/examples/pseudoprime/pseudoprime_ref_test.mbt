// Load-fidelity test for Examples/pseudoprime.ml: replays tools/ocaml_ref/Examples_pseudoprime_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Examples/pseudoprime matches Examples/pseudoprime.ml" {
  @testkit.force_prove("Examples/pseudoprime")
  @pseudoprime.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("CARD_SUBSET_HALF_LEMMA", () => {
    sthm(@pseudoprime.thm("CARD_SUBSET_HALF_LEMMA"))
  })
  log.attempt("fermat_pseudoprime", () => {
    sthm(@pseudoprime.thm("fermat_pseudoprime"))
  })
  log.attempt("carmichael_number", () => sthm(@pseudoprime.thm("carmichael_number")))
  log.attempt("CARMICHAEL_NUMBER", () => {
    sthm(@pseudoprime.thm("CARMICHAEL_NUMBER"))
  })
  log.attempt("CARMICHAEL_NUMBER_KORSELT_ALT", () => {
    sthm(@pseudoprime.thm("CARMICHAEL_NUMBER_KORSELT_ALT"))
  })
  log.attempt("CARMICHAEL_NUMBER_KORSELT", () => {
    sthm(@pseudoprime.thm("CARMICHAEL_NUMBER_KORSELT"))
  })
  log.attempt("CARMICHAEL_NUMBER_IMP_ODD", () => {
    sthm(@pseudoprime.thm("CARMICHAEL_NUMBER_IMP_ODD"))
  })
  log.attempt("CARMICHAEL_NUMBER_IMP_SQUAREFREE", () => {
    sthm(@pseudoprime.thm("CARMICHAEL_NUMBER_IMP_SQUAREFREE"))
  })
  log.attempt("CARMICHAEL_NUMBER_IMP_NZ", () => {
    sthm(@pseudoprime.thm("CARMICHAEL_NUMBER_IMP_NZ"))
  })
  log.attempt("CARMICHAEL_NUMBER_IMP_TRIPLET", () => {
    sthm(@pseudoprime.thm("CARMICHAEL_NUMBER_IMP_TRIPLET"))
  })
  log.attempt("CARMICHAEL_NUMBER_PRIME_FACTOR_CONG_1", () => {
    sthm(@pseudoprime.thm("CARMICHAEL_NUMBER_PRIME_FACTOR_CONG_1"))
  })
  log.attempt("FERMAT_PSEUDOPRIME_IMP_COPRIME", () => {
    sthm(@pseudoprime.thm("FERMAT_PSEUDOPRIME_IMP_COPRIME"))
  })
  log.attempt("PRIME_IMP_FERMAT_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("PRIME_IMP_FERMAT_PSEUDOPRIME"))
  })
  log.attempt("PRIME_EQ_FERMAT_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("PRIME_EQ_FERMAT_PSEUDOPRIME"))
  })
  log.attempt("ABSOLUTE_FERMAT_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("ABSOLUTE_FERMAT_PSEUDOPRIME"))
  })
  log.attempt("FERMAT_PSEUDOPRIME_BOUND_PHI_ALT", () => {
    sthm(@pseudoprime.thm("FERMAT_PSEUDOPRIME_BOUND_PHI_ALT"))
  })
  log.attempt("FERMAT_PSEUDOPRIME_BOUND_PHI", () => {
    sthm(@pseudoprime.thm("FERMAT_PSEUDOPRIME_BOUND_PHI"))
  })
  log.attempt("FERMAT_PSEUDOPRIME_BOUND_LT", () => {
    sthm(@pseudoprime.thm("FERMAT_PSEUDOPRIME_BOUND_LT"))
  })
  log.attempt("MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME"))
  })
  log.attempt("MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME"))
  })
  log.attempt("weak_euler_pseudoprime", () => {
    sthm(@pseudoprime.thm("weak_euler_pseudoprime"))
  })
  log.attempt("WEAK_EULER_IMP_FERMAT_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("WEAK_EULER_IMP_FERMAT_PSEUDOPRIME"))
  })
  log.attempt("WEAK_EULER_PSEUDOPRIME_IMP_ODD", () => {
    sthm(@pseudoprime.thm("WEAK_EULER_PSEUDOPRIME_IMP_ODD"))
  })
  log.attempt("WEAK_EULER_PSEUDOPRIME_IMP_COPRIME", () => {
    sthm(@pseudoprime.thm("WEAK_EULER_PSEUDOPRIME_IMP_COPRIME"))
  })
  log.attempt("PRIME_IMP_WEAK_EULER_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("PRIME_IMP_WEAK_EULER_PSEUDOPRIME"))
  })
  log.attempt("PRIME_EQ_WEAK_EULER_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("PRIME_EQ_WEAK_EULER_PSEUDOPRIME"))
  })
  log.attempt("MILLER_RABIN_IMP_WEAK_EULER_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("MILLER_RABIN_IMP_WEAK_EULER_PSEUDOPRIME"))
  })
  log.attempt("MILLER_RABIN_EQ_WEAK_EULER_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("MILLER_RABIN_EQ_WEAK_EULER_PSEUDOPRIME"))
  })
  log.attempt("ABSOLUTE_WEAK_EULER_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("ABSOLUTE_WEAK_EULER_PSEUDOPRIME"))
  })
  log.attempt("ABSOLUTE_WEAK_EULER_PSEUDOPRIME_ALT", () => {
    sthm(@pseudoprime.thm("ABSOLUTE_WEAK_EULER_PSEUDOPRIME_ALT"))
  })
  log.attempt("WEAK_EULER_PSEUDOPRIME_BOUND_PHI_ALT", () => {
    sthm(@pseudoprime.thm("WEAK_EULER_PSEUDOPRIME_BOUND_PHI_ALT"))
  })
  log.attempt("WEAK_EULER_PSEUDOPRIME_BOUND_PHI", () => {
    sthm(@pseudoprime.thm("WEAK_EULER_PSEUDOPRIME_BOUND_PHI"))
  })
  log.attempt("WEAK_EULER_PSEUDOPRIME_BOUND_LT", () => {
    sthm(@pseudoprime.thm("WEAK_EULER_PSEUDOPRIME_BOUND_LT"))
  })
  log.attempt("euler_jacobi_pseudoprime", () => {
    sthm(@pseudoprime.thm("euler_jacobi_pseudoprime"))
  })
  log.attempt("EULER_JACOBI_PSEUDOPRIME_IMP_COPRIME", () => {
    sthm(@pseudoprime.thm("EULER_JACOBI_PSEUDOPRIME_IMP_COPRIME"))
  })
  log.attempt("EULER_JACOBI_PSEUDOPRIME_IMP_ODD", () => {
    sthm(@pseudoprime.thm("EULER_JACOBI_PSEUDOPRIME_IMP_ODD"))
  })
  log.attempt("EULER_JACOBI_IMP_WEAK_EULER_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("EULER_JACOBI_IMP_WEAK_EULER_PSEUDOPRIME"))
  })
  log.attempt("EULER_JACOBI_IMP_FERMAT_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("EULER_JACOBI_IMP_FERMAT_PSEUDOPRIME"))
  })
  log.attempt("PRIME_IMP_EULER_JACOBI_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("PRIME_IMP_EULER_JACOBI_PSEUDOPRIME"))
  })
  log.attempt("PRIME_EQ_EULER_JACOBI_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("PRIME_EQ_EULER_JACOBI_PSEUDOPRIME"))
  })
  log.attempt("ABSOLUTE_EULER_JACOBI_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("ABSOLUTE_EULER_JACOBI_PSEUDOPRIME"))
  })
  log.attempt("EULER_JACOBI_PSEUDOPRIME_BOUND_PHI_ALT", () => {
    sthm(@pseudoprime.thm("EULER_JACOBI_PSEUDOPRIME_BOUND_PHI_ALT"))
  })
  log.attempt("EULER_JACOBI_PSEUDOPRIME_BOUND_PHI", () => {
    sthm(@pseudoprime.thm("EULER_JACOBI_PSEUDOPRIME_BOUND_PHI"))
  })
  log.attempt("EULER_JACOBI_PSEUDOPRIME_BOUND_LT", () => {
    sthm(@pseudoprime.thm("EULER_JACOBI_PSEUDOPRIME_BOUND_LT"))
  })
  log.attempt("MILLER_RABIN_IMP_EULER_JACOBI_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("MILLER_RABIN_IMP_EULER_JACOBI_PSEUDOPRIME"))
  })
  log.attempt("MILLER_RABIN_EQ_EULER_JACOBI_PSEUDOPRIME", () => {
    sthm(@pseudoprime.thm("MILLER_RABIN_EQ_EULER_JACOBI_PSEUDOPRIME"))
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
      #|CARD_SUBSET_HALF_LEMMA =  |- (#forall:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). (#forall:fun(fun(fun('A,bool),bool),bool) (\s:fun('A,bool). (#forall:fun(fun(fun('A,bool),bool),bool) (\t:fun('A,bool). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#FINITE:fun(fun('A,bool),bool) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun('A,bool),num) t:fun('A,bool))) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) s:fun('A,bool)) t:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#SUBSET:fun(fun('A,bool),fun(fun('A,bool),bool)) ((#IMAGE:fun(fun('A,'A),fun(fun('A,bool),fun('A,bool))) f:fun('A,'A)) s:fun('A,bool))) ((#DIFF:fun(fun('A,bool),fun(fun('A,bool),fun('A,bool))) t:fun('A,bool)) s:fun('A,bool)))) (#forall:fun(fun('A,bool),bool) (\x:'A. (#forall:fun(fun('A,bool),bool) (\y:'A. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) x:'A) s:fun('A,bool))) ((#/\:fun(bool,fun(bool,bool)) ((#IN:fun('A,fun(fun('A,bool),bool)) y:'A) s:fun('A,bool))) ((#=:fun('A,fun('A,bool)) (f:fun('A,'A) x:'A)) (f:fun('A,'A) y:'A))))) ((#=:fun('A,fun('A,bool)) x:'A) y:'A))))))))))) ((#<=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#CARD:fun(fun('A,bool),num) s:fun('A,bool)))) n:num))))))))))
      #|fermat_pseudoprime =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))))))
      #|carmichael_number =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#carmichael_number:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)))))))))
      #|CARMICHAEL_NUMBER =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#carmichael_number:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#forall:fun(fun(num,bool),bool) (\a:num. (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) n:num)) a:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))))))))
      #|CARMICHAEL_NUMBER_KORSELT_ALT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#carmichael_number:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#num_divides:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num))) ((#num_divides:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))
      #|CARMICHAEL_NUMBER_KORSELT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#carmichael_number:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#squarefree:fun(num,bool) n:num)) (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) ((#num_divides:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))
      #|CARMICHAEL_NUMBER_IMP_ODD =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#carmichael_number:fun(num,bool) n:num)) (#ODD:fun(num,bool) n:num))))
      #|CARMICHAEL_NUMBER_IMP_SQUAREFREE =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#carmichael_number:fun(num,bool) n:num)) (#squarefree:fun(num,bool) n:num))))
      #|CARMICHAEL_NUMBER_IMP_NZ =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#carmichael_number:fun(num,bool) n:num)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))))))
      #|CARMICHAEL_NUMBER_IMP_TRIPLET =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#carmichael_number:fun(num,bool) n:num)) ((#>=:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%1:num. (#?:fun(fun(num,bool),bool) (\p:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%1:num) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) p:num))))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|CARMICHAEL_NUMBER_PRIME_FACTOR_CONG_1 =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\q:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#carmichael_number:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) q:num)) ((#num_divides:fun(num,fun(num,bool)) q:num) n:num)))))) (#~:fun(bool,bool) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) q:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) p:num))))))))))
      #|FERMAT_PSEUDOPRIME_IMP_COPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))))))))
      #|PRIME_IMP_FERMAT_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) (#~:fun(bool,bool) ((#num_divides:fun(num,fun(num,bool)) p:num) a:num)))) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) p:num))))))
      #|PRIME_EQ_FERMAT_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) p:num)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) a:num)) ((#<:fun(num,fun(num,bool)) a:num) p:num))) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) p:num))))))))
      #|ABSOLUTE_FERMAT_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#\/:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) n:num)) (#carmichael_number:fun(num,bool) n:num)))))))
      #|FERMAT_PSEUDOPRIME_BOUND_PHI_ALT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#~:fun(bool,bool) (#carmichael_number:fun(num,bool) n:num))))) ((#<=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%2:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%2:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num)))))))) (#phi:fun(num,num) n:num)))))
      #|FERMAT_PSEUDOPRIME_BOUND_PHI =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#~:fun(bool,bool) (#carmichael_number:fun(num,bool) n:num))))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%3:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%3:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num))))))) ((#DIV:fun(num,fun(num,num)) (#phi:fun(num,num) n:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|FERMAT_PSEUDOPRIME_BOUND_LT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#~:fun(bool,bool) (#carmichael_number:fun(num,bool) n:num)))))) ((#<:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%4:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%4:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num))))))) ((#DIV:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\q:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) q:num)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) q:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) q:num))))))
      #|MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\q:num. ((#==>:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\p:num. (#?:fun(fun(num,bool),bool) (\k:num. ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) p:num)) ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) p:num) k:num)) q:num)))))))) ((#=:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) q:num)) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) q:num)))))))
      #|weak_euler_pseudoprime =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#\/:fun(bool,fun(bool,bool)) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) ((#int_pow:fun(int,fun(num,int)) (#int_of_num:fun(num,int) a:num)) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#int_mod:fun(int,fun(int,fun(int,bool))) (#int_of_num:fun(num,int) n:num)))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) ((#int_pow:fun(int,fun(num,int)) (#int_of_num:fun(num,int) a:num)) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_neg:fun(int,int) (#int_of_num:fun(num,int) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#int_mod:fun(int,fun(int,fun(int,bool))) (#int_of_num:fun(num,int) n:num))))))))))
      #|WEAK_EULER_IMP_FERMAT_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))))))
      #|WEAK_EULER_PSEUDOPRIME_IMP_ODD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) (#ODD:fun(num,bool) n:num))))))
      #|WEAK_EULER_PSEUDOPRIME_IMP_COPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num)))))))
      #|PRIME_IMP_WEAK_EULER_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#~:fun(bool,bool) ((#num_divides:fun(num,fun(num,bool)) p:num) a:num))))) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) p:num))))))
      #|PRIME_EQ_WEAK_EULER_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) p:num)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) a:num)) ((#<:fun(num,fun(num,bool)) a:num) p:num))) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) p:num)))))))))
      #|MILLER_RABIN_IMP_WEAK_EULER_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\q:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) q:num)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) q:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) q:num))))))
      #|MILLER_RABIN_EQ_WEAK_EULER_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#?:fun(fun(num,bool),bool) (\p:num. (#?:fun(fun(num,bool),bool) (\k:num. ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) p:num)) ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) p:num) k:num)) n:num))))))))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#num_mod:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#=:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)))))))
      #|ABSOLUTE_WEAK_EULER_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#\/:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#squarefree:fun(num,bool) n:num)) (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) ((#num_divides:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))))
      #|ABSOLUTE_WEAK_EULER_PSEUDOPRIME_ALT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))))) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#\/:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) n:num)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))))))))))
      #|WEAK_EULER_PSEUDOPRIME_BOUND_PHI_ALT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (#squarefree:fun(num,bool) n:num)) (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) ((#num_divides:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))) ((#<=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%5:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%5:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num)))))))) (#phi:fun(num,num) n:num)))))
      #|WEAK_EULER_PSEUDOPRIME_BOUND_PHI =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (#squarefree:fun(num,bool) n:num)) (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) ((#num_divides:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%6:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%6:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num))))))) ((#DIV:fun(num,fun(num,num)) (#phi:fun(num,num) n:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|WEAK_EULER_PSEUDOPRIME_BOUND_LT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#~:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (#squarefree:fun(num,bool) n:num)) (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) ((#num_divides:fun(num,fun(num,bool)) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))) ((#<:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%7:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%7:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num))))))) ((#DIV:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|euler_jacobi_pseudoprime =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) (((#==:fun(int,fun(int,fun(fun(int,fun(int,bool)),bool))) (#jacobi:fun(prod(num,num),int) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#int_pow:fun(int,fun(num,int)) (#int_of_num:fun(num,int) a:num)) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#int_mod:fun(int,fun(int,fun(int,bool))) (#int_of_num:fun(num,int) n:num))))))))))
      #|EULER_JACOBI_PSEUDOPRIME_IMP_COPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num)))))))
      #|EULER_JACOBI_PSEUDOPRIME_IMP_ODD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) (#ODD:fun(num,bool) n:num))))))
      #|EULER_JACOBI_IMP_WEAK_EULER_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) ((#weak_euler_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))))))
      #|EULER_JACOBI_IMP_FERMAT_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) ((#fermat_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))))))
      #|PRIME_IMP_EULER_JACOBI_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#~:fun(bool,bool) ((#num_divides:fun(num,fun(num,bool)) p:num) a:num))))) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) p:num))))))
      #|PRIME_EQ_EULER_JACOBI_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#=:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) p:num)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) #_0:num)) a:num)) ((#<:fun(num,fun(num,bool)) a:num) p:num))) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) p:num)))))))))
      #|ABSOLUTE_EULER_JACOBI_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) (#prime:fun(num,bool) n:num))))))
      #|EULER_JACOBI_PSEUDOPRIME_BOUND_PHI_ALT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num)))) ((#<=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%8:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%8:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num)))))))) (#phi:fun(num,num) n:num)))))
      #|EULER_JACOBI_PSEUDOPRIME_BOUND_PHI =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num)))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%9:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%9:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num))))))) ((#DIV:fun(num,fun(num,num)) (#phi:fun(num,num) n:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|EULER_JACOBI_PSEUDOPRIME_BOUND_LT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))))) ((#<:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%10:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%10:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num))))))) ((#DIV:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|MILLER_RABIN_IMP_EULER_JACOBI_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\q:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) q:num)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) q:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) q:num))))))
      #|MILLER_RABIN_EQ_EULER_JACOBI_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#\/:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) (#?:fun(fun(num,bool),bool) (\p:num. (#?:fun(fun(num,bool),bool) (\k:num. ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) p:num)) ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) p:num) k:num)) n:num))))))))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#num_mod:fun(num,fun(num,fun(num,bool))) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))) ((#=:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) ((#euler_jacobi_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = euler_jacobi_pseudoprime weak_euler_pseudoprime carmichael_number fermat_pseudoprime miller_rabin_pseudoprime miller_rabin_composite int_jacobi jacobi mobius real_multiplicative tau sigma multiplicative primefact order phi squarefree inverse_mod index ITER binom int_prime superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 285
      #|
    ),
  )
}
