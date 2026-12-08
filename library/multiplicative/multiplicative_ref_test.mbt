// Load-fidelity test for Library/multiplicative.ml: replays tools/ocaml_ref/Library_multiplicative_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Library/multiplicative matches Library/multiplicative.ml" {
  @testkit.force_prove("Library/multiplicative")
  @multiplicative.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("multiplicative", () => sthm(@multiplicative.thm("multiplicative")))
  log.attempt("MULTIPLICATIVE_1", () => sthm(@multiplicative.thm("MULTIPLICATIVE_1")))
  log.attempt("MULTIPLICATIVE", () => sthm(@multiplicative.thm("MULTIPLICATIVE")))
  log.attempt("MULTIPLICATIVE_IGNOREZERO", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_IGNOREZERO"))
  })
  log.attempt("MULTIPLICATIVE_EXPAND", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_EXPAND"))
  })
  log.attempt("MULTIPLICATIVE_CONVOLUTION", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_CONVOLUTION"))
  })
  log.attempt("MULTIPLICATIVE_CONST", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_CONST"))
  })
  log.attempt("MULTIPLICATIVE_DELTA", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_DELTA"))
  })
  log.attempt("MULTIPLICATIVE_DIVISORSUM", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_DIVISORSUM"))
  })
  log.attempt("MULTIPLICATIVE_ID", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_ID"))
  })
  log.attempt("MULTIPLICATIVE_POWERSUM", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_POWERSUM"))
  })
  log.attempt("sigma", () => sthm(@multiplicative.thm("sigma")))
  log.attempt("tau", () => sthm(@multiplicative.thm("tau")))
  log.attempt("MULTIPLICATIVE_SIGMA", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_SIGMA"))
  })
  log.attempt("MULTIPLICATIVE_TAU", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_TAU"))
  })
  log.attempt("MULTIPLICATIVE_PHI", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_PHI"))
  })
  log.attempt("MULTIPLICATIVE_GCD", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_GCD"))
  })
  log.attempt("PHI_EXPAND", () => sthm(@multiplicative.thm("PHI_EXPAND")))
  log.attempt("MULTIPLICATIVE_UNIQUE", () => {
    sthm(@multiplicative.thm("MULTIPLICATIVE_UNIQUE"))
  })
  log.attempt("PHI_DIVISORSUM", () => sthm(@multiplicative.thm("PHI_DIVISORSUM")))
  log.attempt("real_multiplicative", () => {
    sthm(@multiplicative.thm("real_multiplicative"))
  })
  log.attempt("REAL_MULTIPLICATIVE", () => {
    sthm(@multiplicative.thm("REAL_MULTIPLICATIVE"))
  })
  log.attempt("REAL_MULTIPLICATIVE_CONST", () => {
    sthm(@multiplicative.thm("REAL_MULTIPLICATIVE_CONST"))
  })
  log.attempt("REAL_MULTIPLICATIVE_DELTA", () => {
    sthm(@multiplicative.thm("REAL_MULTIPLICATIVE_DELTA"))
  })
  log.attempt("REAL_MULTIPLICATIVE_IGNOREZERO", () => {
    sthm(@multiplicative.thm("REAL_MULTIPLICATIVE_IGNOREZERO"))
  })
  log.attempt("REAL_MULTIPLICATIVE_CONVOLUTION", () => {
    sthm(@multiplicative.thm("REAL_MULTIPLICATIVE_CONVOLUTION"))
  })
  log.attempt("REAL_MULTIPLICATIVE_DIVISORSUM", () => {
    sthm(@multiplicative.thm("REAL_MULTIPLICATIVE_DIVISORSUM"))
  })
  log.attempt("mobius", () => sthm(@multiplicative.thm("mobius")))
  log.attempt("MOBIUS_ALT", () => sthm(@multiplicative.thm("MOBIUS_ALT")))
  log.attempt("MOBIUS_0", () => sthm(@multiplicative.thm("MOBIUS_0")))
  log.attempt("MOBIUS_1", () => sthm(@multiplicative.thm("MOBIUS_1")))
  log.attempt("REAL_ABS_MOBIUS", () => sthm(@multiplicative.thm("REAL_ABS_MOBIUS")))
  log.attempt("MOBIUS_MULT", () => sthm(@multiplicative.thm("MOBIUS_MULT")))
  log.attempt("REAL_MULTIPLICATIVE_MOBIUS", () => {
    sthm(@multiplicative.thm("REAL_MULTIPLICATIVE_MOBIUS"))
  })
  log.attempt("MOBIUS_PRIME", () => sthm(@multiplicative.thm("MOBIUS_PRIME")))
  log.attempt("MOBIUS_PRIMEPOW", () => sthm(@multiplicative.thm("MOBIUS_PRIMEPOW")))
  log.attempt("DIVISORSUM_MOBIUS", () => {
    sthm(@multiplicative.thm("DIVISORSUM_MOBIUS"))
  })
  log.attempt("MOBIUS_INVERSION", () => sthm(@multiplicative.thm("MOBIUS_INVERSION")))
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
      #|multiplicative =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). ((#=:fun(bool,fun(bool,bool)) (#multiplicative:fun(fun(num,num),bool) f:fun(num,num))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num))) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num))) ((#*:fun(num,fun(num,num)) (f:fun(num,num) m:num)) (f:fun(num,num) n:num))))))))))))
      #|MULTIPLICATIVE_1 =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). ((#==>:fun(bool,fun(bool,bool)) (#multiplicative:fun(fun(num,num),bool) f:fun(num,num))) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|MULTIPLICATIVE =  |- ((#=:fun(bool,fun(bool,bool)) (#multiplicative:fun(fun(num,num),bool) f:fun(num,num))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num))))) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) ((#*:fun(num,fun(num,num)) m:num) n:num))) ((#*:fun(num,fun(num,num)) (f:fun(num,num) m:num)) (f:fun(num,num) n:num))))))))))
      #|MULTIPLICATIVE_IGNOREZERO =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(fun(num,num),bool),bool) (\g:fun(num,num). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(num,fun(num,bool)) (g:fun(num,num) n:num)) (f:fun(num,num) n:num)))))) (#multiplicative:fun(fun(num,num),bool) f:fun(num,num)))) (#multiplicative:fun(fun(num,num),bool) g:fun(num,num)))))))
      #|MULTIPLICATIVE_EXPAND =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#multiplicative:fun(fun(num,num),bool) f:fun(num,num))) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))))) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) n:num)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%1:num. (#?:fun(fun(num,bool),bool) (\p:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%1:num) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) p:num)))))) (\p:num. (f:fun(num,num) ((#EXP:fun(num,fun(num,num)) p:num) ((#index:fun(num,fun(num,num)) p:num) n:num)))))))))))
      #|MULTIPLICATIVE_CONVOLUTION =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(fun(num,num),bool),bool) (\g:fun(num,num). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#multiplicative:fun(fun(num,num),bool) f:fun(num,num))) (#multiplicative:fun(fun(num,num),bool) g:fun(num,num)))) (#multiplicative:fun(fun(num,num),bool) (\n:num. ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%2:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%2:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) (\d:num. ((#*:fun(num,fun(num,num)) (f:fun(num,num) d:num)) (g:fun(num,num) ((#DIV:fun(num,fun(num,num)) n:num) d:num))))))))))))
      #|MULTIPLICATIVE_CONST =  |- (#forall:fun(fun(num,bool),bool) (\c:num. ((#=:fun(bool,fun(bool,bool)) (#multiplicative:fun(fun(num,num),bool) (\n:num. c:num))) ((#=:fun(num,fun(num,bool)) c:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|MULTIPLICATIVE_DELTA =  |- (#multiplicative:fun(fun(num,num),bool) (\n:num. (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num))))
      #|MULTIPLICATIVE_DIVISORSUM =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). ((#==>:fun(bool,fun(bool,bool)) (#multiplicative:fun(fun(num,num),bool) f:fun(num,num))) (#multiplicative:fun(fun(num,num),bool) (\n:num. ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%3:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%3:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) f:fun(num,num)))))))
      #|MULTIPLICATIVE_ID =  |- (#multiplicative:fun(fun(num,num),bool) (\n:num. n:num))
      #|MULTIPLICATIVE_POWERSUM =  |- (#forall:fun(fun(num,bool),bool) (\k:num. (#multiplicative:fun(fun(num,num),bool) (\n:num. ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%4:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%4:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) (\d:num. ((#EXP:fun(num,fun(num,num)) d:num) k:num)))))))
      #|sigma =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#sigma:fun(num,num) n:num)) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%5:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%5:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) (\i:num. i:num))))))
      #|tau =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#tau:fun(num,num) n:num)) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num)) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%6:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%6:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num))))))))))
      #|MULTIPLICATIVE_SIGMA =  |- (#multiplicative:fun(fun(num,num),bool) #sigma:fun(num,num))
      #|MULTIPLICATIVE_TAU =  |- (#multiplicative:fun(fun(num,num),bool) #tau:fun(num,num))
      #|MULTIPLICATIVE_PHI =  |- (#multiplicative:fun(fun(num,num),bool) #phi:fun(num,num))
      #|MULTIPLICATIVE_GCD =  |- (#forall:fun(fun(num,bool),bool) (\n:num. (#multiplicative:fun(fun(num,num),bool) (\m:num. (#num_gcd:fun(prod(num,num),num) ((#,:fun(num,fun(num,prod(num,num))) n:num) m:num))))))
      #|PHI_EXPAND =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(num,fun(num,bool)) (#phi:fun(num,num) n:num)) (((#COND:fun(bool,fun(num,fun(num,num))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num))) (#NUMERAL:fun(num,num) #_0:num)) ((#nproduct:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%7:num. (#?:fun(fun(num,bool),bool) (\p:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%7:num) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) p:num)))))) (\p:num. ((#*:fun(num,fun(num,num)) ((#EXP:fun(num,fun(num,num)) p:num) ((#-:fun(num,fun(num,num)) ((#index:fun(num,fun(num,num)) p:num) n:num)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) ((#-:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))))
      #|MULTIPLICATIVE_UNIQUE =  |- (#forall:fun(fun(fun(num,num),bool),bool) (\f:fun(num,num). (#forall:fun(fun(fun(num,num),bool),bool) (\g:fun(num,num). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#multiplicative:fun(fun(num,num),bool) f:fun(num,num))) ((#/\:fun(bool,fun(bool,bool)) (#multiplicative:fun(fun(num,num),bool) g:fun(num,num))) (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) ((#EXP:fun(num,fun(num,num)) p:num) k:num))) (g:fun(num,num) ((#EXP:fun(num,fun(num,num)) p:num) k:num))))))))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(num,fun(num,bool)) (f:fun(num,num) n:num)) (g:fun(num,num) n:num))))))))))
      #|PHI_DIVISORSUM =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(num,fun(num,bool)) ((#nsum:fun(fun(num,bool),fun(fun(num,num),num)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%8:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%8:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) (\d:num. (#phi:fun(num,num) d:num)))) n:num))))
      #|real_multiplicative =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#=:fun(bool,fun(bool,bool)) (#real_multiplicative:fun(fun(num,real),bool) f:fun(num,real))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num))) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) ((#*:fun(num,fun(num,num)) m:num) n:num))) ((#real_mul:fun(real,fun(real,real)) (f:fun(num,real) m:num)) (f:fun(num,real) n:num))))))))))))
      #|REAL_MULTIPLICATIVE =  |- ((#=:fun(bool,fun(bool,bool)) (#real_multiplicative:fun(fun(num,real),bool) f:fun(num,real))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#forall:fun(fun(num,bool),bool) (\m:num. (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) m:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#/\:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) m:num) n:num))))) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) ((#*:fun(num,fun(num,num)) m:num) n:num))) ((#real_mul:fun(real,fun(real,real)) (f:fun(num,real) m:num)) (f:fun(num,real) n:num))))))))))
      #|REAL_MULTIPLICATIVE_CONST =  |- (#forall:fun(fun(real,bool),bool) (\c:real. ((#=:fun(bool,fun(bool,bool)) (#real_multiplicative:fun(fun(num,real),bool) (\n:num. c:real))) ((#=:fun(real,fun(real,bool)) c:real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))))))
      #|REAL_MULTIPLICATIVE_DELTA =  |- (#real_multiplicative:fun(fun(num,real),bool) (\n:num. (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))
      #|REAL_MULTIPLICATIVE_IGNOREZERO =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) (#~:fun(bool,bool) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) #_0:num)))) ((#=:fun(real,fun(real,bool)) (g:fun(num,real) n:num)) (f:fun(num,real) n:num)))))) (#real_multiplicative:fun(fun(num,real),bool) f:fun(num,real)))) (#real_multiplicative:fun(fun(num,real),bool) g:fun(num,real)))))))
      #|REAL_MULTIPLICATIVE_CONVOLUTION =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#real_multiplicative:fun(fun(num,real),bool) f:fun(num,real))) (#real_multiplicative:fun(fun(num,real),bool) g:fun(num,real)))) (#real_multiplicative:fun(fun(num,real),bool) (\n:num. ((#sum:fun(fun(num,bool),fun(fun(num,real),real)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%9:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%9:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) (\d:num. ((#real_mul:fun(real,fun(real,real)) (f:fun(num,real) d:num)) (g:fun(num,real) ((#DIV:fun(num,fun(num,num)) n:num) d:num))))))))))))
      #|REAL_MULTIPLICATIVE_DIVISORSUM =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) (#real_multiplicative:fun(fun(num,real),bool) f:fun(num,real))) (#real_multiplicative:fun(fun(num,real),bool) (\n:num. ((#sum:fun(fun(num,bool),fun(fun(num,real),real)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%10:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%10:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) f:fun(num,real)))))))
      #|mobius =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#mobius:fun(num,real) n:num)) (((#COND:fun(bool,fun(real,fun(real,real))) (#squarefree:fun(num,bool) n:num)) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%11:num. (#?:fun(fun(num,bool),bool) (\p:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%11:num) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) p:num)))))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))
      #|MOBIUS_ALT =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#=:fun(real,fun(real,bool)) (#mobius:fun(num,real) n:num)) (((#COND:fun(bool,fun(real,fun(real,real))) (#?:fun(fun(num,bool),bool) (\p:num. ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) ((#EXP:fun(num,fun(num,num)) p:num) (#NUMERAL:fun(num,num) (#BIT0:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) n:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) ((#real_pow:fun(real,fun(num,real)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#CARD:fun(fun(num,bool),num) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%12:num. (#?:fun(fun(num,bool),bool) (\p:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%12:num) ((#/\:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#num_divides:fun(num,fun(num,bool)) p:num) n:num))) p:num)))))))))))
      #|MOBIUS_0 =  |- ((#=:fun(real,fun(real,bool)) (#mobius:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))
      #|MOBIUS_1 =  |- ((#=:fun(real,fun(real,bool)) (#mobius:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))
      #|REAL_ABS_MOBIUS =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#real_le:fun(real,fun(real,bool)) (#real_abs:fun(real,real) (#mobius:fun(num,real) n:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))
      #|MOBIUS_MULT =  |- (#forall:fun(fun(num,bool),bool) (\a:num. (#forall:fun(fun(num,bool),bool) (\b:num. ((#==>:fun(bool,fun(bool,bool)) (#num_coprime:fun(prod(num,num),bool) ((#,:fun(num,fun(num,prod(num,num))) a:num) b:num))) ((#=:fun(real,fun(real,bool)) (#mobius:fun(num,real) ((#*:fun(num,fun(num,num)) a:num) b:num))) ((#real_mul:fun(real,fun(real,real)) (#mobius:fun(num,real) a:num)) (#mobius:fun(num,real) b:num))))))))
      #|REAL_MULTIPLICATIVE_MOBIUS =  |- (#real_multiplicative:fun(fun(num,real),bool) #mobius:fun(num,real))
      #|MOBIUS_PRIME =  |- (#forall:fun(fun(num,bool),bool) (\p:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#=:fun(real,fun(real,bool)) (#mobius:fun(num,real) p:num)) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))))))
      #|MOBIUS_PRIMEPOW =  |- (#forall:fun(fun(num,bool),bool) (\p:num. (#forall:fun(fun(num,bool),bool) (\k:num. ((#==>:fun(bool,fun(bool,bool)) (#prime:fun(num,bool) p:num)) ((#=:fun(real,fun(real,bool)) (#mobius:fun(num,real) ((#EXP:fun(num,fun(num,num)) p:num) k:num))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) k:num) (#NUMERAL:fun(num,num) #_0:num))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) k:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_neg:fun(real,real) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num))))))))))
      #|DIVISORSUM_MOBIUS =  |- (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) ((#=:fun(real,fun(real,bool)) ((#sum:fun(fun(num,bool),fun(fun(num,real),real)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%13:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%13:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) (\d:num. (#mobius:fun(num,real) d:num)))) (((#COND:fun(bool,fun(real,fun(real,real))) ((#=:fun(num,fun(num,bool)) n:num) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num)))) (#real_of_num:fun(num,real) (#NUMERAL:fun(num,num) #_0:num)))))))
      #|MOBIUS_INVERSION =  |- (#forall:fun(fun(fun(num,real),bool),bool) (\f:fun(num,real). (#forall:fun(fun(fun(num,real),bool),bool) (\g:fun(num,real). ((#==>:fun(bool,fun(bool,bool)) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) ((#=:fun(real,fun(real,bool)) (g:fun(num,real) n:num)) ((#sum:fun(fun(num,bool),fun(fun(num,real),real)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%14:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%14:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) f:fun(num,real))))))) (#forall:fun(fun(num,bool),bool) (\n:num. ((#==>:fun(bool,fun(bool,bool)) ((#<=:fun(num,fun(num,bool)) (#NUMERAL:fun(num,num) (#BIT1:fun(num,num) #_0:num))) n:num)) ((#=:fun(real,fun(real,bool)) (f:fun(num,real) n:num)) ((#sum:fun(fun(num,bool),fun(fun(num,real),real)) (#GSPEC:fun(fun(num,bool),fun(num,bool)) (\GEN%PVAR%15:num. (#?:fun(fun(num,bool),bool) (\d:num. (((#SETSPEC:fun(num,fun(bool,fun(num,bool))) GEN%PVAR%15:num) ((#num_divides:fun(num,fun(num,bool)) d:num) n:num)) d:num)))))) (\d:num. ((#real_mul:fun(real,fun(real,real)) (#mobius:fun(num,real) d:num)) (g:fun(num,real) ((#DIV:fun(num,fun(num,num)) n:num) d:num))))))))))))))
      #|types = tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = mobius real_multiplicative tau sigma multiplicative primefact order phi squarefree inverse_mod ITER index superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 275
      #|
    ),
  )
}
