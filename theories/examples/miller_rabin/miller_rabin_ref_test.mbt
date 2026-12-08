// Load-fidelity test for Examples/miller_rabin.ml: replays tools/ocaml_ref/Examples_miller_rabin_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Examples/miller_rabin matches Examples/miller_rabin.ml" {
  @testkit.force_prove("Examples/miller_rabin")
  @miller_rabin.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("miller_rabin_composite", () => {
    sthm(@miller_rabin.thm("miller_rabin_composite"))
  })
  log.attempt("miller_rabin_pseudoprime", () => {
    sthm(@miller_rabin.thm("miller_rabin_pseudoprime"))
  })
  log.attempt("NOT_MILLER_RABIN_COMPOSITE", () => {
    sthm(@miller_rabin.thm("NOT_MILLER_RABIN_COMPOSITE"))
  })
  log.attempt("NOT_MILLER_RABIN_PSEUDOPRIME", () => {
    sthm(@miller_rabin.thm("NOT_MILLER_RABIN_PSEUDOPRIME"))
  })
  log.attempt("MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME_EXPLICIT", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME_EXPLICIT"))
  })
  log.attempt("MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME_EXPLICIT", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME_EXPLICIT"))
  })
  log.attempt("PRIME_IMP_MILLER_RABIN_PSEUDOPRIME", () => {
    sthm(@miller_rabin.thm("PRIME_IMP_MILLER_RABIN_PSEUDOPRIME"))
  })
  log.attempt("PRIME_IMP_MILLER_RABIN_PSEUDOPRIME_ALT", () => {
    sthm(@miller_rabin.thm("PRIME_IMP_MILLER_RABIN_PSEUDOPRIME_ALT"))
  })
  log.attempt("MILLER_RABIN_COMPOSITE_IMP_COMPOSITE", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_COMPOSITE_IMP_COMPOSITE"))
  })
  log.attempt("MILLER_RABIN_COMPOSITE_IMP_COMPOSITE_ALT", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_COMPOSITE_IMP_COMPOSITE_ALT"))
  })
  log.attempt("MILLER_RABIN_PSEUDOPRIME_IMP_COPRIME", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_PSEUDOPRIME_IMP_COPRIME"))
  })
  log.attempt("MILLER_RABIN_PSEUDOPRIME_CONG", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_PSEUDOPRIME_CONG"))
  })
  log.attempt("MILLER_RABIN_PSEUDOPRIME_1", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_PSEUDOPRIME_1"))
  })
  log.attempt("MILLER_RABIN_PSEUDOPRIME_MOD_1", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_PSEUDOPRIME_MOD_1"))
  })
  log.attempt("MILLER_RABIN_PSEUDOPRIME_INVERSE_MOD", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_PSEUDOPRIME_INVERSE_MOD"))
  })
  log.attempt("BOUND_POWER_RESIDUES_MODULO_ODD_COPRIME", () => {
    sthm(@miller_rabin.thm("BOUND_POWER_RESIDUES_MODULO_ODD_COPRIME"))
  })
  log.attempt("MILLER_RABIN_PSEUDOPRIME_BOUND_GEN", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_PSEUDOPRIME_BOUND_GEN"))
  })
  log.attempt("MILLER_RABIN_PSEUDOPRIME_BOUND_PHI", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_PSEUDOPRIME_BOUND_PHI"))
  })
  log.attempt("ABSOLUTE_MILLER_RABIN_PSEUDOPRIME", () => {
    sthm(@miller_rabin.thm("ABSOLUTE_MILLER_RABIN_PSEUDOPRIME"))
  })
  log.attempt("MILLER_RABIN_PSEUDOPRIME_BOUND_LT", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_PSEUDOPRIME_BOUND_LT"))
  })
  log.attempt("MILLER_RABIN_PSEUDOPRIME_BOUND", () => {
    sthm(@miller_rabin.thm("MILLER_RABIN_PSEUDOPRIME_BOUND"))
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
      #|miller_rabin_composite =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#miller_rabin_composite:fun(num,fun(num,bool)) a:num) n:num)) (((#COND:fun(bool,fun(bool,fun(bool,bool))) (#EVEN:fun(num,bool) n:num)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#LET:fun(fun(num,bool),fun(num,bool)) (\e:num. (#LET_END:fun(bool,bool) ((#LET:fun(fun(num,bool),fun(num,bool)) (\k:num. (#LET_END:fun(bool,bool) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) k:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))) (#forall:fun(fun(num,bool),bool) (\i:num. ((#==>:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) i:num) e:num)) (#~:fun(bool,bool) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) k:num))) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))))))))) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) e:num)))))) ((#index:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))
      #|miller_rabin_pseudoprime =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#LET:fun(fun(num,bool),fun(num,bool)) (\e:num. (#LET_END:fun(bool,bool) ((#LET:fun(fun(num,bool),fun(num,bool)) (\k:num. (#LET_END:fun(bool,bool) ((#\/:fun(bool,fun(bool,bool)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) k:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))) (#?:fun(fun(num,bool),bool) (\i:num. ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) i:num) e:num)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) i:num)) k:num))) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num))))))))) ((#DIV:fun(num,fun(num,num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) e:num)))))) ((#index:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))
      #|NOT_MILLER_RABIN_COMPOSITE =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#miller_rabin_composite:fun(num,fun(num,bool)) a:num) n:num))) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))))))
      #|NOT_MILLER_RABIN_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) ((#miller_rabin_composite:fun(num,fun(num,bool)) a:num) n:num))))))
      #|MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME_EXPLICIT =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\q:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) q:num)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) q:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) ((#-:fun(num,fun(num,num)) q:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) q:num)))))))
      #|MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME_EXPLICIT =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\q:num. ((#==>:fun(bool,fun(bool,bool)) (#?:fun(fun(num,bool),bool) (\p:num. (#?:fun(fun(num,bool),bool) (\k:num. ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) p:num)) ((#=:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) p:num) k:num)) q:num)))))))) ((#=:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) q:num)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) a:num) ((#-:fun(num,fun(num,num)) q:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#num_mod:fun(num,fun(num,fun(num,bool))) q:num))))))))
      #|PRIME_IMP_MILLER_RABIN_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) p:num)))) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) p:num))))))
      #|PRIME_IMP_MILLER_RABIN_PSEUDOPRIME_ALT =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) (#~:fun(bool,bool) ((#num_divides:fun(num,fun(num,bool)) p:num) a:num)))) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) p:num))))))
      #|MILLER_RABIN_COMPOSITE_IMP_COMPOSITE =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) p:num))) ((#miller_rabin_composite:fun(num,fun(num,bool)) a:num) p:num))) (#~:fun(bool,bool) (#prime:fun(num,bool) p:num)))))))
      #|MILLER_RABIN_COMPOSITE_IMP_COMPOSITE_ALT =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#num_divides:fun(num,fun(num,bool)) p:num) a:num))) ((#miller_rabin_composite:fun(num,fun(num,bool)) a:num) p:num))) (#~:fun(bool,bool) (#prime:fun(num,bool) p:num)))))))
      #|MILLER_RABIN_PSEUDOPRIME_IMP_COPRIME =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) p:num)) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) p:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) p:num))))))))
      #|MILLER_RABIN_PSEUDOPRIME_CONG =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) a:num) b:num) (#num_mod:fun(num,fun(num,fun(num,bool))) p:num))) ((#=:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) p:num)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) b:num) p:num)))))))))
      #|MILLER_RABIN_PSEUDOPRIME_1 =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) p:num)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) p:num))))
      #|MILLER_RABIN_PSEUDOPRIME_MOD_1 =  |- (#forall:fun(fun(num,bool),bool) (\a:num. ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))
      #|MILLER_RABIN_PSEUDOPRIME_INVERSE_MOD =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) p:num)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) ((#inverse_mod:fun(num,fun(num,num)) p:num) a:num)) p:num))))))
      #|BOUND_POWER_RESIDUES_MODULO_ODD_COPRIME =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) k:num) n:num))) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) n:num) a:num))))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%1:num. (#?:fun(fun(num,bool),bool) (\x:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%1:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) x:num) n:num)) (((#==:fun(num,fun(num,fun(fun(num,fun(num,bool)),bool))) ((#EXP:fun(num,fun(num,num)) x:num) k:num)) a:num) (#num_mod:fun(num,fun(num,fun(num,bool))) n:num)))) x:num))))))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%2:num. (#?:fun(fun(num,bool),bool) (\p:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%2:num) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) p:num)))))) (\p:num. (#num_gcd:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) k:num) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))
      #|MILLER_RABIN_PSEUDOPRIME_BOUND_GEN =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#forall:fun(fun(num,bool),bool) (\s:num. (#forall:fun(fun(num,bool),bool) (\t:num. (#forall:fun(fun(num,bool),bool) (\v:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) s:num)) t:num)) ((#-:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) t:num)) (#?:fun(fun(num,bool),bool) (\p:num. ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#/\:fun(bool,fun(bool,bool)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num)) (#~:fun(bool,bool) ((#num_divides:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#+:fun(num,fun(num,num)) v:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%3:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%3:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num))))))) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%4:num. (#?:fun(fun(num,bool),bool) (\p:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%4:num) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) p:num)))))) (\p:num. ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) v:num)) (#num_gcd:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) t:num) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))))))))))))
      #|MILLER_RABIN_PSEUDOPRIME_BOUND_PHI =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) ((#>:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%5:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%5:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num))))))) ((#DIV:fun(num,fun(num,num)) (#phi:fun(num,num) n:num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|ABSOLUTE_MILLER_RABIN_PSEUDOPRIME =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\a:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) n:num))) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))))) ((#\/:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#prime:fun(num,bool) n:num)))))
      #|MILLER_RABIN_PSEUDOPRIME_BOUND_LT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#<:fun(num,fun(num,bool)) ((#*:fun(num,fun(num,num)) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%6:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%6:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num)))))))) n:num))))
      #|MILLER_RABIN_PSEUDOPRIME_BOUND =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#ODD:fun(num,bool) n:num)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) (#prime:fun(num,bool) n:num))) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))) ((#<=:fun(num,fun(num,bool)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%7:num. (#?:fun(fun(num,bool),bool) (\a:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%7:num) ((#/\:fun(bool,fun(bool,bool)) ((#<:fun(num,fun(num,bool)) a:num) n:num)) ((#miller_rabin_pseudoprime:fun(num,fun(num,bool)) a:num) n:num))) a:num))))))) ((#DIV:fun(num,fun(num,num)) n:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = miller_rabin_pseudoprime miller_rabin_composite mobius real_multiplicative tau sigma multiplicative primefact order phi squarefree inverse_mod index ITER binom int_prime superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 279
      #|
    ),
  )
}
