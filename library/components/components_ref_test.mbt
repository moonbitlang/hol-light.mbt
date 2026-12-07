// Load-fidelity test for Library/components.ml: replays tools/ocaml_ref/Library_components_ref.ml
// (keep in sync; refresh with tools/ocaml_ref/refresh_ref.py).

///|
using @testkit {sthm}

///|
test "Library/components matches Library/components.ml" {
  @testkit.force_prove("Library/components")
  @components.load()
  let log = @testkit.Log::new()
  log.capture_reports()
  log.capture_stdout()
  // BEGIN generated theorem list
  log.attempt("component_tybij", () => sthm(@components.thm("component_tybij")))
  log.attempt("COMPONENT_INJ", () => sthm(@components.thm("COMPONENT_INJ")))
  log.attempt("FORALL_COMPONENT", () => sthm(@components.thm("FORALL_COMPONENT")))
  log.attempt("EXISTS_COMPONENT", () => sthm(@components.thm("EXISTS_COMPONENT")))
  log.attempt("read_def", () => sthm(@components.thm("read_def")))
  log.attempt("write_def", () => sthm(@components.thm("write_def")))
  log.attempt("read", () => sthm(@components.thm("read")))
  log.attempt("write", () => sthm(@components.thm("write")))
  log.attempt("COMPONENT_EQ", () => sthm(@components.thm("COMPONENT_EQ")))
  log.attempt("entirety", () => sthm(@components.thm("entirety")))
  log.attempt("READ_ENTIRETY", () => sthm(@components.thm("READ_ENTIRETY")))
  log.attempt("WRITE_ENTIRETY", () => sthm(@components.thm("WRITE_ENTIRETY")))
  log.attempt("READ_WRITE_ENTIRETY", () => {
    sthm(@components.thm("READ_WRITE_ENTIRETY"))
  })
  log.attempt("component_compose", () => sthm(@components.thm("component_compose")))
  log.attempt("COMPONENT_COMPOSE_ASSOC", () => {
    sthm(@components.thm("COMPONENT_COMPOSE_ASSOC"))
  })
  log.attempt("READ_COMPONENT_COMPOSE", () => {
    sthm(@components.thm("READ_COMPONENT_COMPOSE"))
  })
  log.attempt("WRITE_COMPONENT_COMPOSE", () => {
    sthm(@components.thm("WRITE_COMPONENT_COMPOSE"))
  })
  log.attempt("COMPOSE_ENTIRETY", () => sthm(@components.thm("COMPOSE_ENTIRETY")))
  log.attempt("READ_WRITE_COMPONENT_COMPOSE", () => {
    sthm(@components.thm("READ_WRITE_COMPONENT_COMPOSE"))
  })
  log.attempt("read_over_write", () => sthm(@components.thm("read_over_write")))
  log.attempt("write_over_write", () => sthm(@components.thm("write_over_write")))
  log.attempt("write_over_read", () => sthm(@components.thm("write_over_read")))
  log.attempt("weak_read_over_write", () => {
    sthm(@components.thm("weak_read_over_write"))
  })
  log.attempt("valid_component", () => sthm(@components.thm("valid_component")))
  log.attempt("VALID_COMPONENT_COMPOSE", () => {
    sthm(@components.thm("VALID_COMPONENT_COMPOSE"))
  })
  log.attempt("VALID_COMPONENT_ENTIRETY", () => {
    sthm(@components.thm("VALID_COMPONENT_ENTIRETY"))
  })
  log.attempt("weakly_valid_component", () => {
    sthm(@components.thm("weakly_valid_component"))
  })
  log.attempt("VALID_IMP_WEAKLY_VALID_COMPONENT", () => {
    sthm(@components.thm("VALID_IMP_WEAKLY_VALID_COMPONENT"))
  })
  log.attempt("WEAKLY_VALID_COMPONENT_ENTIRETY", () => {
    sthm(@components.thm("WEAKLY_VALID_COMPONENT_ENTIRETY"))
  })
  log.attempt("strongly_valid_component", () => {
    sthm(@components.thm("strongly_valid_component"))
  })
  log.attempt("STRONGLY_VALID_IMP_VALID_COMPONENT", () => {
    sthm(@components.thm("STRONGLY_VALID_IMP_VALID_COMPONENT"))
  })
  log.attempt("STRONGLY_VALID_COMPONENT_COMPOSE", () => {
    sthm(@components.thm("STRONGLY_VALID_COMPONENT_COMPOSE"))
  })
  log.attempt("STRONGLY_VALID_COMPONENT_ENTIRETY", () => {
    sthm(@components.thm("STRONGLY_VALID_COMPONENT_ENTIRETY"))
  })
  log.attempt("extensionally_valid_component", () => {
    sthm(@components.thm("extensionally_valid_component"))
  })
  log.attempt("STRONGLY_VALID_IMP_EXTENSIONALLY_VALID_COMPONENT", () => {
    sthm(@components.thm("STRONGLY_VALID_IMP_EXTENSIONALLY_VALID_COMPONENT"))
  })
  log.attempt("EXTENSIONALLY_VALID_COMPONENT_ENTIRETY", () => {
    sthm(@components.thm("EXTENSIONALLY_VALID_COMPONENT_ENTIRETY"))
  })
  log.attempt("orthogonal_components", () => {
    sthm(@components.thm("orthogonal_components"))
  })
  log.attempt("ORTHOGONAL_COMPONENTS_SYM", () => {
    sthm(@components.thm("ORTHOGONAL_COMPONENTS_SYM"))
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
      #|component_tybij =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(component('S,'V),bool),bool) (\a:component('S,'V). ((#=:fun(component('S,'V),fun(component('S,'V),bool)) (#component:fun(prod(fun('S,'V),fun('V,fun('S,'S))),component('S,'V)) (#dest_component:fun(component('S,'V),prod(fun('S,'V),fun('V,fun('S,'S)))) a:component('S,'V)))) a:component('S,'V))))) (#forall:fun(fun(prod(fun('S,'V),fun('V,fun('S,'S))),bool),bool) (\r:prod(fun('S,'V),fun('V,fun('S,'S))). ((#=:fun(prod(fun('S,'V),fun('V,fun('S,'S))),fun(prod(fun('S,'V),fun('V,fun('S,'S))),bool)) (#dest_component:fun(component('S,'V),prod(fun('S,'V),fun('V,fun('S,'S)))) (#component:fun(prod(fun('S,'V),fun('V,fun('S,'S))),component('S,'V)) r:prod(fun('S,'V),fun('V,fun('S,'S)))))) r:prod(fun('S,'V),fun('V,fun('S,'S)))))))
      #|COMPONENT_INJ =  |- (#forall:fun(fun(prod(fun('?1,'?2),fun('?2,fun('?1,'?1))),bool),bool) (\rw:prod(fun('?1,'?2),fun('?2,fun('?1,'?1))). (#forall:fun(fun(prod(fun('?1,'?2),fun('?2,fun('?1,'?1))),bool),bool) (\rw':prod(fun('?1,'?2),fun('?2,fun('?1,'?1))). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(component('?1,'?2),fun(component('?1,'?2),bool)) (#component:fun(prod(fun('?1,'?2),fun('?2,fun('?1,'?1))),component('?1,'?2)) rw:prod(fun('?1,'?2),fun('?2,fun('?1,'?1))))) (#component:fun(prod(fun('?1,'?2),fun('?2,fun('?1,'?1))),component('?1,'?2)) rw':prod(fun('?1,'?2),fun('?2,fun('?1,'?1)))))) ((#=:fun(prod(fun('?1,'?2),fun('?2,fun('?1,'?1))),fun(prod(fun('?1,'?2),fun('?2,fun('?1,'?1))),bool)) rw:prod(fun('?1,'?2),fun('?2,fun('?1,'?1)))) rw':prod(fun('?1,'?2),fun('?2,fun('?1,'?1)))))))))
      #|FORALL_COMPONENT =  |- ((#=:fun(bool,fun(bool,bool)) (#forall:fun(fun(component('S,'V),bool),bool) (\c:component('S,'V). (P:fun(component('S,'V),bool) c:component('S,'V))))) (#forall:fun(fun(fun('S,'V),bool),bool) (\r:fun('S,'V). (#forall:fun(fun(fun('V,fun('S,'S)),bool),bool) (\w:fun('V,fun('S,'S)). (P:fun(component('S,'V),bool) (#component:fun(prod(fun('S,'V),fun('V,fun('S,'S))),component('S,'V)) ((#,:fun(fun('S,'V),fun(fun('V,fun('S,'S)),prod(fun('S,'V),fun('V,fun('S,'S))))) r:fun('S,'V)) w:fun('V,fun('S,'S))))))))))
      #|EXISTS_COMPONENT =  |- ((#=:fun(bool,fun(bool,bool)) (#?:fun(fun(component('S,'V),bool),bool) (\c:component('S,'V). (P:fun(component('S,'V),bool) c:component('S,'V))))) (#?:fun(fun(fun('S,'V),bool),bool) (\r:fun('S,'V). (#?:fun(fun(fun('V,fun('S,'S)),bool),bool) (\w:fun('V,fun('S,'S)). (P:fun(component('S,'V),bool) (#component:fun(prod(fun('S,'V),fun('V,fun('S,'S))),component('S,'V)) ((#,:fun(fun('S,'V),fun(fun('V,fun('S,'S)),prod(fun('S,'V),fun('V,fun('S,'S))))) r:fun('S,'V)) w:fun('V,fun('S,'S))))))))))
      #|read_def =  |- (#forall:fun(fun(component('S,'V),bool),bool) (\c:component('S,'V). ((#=:fun(fun('S,'V),fun(fun('S,'V),bool)) (#read:fun(component('S,'V),fun('S,'V)) c:component('S,'V))) (#FST:fun(prod(fun('S,'V),fun('V,fun('S,'S))),fun('S,'V)) (#dest_component:fun(component('S,'V),prod(fun('S,'V),fun('V,fun('S,'S)))) c:component('S,'V))))))
      #|write_def =  |- (#forall:fun(fun(component('S,'V),bool),bool) (\c:component('S,'V). ((#=:fun(fun('V,fun('S,'S)),fun(fun('V,fun('S,'S)),bool)) (#write:fun(component('S,'V),fun('V,fun('S,'S))) c:component('S,'V))) (#SND:fun(prod(fun('S,'V),fun('V,fun('S,'S))),fun('V,fun('S,'S))) (#dest_component:fun(component('S,'V),prod(fun('S,'V),fun('V,fun('S,'S)))) c:component('S,'V))))))
      #|read =  |- (#forall:fun(fun(fun('S,'V),bool),bool) (\r:fun('S,'V). (#forall:fun(fun(fun('V,fun('S,'S)),bool),bool) (\w:fun('V,fun('S,'S)). ((#=:fun(fun('S,'V),fun(fun('S,'V),bool)) (#read:fun(component('S,'V),fun('S,'V)) (#component:fun(prod(fun('S,'V),fun('V,fun('S,'S))),component('S,'V)) ((#,:fun(fun('S,'V),fun(fun('V,fun('S,'S)),prod(fun('S,'V),fun('V,fun('S,'S))))) r:fun('S,'V)) w:fun('V,fun('S,'S)))))) r:fun('S,'V))))))
      #|write =  |- (#forall:fun(fun(fun('S,'V),bool),bool) (\r:fun('S,'V). (#forall:fun(fun(fun('V,fun('S,'S)),bool),bool) (\w:fun('V,fun('S,'S)). ((#=:fun(fun('V,fun('S,'S)),fun(fun('V,fun('S,'S)),bool)) (#write:fun(component('S,'V),fun('V,fun('S,'S))) (#component:fun(prod(fun('S,'V),fun('V,fun('S,'S))),component('S,'V)) ((#,:fun(fun('S,'V),fun(fun('V,fun('S,'S)),prod(fun('S,'V),fun('V,fun('S,'S))))) r:fun('S,'V)) w:fun('V,fun('S,'S)))))) w:fun('V,fun('S,'S)))))))
      #|COMPONENT_EQ =  |- (#forall:fun(fun(component('?3,'?4),bool),bool) (\c1:component('?3,'?4). (#forall:fun(fun(component('?3,'?4),bool),bool) (\c2:component('?3,'?4). ((#=:fun(bool,fun(bool,bool)) ((#=:fun(component('?3,'?4),fun(component('?3,'?4),bool)) c1:component('?3,'?4)) c2:component('?3,'?4))) ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('?3,'?4),fun(fun('?3,'?4),bool)) (#read:fun(component('?3,'?4),fun('?3,'?4)) c1:component('?3,'?4))) (#read:fun(component('?3,'?4),fun('?3,'?4)) c2:component('?3,'?4)))) ((#=:fun(fun('?4,fun('?3,'?3)),fun(fun('?4,fun('?3,'?3)),bool)) (#write:fun(component('?3,'?4),fun('?4,fun('?3,'?3))) c1:component('?3,'?4))) (#write:fun(component('?3,'?4),fun('?4,fun('?3,'?3))) c2:component('?3,'?4)))))))))
      #|entirety =  |- ((#=:fun(component('S,'S),fun(component('S,'S),bool)) #entirety:component('S,'S)) (#component:fun(prod(fun('S,'S),fun('S,fun('S,'S))),component('S,'S)) ((#,:fun(fun('S,'S),fun(fun('S,fun('S,'S)),prod(fun('S,'S),fun('S,fun('S,'S))))) (\s:'S. s:'S)) (\x:'S. (\s:'S. x:'S)))))
      #|READ_ENTIRETY =  |- ((#/\:fun(bool,fun(bool,bool)) ((#=:fun(fun('?5,'?5),fun(fun('?5,'?5),bool)) (#read:fun(component('?5,'?5),fun('?5,'?5)) #entirety:component('?5,'?5))) #I:fun('?5,'?5))) (#forall:fun(fun('?6,bool),bool) (\s:'?6. ((#=:fun('?6,fun('?6,bool)) ((#read:fun(component('?6,'?6),fun('?6,'?6)) #entirety:component('?6,'?6)) s:'?6)) s:'?6))))
      #|WRITE_ENTIRETY =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?7,bool),bool) (\y:'?7. ((#=:fun(fun('?7,'?7),fun(fun('?7,'?7),bool)) ((#write:fun(component('?7,'?7),fun('?7,fun('?7,'?7))) #entirety:component('?7,'?7)) y:'?7)) (\s:'?7. y:'?7))))) (#forall:fun(fun('?8,bool),bool) (\s:'?8. (#forall:fun(fun('?8,bool),bool) (\y:'?8. ((#=:fun('?8,fun('?8,bool)) (((#write:fun(component('?8,'?8),fun('?8,fun('?8,'?8))) #entirety:component('?8,'?8)) y:'?8) s:'?8)) y:'?8))))))
      #|READ_WRITE_ENTIRETY =  |- (#forall:fun(fun('?9,bool),bool) (\y:'?9. (#forall:fun(fun('?9,bool),bool) (\s:'?9. ((#=:fun('?9,fun('?9,bool)) ((#read:fun(component('?9,'?9),fun('?9,'?9)) #entirety:component('?9,'?9)) (((#write:fun(component('?9,'?9),fun('?9,fun('?9,'?9))) #entirety:component('?9,'?9)) y:'?9) s:'?9))) y:'?9)))))
      #|component_compose =  |- (#forall:fun(fun(component('T,'U),bool),bool) (\c2:component('T,'U). (#forall:fun(fun(component('S,'T),bool),bool) (\c1:component('S,'T). ((#=:fun(component('S,'U),fun(component('S,'U),bool)) ((#:>:fun(component('S,'T),fun(component('T,'U),component('S,'U))) c1:component('S,'T)) c2:component('T,'U))) (#component:fun(prod(fun('S,'U),fun('U,fun('S,'S))),component('S,'U)) ((#,:fun(fun('S,'U),fun(fun('U,fun('S,'S)),prod(fun('S,'U),fun('U,fun('S,'S))))) ((#o:fun(fun('T,'U),fun(fun('S,'T),fun('S,'U))) (#read:fun(component('T,'U),fun('T,'U)) c2:component('T,'U))) (#read:fun(component('S,'T),fun('S,'T)) c1:component('S,'T)))) (\v:'U. (\s:'S. (((#write:fun(component('S,'T),fun('T,fun('S,'S))) c1:component('S,'T)) (((#write:fun(component('T,'U),fun('U,fun('T,'T))) c2:component('T,'U)) v:'U) ((#read:fun(component('S,'T),fun('S,'T)) c1:component('S,'T)) s:'S))) s:'S))))))))))
      #|COMPONENT_COMPOSE_ASSOC =  |- (#forall:fun(fun(component('?10,'?11),bool),bool) (\sc1:component('?10,'?11). (#forall:fun(fun(component('?11,'?12),bool),bool) (\sc2:component('?11,'?12). (#forall:fun(fun(component('?12,'?13),bool),bool) (\sc3:component('?12,'?13). ((#=:fun(component('?10,'?13),fun(component('?10,'?13),bool)) ((#:>:fun(component('?10,'?11),fun(component('?11,'?13),component('?10,'?13))) sc1:component('?10,'?11)) ((#:>:fun(component('?11,'?12),fun(component('?12,'?13),component('?11,'?13))) sc2:component('?11,'?12)) sc3:component('?12,'?13)))) ((#:>:fun(component('?10,'?12),fun(component('?12,'?13),component('?10,'?13))) ((#:>:fun(component('?10,'?11),fun(component('?11,'?12),component('?10,'?12))) sc1:component('?10,'?11)) sc2:component('?11,'?12))) sc3:component('?12,'?13)))))))))
      #|READ_COMPONENT_COMPOSE =  |- (#forall:fun(fun(component('?14,'?15),bool),bool) (\sc1:component('?14,'?15). (#forall:fun(fun(component('?15,'?16),bool),bool) (\sc2:component('?15,'?16). (#forall:fun(fun('?14,bool),bool) (\s:'?14. ((#=:fun('?16,fun('?16,bool)) ((#read:fun(component('?14,'?16),fun('?14,'?16)) ((#:>:fun(component('?14,'?15),fun(component('?15,'?16),component('?14,'?16))) sc1:component('?14,'?15)) sc2:component('?15,'?16))) s:'?14)) ((#read:fun(component('?15,'?16),fun('?15,'?16)) sc2:component('?15,'?16)) ((#read:fun(component('?14,'?15),fun('?14,'?15)) sc1:component('?14,'?15)) s:'?14)))))))))
      #|WRITE_COMPONENT_COMPOSE =  |- (#forall:fun(fun(component('?17,'?18),bool),bool) (\sc1:component('?17,'?18). (#forall:fun(fun(component('?18,'?19),bool),bool) (\sc2:component('?18,'?19). (#forall:fun(fun('?17,bool),bool) (\s:'?17. (#forall:fun(fun('?19,bool),bool) (\x:'?19. ((#=:fun('?17,fun('?17,bool)) (((#write:fun(component('?17,'?19),fun('?19,fun('?17,'?17))) ((#:>:fun(component('?17,'?18),fun(component('?18,'?19),component('?17,'?19))) sc1:component('?17,'?18)) sc2:component('?18,'?19))) x:'?19) s:'?17)) (((#write:fun(component('?17,'?18),fun('?18,fun('?17,'?17))) sc1:component('?17,'?18)) (((#write:fun(component('?18,'?19),fun('?19,fun('?18,'?18))) sc2:component('?18,'?19)) x:'?19) ((#read:fun(component('?17,'?18),fun('?17,'?18)) sc1:component('?17,'?18)) s:'?17))) s:'?17))))))))))
      #|COMPOSE_ENTIRETY =  |- ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun(component('?20,'?21),bool),bool) (\c:component('?20,'?21). ((#=:fun(component('?20,'?21),fun(component('?20,'?21),bool)) ((#:>:fun(component('?20,'?21),fun(component('?21,'?21),component('?20,'?21))) c:component('?20,'?21)) #entirety:component('?21,'?21))) c:component('?20,'?21))))) (#forall:fun(fun(component('?22,'?23),bool),bool) (\c:component('?22,'?23). ((#=:fun(component('?22,'?23),fun(component('?22,'?23),bool)) ((#:>:fun(component('?22,'?22),fun(component('?22,'?23),component('?22,'?23))) #entirety:component('?22,'?22)) c:component('?22,'?23))) c:component('?22,'?23)))))
      #|READ_WRITE_COMPONENT_COMPOSE =  |- (#forall:fun(fun(component('?24,'?25),bool),bool) (\sc1:component('?24,'?25). (#forall:fun(fun(component('?25,'?26),bool),bool) (\sc2:component('?25,'?26). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?25,bool),bool) (\y:'?25. (#forall:fun(fun('?24,bool),bool) (\s:'?24. ((#=:fun('?25,fun('?25,bool)) ((#read:fun(component('?24,'?25),fun('?24,'?25)) sc1:component('?24,'?25)) (((#write:fun(component('?24,'?25),fun('?25,fun('?24,'?24))) sc1:component('?24,'?25)) y:'?25) s:'?24))) y:'?25)))))) (#forall:fun(fun('?26,bool),bool) (\y:'?26. (#forall:fun(fun('?25,bool),bool) (\s:'?25. ((#=:fun('?26,fun('?26,bool)) ((#read:fun(component('?25,'?26),fun('?25,'?26)) sc2:component('?25,'?26)) (((#write:fun(component('?25,'?26),fun('?26,fun('?25,'?25))) sc2:component('?25,'?26)) y:'?26) s:'?25))) y:'?26))))))) (#forall:fun(fun('?26,bool),bool) (\y:'?26. (#forall:fun(fun('?24,bool),bool) (\s:'?24. ((#=:fun('?26,fun('?26,bool)) ((#read:fun(component('?24,'?26),fun('?24,'?26)) ((#:>:fun(component('?24,'?25),fun(component('?25,'?26),component('?24,'?26))) sc1:component('?24,'?25)) sc2:component('?25,'?26))) (((#write:fun(component('?24,'?26),fun('?26,fun('?24,'?24))) ((#:>:fun(component('?24,'?25),fun(component('?25,'?26),component('?24,'?26))) sc1:component('?24,'?25)) sc2:component('?25,'?26))) y:'?26) s:'?24))) y:'?26))))))))))
      #|read_over_write =  |- (#forall:fun(fun(component('S,'A),bool),bool) (\c:component('S,'A). ((#=:fun(bool,fun(bool,bool)) (#read_over_write:fun(component('S,'A),bool) c:component('S,'A))) (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('S,bool),bool) (\s:'S. ((#=:fun('A,fun('A,bool)) ((#read:fun(component('S,'A),fun('S,'A)) c:component('S,'A)) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) y:'A) s:'S))) y:'A))))))))
      #|write_over_write =  |- (#forall:fun(fun(component('S,'A),bool),bool) (\c:component('S,'A). ((#=:fun(bool,fun(bool,bool)) (#write_over_write:fun(component('S,'A),bool) c:component('S,'A))) (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('A,bool),bool) (\z:'A. (#forall:fun(fun('S,bool),bool) (\s:'S. ((#=:fun('S,fun('S,bool)) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) z:'A) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) y:'A) s:'S))) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) z:'A) s:'S)))))))))))
      #|write_over_read =  |- (#forall:fun(fun(component('S,'A),bool),bool) (\c:component('S,'A). ((#=:fun(bool,fun(bool,bool)) (#write_over_read:fun(component('S,'A),bool) c:component('S,'A))) (#forall:fun(fun('S,bool),bool) (\s:'S. ((#=:fun('S,fun('S,bool)) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) ((#read:fun(component('S,'A),fun('S,'A)) c:component('S,'A)) s:'S)) s:'S)) s:'S))))))
      #|weak_read_over_write =  |- (#forall:fun(fun(component('S,'A),bool),bool) (\c:component('S,'A). ((#=:fun(bool,fun(bool,bool)) (#weak_read_over_write:fun(component('S,'A),bool) c:component('S,'A))) (#?:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('S,bool),bool) (\s:'S. ((#=:fun('A,fun('A,bool)) ((#read:fun(component('S,'A),fun('S,'A)) c:component('S,'A)) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) y:'A) s:'S))) (f:fun('A,'A) y:'A)))))))))))
      #|valid_component =  |- ((#=:fun(bool,fun(bool,bool)) (#valid_component:fun(component('?27,'?28),bool) c:component('?27,'?28))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?28,bool),bool) (\y:'?28. (#forall:fun(fun('?27,bool),bool) (\s:'?27. ((#=:fun('?28,fun('?28,bool)) ((#read:fun(component('?27,'?28),fun('?27,'?28)) c:component('?27,'?28)) (((#write:fun(component('?27,'?28),fun('?28,fun('?27,'?27))) c:component('?27,'?28)) y:'?28) s:'?27))) y:'?28)))))) (#forall:fun(fun('?28,bool),bool) (\y:'?28. (#forall:fun(fun('?28,bool),bool) (\z:'?28. (#forall:fun(fun('?27,bool),bool) (\s:'?27. ((#=:fun('?27,fun('?27,bool)) (((#write:fun(component('?27,'?28),fun('?28,fun('?27,'?27))) c:component('?27,'?28)) z:'?28) (((#write:fun(component('?27,'?28),fun('?28,fun('?27,'?27))) c:component('?27,'?28)) y:'?28) s:'?27))) (((#write:fun(component('?27,'?28),fun('?28,fun('?27,'?27))) c:component('?27,'?28)) z:'?28) s:'?27))))))))))
      #|VALID_COMPONENT_COMPOSE =  |- (#forall:fun(fun(component('?29,'?30),bool),bool) (\c1:component('?29,'?30). (#forall:fun(fun(component('?30,'?31),bool),bool) (\c2:component('?30,'?31). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#valid_component:fun(component('?29,'?30),bool) c1:component('?29,'?30))) (#valid_component:fun(component('?30,'?31),bool) c2:component('?30,'?31)))) (#valid_component:fun(component('?29,'?31),bool) ((#:>:fun(component('?29,'?30),fun(component('?30,'?31),component('?29,'?31))) c1:component('?29,'?30)) c2:component('?30,'?31))))))))
      #|VALID_COMPONENT_ENTIRETY =  |- (#valid_component:fun(component('?32,'?32),bool) #entirety:component('?32,'?32))
      #|weakly_valid_component =  |- ((#=:fun(bool,fun(bool,bool)) (#weakly_valid_component:fun(component('?33,'?34),bool) c:component('?33,'?34))) ((#/\:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('?34,'?34),bool),bool) (\f:fun('?34,'?34). (#forall:fun(fun('?34,bool),bool) (\y:'?34. (#forall:fun(fun('?33,bool),bool) (\s:'?33. ((#=:fun('?34,fun('?34,bool)) ((#read:fun(component('?33,'?34),fun('?33,'?34)) c:component('?33,'?34)) (((#write:fun(component('?33,'?34),fun('?34,fun('?33,'?33))) c:component('?33,'?34)) y:'?34) s:'?33))) (f:fun('?34,'?34) y:'?34))))))))) (#forall:fun(fun('?34,bool),bool) (\y:'?34. (#forall:fun(fun('?34,bool),bool) (\z:'?34. (#forall:fun(fun('?33,bool),bool) (\s:'?33. ((#=:fun('?33,fun('?33,bool)) (((#write:fun(component('?33,'?34),fun('?34,fun('?33,'?33))) c:component('?33,'?34)) z:'?34) (((#write:fun(component('?33,'?34),fun('?34,fun('?33,'?33))) c:component('?33,'?34)) y:'?34) s:'?33))) (((#write:fun(component('?33,'?34),fun('?34,fun('?33,'?33))) c:component('?33,'?34)) z:'?34) s:'?33))))))))))
      #|VALID_IMP_WEAKLY_VALID_COMPONENT =  |- (#forall:fun(fun(component('S,'V),bool),bool) (\c:component('S,'V). ((#==>:fun(bool,fun(bool,bool)) (#valid_component:fun(component('S,'V),bool) c:component('S,'V))) (#weakly_valid_component:fun(component('S,'V),bool) c:component('S,'V)))))
      #|WEAKLY_VALID_COMPONENT_ENTIRETY =  |- (#weakly_valid_component:fun(component('?35,'?35),bool) #entirety:component('?35,'?35))
      #|strongly_valid_component =  |- ((#=:fun(bool,fun(bool,bool)) (#strongly_valid_component:fun(component('?36,'?37),bool) c:component('?36,'?37))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?37,bool),bool) (\y:'?37. (#forall:fun(fun('?36,bool),bool) (\s:'?36. ((#=:fun('?37,fun('?37,bool)) ((#read:fun(component('?36,'?37),fun('?36,'?37)) c:component('?36,'?37)) (((#write:fun(component('?36,'?37),fun('?37,fun('?36,'?36))) c:component('?36,'?37)) y:'?37) s:'?36))) y:'?37)))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?36,bool),bool) (\s:'?36. ((#=:fun('?36,fun('?36,bool)) (((#write:fun(component('?36,'?37),fun('?37,fun('?36,'?36))) c:component('?36,'?37)) ((#read:fun(component('?36,'?37),fun('?36,'?37)) c:component('?36,'?37)) s:'?36)) s:'?36)) s:'?36)))) (#forall:fun(fun('?37,bool),bool) (\y:'?37. (#forall:fun(fun('?37,bool),bool) (\z:'?37. (#forall:fun(fun('?36,bool),bool) (\s:'?36. ((#=:fun('?36,fun('?36,bool)) (((#write:fun(component('?36,'?37),fun('?37,fun('?36,'?36))) c:component('?36,'?37)) z:'?37) (((#write:fun(component('?36,'?37),fun('?37,fun('?36,'?36))) c:component('?36,'?37)) y:'?37) s:'?36))) (((#write:fun(component('?36,'?37),fun('?37,fun('?36,'?36))) c:component('?36,'?37)) z:'?37) s:'?36)))))))))))
      #|STRONGLY_VALID_IMP_VALID_COMPONENT =  |- (#forall:fun(fun(component('S,'V),bool),bool) (\c:component('S,'V). ((#==>:fun(bool,fun(bool,bool)) (#strongly_valid_component:fun(component('S,'V),bool) c:component('S,'V))) (#valid_component:fun(component('S,'V),bool) c:component('S,'V)))))
      #|STRONGLY_VALID_COMPONENT_COMPOSE =  |- (#forall:fun(fun(component('?38,'?39),bool),bool) (\c1:component('?38,'?39). (#forall:fun(fun(component('?39,'?40),bool),bool) (\c2:component('?39,'?40). ((#==>:fun(bool,fun(bool,bool)) ((#/\:fun(bool,fun(bool,bool)) (#strongly_valid_component:fun(component('?38,'?39),bool) c1:component('?38,'?39))) (#strongly_valid_component:fun(component('?39,'?40),bool) c2:component('?39,'?40)))) (#strongly_valid_component:fun(component('?38,'?40),bool) ((#:>:fun(component('?38,'?39),fun(component('?39,'?40),component('?38,'?40))) c1:component('?38,'?39)) c2:component('?39,'?40))))))))
      #|STRONGLY_VALID_COMPONENT_ENTIRETY =  |- (#strongly_valid_component:fun(component('?41,'?41),bool) #entirety:component('?41,'?41))
      #|extensionally_valid_component =  |- ((#=:fun(bool,fun(bool,bool)) (#extensionally_valid_component:fun(component('S,'A),bool) c:component('S,'A))) ((#/\:fun(bool,fun(bool,bool)) (#?:fun(fun(fun('A,'A),bool),bool) (\f:fun('A,'A). (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('S,bool),bool) (\s:'S. ((#=:fun('A,fun('A,bool)) ((#read:fun(component('S,'A),fun('S,'A)) c:component('S,'A)) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) y:'A) s:'S))) (f:fun('A,'A) y:'A))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('S,bool),bool) (\s:'S. ((#=:fun('S,fun('S,bool)) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) ((#read:fun(component('S,'A),fun('S,'A)) c:component('S,'A)) s:'S)) s:'S)) s:'S)))) (#forall:fun(fun('A,bool),bool) (\y:'A. (#forall:fun(fun('A,bool),bool) (\z:'A. (#forall:fun(fun('S,bool),bool) (\s:'S. ((#=:fun('S,fun('S,bool)) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) z:'A) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) y:'A) s:'S))) (((#write:fun(component('S,'A),fun('A,fun('S,'S))) c:component('S,'A)) z:'A) s:'S)))))))))))
      #|STRONGLY_VALID_IMP_EXTENSIONALLY_VALID_COMPONENT =  |- (#forall:fun(fun(component('S,'V),bool),bool) (\c:component('S,'V). ((#==>:fun(bool,fun(bool,bool)) (#strongly_valid_component:fun(component('S,'V),bool) c:component('S,'V))) (#extensionally_valid_component:fun(component('S,'V),bool) c:component('S,'V)))))
      #|EXTENSIONALLY_VALID_COMPONENT_ENTIRETY =  |- (#extensionally_valid_component:fun(component('?42,'?42),bool) #entirety:component('?42,'?42))
      #|orthogonal_components =  |- ((#=:fun(bool,fun(bool,bool)) ((#orthogonal_components:fun(component('?43,'?44),fun(component('?43,'?45),bool)) sc1:component('?43,'?44)) sc2:component('?43,'?45))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?44,bool),bool) (\y:'?44. (#forall:fun(fun('?45,bool),bool) (\z:'?45. (#forall:fun(fun('?43,bool),bool) (\s:'?43. ((#=:fun('?43,fun('?43,bool)) (((#write:fun(component('?43,'?44),fun('?44,fun('?43,'?43))) sc1:component('?43,'?44)) y:'?44) (((#write:fun(component('?43,'?45),fun('?45,fun('?43,'?43))) sc2:component('?43,'?45)) z:'?45) s:'?43))) (((#write:fun(component('?43,'?45),fun('?45,fun('?43,'?43))) sc2:component('?43,'?45)) z:'?45) (((#write:fun(component('?43,'?44),fun('?44,fun('?43,'?43))) sc1:component('?43,'?44)) y:'?44) s:'?43)))))))))) ((#/\:fun(bool,fun(bool,bool)) (#forall:fun(fun('?44,bool),bool) (\y:'?44. (#forall:fun(fun('?43,bool),bool) (\s:'?43. ((#=:fun('?45,fun('?45,bool)) ((#read:fun(component('?43,'?45),fun('?43,'?45)) sc2:component('?43,'?45)) (((#write:fun(component('?43,'?44),fun('?44,fun('?43,'?43))) sc1:component('?43,'?44)) y:'?44) s:'?43))) ((#read:fun(component('?43,'?45),fun('?43,'?45)) sc2:component('?43,'?45)) s:'?43))))))) (#forall:fun(fun('?45,bool),bool) (\z:'?45. (#forall:fun(fun('?43,bool),bool) (\s:'?43. ((#=:fun('?44,fun('?44,bool)) ((#read:fun(component('?43,'?44),fun('?43,'?44)) sc1:component('?43,'?44)) (((#write:fun(component('?43,'?45),fun('?45,fun('?43,'?43))) sc2:component('?43,'?45)) z:'?45) s:'?43))) ((#read:fun(component('?43,'?44),fun('?43,'?44)) sc1:component('?43,'?44)) s:'?43)))))))))
      #|ORTHOGONAL_COMPONENTS_SYM =  |- (#forall:fun(fun(component('?46,'?47),bool),bool) (\sc1:component('?46,'?47). (#forall:fun(fun(component('?46,'?48),bool),bool) (\sc2:component('?46,'?48). ((#=:fun(bool,fun(bool,bool)) ((#orthogonal_components:fun(component('?46,'?47),fun(component('?46,'?48),bool)) sc1:component('?46,'?47)) sc2:component('?46,'?48))) ((#orthogonal_components:fun(component('?46,'?48),fun(component('?46,'?47),bool)) sc2:component('?46,'?48)) sc1:component('?46,'?47)))))))
      #|types = component/2 tybit1/1 tybit0/1 finite_prod/2 finite_diff/2 finite_sum/2 cart/2 finite_image/1 int/0 real/0 hreal/0 nadd/0 char/0 list/1 option/1 sum/2 recspace/1 num/0 ind/0 prod/2 1/0 bool/0 fun/2
      #|constants = orthogonal_components extensionally_valid_component strongly_valid_component weakly_valid_component valid_component weak_read_over_write write_over_read write_over_write read_over_write :> entirety write read dest_component component superadmissible tailadmissible admissible CASEWISE PCROSS vector mktybit1 _g1 _dest_tybit1 _mk_tybit1 mktybit0 _g2 _dest_tybit0 _mk_tybit0 dest_finite_prod mk_finite_prod dest_finite_diff mk_finite_diff sndcart fstcart pastecart dest_finite_sum mk_finite_sum lambda $ dest_cart mk_cart dest_finite_image finite_index dimindex polynomial_function sum nsum isum product iproduct nproduct iterato iterate support monoidal neutral .. has_sup has_inf inf sup COUNTABLE >_c >=_c =_c <_c <=_c ARBITRARY INTERSECTION_OF UNION_OF pairwise list_of_set set_of_list disjoint_union product_map cartesian_product RESTRICTION EXTENSIONAL ARB CROSS HAS_SIZE CARD ITSET FINREC REST CHOICE BIJ SURJ INJ IMAGE INFINITE FINITE SING DISJOINT PSUBSET SUBSET DELETE DIFF INTERS INTER UNIONS UNION UNIV INSERT EMPTY SETSPEC GSPEC IN real_zpow prime num_lcm num_gcd num_coprime num_mod num_divides num_of_int int_lcm int_gcd int_coprime int_mod int_divides real_mod == rem div int_pow int_min int_max int_sgn int_abs int_mul int_sub int_add int_neg int_of_num int_gt int_ge int_lt int_le real_of_int int_of_real integer DECIMAL sqrt real_sgn real_min real_max real_div real_pow real_abs real_gt real_ge real_lt real_sub real_inv real_le real_mul real_add real_neg real_of_num dest_real mk_real treal_eq treal_inv treal_le treal_mul treal_add treal_neg treal_of_num hreal_inv hreal_le hreal_mul hreal_add hreal_of_num dest_hreal mk_hreal nadd_inv nadd_rinv nadd_mul nadd_add nadd_le nadd_of_num nadd_eq dest_nadd mk_nadd is_nadd dist ASCII _g3 _dest_char _mk_char list_of_seq PAIRWISE ALLPAIRS ZIP ITLIST2 ASSOC FILTER EL MAP2 ALL2 MEM ITLIST EX ALL NULL REPLICATE BUTLAST LAST MAP LENGTH REVERSE APPEND TL HD ISO CONS NIL _dest_list _mk_list SOME NONE _dest_option _mk_option OUTR OUTL INR INL _dest_sum _mk_sum FNIL FCONS CONSTR BOTTOM _dest_rec _mk_rec ZRECSPACE ZBOT ZCONSTR INJP INJF INJA INJN NUMRIGHT NUMLEFT NUMSUM NUMSND NUMFST NUMPAIR MEASURE WF minimal MOD DIV FACT - ODD EVEN MIN MAX > >= < <= EXP * + PRE BIT1 BIT0 NUMERAL SUC _0 dest_num mk_num NUM_REP IND_0 IND_SUC ONTO ONE_ONE PASSOC UNCURRY CURRY SND FST , REP_prod ABS_prod mk_pair _FUNCTION _MATCH _GUARDED_PATTERN _UNGUARDED_PATTERN _SEQPATTERN GEQ GABS LET_END LET hashek one one_REP one_ABS I o COND @ _FALSITY_ ?! ~ F \/ ? forall ==> /\ T =
      #|definitions = 276
      #|
    ),
  )
}
