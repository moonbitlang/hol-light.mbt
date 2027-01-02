// Translated from upstream 100/lagrange.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("100/lagrange")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// group
fn step_1() -> Unit raise {
  thm_store.set("group", @pair.new_definition(@term_syntax.parse_term("(group : (((A) -> Bool, (A, A) -> A, (A) -> A, A)) -> Bool)(((g : (A) -> Bool), (op_star_star : (A, A) -> A), (i : (A) -> A), (e : A))) == (IN(e, g) && (∀ x : A, IN(x, g) → IN(i(x), g)) && (∀ x : A, ∀ y : A, IN(x, g) && IN(y, g) → IN(op_star_star(x, y), g)) && (∀ x : A, ∀ y : A, ∀ z : A, IN(x, g) && IN(y, g) && IN(z, g) → op_star_star(x, op_star_star(y, z)) == op_star_star(op_star_star(x, y), z)) && (∀ x : A, IN(x, g) → op_star_star(x, e) == x && op_star_star(e, x) == x) && (∀ x : A, IN(x, g) → op_star_star(x, i(x)) == e && op_star_star(i(x), x) == e))")))
}

///|
/// subgroup
fn step_2() -> Unit raise {
  thm_store.set("subgroup", @pair.new_definition(@term_syntax.parse_term("(subgroup : ((A) -> Bool, ((A) -> Bool, (A, A) -> A, (A) -> A, A)) -> Bool)((h : (A) -> Bool), ((g : (A) -> Bool), (op_star_star : (A, A) -> A), (i : (A) -> A), (e : A))) == (SUBSET(h, g) && group((h, op_star_star, i, e)))")))
}

///|
/// GROUP_LAGRANGE_COSETS
fn step_3() -> Unit raise {
  let t333 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t332 = @tactics.exists_tac(@term_syntax.parse_term("(g : (A) -> Bool)"))
  let t331 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t330 = @tactics.match_mp_tac(@sets.thm("CARD_PRODUCT"))
  let t328 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t327 = @tactics.exists_tac(@term_syntax.parse_term("(g : (A) -> Bool)"))
  let t326 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t325 = @tactics.match_mp_tac(@sets.thm("FINITE_PRODUCT"))
  let t323 = @meson.asm_meson_tac(@list.List([]))
  let t322 = @simp.asm_rewrite_tac(@list.List([]))
  let t321 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2(@tactics.strip_assume_tac, (x318 : @kernel.Thm) => @tactics.mp_tac(x318))))
  let t317 = @tactics.repeat_tac(@tactics.gen_tac)
  let t316 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t315 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t324 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @sets.thm("IN_ELIM_THM")])), t315), t316), t317), t321), t322), t323), @tactics.all_tac])
  let t329 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@sets.thm("CARD_IMAGE_INJ")), @tactics.conj_tac), t324), t325), @tactics.conj_tac), t326), t327), t328), @tactics.all_tac])
  let t314 = @tactics.exists_tac(@term_syntax.parse_term("CARD({((a : A), (x : A)) | IN(a, (q : (A) -> Bool)) && IN(x, (h : (A) -> Bool))})"))
  let t313 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t311 = @meson.asm_meson_tac(@list.List([]))
  let t310 = @simp.rewrite_tac(@list.List([@theorems.thm("CONJ_ASSOC"), @simp.once_rewrite_rule(@list.List([@theorems.thm("CONJ_SYM")]))(@theorems.thm("UNWIND_THM1"))]))
  let t309 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t308 = @tactics.conv_tac(@equal.once_depth_conv(@pair.gen_beta_conv))
  let t307 = @simp.rewrite_tac(@list.List([@pair.thm("EXISTS_PAIR_THM")]))
  let t312 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")])), t307), t308), t309), t310), t311), @tactics.all_tac])
  let t306 = @tactics.subgoal_then(@term_syntax.parse_term("(g : (A) -> Bool) == IMAGE(GABS((f : ((A, A)) -> A) => ∀ a : A, ∀ x : A, GEQ(f((a, x)), (op_star_star : (A, A) -> A)(a, x))), {((a : A), (x : A)) | IN(a, (q : (A) -> Bool)) && IN(x, (h : (A) -> Bool))})"), (x303 : @kernel.Thm) => @tactics.subst1_tac(x303))
  let t301 = @meson.asm_meson_tac(@list.List([]))
  let t300 = @tactics.disch_then(fn(x299 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.subst1_tac)(@equal.sym(x299))
  })
  let t292 = @term_syntax.parse_term("(op_star_star : (A, A) -> A)")
  let t289 = @term_syntax.parse_term("(i : (A) -> A)((x' : A))")
  let t295 = @tactics.disch_then(fn(x294 : @kernel.Thm) -> @tactics.Tactic raise {
    (fn(x291 : @kernel.Thm) -> @tactics.Tactic raise {
      (@tactics.mp_tac)((fn(x290 : @kernel.Thm) -> @kernel.Thm raise {
        (fn(x287 : @kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) {
          fn(x288 : @kernel.Term) -> @kernel.Thm raise {
            @equal.ap_thm(x287, x288)
          }
        })(x290)(t289)
      })(x291))
    })(((x293 : @kernel.Thm) => @equal.ap_term(t292, x293))(x294))
  })
  let t283 = @tactics.undisch_tac(@term_syntax.parse_term("(op_star_star : (A, A) -> A)((a' : A), (x' : A)) == op_star_star((a : A), (x : A))"))
  let t282 = @simp.asm_simp_tac(@list.List([]))
  let t281 = @tactics.exists_tac(@term_syntax.parse_term("(op_star_star : (A, A) -> A)((x : A), (i : (A) -> A)((x' : A)))"))
  let t280 = @simp.asm_rewrite_tac(@list.List([]))
  let t279 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t278 = @simp.expand_tac("coset")
  let t277 = @simp.asm_rewrite_tac(@list.List([]))
  let t276 = @tactics.first_assum(@tactics.match_mp_tac)
  let t275 = @simp.once_asm_rewrite_tac(@list.List([]))
  let t274 = @tactics.disch_then(@tactics.conjuncts_then((x271 : @kernel.Thm) => @tactics.subst_all_tac(x271)))
  let t269 = @simp.asm_simp_tac(@list.List([]))
  let t268 = @tactics.first_assum(@tactics.match_mp_tac)
  let t270 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.conj_tac, @tactics.conv_tac(@equal.sym_conv)), t268), t269), @tactics.all_tac])
  let t267 = @tactics.subgoal_then(@term_syntax.parse_term("(coset : (A, A) -> Bool)((a1 : A)) == coset((a : A)) && coset((a2 : A)) == coset((a' : A))"), (x264 : @kernel.Thm) => @tactics.mp_tac(x264))
  let t263 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t262 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) && a → a && b")))
  let t260 = @meson.asm_meson_tac(@list.List([]))
  let t261 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), t260), @tactics.all_tac])
  let t259 = @tactics.subgoal_then(@term_syntax.parse_term("IN((a : A), (g : (A) -> Bool)) && IN((a' : A), g)"), @tactics.strip_assume_tac)
  let t257 = @tactics.x_choose_then(@term_syntax.parse_term("(a2 : A)"))(@tactics.strip_assume_tac)
  let t258 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(a1 : A)"))(@tactics.strip_assume_tac), t257))
  let t256 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((c : Bool) → (a : Bool) && (b : Bool) → (d : Bool)) → a && b && c → d")))
  let t255 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t254 = @simp.expand_tac("q")
  let t302 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t254), t255), t256), @tactics.strip_tac), t258), t259), t261), t262), @tactics.conj_tac), t263), t267), t270), t274), t275), @tactics.ap_term_tac), t276), t277), t278), t279), t280), t281), t282), t283), t295), t300), t301), @tactics.all_tac])
  let t253 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ x : A, ∀ a' : A, ∀ x' : A, IN(a, (q : (A) -> Bool)) && IN(a', q) && IN(x, (h : (A) -> Bool)) && IN(x', h) && (op_star_star : (A, A) -> A)(a', x') == op_star_star(a, x) → a' == a && x' == x"), (x250 : @kernel.Thm) => @tactics.assume_tac(x250))
  let t248 = @meson.asm_meson_tac(@list.List([]))
  let t247 = @simp.asm_rewrite_tac(@list.List([]))
  let t246 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t249 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("q")), t246), @tactics.strip_tac), t247), t248), @tactics.all_tac])
  let t245 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, IN(a, (q : (A) -> Bool)) → IN(a, (g : (A) -> Bool))"), (x242 : @kernel.Thm) => @tactics.assume_tac(x242))
  let t240 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @class.thm("SELECT_AX")]))
  let t239 = @simp.asm_rewrite_tac(@list.List([]))
  let t235 = @term_syntax.parse_term("(a : A)")
  let t238 = @tactics.disch_then(fn(x237 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(((x236 : @kernel.Thm) => @bool.spec(t235, x236))(x237))
  })
  let t231 = @tactics.undisch_tac(@term_syntax.parse_term("∀ a : A, IN(a, (g : (A) -> Bool)) → IN(a, (coset : (A, A) -> Bool)(a))"))
  let t241 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t231), t238), t239), t240), @tactics.all_tac])
  let t230 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, IN(a, (g : (A) -> Bool)) → IN(select((coset : (A, A) -> Bool)(a)), coset(a))"), (x227 : @kernel.Thm) => @tactics.assume_tac(x227))
  let t225 = @meson.meson_tac(@list.List([]))
  let t222 = @term_syntax.parse_term("∀ a : A, ∀ b : A, IN(a, (g : (A) -> Bool)) && IN(b, g) && IN(a, (coset : (A, A) -> Bool)(b)) → IN(b, coset(a))")
  let t223 = @term_syntax.parse_term("∀ a : A, ∀ b : A, ∀ c : A, IN(a, (coset : (A, A) -> Bool)(b)) && IN(b, coset(c)) && IN(c, (g : (A) -> Bool)) → IN(a, coset(c))")
  let t224 = @tactics.map_every(@tactics.undisch_tac, @list.List([@term_syntax.parse_term("∀ a : A, ∀ b : A, IN(a, (coset : (A, A) -> Bool)(b)) → IN(a, (g : (A) -> Bool))"), t223, t222]))
  let t226 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")])), t224), t225), @tactics.all_tac])
  let t218 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ b : A, IN(a, (coset : (A, A) -> Bool)(b)) && IN(b, (g : (A) -> Bool)) → coset(a) == coset(b)"), (x215 : @kernel.Thm) => @tactics.assume_tac(x215))
  let t213 = @meson.meson_tac(@list.List([]))
  let t212 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t214 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("coset"), t212), t213), @tactics.all_tac])
  let t211 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ b : A, IN(a, (coset : (A, A) -> Bool)(b)) → IN(a, (g : (A) -> Bool))"), (x208 : @kernel.Thm) => @tactics.assume_tac(x208))
  let t206 = @meson.asm_meson_tac(@list.List([]))
  let t205 = @simp.asm_rewrite_tac(@list.List([]))
  let t204 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t203 = @simp.expand_tac("coset")
  let t207 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t203), t204), @tactics.strip_tac), t205), t206), @tactics.all_tac])
  let t202 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ b : A, ∀ c : A, IN(a, (coset : (A, A) -> Bool)(b)) && IN(b, coset(c)) && IN(c, (g : (A) -> Bool)) → IN(a, coset(c))"), (x199 : @kernel.Thm) => @tactics.assume_tac(x199))
  let t197 = @meson.asm_meson_tac(@list.List([]))
  let t196 = @simp.asm_rewrite_tac(@list.List([]))
  let t195 = @tactics.exists_tac(@term_syntax.parse_term("(i : (A) -> A)((c : A))"))
  let t194 = @simp.asm_rewrite_tac(@list.List([]))
  let t193 = @tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(c : A)"))(@tactics.strip_assume_tac))
  let t192 = @tactics.repeat_tac(@tactics.disch_then(@tactics.conjuncts_then2((x186 : @kernel.Thm) => @tactics.assume_tac(x186), (x189 : @kernel.Thm) => @tactics.mp_tac(x189))))
  let t185 = @simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t184 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t183 = @simp.expand_tac("coset")
  let t198 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t183), t184), t185), t192), t193), t194), t195), t196), t197), @tactics.all_tac])
  let t182 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ b : A, IN(a, (g : (A) -> Bool)) && IN(b, g) && IN(a, (coset : (A, A) -> Bool)(b)) → IN(b, coset(a))"), (x179 : @kernel.Thm) => @tactics.assume_tac(x179))
  let t178 = @simp.abbrev_tac(@term_syntax.parse_term("(q : (A) -> Bool) == {(c : A) | ∃ a : A, IN(a, (g : (A) -> Bool)) && c == select((coset : (A, A) -> Bool)(a))}"))
  let t176 = @meson.asm_meson_tac(@list.List([]))
  let t175 = @simp.asm_simp_tac(@list.List([]))
  let t174 = @tactics.exists_tac(@term_syntax.parse_term("(i : (A) -> A)((c : A))"))
  let t173 = @tactics.disch_then(@tactics.conjuncts_then2((x170 : @kernel.Thm) => @tactics.assume_tac(x170), @tactics.x_choose_then(@term_syntax.parse_term("(c : A)"))(@tactics.strip_assume_tac)))
  let t169 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t168 = @simp.abbrev_tac(@term_syntax.parse_term("(C : A) == select((coset : (A, A) -> Bool)((b : A)))"))
  let t167 = @simp.rewrite_tac(@list.List([]))
  let t166 = @tactics.first_assum(fn(x153 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_3 = x153
    @simp.gen_rewrite_tac(fn(x165 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x161 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x155 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s156 = @equal.land_conv(x155)
          fn(x157 : @kernel.Term) -> @kernel.Thm raise {
            s156(x157)
          }
        })((fn(x158 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s159 = @equal.rand_conv(x158)
          fn(x160 : @kernel.Term) -> @kernel.Thm raise {
            s159(x160)
          }
        })(x161))
      })((fn(x162 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s163 = @equal.rator_conv(x162)
        fn(x164 : @kernel.Term) -> @kernel.Thm raise {
          s163(x164)
        }
      })(x165))
    }, @list.List([@equal.sym(th_3)]))
  })
  let t151 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t150 = @tactics.match_mp_tac(@class.thm("SELECT_AX"))
  let t152 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t150), t151), @tactics.all_tac])
  let t149 = @tactics.subgoal_then(@term_syntax.parse_term("IN(select((coset : (A, A) -> Bool)((b : A))), coset(b))"), (x146 : @kernel.Thm) => @tactics.mp_tac(x146))
  let t144 = @simp.asm_rewrite_tac(@list.List([]))
  let t143 = @tactics.exists_tac(@term_syntax.parse_term("(b : A)"))
  let t145 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")])), t143), t144), @tactics.all_tac])
  let t142 = @simp.rewrite_tac(@list.List([@theorems.thm("RIGHT_EXISTS_AND_THM")]))
  let t141 = @tactics.exists_tac(@term_syntax.parse_term("select((coset : (A, A) -> Bool)((b : A)))"))
  let t177 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(b : A)")), @tactics.disch_tac), t141), t142), @tactics.conj_tac), t145), t149), t152), t166), t167), t168), t169), t173), t174), t175), t176), @tactics.all_tac])
  let t140 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (a → (b : Bool)) → b && a")))
  let t139 = @tactics.exists_tac(@term_syntax.parse_term("{(c : A) | ∃ a : A, IN(a, (g : (A) -> Bool)) && c == select((coset : (A, A) -> Bool)(a))}"))
  let t137 = @meson.asm_meson_tac(@list.List([]))
  let t136 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t135 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)((i : (A) -> A)((b : A)), (a : A)) == op_star_star((z : A), i((y : A)))"), (x132 : @kernel.Thm) => @tactics.assume_tac(x132))
  let t131 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t130 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)(op_star_star((i : (A) -> A)((b : A)), (a : A)), (e : A)) == op_star_star((z : A), i((y : A)))"), (x127 : @kernel.Thm) => @tactics.assume_tac(x127))
  let t126 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t125 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)(op_star_star((i : (A) -> A)((b : A)), (a : A)), op_star_star((y : A), i(y))) == op_star_star((z : A), i(y))"), (x122 : @kernel.Thm) => @tactics.assume_tac(x122))
  let t121 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t120 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)(op_star_star(op_star_star((i : (A) -> A)((b : A)), (a : A)), (y : A)), i(y)) == op_star_star((z : A), i(y))"), (x117 : @kernel.Thm) => @tactics.assume_tac(x117))
  let t116 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t115 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)(op_star_star((i : (A) -> A)((b : A)), (a : A)), (y : A)) == (z : A)"), (x112 : @kernel.Thm) => @tactics.assume_tac(x112))
  let t111 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t110 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)((i : (A) -> A)((b : A)), op_star_star((a : A), (y : A))) == (z : A)"), (x107 : @kernel.Thm) => @tactics.assume_tac(x107))
  let t106 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t105 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)((i : (A) -> A)((b : A)), op_star_star((a : A), (y : A))) == op_star_star((e : A), (z : A))"), (x102 : @kernel.Thm) => @tactics.assume_tac(x102))
  let t101 = @list.List([@meson.asm_meson_tac(@list.List([])), @tactics.all_tac])
  let t100 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)((i : (A) -> A)((b : A)), op_star_star((a : A), (y : A))) == op_star_star(i(b), op_star_star(b, (z : A)))"), (x97 : @kernel.Thm) => @tactics.assume_tac(x97))
  let t95 = @tactics.x_choose_then(@term_syntax.parse_term("(z : A)"))(@tactics.strip_assume_tac)
  let t96 = @tactics.disch_then(@tactics.conjuncts_then2(@tactics.x_choose_then(@term_syntax.parse_term("(y : A)"))(@tactics.strip_assume_tac), t95))
  let t94 = @tactics.disch_then(@tactics.conjuncts_then2((x88 : @kernel.Thm) => @tactics.assume_tac(x88), (x91 : @kernel.Thm) => @tactics.mp_tac(x91)))
  let t87 = @simp.rewrite_tac(@list.List([@class.taut(@term_syntax.parse_term("(((a : Bool) && (b : Bool)) && a && (c : Bool)) == (a && b && c)"))]))
  let t86 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t85 = @simp.expand_tac("coset")
  let t84 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : A)"))
  let t83 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY"), @sets.thm("IN_INTER")]))
  let t81 = @simp.asm_simp_tac(@list.List([]))
  let t80 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, IN(x, (h : (A) -> Bool)) → (op_star_star : (A, A) -> A)((b : A), op_star_star(op_star_star((i : (A) -> A)(b), (a : A)), x)) == op_star_star(a, x) && op_star_star(a, op_star_star(i(op_star_star(i(b), a)), x)) == op_star_star(b, x)"), fn(x76 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_2 = x76
    let t79 = @meson.asm_meson_tac(@list.List([th_2]))
    let t78 = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.eq_tac, @tactics.repeat_tac(@tactics.strip_tac)), t78), t79)
  })
  let t75 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t82 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disj1_tac, @simp.expand_tac("coset")), t75), @tactics.gen_tac), @tactics.ap_term_tac), t80), t81), @tactics.all_tac])
  let t74 = @class.asm_cases_tac(@term_syntax.parse_term("IN((op_star_star : (A, A) -> A)((i : (A) -> A)((b : A)), (a : A)), (h : (A) -> Bool))"))
  let t138 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t74), t82), @tactics.disj2_tac), t83), t84), t85), t86), t87), t94), t96), t100), t101), t105), t106), t110), t111), t115), t116), t120), t121), t125), t126), t130), t131), t135), t136), t137), @tactics.all_tac])
  let t73 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ b : A, IN(a, (g : (A) -> Bool)) && IN(b, g) → (coset : (A, A) -> Bool)(a) == coset(b) || INTER(coset(a), coset(b)) == EMPTY"), (x70 : @kernel.Thm) => @tactics.assume_tac(x70))
  let t68 = @meson.asm_meson_tac(@list.List([]))
  let t67 = @tactics.exists_tac(@term_syntax.parse_term("(i : (A) -> A)((x : A))"))
  let t66 = @tactics.first_assum(@tactics.match_mp_tac)
  let t69 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t66), t67), t68), @tactics.all_tac])
  let t65 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, IN(x, (g : (A) -> Bool)) → (i : (A) -> A)(i(x)) == x"), (x62 : @kernel.Thm) => @tactics.assume_tac(x62))
  let t60 = @meson.asm_meson_tac(@list.List([]))
  let t59 = @tactics.exists_tac(@term_syntax.parse_term("(op_star_star : (A, A) -> A)(op_star_star((x : A), op_star_star((y : A), (i : (A) -> A)(y))), i(x))"))
  let t58 = @tactics.match_mp_tac(@theorems.thm("EQ_TRANS"))
  let t57 = @simp.asm_simp_tac(@list.List([]))
  let t56 = @tactics.exists_tac(@term_syntax.parse_term("(op_star_star : (A, A) -> A)((x : A), (y : A))"))
  let t55 = @tactics.first_assum(@tactics.match_mp_tac)
  let t61 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t55), t56), t57), t58), t59), t60), @tactics.all_tac])
  let t54 = @tactics.subgoal_then(@term_syntax.parse_term("∀ x : A, ∀ y : A, IN(x, (g : (A) -> Bool)) && IN(y, g) → (i : (A) -> A)((op_star_star : (A, A) -> A)(x, y)) == op_star_star(i(y), i(x))"), (x51 : @kernel.Thm) => @tactics.assume_tac(x51))
  let t49 = @meson.asm_meson_tac(@list.List([]))
  let t48 = @simp.asm_rewrite_tac(@list.List([]))
  let t47 = @tactics.match_mp_tac(@sets.thm("CARD_IMAGE_INJ"))
  let t45 = @meson.asm_meson_tac(@list.List([]))
  let t44 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN_IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t46 = @list.List([@tactics.then_tac(@tactics.then_tac(@simp.expand_tac("coset"), t44), t45), @tactics.all_tac])
  let t43 = @tactics.subgoal_then(@term_syntax.parse_term("(coset : (A, A) -> Bool)((a : A)) == IMAGE((x : A) => (op_star_star : (A, A) -> A)(a, x), (h : (A) -> Bool))"), (x40 : @kernel.Thm) => @tactics.subst1_tac(x40))
  let t50 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t43), t46), t47), t48), t49), @tactics.all_tac])
  let t39 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, IN(a, (g : (A) -> Bool)) → CARD((coset : (A, A) -> Bool)(a)) == CARD((h : (A) -> Bool))"), (x36 : @kernel.Thm) => @tactics.assume_tac(x36))
  let t34 = @meson.asm_meson_tac(@list.List([]))
  let t33 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)(op_star_star((i : (A) -> A)((a : A)), a), (x : A)) == op_star_star(op_star_star(i(a), a), (y : A))"), fn(x31 : @kernel.Thm) -> @tactics.Tactic raise {
    let th_1 = x31
    @meson.asm_meson_tac(@list.List([th_1]))
  })
  let t30 = @tactics.subgoal_then(@term_syntax.parse_term("(op_star_star : (A, A) -> A)((e : A), (x : A)) == op_star_star(e, (y : A))"), fn(x28 : @kernel.Thm) -> @tactics.Tactic raise {
    let th = x28
    @meson.asm_meson_tac(@list.List([th]))
  })
  let t35 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t30), t33), t34), @tactics.all_tac])
  let t27 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, ∀ x : A, ∀ y : A, IN(a, (g : (A) -> Bool)) && IN(x, g) && IN(y, g) && (op_star_star : (A, A) -> A)(a, x) == op_star_star(a, y) → x == y"), (x24 : @kernel.Thm) => @tactics.assume_tac(x24))
  let t22 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("SUBSET")]))
  let t21 = @tactics.exists_tac(@term_syntax.parse_term("(g : (A) -> Bool)"))
  let t20 = @tactics.match_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t23 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.expand_tac("coset")), t20), t21), t22), @tactics.all_tac])
  let t19 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, FINITE((coset : (A, A) -> Bool)(a))"), (x16 : @kernel.Thm) => @tactics.assume_tac(x16))
  let t15 = @list.List([@meson.asm_meson_tac(@list.List([@sets.thm("FINITE_SUBSET"), @sets.thm("SUBSET")])), @tactics.all_tac])
  let t14 = @tactics.subgoal_then(@term_syntax.parse_term("FINITE((h : (A) -> Bool))"), (x11 : @kernel.Thm) => @tactics.assume_tac(x11))
  let t9 = @meson.asm_meson_tac(@list.List([]))
  let t8 = @simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t7 = @simp.expand_tac("coset")
  let t10 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), t7), t8), t9), @tactics.all_tac])
  let t6 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : A, IN(a, (g : (A) -> Bool)) → IN(a, (coset : (A, A) -> Bool)(a))"), (x3 : @kernel.Thm) => @tactics.assume_tac(x3))
  let t2 = @simp.abbrev_tac(@term_syntax.parse_term("(coset : (A, A) -> Bool) == ((a : A) => {(b : A) | IN(b, (g : (A) -> Bool)) && (∃ x : A, IN(x, (h : (A) -> Bool)) && b == (op_star_star : (A, A) -> A)(a, x))})"))
  let t1 = @simp.rewrite_tac(@list.List([thm_store.get("group"), thm_store.get("subgroup"), @sets.thm("SUBSET")]))
  let t334 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t1), @tactics.strip_tac), t2), t6), t10), t14), t15), t19), t23), t27), t35), t39), t50), t54), t61), t65), t69), t73), t138), t139), t140), @tactics.conj_tac), t177), t178), @tactics.disch_tac), t182), t198), t202), t207), t211), t214), t218), t226), t230), t241), t245), t249), t253), t302), t306), t312), t313), t314), @tactics.conj_tac), t329), t330), @tactics.conj_tac), t331), t332), t333)
  thm_store.set("GROUP_LAGRANGE_COSETS", @tactics.prove(@term_syntax.parse_term("∀ g : (A) -> Bool, ∀ h : (A) -> Bool, ∀ `**` : (A, A) -> A, ∀ i : (A) -> A, ∀ e : A, group((g, `**`, i, e)) && subgroup(h, (g, `**`, i, e)) && FINITE(g) → (∃ q : (A) -> Bool, CARD(g) == CARD(q) * CARD(h) && (∀ b : A, IN(b, g) → (∃ a : A, ∃ x : A, IN(a, q) && IN(x, h) && b == `**`(a, x))))"), t334))
}

///|
/// GROUP_LAGRANGE
fn step_4() -> Unit raise {
  let t341 = @meson.meson_tac(@list.List([@prime.thm("DIVIDES_LMUL"), @prime.thm("DIVIDES_REFL")]))
  let t338 = @drule.match_mp(thm_store.get("GROUP_LAGRANGE_COSETS"))
  let t340 = @tactics.disch_then(fn(x339 : @kernel.Thm) -> @tactics.Tactic raise {
    (@tactics.mp_tac)(t338(x339))
  })
  let t342 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t340), t341)
  thm_store.set("GROUP_LAGRANGE", @tactics.prove(@term_syntax.parse_term("∀ g : (A) -> Bool, ∀ h : (A) -> Bool, ∀ `**` : (A, A) -> A, ∀ i : (A) -> A, ∀ e : A, group((g, `**`, i, e)) && subgroup(h, (g, `**`, i, e)) && FINITE(g) → divides(CARD(h), CARD(g))"), t342))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
}
