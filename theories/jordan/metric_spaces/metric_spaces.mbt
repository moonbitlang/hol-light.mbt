// Translated from upstream Jordan/metric_spaces.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Jordan/metric_spaces")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Q_ELIM_THM
fn step_1() -> Unit raise {
  let t1 = @list.List([@tactics_ext.disch_all_tac, @meson.meson_tac(@list.List([]))])
  thm_store.set("Q_ELIM_THM", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ P : (A) -> B, ∀ Q : (A) -> Bool, ∀ R : (B) -> Bool, (∃ u : B, (∃ x : A, u == P(x) && Q(x)) && R(u)) == (∃ x : A, Q(x) && R(P(x)))"), t1))
}

///|
/// Q_ELIM_THM'
fn step_2() -> Unit raise {
  let t2 = @list.List([@tactics_ext.disch_all_tac, @meson.meson_tac(@list.List([]))])
  thm_store.set("Q_ELIM_THM'", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ P : (A) -> Bool, ∀ Q : (A) -> B, ∀ R : (B) -> Bool, (∀ t : B, (∃ x : A, P(x) && t == Q(x)) → R(t)) == (∀ x : A, P(x) → R(Q(x)))"), t2))
}

///|
/// Q_ELIM_THM''
fn step_3() -> Unit raise {
  let t3 = @list.List([@tactics_ext.disch_all_tac, @meson.meson_tac(@list.List([]))])
  thm_store.set("Q_ELIM_THM''", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ P : (A) -> Bool, ∀ Q : (A) -> B, ∀ R : (B) -> Bool, (∀ t : B, (∃ x : A, t == Q(x) && P(x)) → R(t)) == (∀ x : A, P(x) → R(Q(x)))"), t3))
}

///|
/// DIFF_SUBSET
fn step_4() -> Unit raise {
  let t5 = @meson.asm_meson_tac(@list.List([]))
  let t6 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("EMPTY")])))
  let t7 = @tactics_ext2.use_(1L, fn(x4 : @kernel.Thm) -> @kernel.Thm raise {
    let t = x4
    @equal.ap_thm(t, @term_syntax.parse_term("(x : A)"))
  })
  let t8 = @meson.asm_meson_tac(@list.List([]))
  let t9 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t10 = @meson.asm_meson_tac(@list.List([]))
  let t11 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("EMPTY")]))
  let t12 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t13 = @meson.asm_meson_tac(@list.List([]))
  let t14 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t15 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("DIFF"), @sets.thm("INTER"), @sets.thm("IN")])), @tactics.eq_tac, t14, @tactics.disch_tac, @tactics.conj_tac, t13, t12, @tactics.gen_tac, t11, t10, @tactics_ext.disch_all_tac, @tactics.gen_tac, @tactics_ext.disch_all_tac, t9, @tactics.conj_tac, t8, t7, t6, t5])
  thm_store.set("DIFF_SUBSET", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ A : (A) -> Bool, ∀ B : (A) -> Bool, SUBSET(A, DIFF(X, B)) == (SUBSET(A, X) && INTER(A, B) == {})"), t15))
}

///|
/// SUBSET_INTERS
fn step_5() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t17 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t18 = @list.List([@tactics_ext.rep_gen_tac, @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("INTERS")])), t17, t16])
  thm_store.set("SUBSET_INTERS", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, SUBSET(A, INTERS(X)) == (∀ x : (A) -> Bool, X(x) → SUBSET(A, x))"), t18))
}

///|
/// EQ_EMPTY
fn step_6() -> Unit raise {
  let t20 = @meson.asm_meson_tac(@list.List([]))
  let t21 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("EMPTY")]))
  let t22 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t23 = @simp.asm_rewrite_tac(@list.List([]))
  let t24 = @tactics_ext2.use_(0L, @bool.gen_all)
  let t25 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("EMPTY")])))
  let t26 = @list.List([@tactics_ext.disch_all_tac, @tactics.eq_tac, @tactics.disch_tac, @tactics_ext2.use_(0L, fn(x19 : @kernel.Thm) -> @kernel.Thm raise {
    let t = x19
    @equal.ap_thm(t, @term_syntax.parse_term("(x : A)"))
  }), t25, t24, t23, @tactics.disch_tac, t22, @tactics.gen_tac, t21, t20])
  thm_store.set("EQ_EMPTY#v1", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ P : (A) -> Bool, ({(x : A) | P(x)} == {}) == (∀ x : A, !P(x))"), t26))
}

///|
/// DIFF_INTER
fn step_7() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([]))
  let t28 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), thm_store.get("EQ_EMPTY#v1")]))
  let t29 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("DIFF"), @sets.thm("INTER"), @sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), t28, t27])
  thm_store.set("DIFF_INTER", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ B : (A) -> Bool, ∀ C : (A) -> Bool, (INTER(DIFF(A, B), C) == {}) == SUBSET(INTER(A, C), B)"), t29))
}

///|
/// SUB_IMP_INTER
fn step_8() -> Unit raise {
  let t30 = @meson.meson_tac(@list.List([@sets.thm("INTER_COMM")]))
  let t31 = @meson.meson_tac(@list.List([]))
  let t32 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.subconj_tac, @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), t31, t30])
  thm_store.set("SUB_IMP_INTER", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ B : (A) -> Bool, ∀ C : (A) -> Bool, (SUBSET(A, B) → SUBSET(INTER(A, C), B)) && (SUBSET(A, B) → SUBSET(INTER(C, A), B))"), t32))
}

///|
/// SUBSET_UNIONS_INSERT
fn step_9() -> Unit raise {
  let t33 = @list.List([@tactics_ext.disch_all_tac, @sets.set_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("SUBSET"), @sets.thm("INSERT")]))])
  thm_store.set("SUBSET_UNIONS_INSERT", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ B : (A) -> Bool, ∀ C : ((A) -> Bool) -> Bool, SUBSET(A, UNIONS(INSERT(B, C))) == SUBSET(DIFF(A, B), UNIONS(C))"), t33))
}

///|
/// UNIONS_DELETE2
fn step_10() -> Unit raise {
  let t34 = @list.List([@tactics_ext.disch_all_tac, @tactics.asm_tac(@sets.set_tac)(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIONS"), @sets.thm("INTER"), @sets.thm("EMPTY"), @sets.thm("DELETE")]))])
  thm_store.set("UNIONS_DELETE2", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ B : ((A) -> Bool) -> Bool, ∀ C : (A) -> Bool, SUBSET(A, UNIONS(B)) && INTER(A, C) == {} → SUBSET(A, UNIONS(DELETE(B, C)))"), t34))
}

///|
/// finite_subset
fn step_11() -> Unit raise {
  let t51 = @meson.asm_meson_tac(@list.List([]))
  let t52 = @tactics_ext2.cho(3L)
  let t53 = @tactics_ext2.and_(3L)
  let t54 = @simp.asm_rewrite_tac(@list.List([]))
  let t55 = @tactics.disch_then(@tactics.choose_tac)
  let t56 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t57 = @meson.asm_meson_tac(@list.List([]))
  let t49 = @term_syntax.parse_term("(x : _)")
  let t58 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t59 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t60 = @meson.asm_meson_tac(@list.List([@sets.thm("FINITE_IMAGE")]))
  let t61 = @meson.asm_meson_tac(@list.List([]))
  let t62 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t43 = @term_syntax.parse_term("IMAGE((x' : (_) -> _), (B : (_) -> Bool))")
  let t63 = @tactics_ext2.cho(0L)
  let t38 = @tactics_ext2.quant_left_conv("x'")
  let t64 = @tactics_ext2.use_(0L, (x39 : @kernel.Thm) => @equal.conv_rule(t38, x39))
  let t36 = @tactics_ext2.quant_left_conv("x'")
  let t65 = @tactics_ext2.use_(0L, (x37 : @kernel.Thm) => @equal.conv_rule(t36, x37))
  let t66 = @tactics_ext2.use_(0L, (x35 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.name_conflict_conv, x35))
  let t67 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))), t66, t65, t64, t63, (x44 : @tactics.Goal) => @tactics_ext2.type_then(t43, (x40 : @kernel.Term) => @tactics.exists_tac(x40), x44), @tactics_ext2.subconj_tac, t62, @tactics_ext2.name_conflict_tac, @tactics.gen_tac, t61, @tactics_ext.disch_all_tac, @tactics.conj_tac, t60, t59, @tactics.conj_tac, t58, @tactics.gen_tac, (x50 : @tactics.Goal) => @tactics_ext2.type_then(t49, fn(x48 : @kernel.Term) -> (@tactics.Tactic) {
    ((x45 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x45))((fn(x46 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x47 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x46, x47)
      }
    })(x48))
  }, x50), t57, t56, @tactics_ext2.name_conflict_tac, @tactics.gen_tac, t55, t54, t53, t52, t51])
  thm_store.set("finite_subset", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ f : (A) -> B, ∀ B : (B) -> Bool, SUBSET(B, IMAGE(f, A)) && FINITE(B) → (∃ C : (A) -> Bool, SUBSET(C, A) && FINITE(C) && B == IMAGE(f, C))"), t67))
}

///|
/// inters_singleton
fn step_12() -> Unit raise {
  let t68 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t69 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t70 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t71 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("NOT_IN_EMPTY")]))
  let t72 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("INSERT"), @sets.thm("INTERS")])), t71, @tactics.gen_tac, t70, @tactics.gen_tac, t69, t68])
  thm_store.set("inters_singleton", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, INTERS({A}) == A"), t72))
}

///|
/// delete_empty
fn step_13() -> Unit raise {
  let t81 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t82 = @simp.asm_rewrite_tac(@list.List([]))
  let t83 = @tactics_ext2.rewr(0L)
  let t84 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) → !(a && !b)")))
  let t78 = @term_syntax.parse_term("(x' : A)")
  let t85 = @tactics_ext2.use_(0L, (x79 : @kernel.Thm) => @bool.spec(t78, x79))
  let t76 = @tactics_ext2.quant_left_conv("u")
  let t86 = @tactics_ext2.use_(0L, (x77 : @kernel.Thm) => @equal.conv_rule(t76, x77))
  let t87 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t88 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("EMPTY"), @sets.thm("INSERT"), @sets.thm("IN")])))
  let t89 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t90 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("EMPTY")]))
  let t91 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t92 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t93 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t94 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t74 = @term_syntax.parse_term("(u : A)")
  let t95 = @tactics_ext2.use_(1L, (x75 : @kernel.Thm) => @bool.gen(t74, x75))
  let t96 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t97 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY"), @sets.thm("INSERT"), @sets.thm("IN")]))
  let t98 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("EMPTY")])))
  let t99 = @tactics_ext2.use_(1L, fn(x73 : @kernel.Thm) -> @kernel.Thm raise {
    let t = x73
    @equal.ap_thm(t, @term_syntax.parse_term("(u : A)"))
  })
  let t100 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("DELETE")])), @tactics_ext.disch_all_tac, @tactics.eq_tac, @tactics_ext.disch_all_tac, t99, t98, t97, t96, t95, t94, @tactics.gen_tac, t93, t92, @tactics_ext.disch_all_tac, t91, @tactics.gen_tac, t90, t89, t88, t87, t86, t85, t84, @tactics_ext.disch_all_tac, t83, (x80 : @tactics.Goal) => @tactics_ext2.und(1L, x80), t82, t81])
  thm_store.set("delete_empty", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ x : A, (DELETE(A, x) == {}) == (!(A == {}) → A == {x})"), t100))
}

///|
/// inters_subset
fn step_14() -> Unit raise {
  let t101 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t102 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@sets.thm("INTERS"), @sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), t101])
  thm_store.set("inters_subset", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : ((A) -> Bool) -> Bool, ∀ B : ((A) -> Bool) -> Bool, SUBSET(A, B) → SUBSET(INTERS(B), INTERS(A))"), t102))
}

///|
/// delete_inters
fn step_15() -> Unit raise {
  let t111 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t112 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN"), @sets.thm("DELETE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t113 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("INTERS_SUBSET"))
  let t109 = @term_syntax.parse_term("SUBSET(INTERS(DELETE((V : ((_) -> Bool) -> Bool), (u : (_) -> Bool))), (x : (_) -> Bool))")
  let t114 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_SUBSET")]))
  let t107 = @term_syntax.parse_term("SUBSET(INTER(INTERS(DELETE((V : ((_) -> Bool) -> Bool), (u : (_) -> Bool))), u), INTERS(DELETE(V, u)))")
  let t115 = @meson.asm_meson_tac(@list.List([]))
  let t105 = @term_syntax.parse_term("(x : _) == (u : _)")
  let t116 = @simp.rewrite_tac(@list.List([thm_store.get("SUBSET_INTERS")]))
  let t117 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_SUBSET")]))
  let t103 = @term_syntax.parse_term("SUBSET(INTER(INTERS(DELETE((V : ((_) -> Bool) -> Bool), (u : (_) -> Bool))), u), u)")
  let t118 = @simp.asm_rewrite_tac(@list.List([]))
  let t119 = @tactics_ext2.use_(0L, @drule.match_mp(@misc_defs_and_lemmas.thm("INTERS_SUBSET")))
  let t120 = @tactics_ext2.use_(0L, @simp.once_rewrite_rule(@list.List([@equal.gsym(@sets.thm("IN"))])))
  let t121 = @simp.rewrite_tac(@list.List([@sets.thm("DELETE_SUBSET")]))
  let t122 = @tactics.match_mp_tac(thm_store.get("inters_subset"))
  let t123 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_INTER")]))
  let t124 = @list.List([@tactics_ext.disch_all_tac, @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM")), @tactics.conj_tac, t123, @tactics.conj_tac, t122, t121, t120, t119, t118, (x104 : @tactics.Goal) => @tactics_ext2.type_then(t103, @tactics_ext.subgoal_tac, x104), t117, t116, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, (x106 : @tactics.Goal) => @tactics_ext2.type_then(t105, @class.asm_cases_tac, x106), t115, (x108 : @tactics.Goal) => @tactics_ext2.type_then(t107, @tactics_ext.subgoal_tac, x108), t114, (x110 : @tactics.Goal) => @tactics_ext2.type_then(t109, @tactics_ext.subgoal_tac, x110), t113, t112, t111])
  thm_store.set("delete_inters", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ V : ((A) -> Bool) -> Bool, ∀ u : (A) -> Bool, V(u) → INTERS(V) == INTER(INTERS(DELETE(V, u)), u)"), t124))
}

///|
/// EQ_EMPTY
fn step_16() -> Unit raise {
  let t125 = @list.List([@meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS"), @sets.thm("IN")]))])
  thm_store.set("EQ_EMPTY", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, (A == {}) == (∀ x : A, !A(x))"), t125))
}

///|
/// UNIONS_EQ_EMPTY
fn step_17() -> Unit raise {
  let t156 = @meson.asm_meson_tac(@list.List([]))
  let t157 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t158 = @meson.asm_meson_tac(@list.List([]))
  let t159 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t160 = @meson.asm_meson_tac(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("EMPTY_EXISTS")]))
  let t154 = @tactics_ext2.quant_right_conv("x'")
  let t161 = @tactics_ext2.use_(2L, (x155 : @kernel.Thm) => @equal.conv_rule(t154, x155))
  let t162 = @meson.asm_meson_tac(@list.List([]))
  let t163 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t164 = @tactics_ext2.cho(5L)
  let t165 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t152 = @term_syntax.parse_term("(x' : (_) -> Bool) == {}")
  let t150 = @term_syntax.parse_term("(x' : _)")
  let t144 = @term_syntax.parse_term("(x : _)")
  let t166 = @tactics_ext2.copy(0L)
  let t167 = @meson.asm_meson_tac(@list.List([]))
  let t138 = @term_syntax.parse_term("(x : _)")
  let t132 = @tactics_ext2.quant_left_conv("u")
  let t168 = @tactics_ext2.use_(0L, (x133 : @kernel.Thm) => @equal.conv_rule(t132, x133))
  let t130 = @tactics_ext2.quant_left_conv("u")
  let t169 = @tactics_ext2.use_(0L, (x131 : @kernel.Thm) => @equal.conv_rule(t130, x131))
  let t170 = @tactics_ext2.cho(1L)
  let t128 = @tactics_ext2.quant_left_conv("x")
  let t171 = @tactics_ext2.use_(1L, (x129 : @kernel.Thm) => @equal.conv_rule(t128, x129))
  let t172 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t173 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t174 = @simp.asm_rewrite_tac(@list.List([]))
  let t175 = @simp.asm_rewrite_tac(@list.List([]))
  let t126 = @term_syntax.parse_term("∀ x : _, !(U : (_) -> Bool)(x)")
  let t176 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t177 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("EQ_EMPTY"), @sets.thm("UNIONS"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("INSERT"), @sets.thm("EMPTY")])), t176, @tactics.eq_tac, @tactics_ext.disch_all_tac, (x127 : @tactics.Goal) => @tactics_ext2.type_then(t126, @class.asm_cases_tac, x127), t175, t174, t173, @tactics.gen_tac, t172, @tactics_ext2.name_conflict_tac, t171, t170, t169, t168, @tactics.eq_tac, @tactics.disch_tac, (x139 : @tactics.Goal) => @tactics_ext2.type_then(t138, fn(x137 : @kernel.Term) -> (@tactics.Tactic) {
    ((x134 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x134))((fn(x135 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x136 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x135, x136)
      }
    })(x137))
  }, x139), t167, @tactics.disch_tac, t166, (x145 : @tactics.Goal) => @tactics_ext2.type_then(t144, fn(x143 : @kernel.Term) -> (@tactics.Tactic) {
    ((x140 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x140))((fn(x141 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x142 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x141, x142)
      }
    })(x143))
  }, x145), (x151 : @tactics.Goal) => @tactics_ext2.type_then(t150, fn(x149 : @kernel.Term) -> (@tactics.Tactic) {
    ((x146 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x146))((fn(x147 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x148 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x147, x148)
      }
    })(x149))
  }, x151), @tactics_ext2.proof_by_contr_tac, (x153 : @tactics.Goal) => @tactics_ext2.type_then(t152, @tactics_ext.subgoal_tac, x153), @tactics_ext2.proof_by_contr_tac, t165, t164, t163, t162, t161, t160, t159, t158, t157, t156])
  thm_store.set("UNIONS_EQ_EMPTY", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, (UNIONS(U) == {}) == (U == {} || U == {{}})"), t177))
}

///|
/// INTERS_EQ_EMPTY
fn step_18() -> Unit raise {
  let t178 = @meson.meson_tac(@list.List([]))
  let t179 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t180 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("INTERS"), thm_store.get("EQ_EMPTY"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), t179, t178])
  thm_store.set("INTERS_EQ_EMPTY", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : ((A) -> Bool) -> Bool, (INTERS(A) == {}) == (∀ x : A, ∃ a : (A) -> Bool, A(a) && !a(x))"), t180))
}

///|
/// CARD_SING_CONV
fn step_19() -> Unit raise {
  let t190 = @meson.asm_meson_tac(@list.List([thm_store.get("delete_empty")]))
  let t191 = @tactics.assume_tac(@sets.thm("FINITE_DELETE_IMP"))
  let t192 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")])))
  let t193 = @tactics.assume_tac(@sets.thm("HAS_SIZE_0"))
  let t194 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(SUC((a : Num)) == 1) == (a == 0)"))]))
  let t195 = @simp.asm_simp_tac(@list.List([@misc_defs_and_lemmas.thm("CARD_DELETE_CHOICE")]))
  let t188 = @term_syntax.parse_term("SUC(CARD(DELETE((X : (_) -> Bool), CHOICE(X)))) == 1")
  let t196 = @meson.asm_meson_tac(@list.List([@sets.thm("CARD_CLAUSES"), @int.arith_rule(@term_syntax.parse_term("!(0 == 1)"))]))
  let t186 = @term_syntax.parse_term("!((X : (_) -> Bool) == {})")
  let t184 = @term_syntax.parse_term("CHOICE((X : (_) -> Bool))")
  let t197 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE"), @sets.thm("SING")])), @tactics_ext.disch_all_tac, (x185 : @tactics.Goal) => @tactics_ext2.type_then(t184, (x181 : @kernel.Term) => @tactics.exists_tac(x181), x185), (x187 : @tactics.Goal) => @tactics_ext2.type_then(t186, @tactics_ext.subgoal_tac, x187), t196, @tactics_ext.disch_all_tac, (x189 : @tactics.Goal) => @tactics_ext2.type_then(t188, @tactics_ext.subgoal_tac, x189), t195, t194, t193, t192, t191, t190])
  thm_store.set("CARD_SING_CONV", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, HAS_SIZE(X, 1) → SING(X)"), t197))
}

///|
/// countable_prod
fn step_20() -> Unit raise {
  let t227 = @meson.asm_meson_tac(@list.List([]))
  let t228 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t225 = @term_syntax.parse_term("((x' : _), (x'' : _))")
  let t229 = @tactics_ext2.cho(2L)
  let t230 = @tactics_ext2.cho(3L)
  let t231 = @tactics_ext2.rewr(3L)
  let t232 = @tactics_ext2.rewr(2L)
  let t219 = @term_syntax.parse_term("(b : _)")
  let t213 = @term_syntax.parse_term("(a : _)")
  let t233 = @tactics_ext2.and_(2L)
  let t234 = @tactics_ext2.cho(2L)
  let t235 = @tactics_ext2.cho(2L)
  let t207 = @term_syntax.parse_term("fn { (u, v) => ((f : (_) -> _)(u), (f' : (_) -> _)(v)) }")
  let t236 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t237 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("NUM2_COUNTABLE"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t202 = @term_syntax.parse_term("{((m : Num), (n : Num)) | true}")
  let t238 = @tactics_ext2.cho(1L)
  let t239 = @tactics_ext2.cho(0L)
  let t240 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@sets.thm("COUNTABLE"), @sets.thm("GE_C"), @sets.thm("IN_UNIV")])))
  let t241 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("COUNTABLE"), @sets.thm("GE_C"), @sets.thm("IN_UNIV")])))
  let t198 = @term_syntax.parse_type("A")
  let t242 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.imatch_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("(Num, Num)"), t198)]), @misc_defs_and_lemmas.thm("COUNTABLE_IMAGE"))), t241, t240, t239, t238, (x203 : @tactics.Goal) => @tactics_ext2.type_then(t202, (x199 : @kernel.Term) => @tactics.exists_tac(x199), x203), t237, t236, (x208 : @tactics.Goal) => @tactics_ext2.type_then(t207, (x204 : @kernel.Term) => @tactics.exists_tac(x204), x208), @tactics_ext.disch_all_tac, t235, t234, t233, (x214 : @tactics.Goal) => @tactics_ext2.type_then(t213, fn(x212 : @kernel.Term) -> (@tactics.Tactic) {
    ((x209 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x209))((fn(x210 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x211 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x210, x211)
      }
    })(x212))
  }, x214), (x220 : @tactics.Goal) => @tactics_ext2.type_then(t219, fn(x218 : @kernel.Term) -> (@tactics.Tactic) {
    ((x215 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x215))((fn(x216 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x217 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x216, x217)
      }
    })(x218))
  }, x220), fn(x221 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x221.0, x221.1)
  }, t232, t231, t230, t229, (x226 : @tactics.Goal) => @tactics_ext2.type_then(t225, (x222 : @kernel.Term) => @tactics.exists_tac(x222), x226), t228, t227])
  thm_store.set("countable_prod", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ B : (B) -> Bool, COUNTABLE(A) && COUNTABLE(B) → COUNTABLE({((a : A), (b : B)) | A(a) && B(b)})"), t242))
}

///|
/// IMAGE_I
fn step_21() -> Unit raise {
  let t243 = @meson.asm_meson_tac(@list.List([]))
  let t244 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t245 = @tactics.then_tac(@tactics.match_mp_tac(@class.thm("EQ_EXT")), @tactics.gen_tac)
  let t246 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @trivia.thm("I_DEF")])), @tactics.gen_tac, t245, t244, t243])
  thm_store.set("IMAGE_I", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, IMAGE(I, A) == A"), t246))
}

///|
/// EMPTY_NOT_EXISTS
fn step_22() -> Unit raise {
  let t247 = @list.List([@meson.meson_tac(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("EMPTY_EXISTS")]))])
  thm_store.set("EMPTY_NOT_EXISTS", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, (X == {}) == !(∃ u : A, X(u))"), t247))
}

///|
/// DIFF_SURJ
fn step_23() -> Unit raise {
  let t248 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t249 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t250 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("IN_DIFF"))]))
  let t251 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : B)"))
  let t252 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t253 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t254 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN")]))
  let t255 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("BIJ"), @sets.thm("INJ"), @sets.thm("SURJ"), @sets.thm("IN")])), @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t254, t253, t252, @tactics_ext2.name_conflict_tac, t251, t250, t249, t248])
  thm_store.set("DIFF_SURJ", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ X : (A) -> Bool, ∀ Y : (B) -> Bool, BIJ(f, X, Y) → (∀ t : (A) -> Bool, SUBSET(t, X) → IMAGE(f, DIFF(X, t)) == DIFF(Y, IMAGE(f, t)))"), t255))
}

///|
/// union_subset
fn step_24() -> Unit raise {
  let t256 = @meson.asm_meson_tac(@list.List([]))
  let t257 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@sets.thm("UNION"), @sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), t256])
  thm_store.set("union_subset", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ Z1 : (A) -> Bool, ∀ Z2 : (A) -> Bool, ∀ A : (A) -> Bool, SUBSET(UNION(Z1, Z2), A) == (SUBSET(Z1, A) && SUBSET(Z2, A))"), t257))
}

///|
/// preimage_disjoint
fn step_25() -> Unit raise {
  let t258 = @meson.asm_meson_tac(@list.List([]))
  let t259 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("EQ_EMPTY"), @sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t260 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t261 = @simp.rewrite_tac(@list.List([thm_store.get("EQ_EMPTY")]))
  let t262 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("preimage")])), t261, @tactics_ext.disch_all_tac, t260, t259, t258])
  thm_store.set("preimage_disjoint", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ A : (B) -> Bool, ∀ B : (B) -> Bool, ∀ X : (A) -> Bool, INTER(A, B) == {} → INTER(preimage(X, f, A), preimage(X, f, B)) == {}"), t262))
}

///|
/// preimage_union
fn step_26() -> Unit raise {
  let t263 = @meson.meson_tac(@list.List([]))
  let t264 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("preimage"), @sets.thm("IMAGE"), @sets.thm("UNION"), @sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), t263])
  thm_store.set("preimage_union", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ A : (B) -> Bool, ∀ B : (B) -> Bool, ∀ X : (A) -> Bool, ∀ Z : (A) -> Bool, SUBSET(Z, UNION(preimage(X, f, A), preimage(X, f, B))) == (SUBSET(Z, X) && SUBSET(IMAGE(f, Z), UNION(A, B)))"), t264))
}

///|
/// subset_preimage
fn step_27() -> Unit raise {
  let t265 = @meson.meson_tac(@list.List([]))
  let t266 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("preimage"), @sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), t265])
  thm_store.set("subset_preimage", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ A : (B) -> Bool, ∀ X : (A) -> Bool, ∀ Z : (A) -> Bool, SUBSET(Z, preimage(X, f, A)) == (SUBSET(Z, X) && SUBSET(IMAGE(f, Z), A))"), t266))
}

///|
/// preimage_unions
fn step_28() -> Unit raise {
  let t267 = @meson.meson_tac(@list.List([]))
  let t268 = @simp.rewrite_tac(@list.List([thm_store.get("Q_ELIM_THM"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t269 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t270 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t271 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("preimage"), @sets.thm("IN")]))
  let t272 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE")]))
  let t273 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("preimage"), @sets.thm("IN_UNIONS")])), t272, t271, @tactics_ext.disch_all_tac, t270, @tactics_ext.disch_all_tac, t269, t268, t267])
  thm_store.set("preimage_unions", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ dom : (A) -> Bool, ∀ f : (A) -> B, ∀ C : ((B) -> Bool) -> Bool, preimage(dom, f, UNIONS(C)) == UNIONS(IMAGE(preimage(dom, f), C))"), t273))
}

///|
/// preimage_subset
fn step_29() -> Unit raise {
  let t274 = @meson.meson_tac(@list.List([]))
  let t275 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t276 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("in_preimage")])), t275, t274])
  thm_store.set("preimage_subset", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ X : (A) -> Bool, ∀ A : (B) -> Bool, ∀ B : (B) -> Bool, SUBSET(A, B) → SUBSET(preimage(X, f, A), preimage(X, f, B))"), t276))
}

///|
/// INTER_THM
fn step_30() -> Unit raise {
  let t277 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_COMM")]))
  let t278 = @tactics.then_tac(@tactics.match_mp_tac(@class.thm("EQ_EXT")), @tactics.beta_tac)
  let t279 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("INTER_COMM")])), @tactics.gen_tac, t278, t277])
  thm_store.set("INTER_THM", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ((B : (A) -> Bool) => INTER(B, X)) == INTER(X) && ((B : (A) -> Bool) => INTER(X, B)) == INTER(X)"), t279))
}

///|
/// REAL_SUM_SQUARE_POS
fn step_31() -> Unit raise {
  let t280 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LE_SQUARE")]))
  let t281 = @list.List([@tactics_ext.disch_all_tac, @tactics.match_mp_tac(@analysis.thm("SUM_POS_GEN")), @tactics_ext.disch_all_tac, @tactics.beta_tac, t280])
  thm_store.set("REAL_SUM_SQUARE_POS", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ m : Num, ∀ n : Num, ∀ x : (Num) -> Real, real_of_num(0) <= sum((m, n), (i : Num) => x(i) * x(i))"), t281))
}

///|
/// twopow_pos
fn step_32() -> Unit raise {
  let t282 = @simp.asm_rewrite_tac(@list.List([@float.thm("TWOPOW_NEG")]))
  let t283 = @tactics_ext2.cho(0L)
  let t284 = @simp.asm_rewrite_tac(@list.List([@float.thm("TWOPOW_POS")]))
  let t285 = @tactics_ext2.cho(0L)
  let t286 = @list.List([@tactics.gen_tac, @tactics.disj_cases_tac(@bool.spec(@term_syntax.parse_term("(n : Int)"), @int.thm("INT_IMAGE"))), t285, t284, @tactics_ext2.reduce_tac, @int.arith_tac, t283, t282, @tactics_ext2.reduce_tac, @int.arith_tac])
  thm_store.set("twopow_pos", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Int, real_of_num(0) < twopow(n)"), t286))
}

///|
/// twopow_double
fn step_33() -> Unit raise {
  let t287 = @simp.rewrite_tac(@list.List([@float.thm("REAL_RINV_2")]))
  let t288 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * (cc : Real)) == a * cc * b"))]))
  let t289 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@float.thm("TWOPOW_NEG"), @real.thm("REAL_POW_ADD"), @analysis.thm("POW_1"), @real.thm("REAL_INV_MUL")])), t288, t287, @calc_rat.real_arith_tac])
  thm_store.set("twopow_double", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, real_of_num(2) * twopow(-int_of_num(n + 1)) == twopow(-int_of_num(n))"), t289))
}

///|
/// min_finite
fn step_34() -> Unit raise {
  let t346 = @tactics_ext2.rewr(11L)
  let t342 = @term_syntax.parse_term("(x : _)")
  let t347 = @simp.rewrite_tac(@list.List([@sets.thm("DELETE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t348 = @simp.asm_rewrite_tac(@list.List([]))
  let t335 = @term_syntax.parse_term("(x : _) == CHOICE((X : (_) -> Bool))")
  let t349 = @simp.asm_rewrite_tac(@list.List([]))
  let t350 = @tactics_ext2.imatch_mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("CHOICE_DEF")))
  let t351 = @meson.asm_meson_tac(@list.List([]))
  let t352 = @simp.asm_rewrite_tac(@list.List([]))
  let t332 = @term_syntax.parse_term("(x : _) == CHOICE((X : (_) -> Bool))")
  let t353 = @simp.rewrite_tac(@list.List([@sets.thm("DELETE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t354 = @meson.meson_tac(@list.List([]))
  let t355 = @simp.rewrite_tac(@list.List([@sets.thm("DELETE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t328 = @term_syntax.parse_term("if (delta : Real) < CHOICE((X : (Real) -> Bool)) { delta } else { CHOICE(X) }")
  let t356 = @tactics_ext2.cho(0L)
  let t357 = @tactics_ext2.rewr(0L)
  let t358 = @tactics.disch_then(fn(x323 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x323
    @simp.asm_rewrite_tac(@list.List([t_1, @sets.thm("CARD_CLAUSES")]))
  })
  let t359 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → !(a : Bool)) → a → !b")))
  let t360 = @simp.asm_rewrite_tac(@list.List([]))
  let t361 = @tactics_ext2.imatch_mp_tac(@misc_defs_and_lemmas.thm("CARD_DELETE_CHOICE"))
  let t362 = @tactics.disch_then(fn(x321 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x321
    @simp.rewrite_tac(@list.List([@equal.gsym(t)]))
  })
  let t363 = @tactics_ext2.copy(3L)
  let t364 = @tactics_ext2.imatch_mp_tac(@int.arith_rule(@term_syntax.parse_term("SUC((x : Num)) == SUC((y : Num)) → x == y")))
  let t365 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) && (b : Bool) → b && a")))
  let t366 = @tactics_ext2.rewr(3L)
  let t367 = @simp.asm_rewrite_tac(@list.List([]))
  let t368 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_DELETE"), @sets.thm("HAS_SIZE")]))
  let t318 = @term_syntax.parse_term("FINITE(DELETE((X : (_) -> Bool), CHOICE(X))) && !(DELETE(X, CHOICE(X)) == {}) && HAS_SIZE(DELETE(X, CHOICE(X)), (k : Num))")
  let t369 = @simp.asm_rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("IN_SING"))]))
  let t316 = @term_syntax.parse_term("(x : _)")
  let t370 = @tactics_ext2.cho(5L)
  let t371 = @simp.rewrite_tac(@list.List([@sets.thm("SING")]))
  let t372 = @meson.asm_meson_tac(@list.List([@sets.thm("HAS_SIZE")]))
  let t373 = @tactics_ext2.imatch_mp_tac(thm_store.get("CARD_SING_CONV"))
  let t311 = @term_syntax.parse_term("SING((X : (_) -> Bool))")
  let t374 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("SUC(0) == 1"))])))
  let t375 = @tactics_ext2.rewr(3L)
  let t376 = @class.asm_cases_tac(@term_syntax.parse_term("(k : Num) == 0"))
  let t309 = @term_syntax.parse_term("DELETE((X : (_) -> Bool), CHOICE(X))")
  let t377 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE")])))
  let t378 = @meson.asm_meson_tac(@list.List([]))
  let t379 = @simp.asm_rewrite_tac(@list.List([@sets.thm("EMPTY")]))
  let t380 = @simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE_0")]))
  let t381 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("k"))
  let t382 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t383 = @simp.asm_rewrite_tac(@list.List([@sets.thm("HAS_SIZE")]))
  let t384 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t302 = @term_syntax.parse_term("CARD((X : (_) -> Bool))")
  let t296 = @term_syntax.parse_term("(X : _)")
  let t290 = @term_syntax.parse_term("(∀ X : (Real) -> Bool, ∀ k : Num, FINITE(X) && !(X == {}) && HAS_SIZE(X, k) → (∃ delta : Real, X(delta) && (∀ x : Real, X(x) → delta <= x))) → (∀ X : (Real) -> Bool, FINITE(X) && !(X == {}) → (∃ delta : Real, X(delta) && (∀ x : Real, X(x) → delta <= x)))")
  thm_store.set("min_finite", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (Real) -> Bool, FINITE(X) && !(X == {}) → (∃ delta : Real, X(delta) && (∀ x : Real, X(x) → delta <= x))"), @list.List([(x291 : @tactics.Goal) => @tactics_ext2.type_then(t290, @tactics_ext.subgoal_tac, x291), @tactics.disch_tac, @tactics_ext.disch_all_tac, (x297 : @tactics.Goal) => @tactics_ext2.type_then(t296, fn(x295 : @kernel.Term) -> (@tactics.Tactic) {
    ((x292 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x292))((fn(x293 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x294 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x293, x294)
      }
    })(x295))
  }, x297), (x303 : @tactics.Goal) => @tactics_ext2.type_then(t302, fn(x301 : @kernel.Term) -> (@tactics.Tactic) {
    ((x298 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x298))((fn(x299 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x300 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x299, x300)
      }
    })(x301))
  }, x303), (x304 : @tactics.Goal) => @tactics_ext2.und(0L, x304), t384, t383, t382, t381, @nums.induct_tac, t380, @tactics_ext.disch_all_tac, t379, t378, @tactics_ext.disch_all_tac, t377, (x310 : @tactics.Goal) => @tactics_ext2.type_then(t309, fn(x308 : @kernel.Term) -> (@tactics.Tactic) {
    ((x305 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x305))((fn(x306 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x307 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x306, x307)
      }
    })(x308))
  }, x310), t376, t375, t374, (x312 : @tactics.Goal) => @tactics_ext2.type_then(t311, @tactics_ext.subgoal_tac, x312), t373, t372, t371, @tactics.disch_tac, t370, (x317 : @tactics.Goal) => @tactics_ext2.type_then(t316, (x313 : @kernel.Term) => @tactics.exists_tac(x313), x317), t369, @calc_rat.real_arith_tac, (x319 : @tactics.Goal) => @tactics_ext2.type_then(t318, @tactics_ext.subgoal_tac, x319), t368, t367, t366, t365, @tactics_ext2.subconj_tac, t364, t363, (x320 : @tactics.Goal) => @tactics_ext2.und(3L, x320), t362, t361, t360, t359, t358, @tactics.disch_tac, t357, t356, @tactics.all_tac, (x329 : @tactics.Goal) => @tactics_ext2.type_then(t328, (x325 : @kernel.Term) => @tactics.exists_tac(x325), x329), @class.cond_cases_tac, @tactics.conj_tac, (x330 : @tactics.Goal) => @tactics_ext2.und(0L, x330), t355, t354, @tactics.gen_tac, (x331 : @tactics.Goal) => @tactics_ext2.und(0L, x331), t353, @tactics_ext.disch_all_tac, (x333 : @tactics.Goal) => @tactics_ext2.type_then(t332, @class.asm_cases_tac, x333), t352, (x334 : @tactics.Goal) => @tactics_ext2.und(6L, x334), @calc_rat.real_arith_tac, t351, @tactics_ext2.subconj_tac, t350, t349, @tactics.disch_tac, @tactics_ext.disch_all_tac, (x336 : @tactics.Goal) => @tactics_ext2.type_then(t335, @class.asm_cases_tac, x336), t348, @calc_rat.real_arith_tac, (x337 : @tactics.Goal) => @tactics_ext2.und(0L, x337), t347, @tactics_ext.disch_all_tac, (x343 : @tactics.Goal) => @tactics_ext2.type_then(t342, fn(x341 : @kernel.Term) -> (@tactics.Tactic) {
    ((x338 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(11L, x338))((fn(x339 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x340 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x339, x340)
      }
    })(x341))
  }, x343), t346, (x344 : @tactics.Goal) => @tactics_ext2.und(11L, x344), (x345 : @tactics.Goal) => @tactics_ext2.und(6L, x345), @calc_rat.real_arith_tac])))
}

///|
/// min_finite_delta
fn step_35() -> Unit raise {
  let t395 = @term_syntax.parse_term("(c : Real) + real_of_num(1)")
  let t397 = @simp.asm_rewrite_tac(@list.List([@sets.thm("EMPTY")]))
  let t398 = @tactics_ext2.rewr(2L)
  let t399 = @meson.asm_meson_tac(@list.List([]))
  let t400 = @simp.asm_rewrite_tac(@list.List([]))
  let t390 = @term_syntax.parse_term("(delta : _)")
  let t401 = @tactics_ext2.cho(0L)
  let t402 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("min_finite")))
  let t403 = @tactics_ext2.join(0L, 2L)
  let t385 = @term_syntax.parse_term("!((X : (_) -> Bool) == {})")
  thm_store.set("min_finite_delta", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ c : Real, ∀ X : (Real) -> Bool, FINITE(X) && (∀ x : Real, X(x) → c < x) → (∃ delta : Real, c < delta && (∀ x : Real, X(x) → delta <= x))"), @list.List([@tactics_ext.disch_all_tac, (x386 : @tactics.Goal) => @tactics_ext2.type_then(t385, @class.asm_cases_tac, x386), t403, t402, t401, (x391 : @tactics.Goal) => @tactics_ext2.type_then(t390, (x387 : @kernel.Term) => @tactics.exists_tac(x387), x391), t400, t399, t398, t397, (x396 : @tactics.Goal) => @tactics_ext2.type_then(t395, (x392 : @kernel.Term) => @tactics.exists_tac(x392), x396), @calc_rat.real_arith_tac])))
}

///|
/// union_closed_interval
fn step_36() -> Unit raise {
  let t406 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t407 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t408 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@sets.thm("UNION"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), t407, t406, (x404 : @tactics.Goal) => @tactics_ext2.und(0L, x404), (x405 : @tactics.Goal) => @tactics_ext2.und(1L, x405), @calc_rat.real_arith_tac])
  thm_store.set("union_closed_interval", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∀ c : Real, a <= b && b <= c → UNION({(x : Real) | a <= x && x < b}, {(x : Real) | b <= x && x <= c}) == {(x : Real) | a <= x && x <= c}"), t408))
}

///|
/// real_half_LT
fn step_37() -> Unit raise {
  let t414 = @list.List([@tactics_ext.disch_all_tac, @simp.gen_rewrite_tac(fn(x409 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s410 = @equal.rand_conv(x409)
    fn(x411 : @kernel.Term) -> @kernel.Thm raise {
      s410(x411)
    }
  }, @list.List([@equal.gsym(@analysis.thm("REAL_HALF_DOUBLE"))])), (x412 : @tactics.Goal) => @tactics_ext2.und(0L, x412), (x413 : @tactics.Goal) => @tactics_ext2.und(1L, x413), @calc_rat.real_arith_tac])
  thm_store.set("real_half_LT", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, x < z / real_of_num(2) && y < z / real_of_num(2) → x + y < z"), t414))
}

///|
/// real_half_LE
fn step_38() -> Unit raise {
  let t420 = @list.List([@tactics_ext.disch_all_tac, @simp.gen_rewrite_tac(fn(x415 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s416 = @equal.rand_conv(x415)
    fn(x417 : @kernel.Term) -> @kernel.Thm raise {
      s416(x417)
    }
  }, @list.List([@equal.gsym(@analysis.thm("REAL_HALF_DOUBLE"))])), (x418 : @tactics.Goal) => @tactics_ext2.und(0L, x418), (x419 : @tactics.Goal) => @tactics_ext2.und(1L, x419), @calc_rat.real_arith_tac])
  thm_store.set("real_half_LE", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, x < z / real_of_num(2) && y <= z / real_of_num(2) → x + y < z"), t420))
}

///|
/// real_half_EL
fn step_39() -> Unit raise {
  let t426 = @list.List([@tactics_ext.disch_all_tac, @simp.gen_rewrite_tac(fn(x421 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s422 = @equal.rand_conv(x421)
    fn(x423 : @kernel.Term) -> @kernel.Thm raise {
      s422(x423)
    }
  }, @list.List([@equal.gsym(@analysis.thm("REAL_HALF_DOUBLE"))])), (x424 : @tactics.Goal) => @tactics_ext2.und(0L, x424), (x425 : @tactics.Goal) => @tactics_ext2.und(1L, x425), @calc_rat.real_arith_tac])
  thm_store.set("real_half_EL", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, x <= z / real_of_num(2) && y < z / real_of_num(2) → x + y < z"), t426))
}

///|
/// real_half_LLE
fn step_40() -> Unit raise {
  let t432 = @list.List([@tactics_ext.disch_all_tac, @simp.gen_rewrite_tac(fn(x427 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s428 = @equal.rand_conv(x427)
    fn(x429 : @kernel.Term) -> @kernel.Thm raise {
      s428(x429)
    }
  }, @list.List([@equal.gsym(@analysis.thm("REAL_HALF_DOUBLE"))])), (x430 : @tactics.Goal) => @tactics_ext2.und(0L, x430), (x431 : @tactics.Goal) => @tactics_ext2.und(1L, x431), @calc_rat.real_arith_tac])
  thm_store.set("real_half_LLE", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, ∀ z : Real, x <= z / real_of_num(2) && y <= z / real_of_num(2) → x + y <= z"), t432))
}

///|
/// interval_finite
fn step_41() -> Unit raise {
  let t441 = @simp.asm_rewrite_tac(@list.List([]))
  let t442 = @tactics.exists_tac(@term_syntax.parse_term("(j : Num)"))
  let t443 = @meson.asm_meson_tac(@list.List([]))
  let t444 = @tactics_ext2.and_(1L)
  let t445 = @tactics.disch_then(@tactics.choose_tac)
  let t446 = @simp.asm_rewrite_tac(@list.List([@analysis.thm("REAL_NEG_NEG")]))
  let t447 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num)"))
  let t448 = @tactics_ext2.and_(1L)
  let t449 = @tactics.disch_then(@tactics.choose_tac)
  let t450 = @simp.asm_rewrite_tac(@list.List([@analysis.thm("REAL_LE"), @arith.thm("LE_0")]))
  let t451 = @tactics.exists_tac(@term_syntax.parse_term("(x : Num)"))
  let t452 = @simp.asm_rewrite_tac(@list.List([]))
  let t453 = @tactics_ext2.and_(1L)
  let t454 = @tactics.disch_then(@tactics.choose_tac)
  let t455 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) && ((c : Bool) → b) → a || c → b")))
  let t456 = @simp.rewrite_tac(@list.List([@realax.thm("real_abs")]))
  let t457 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t458 = @analysis.expand_tac("inter")
  let t459 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("UNION")]))
  let t460 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : Real)"))
  let t461 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t462 = @tactics.disch_then(fn(x436 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x436
    @tactics.match_mp_tac(t_1)
  })
  let t463 = @tactics.disch_then(fn(x434 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x434
    @simp.rewrite_tac(@list.List([t]))
  })
  let t464 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ a : (Real) -> Bool, ∀ b : (Real) -> Bool, a == b → FINITE(a) → FINITE(b)"))
  let t465 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@equal.gsym(@sets.thm("FINITE_UNION"))])))
  let t466 = @tactics_ext2.join(1L, 2L)
  let t467 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_NUMSEG_LE")]))
  let t468 = @analysis.expand_tac("inter")
  let t469 = @tactics.match_mp_tac(@sets.thm("FINITE_IMAGE_EXPAND"))
  let t470 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("FINITE({(y : Real) | ∃ x : Num, IN(x, (inter : (Num) -> Bool)) && y == -real_of_num(x)})"))
  let t471 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_NUMSEG_LE")]))
  let t472 = @analysis.expand_tac("inter")
  let t473 = @tactics.match_mp_tac(@sets.thm("FINITE_IMAGE_EXPAND"))
  let t474 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("FINITE({(y : Real) | ∃ x : Num, IN(x, (inter : (Num) -> Bool)) && y == real_of_num(x)})"))
  let t475 = @list.List([@tactics.gen_tac, @simp.abbrev_tac(@term_syntax.parse_term("(inter : (Num) -> Bool) == {(n : Num) | n <= (N : Num)}")), t474, t473, t472, t471, t470, t469, t468, t467, @tactics_ext.disch_all_tac, t466, t465, (x433 : @tactics.Goal) => @tactics_ext2.und(1L, x433), t464, @tactics_ext.rep_gen_tac, t463, t462, t461, t460, t459, t458, t457, t456, @tactics.eq_tac, t455, @tactics.conj_tac, t454, t453, t452, t451, t450, t449, t448, t447, t446, @class.cond_cases_tac, (x438 : @tactics.Goal) => @tactics_ext2.und(3L, x438), @tactics_ext2.reduce_tac, @int.arith_tac, @tactics_ext2.reduce_tac, t445, t444, (x439 : @tactics.Goal) => @tactics_ext2.und(2L, x439), @class.cond_cases_tac, t443, @tactics.disch_tac, @tactics.disj2_tac, t442, t441, (x440 : @tactics.Goal) => @tactics_ext2.und(3L, x440), @calc_rat.real_arith_tac])
  thm_store.set("interval_finite", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ N : Num, FINITE({(x : Real) | ∃ j : Num, abs(x) == real_of_num(j) && j <= N})"), t475))
}

///|
/// euclid_add_closure
fn step_42() -> Unit raise {
  let t476 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) + real_of_num(0) == real_of_num(0)"))]))
  let t477 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_plus")])), t476])
  thm_store.set("euclid_add_closure", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ n : Num, euclid_euclid(n, f) && euclid_euclid(n, g) → euclid_euclid(n, f + g)"), t477))
}

///|
/// euclid_scale_closure
fn step_43() -> Unit raise {
  let t478 = @meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) * real_of_num(0) == real_of_num(0)"))]))
  let t479 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_scale")])), t478])
  thm_store.set("euclid_scale_closure", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ t : Real, ∀ f : (Num) -> Real, euclid_euclid(n, f) → euclid_euclid(n, euclid_euclid_scale(t, f))"), t479))
}

///|
/// euclid_neg_closure
fn step_44() -> Unit raise {
  let t480 = @simp.asm_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-(x : Real) == real_of_num(0)) == (x == real_of_num(0))"))]))
  let t481 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_neg")])), @tactics_ext.disch_all_tac, t480])
  thm_store.set("euclid_neg_closure", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ n : Num, euclid_euclid(n, f) → euclid_euclid(n, -f)"), t481))
}

///|
/// euclid_sub_closure
fn step_45() -> Unit raise {
  let t482 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) - real_of_num(0) == real_of_num(0)"))]))
  let t483 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_minus")])), t482])
  thm_store.set("euclid_sub_closure", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ n : Num, euclid_euclid(n, f) && euclid_euclid(n, g) → euclid_euclid(n, f - g)"), t483))
}

///|
/// neg_dim
fn step_46() -> Unit raise {
  let t484 = @simp.asm_rewrite_tac(@list.List([]))
  let t485 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) == real_of_num(0)) == (-x == real_of_num(0))"))]))
  let t486 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_neg")]))
  let t487 = @simp.rewrite_tac(@list.List([thm_store.get("euclid_neg_closure")]))
  let t488 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac, t487, t486, @tactics_ext.disch_all_tac, t485, t484])
  thm_store.set("neg_dim", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ n : Num, euclid_euclid(n, f) == euclid_euclid(n, -f)"), t488))
}

///|
/// euclid_updim
fn step_47() -> Unit raise {
  let t489 = @meson.meson_tac(@list.List([@arith.thm("LE_TRANS")]))
  let t490 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid")])), t489])
  thm_store.set("euclid_updim", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ m : Num, ∀ n : Num, m <= n && euclid_euclid(m, f) → euclid_euclid(n, f)"), t490))
}

///|
/// euclidean_add_closure
fn step_48() -> Unit raise {
  let t495 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_add_closure"), thm_store.get("euclid_updim")]))
  let t496 = @tactics.assume_tac(@int.arith_rule(@term_syntax.parse_term("(n' : Num) <= (n : Num) + n'")))
  let t497 = @tactics.assume_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) <= n + (n' : Num)")))
  let t498 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) + (n' : Num)"))
  let t493 = @term_syntax.parse_term("(op_q : ((_) -> Bool) -> Bool)")
  let t491 = @term_syntax.parse_term("euclid_euclid")
  let t499 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")])), @tactics_ext.disch_all_tac, (x492 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t491, @tactics.choose_tac, x492), (x494 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t493, @tactics.choose_tac, x494), t498, t497, t496, t495])
  thm_store.set("euclidean_add_closure", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, euclid_euclidean(f) && euclid_euclidean(g) → euclid_euclidean(f + g)"), t499))
}

///|
/// euclidean_sub_closure
fn step_49() -> Unit raise {
  let t504 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_sub_closure"), thm_store.get("euclid_updim")]))
  let t505 = @tactics.assume_tac(@int.arith_rule(@term_syntax.parse_term("(n' : Num) <= (n : Num) + n'")))
  let t506 = @tactics.assume_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) <= n + (n' : Num)")))
  let t507 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) + (n' : Num)"))
  let t502 = @term_syntax.parse_term("(op_q : ((_) -> Bool) -> Bool)")
  let t500 = @term_syntax.parse_term("euclid_euclid")
  let t508 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")])), @tactics_ext.disch_all_tac, (x501 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t500, @tactics.choose_tac, x501), (x503 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t502, @tactics.choose_tac, x503), t507, t506, t505, t504])
  thm_store.set("euclidean_sub_closure", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, euclid_euclidean(f) && euclid_euclidean(g) → euclid_euclidean(f - g)"), t508))
}

///|
/// euclidean_scale_closure
fn step_50() -> Unit raise {
  let t509 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_scale_closure")]))
  let t510 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t511 = @tactics.disch_then(@tactics.choose_tac)
  let t512 = @tactics.repeat_tac(@tactics.gen_tac)
  let t513 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")])), t512, t511, t510, t509])
  thm_store.set("euclidean_scale_closure", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ s : Real, ∀ f : (Num) -> Real, euclid_euclidean(f) → euclid_euclidean(euclid_euclid_scale(s, f))"), t513))
}

///|
/// euclidean_neg_closure
fn step_51() -> Unit raise {
  let t514 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_neg_closure")]))
  let t515 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t516 = @tactics.disch_then(@tactics.choose_tac)
  let t517 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")])), @tactics.gen_tac, t516, t515, t514])
  thm_store.set("euclidean_neg_closure", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, euclid_euclidean(f) → euclid_euclidean(-f)"), t517))
}

///|
/// euclid_add_comm
fn step_52() -> Unit raise {
  let t518 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (b : Real) == b + a"))]))])
  thm_store.set("euclid_add_comm", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, f + g == g + f"), t518))
}

///|
/// euclid_add_assoc
fn step_53() -> Unit raise {
  let t519 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (b : Real) + (c : Real) == a + (b + c)"))]))])
  thm_store.set("euclid_add_assoc", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ h : (Num) -> Real, f + g + h == f + (g + h)"), t519))
}

///|
/// euclid_lzero
fn step_54() -> Unit raise {
  let t521 = @term_syntax.parse_type("B")
  let t522 = (@term_syntax.parse_type("Real"), t521)
  let t520 = @term_syntax.parse_type("A")
  let t523 = @tactics.accept_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("Num"), t520), t522]), @class.thm("ETA_AX")))
  let t524 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @misc_defs_and_lemmas.thm("euclid0"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) + (a : Real) == a"))])), t523])
  thm_store.set("euclid_lzero", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, euclid_euclid0 + f == f"), t524))
}

///|
/// euclid_rzero
fn step_55() -> Unit raise {
  let t526 = @term_syntax.parse_type("B")
  let t527 = (@term_syntax.parse_type("Real"), t526)
  let t525 = @term_syntax.parse_type("A")
  let t528 = @tactics.accept_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("Num"), t525), t527]), @class.thm("ETA_AX")))
  let t529 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @misc_defs_and_lemmas.thm("euclid0"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + real_of_num(0) == a"))])), t528])
  thm_store.set("euclid_rzero", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, f + euclid_euclid0 == f"), t529))
}

///|
/// euclid_ldistrib
fn step_56() -> Unit raise {
  let t530 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @misc_defs_and_lemmas.thm("euclid_scale"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) + (c : Real)) == a * b + a * c"))]))])
  thm_store.set("euclid_ldistrib", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ r : Real, euclid_euclid_scale(r, f + g) == euclid_euclid_scale(r, f) + euclid_euclid_scale(r, g)"), t530))
}

///|
/// euclid_rdistrib
fn step_57() -> Unit raise {
  let t531 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @misc_defs_and_lemmas.thm("euclid_scale"), @calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + (b : Real)) * (c : Real) == a * c + b * c"))]))])
  thm_store.set("euclid_rdistrib", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ r : Real, ∀ s : Real, euclid_euclid_scale(r + s, f) == euclid_euclid_scale(r, f) + euclid_euclid_scale(s, f)"), t531))
}

///|
/// euclid_scale_act
fn step_58() -> Unit raise {
  let t532 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_scale"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) * (c : Real) == a * (b * c)"))]))])
  thm_store.set("euclid_scale_act", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ r : Real, ∀ s : Real, ∀ f : (Num) -> Real, euclid_euclid_scale(r, euclid_euclid_scale(s, f)) == euclid_euclid_scale(r * s, f)"), t532))
}

///|
/// euclid_scale_one
fn step_59() -> Unit raise {
  let t533 = @meson.meson_tac(@list.List([@class.thm("ETA_AX")]))
  let t534 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_scale")])), @tactics_ext2.reduce_tac, t533])
  thm_store.set("euclid_scale_one", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, euclid_euclid_scale(real_of_num(1), f) == f"), t534))
}

///|
/// euclid_neg_sum
fn step_60() -> Unit raise {
  let t535 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t536 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_neg"), @misc_defs_and_lemmas.thm("euclid_minus")])), @tactics_ext.disch_all_tac, t535, @tactics.beta_tac, @calc_rat.real_arith_tac])
  thm_store.set("euclid_neg_sum", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : (Num) -> Real, ∀ y : (Num) -> Real, -x - -y == -(x - y)"), t536))
}

///|
/// trivial_lin_combo
fn step_61() -> Unit raise {
  let t537 = @tactics.then_tac(@tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT")), @tactics.beta_tac)
  let t538 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @misc_defs_and_lemmas.thm("euclid_scale")])), t537, @calc_rat.real_arith_tac])
  thm_store.set("trivial_lin_combo", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : (Num) -> Real, ∀ t : Real, euclid_euclid_scale(t, x) + euclid_euclid_scale(real_of_num(1) - t, x) == x"), t538))
}

///|
/// dot_euclid
fn step_62() -> Unit raise {
  let t544 = @tactics.accept_tac(@int.arith_rule(@term_syntax.parse_term("(q : Num) >= q")))
  let t545 = @meson.meson_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @int.arith_rule(@term_syntax.parse_term("((a : Num) <= (b : Num)) == (b >= a)"))]))
  let t546 = @tactics.undisch_tac(@term_syntax.parse_term("(n : Num) >= (q : Num)"))
  let t547 = @tactics.undisch_tac(@term_syntax.parse_term("euclid_euclid((q : Num), (f : (Num) -> Real))"))
  let t548 = @tactics.subgoal_then(@term_syntax.parse_term("(f : (Num) -> Real)((n : Num)) == real_of_num(0)"), fn(x542 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th_1 = x542
    @simp.rewrite_tac(@list.List([th_1, @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) * (a : Real) == real_of_num(0)"))]))
  })
  let t549 = @tactics.then_tac(@tactics.gen_tac, @tactics.beta_tac)
  let t550 = @tactics.subgoal_then(@term_syntax.parse_term("∀ n : Num, n >= (q : Num) → ((i : Num) => (f : (Num) -> Real)(i) * (g : (Num) -> Real)(i))(n) == real_of_num(0)"), fn(x540 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x540
    @tactics.match_mp_tac(@drule.match_mp(@analysis.thm("SUM_ZERO"))(th))
  })
  let t551 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) == real_of_num(0) → (x : Real) == x + u")))
  let t552 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@analysis.thm("SUM_TWO"))]))
  let t553 = @tactics.disch_then(@tactics.choose_tac)
  let t554 = @simp.asm_rewrite_tac(@list.List([]))
  let t539 = @term_syntax.parse_term("(p : Num)")
  let t555 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(q : Num)"), t539]), @arith.thm("LE_EXISTS")))
  let t556 = @simp.abbrev_tac(@term_syntax.parse_term("(q : Num) == min_num((P : (Num) -> Bool))"))
  let t557 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("min_least")]))
  let t558 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid(min_num((P : (Num) -> Bool)), (f : (Num) -> Real)) && euclid_euclid(min_num(P), (g : (Num) -> Real))"))
  let t559 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("min_least")]))
  let t560 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("min_num((P : (Num) -> Bool)) <= (p : Num)"))
  let t561 = @simp.asm_rewrite_tac(@list.List([]))
  let t562 = @analysis.expand_tac("P")
  let t563 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(P : (Num) -> Bool)((p : Num))"))
  let t564 = @simp.abbrev_tac(@term_syntax.parse_term("(P : (Num) -> Bool) == ((m : Num) => euclid_euclid(m, (f : (Num) -> Real)) && euclid_euclid(m, (g : (Num) -> Real)))"))
  let t565 = @tactics.repeat_tac(@tactics.gen_tac)
  let t566 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("dot")])), @float.let_tac, t565, t564, @tactics_ext.disch_all_tac, t563, t562, t561, @tactics.disch_tac, t560, t559, @tactics.disch_tac, t558, t557, @tactics_ext.disch_all_tac, t556, t555, t554, t553, t552, t551, t550, t549, @tactics.disch_tac, t548, t547, t546, t545, t544])
  thm_store.set("dot_euclid", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ p : Num, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, euclid_euclid(p, f) && euclid_euclid(p, g) → euclid_dot(f, g) == sum((0, p), (i : Num) => f(i) * g(i))"), t566))
}

///|
/// dot_updim
fn step_63() -> Unit raise {
  let t567 = @tactics.match_accept_tac(thm_store.get("dot_euclid"))
  let t568 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_updim")]))
  let t569 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num), (f : (Num) -> Real)) && euclid_euclid(n, (g : (Num) -> Real))"))
  let t570 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), @tactics_ext.disch_all_tac, t569, t568, t567])
  thm_store.set("dot_updim", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ m : Num, ∀ n : Num, m <= n && euclid_euclid(m, f) && euclid_euclid(m, g) → euclid_dot(f, g) == sum((0, n), (i : Num) => f(i) * g(i))"), t570))
}

///|
/// dot_nonneg
fn step_64() -> Unit raise {
  let t571 = @meson.asm_meson_tac(@list.List([]))
  let t572 = @tactics.assume_tac(@bool.spec(@term_syntax.parse_term("(i : Num) => (f : (Num) -> Real)(i) * f(i)"), @analysis.thm("SUM_POS")))
  let t573 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LE_SQUARE")]))
  let t574 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ n : Num, real_of_num(0) <= ((i : Num) => (f : (Num) -> Real)(i) * f(i))(n)"))
  let t575 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("dot")])), @float.let_tac, @tactics.gen_tac, t574, @tactics.beta_tac, t573, t572, t571])
  thm_store.set("dot_nonneg", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, real_of_num(0) <= euclid_dot(f, f)"), t575))
}

///|
/// dot_comm
fn step_65() -> Unit raise {
  let t576 = @class.taut(@term_syntax.parse_term("((a : Bool) && (b : Bool)) == (b && a)"))
  let t577 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (b : Real) == b * a")), t576]))
  let t578 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("dot")])), t577])
  thm_store.set("dot_comm", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, euclid_dot(f, g) == euclid_dot(g, f)"), t578))
}

///|
/// dot_neg
fn step_66() -> Unit raise {
  let t579 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) * (y : Real) == -(x * y)"))]))
  let t580 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t581 = @tactics.repeat_tac(@tactics.gen_tac)
  let t582 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_neg")]))
  let t583 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.thm("SUM_NEG"))]))
  let t584 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("neg_dim"))]))
  let t585 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("dot")])), @float.let_tac, t584, t583, t582, t581, @tactics.ap_term_tac, t580, @tactics.beta_tac, @tactics.gen_tac, t579])
  thm_store.set("dot_neg", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, euclid_dot(-f, g) == -euclid_dot(f, g)"), t585))
}

///|
/// dot_neg2
fn step_67() -> Unit raise {
  let t586 = @simp.rewrite_tac(@list.List([thm_store.get("dot_neg")]))
  let t587 = @list.List([@simp.once_rewrite_tac(@list.List([thm_store.get("dot_comm")])), t586])
  thm_store.set("dot_neg2", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, euclid_dot(f, -g) == -euclid_dot(f, g)"), t587))
}

///|
/// dot_scale
fn step_68() -> Unit raise {
  let t600 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == a * b * c"))]))
  let t601 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t602 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("SUM_CMUL"))]))
  let t603 = @simp.asm_rewrite_tac(@list.List([]))
  let t604 = @tactics.imp_res_then((x597 : @kernel.Thm) => @tactics.assume_tac(x597))(thm_store.get("dot_euclid"))
  let t605 = @meson.asm_meson_tac(@list.List([]))
  let t594 = @term_syntax.parse_term("(f : (Num) -> Real)")
  let t595 = @term_syntax.parse_term("(s : Real)")
  let t596 = @bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t595, t594]), thm_store.get("euclid_scale_closure"))
  let t606 = @tactics.assume_tac(@simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("euclid_scale")]))(t596))
  let t607 = @simp.asm_rewrite_tac(@list.List([]))
  let t608 = @tactics.subgoal_then(@term_syntax.parse_term("euclid_euclid((n : Num), (i : Num) => (s : Real) * (f : (Num) -> Real)(i)) && euclid_euclid(n, (g : (Num) -> Real))"), (x591 : @kernel.Thm) => @tactics.assume_tac(x591))
  let t609 = @tactics.disch_then(fn(x588 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x588
    let t590 = @tactics.assume_tac(@drule.match_mp(thm_store.get("dot_euclid"))(th))
    @tactics.then_tac(@tactics.assume_tac(th), t590)
  })
  let t610 = @tactics.repeat_tac(@tactics.gen_tac)
  let t611 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_scale")])), t610, t609, t608, t607, t606, t605, t604, t603, t602, @tactics.ap_term_tac, t601, @tactics.gen_tac, @tactics.beta_tac, t600])
  thm_store.set("dot_scale", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ s : Real, euclid_euclid(n, f) && euclid_euclid(n, g) → euclid_dot(euclid_euclid_scale(s, f), g) == s * euclid_dot(f, g)"), t611))
}

///|
/// dot_scale_euclidean
fn step_69() -> Unit raise {
  let t618 = @meson.meson_tac(@list.List([thm_store.get("dot_scale")]))
  let t619 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_updim")]))
  let t620 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num) + (n' : Num), (f : (Num) -> Real)) && euclid_euclid(n + n', (g : (Num) -> Real))"))
  let t621 = @tactics.assume_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) <= n + (n' : Num)")))
  let t622 = @tactics.assume_tac(@int.arith_rule(@term_syntax.parse_term("(n' : Num) <= (n : Num) + n'")))
  let t615 = @tactics.choose_then((x612 : @kernel.Thm) => @tactics.mp_tac(x612))
  let t616 = @term_syntax.parse_term("euclid_euclid")
  let t623 = @tactics.repeat_tac((x617 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t616, t615, x617))
  let t624 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")])), @tactics_ext.disch_all_tac, t623, @tactics_ext.disch_all_tac, t622, t621, t620, t619, t618])
  thm_store.set("dot_scale_euclidean", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ s : Real, euclid_euclidean(f) && euclid_euclidean(g) → euclid_dot(euclid_euclid_scale(s, f), g) == s * euclid_dot(f, g)"), t624))
}

///|
/// dot_scale2
fn step_70() -> Unit raise {
  let t625 = @meson.meson_tac(@list.List([thm_store.get("dot_scale")]))
  let t626 = @list.List([@simp.once_rewrite_tac(@list.List([thm_store.get("dot_comm")])), t625])
  thm_store.set("dot_scale2", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ s : Real, euclid_euclid(n, f) && euclid_euclid(n, g) → euclid_dot(f, euclid_euclid_scale(s, g)) == s * euclid_dot(f, g)"), t626))
}

///|
/// dot_scale2_euclidean
fn step_71() -> Unit raise {
  let t627 = @meson.meson_tac(@list.List([thm_store.get("dot_scale_euclidean")]))
  let t628 = @list.List([@simp.once_rewrite_tac(@list.List([thm_store.get("dot_comm")])), t627])
  thm_store.set("dot_scale2_euclidean", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ s : Real, euclid_euclidean(f) && euclid_euclidean(g) → euclid_dot(f, euclid_euclid_scale(s, g)) == s * euclid_dot(f, g)"), t628))
}

///|
/// dot_linear
fn step_72() -> Unit raise {
  let t635 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + (b : Real)) * (c : Real) == a * c + b * c"))]))
  let t636 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus")]))
  let t637 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.thm("EQ_EXT")), @tactics.gen_tac), @tactics.beta_tac)
  let t638 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("SUM_ADD"))]))
  let t639 = @simp.asm_rewrite_tac(@list.List([]))
  let t640 = @simp.asm_rewrite_tac(@list.List([]))
  let t633 = @term_syntax.parse_term("(h : (Num) -> Real)")
  let t634 = @term_syntax.parse_term("(f : (Num) -> Real) + (g : (Num) -> Real)")
  let t641 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t634, t633]), thm_store.get("dot_euclid")))
  let t631 = @term_syntax.parse_term("(h : (Num) -> Real)")
  let t632 = @term_syntax.parse_term("(g : (Num) -> Real)")
  let t642 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t632, t631]), thm_store.get("dot_euclid")))
  let t629 = @term_syntax.parse_term("(h : (Num) -> Real)")
  let t630 = @term_syntax.parse_term("(f : (Num) -> Real)")
  let t643 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t630, t629]), thm_store.get("dot_euclid")))
  let t644 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_add_closure")]))
  let t645 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num), (f : (Num) -> Real) + (g : (Num) -> Real))")), t644, @tactics.disch_tac, t643, t642, t641, t640, @tactics_ext.disch_all_tac, t639, t638, @tactics.ap_term_tac, t637, t636, t635])
  thm_store.set("dot_linear", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ h : (Num) -> Real, euclid_euclid(n, f) && euclid_euclid(n, g) && euclid_euclid(n, h) → euclid_dot(f + g, h) == euclid_dot(f, h) + euclid_dot(g, h)"), t645))
}

///|
/// dot_minus_linear
fn step_73() -> Unit raise {
  let t652 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) - (b : Real)) * (c : Real) == a * c - b * c"))]))
  let t653 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_minus")]))
  let t654 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.thm("EQ_EXT")), @tactics.gen_tac), @tactics.beta_tac)
  let t655 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("SUM_SUB"))]))
  let t656 = @simp.asm_rewrite_tac(@list.List([]))
  let t657 = @simp.asm_rewrite_tac(@list.List([]))
  let t650 = @term_syntax.parse_term("(h : (Num) -> Real)")
  let t651 = @term_syntax.parse_term("(f : (Num) -> Real) - (g : (Num) -> Real)")
  let t658 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t651, t650]), thm_store.get("dot_euclid")))
  let t648 = @term_syntax.parse_term("(h : (Num) -> Real)")
  let t649 = @term_syntax.parse_term("(g : (Num) -> Real)")
  let t659 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t649, t648]), thm_store.get("dot_euclid")))
  let t646 = @term_syntax.parse_term("(h : (Num) -> Real)")
  let t647 = @term_syntax.parse_term("(f : (Num) -> Real)")
  let t660 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t647, t646]), thm_store.get("dot_euclid")))
  let t661 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_sub_closure")]))
  let t662 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num), (f : (Num) -> Real) - (g : (Num) -> Real))")), t661, @tactics.disch_tac, t660, t659, t658, t657, @tactics_ext.disch_all_tac, t656, t655, @tactics.ap_term_tac, t654, t653, t652])
  thm_store.set("dot_minus_linear", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ h : (Num) -> Real, euclid_euclid(n, f) && euclid_euclid(n, g) && euclid_euclid(n, h) → euclid_dot(f - g, h) == euclid_dot(f, h) - euclid_dot(g, h)"), t662))
}

///|
/// dot_linear_euclidean
fn step_74() -> Unit raise {
  let t669 = @meson.meson_tac(@list.List([thm_store.get("dot_linear")]))
  let t670 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n'' : Num) <= (n : Num) + ((n' : Num) + n'')")), thm_store.get("euclid_updim")]))
  let t671 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num) + ((n' : Num) + (n'' : Num)), (h : (Num) -> Real))"))
  let t672 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n' : Num) <= (n : Num) + (n' + (n'' : Num))")), thm_store.get("euclid_updim")]))
  let t673 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num) + ((n' : Num) + (n'' : Num)), (g : (Num) -> Real))"))
  let t674 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) <= n + ((n' : Num) + (n'' : Num))")), thm_store.get("euclid_updim")]))
  let t675 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num) + ((n' : Num) + (n'' : Num)), (f : (Num) -> Real))"))
  let t666 = @tactics.choose_then((x663 : @kernel.Thm) => @tactics.mp_tac(x663))
  let t667 = @term_syntax.parse_term("euclid_euclid")
  let t676 = @tactics.repeat_tac((x668 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t667, t666, x668))
  let t677 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")])), @tactics_ext.disch_all_tac, t676, @tactics_ext.disch_all_tac, t675, t674, t673, t672, t671, t670, t669])
  thm_store.set("dot_linear_euclidean", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ h : (Num) -> Real, euclid_euclidean(f) && euclid_euclidean(g) && euclid_euclidean(h) → euclid_dot(f + g, h) == euclid_dot(f, h) + euclid_dot(g, h)"), t677))
}

///|
/// dot_minus_linear_euclidean
fn step_75() -> Unit raise {
  let t684 = @meson.meson_tac(@list.List([thm_store.get("dot_minus_linear")]))
  let t685 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n'' : Num) <= (n : Num) + ((n' : Num) + n'')")), thm_store.get("euclid_updim")]))
  let t686 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num) + ((n' : Num) + (n'' : Num)), (h : (Num) -> Real))"))
  let t687 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n' : Num) <= (n : Num) + (n' + (n'' : Num))")), thm_store.get("euclid_updim")]))
  let t688 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num) + ((n' : Num) + (n'' : Num)), (g : (Num) -> Real))"))
  let t689 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) <= n + ((n' : Num) + (n'' : Num))")), thm_store.get("euclid_updim")]))
  let t690 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num) + ((n' : Num) + (n'' : Num)), (f : (Num) -> Real))"))
  let t681 = @tactics.choose_then((x678 : @kernel.Thm) => @tactics.mp_tac(x678))
  let t682 = @term_syntax.parse_term("euclid_euclid")
  let t691 = @tactics.repeat_tac((x683 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t682, t681, x683))
  let t692 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")])), @tactics_ext.disch_all_tac, t691, @tactics_ext.disch_all_tac, t690, t689, t688, t687, t686, t685, t684])
  thm_store.set("dot_minus_linear_euclidean", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ h : (Num) -> Real, euclid_euclidean(f) && euclid_euclidean(g) && euclid_euclidean(h) → euclid_dot(f - g, h) == euclid_dot(f, h) - euclid_dot(g, h)"), t692))
}

///|
/// dot_linear2
fn step_76() -> Unit raise {
  let t693 = @meson.meson_tac(@list.List([thm_store.get("dot_linear")]))
  let t694 = @simp.once_rewrite_tac(@list.List([thm_store.get("dot_comm")]))
  let t695 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), t694, t693])
  thm_store.set("dot_linear2", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ h : (Num) -> Real, euclid_euclid(n, f) && euclid_euclid(n, g) && euclid_euclid(n, h) → euclid_dot(h, f + g) == euclid_dot(h, f) + euclid_dot(h, g)"), t695))
}

///|
/// dot_linear2_euclidean
fn step_77() -> Unit raise {
  let t696 = @meson.meson_tac(@list.List([thm_store.get("dot_linear_euclidean")]))
  let t697 = @simp.once_rewrite_tac(@list.List([thm_store.get("dot_comm")]))
  let t698 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), t697, t696])
  thm_store.set("dot_linear2_euclidean", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ h : (Num) -> Real, euclid_euclidean(f) && euclid_euclidean(g) && euclid_euclidean(h) → euclid_dot(h, f + g) == euclid_dot(h, f) + euclid_dot(h, g)"), t698))
}

///|
/// dot_minus_linear2
fn step_78() -> Unit raise {
  let t699 = @meson.meson_tac(@list.List([thm_store.get("dot_minus_linear")]))
  let t700 = @simp.once_rewrite_tac(@list.List([thm_store.get("dot_comm")]))
  let t701 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), t700, t699])
  thm_store.set("dot_minus_linear2", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ h : (Num) -> Real, euclid_euclid(n, f) && euclid_euclid(n, g) && euclid_euclid(n, h) → euclid_dot(h, f - g) == euclid_dot(h, f) - euclid_dot(h, g)"), t701))
}

///|
/// dot_minus_linear2_euclidean
fn step_79() -> Unit raise {
  let t702 = @meson.meson_tac(@list.List([thm_store.get("dot_minus_linear_euclidean")]))
  let t703 = @simp.once_rewrite_tac(@list.List([thm_store.get("dot_comm")]))
  let t704 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), t703, t702])
  thm_store.set("dot_minus_linear2_euclidean", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, ∀ h : (Num) -> Real, euclid_euclidean(f) && euclid_euclidean(g) && euclid_euclidean(h) → euclid_dot(h, f - g) == euclid_dot(h, f) - euclid_dot(h, g)"), t704))
}

///|
/// dot_rzero
fn step_80() -> Unit raise {
  let t707 = @meson.meson_tac(@list.List([@analysis.thm("SUM_0")]))
  let t708 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * real_of_num(0) == real_of_num(0)"))]))
  let t709 = @tactics.subgoal_then(@term_syntax.parse_term("((i : Num) => (f : (Num) -> Real)(i) * real_of_num(0)) == ((r : Num) => real_of_num(0))"), fn(x705 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x705
    @simp.rewrite_tac(@list.List([t]))
  })
  let t710 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("dot"), @misc_defs_and_lemmas.thm("euclid0")])), @float.let_tac, @tactics.gen_tac, t709, t708, t707])
  thm_store.set("dot_rzero", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, euclid_dot(f, euclid_euclid0) == real_of_num(0)"), t710))
}

///|
/// dot_lzero
fn step_81() -> Unit raise {
  let t711 = @simp.rewrite_tac(@list.List([thm_store.get("dot_rzero")]))
  let t712 = @list.List([@simp.once_rewrite_tac(@list.List([thm_store.get("dot_comm")])), t711])
  thm_store.set("dot_lzero", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, euclid_dot(euclid_euclid0, f) == real_of_num(0)"), t712))
}

///|
/// dot_zero
fn step_82() -> Unit raise {
  let t727 = @meson.asm_meson_tac(@list.List([]))
  let t728 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid")]))
  let t729 = @tactics.undisch_tac(@term_syntax.parse_term("euclid_euclid((n : Num), (f : (Num) -> Real))"))
  let t730 = @meson.meson_tac(@list.List([@analysis.thm("REAL_LE_SQUARE"), @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= real_of_num(0) && real_of_num(0) <= a → a == real_of_num(0)")), @realarith.thm("REAL_ENTIRE")]))
  let t731 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == (f : (Num) -> Real)((x : Num))"))
  let t732 = @simp.asm_rewrite_tac(@list.List([]))
  let t726 = @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (b : Real) <= real_of_num(0) → real_of_num(0) <= a → b <= real_of_num(0)"))
  let t733 = @tactics.imp_res_then((x723 : @kernel.Thm) => @tactics.mp_tac(x723))(t726)
  let t734 = @simp.asm_rewrite_tac(@list.List([]))
  let t722 = @calc_rat.real_arith(@term_syntax.parse_term("(a : Real) + (b : Real) == real_of_num(0) → real_of_num(0) <= b → a <= real_of_num(0)"))
  let t735 = @tactics.imp_res_then((x719 : @kernel.Thm) => @tactics.mp_tac(x719))(t722)
  let t736 = @meson.meson_tac(@list.List([]))
  let t737 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LE_SQUARE")]))
  let t738 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(i : Num) => (f : (Num) -> Real)(i) * f(i)"), @analysis.thm("SUM_POS")))
  let t739 = @tactics.repeat_tac(@tactics.gen_tac)
  let t740 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ a : Num, ∀ b : Num, real_of_num(0) <= sum((a, b), (i : Num) => (f : (Num) -> Real)(i) * f(i))"))
  let t718 = @int.arith_rule(@term_syntax.parse_term("0 + (x : Num) == x"))
  let t741 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("SUM_TWO")), @analysis.thm("sum"), t718]))
  let t742 = @simp.asm_rewrite_tac(@list.List([]))
  let t743 = @tactics.undisch_tac(@term_syntax.parse_term("sum((0, (n : Num)), (i : Num) => (f : (Num) -> Real)(i) * f(i)) == real_of_num(0)"))
  let t717 = @term_syntax.parse_term("(n : Num)")
  let t744 = @tactics_ext2.clean_then(@bool.specl(@list.List([@term_syntax.parse_term("SUC((x : Num))"), t717]), @arith.thm("LE_EXISTS")), @tactics.choose_tac)
  let t745 = @tactics_ext2.clean_assume_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) < (n : Num) → SUC(x) <= n")))
  let t746 = @tactics.disj_cases_tac(@int.arith_rule(@term_syntax.parse_term("(x : Num) < (n : Num) || n <= x")))
  let t747 = @tactics.then_tac(@tactics.gen_tac, @tactics.beta_tac)
  let t748 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t749 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid0")]))
  let t750 = @tactics.disch_then(fn(x715 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x715
    @simp.rewrite_tac(@list.List([th]))
  })
  let t751 = @simp.asm_rewrite_tac(@list.List([]))
  let t713 = @term_syntax.parse_term("(f : (Num) -> Real)")
  let t714 = @term_syntax.parse_term("(f : (Num) -> Real)")
  let t752 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(n : Num)"), t714, t713]), thm_store.get("dot_euclid")))
  let t753 = @list.List([@tactics_ext.disch_all_tac, @tactics.undisch_tac(@term_syntax.parse_term("euclid_dot((f : (Num) -> Real), f) == real_of_num(0)")), t752, t751, t750, t749, @tactics.disch_tac, t748, t747, t746, t745, t744, t743, t742, t741, t740, t739, t738, @tactics.beta_tac, t737, t736, @tactics_ext.disch_all_tac, t735, t734, @tactics.disch_tac, t733, t732, t731, t730, t729, t728, t727])
  thm_store.set("dot_zero", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ n : Num, euclid_euclid(n, f) && euclid_dot(f, f) == real_of_num(0) → f == euclid_euclid0"), t753))
}

///|
/// dot_zero_euclidean
fn step_83() -> Unit raise {
  let t756 = @meson.asm_meson_tac(@list.List([thm_store.get("dot_zero")]))
  let t754 = @term_syntax.parse_term("euclid_euclid")
  let t757 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")])), @tactics_ext.disch_all_tac, (x755 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t754, @tactics.choose_tac, x755), t756])
  thm_store.set("dot_zero_euclidean", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, euclid_euclidean(f) && euclid_dot(f, f) == real_of_num(0) → f == euclid_euclid0"), t757))
}

///|
/// norm_nonneg
fn step_84() -> Unit raise {
  let t758 = @simp.rewrite_tac(@list.List([thm_store.get("dot_nonneg")]))
  let t759 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LE"))
  let t760 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@real.thm("SQRT_0"))]))
  let t761 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("norm")])), t760, @tactics.gen_tac, t759, t758])
  thm_store.set("norm_nonneg", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, real_of_num(0) <= euclid_norm(f)"), t761))
}

///|
/// norm_neg
fn step_85() -> Unit raise {
  let t762 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("--(x : Real) == x"))]))
  let t763 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("norm"), thm_store.get("dot_neg"), thm_store.get("dot_neg2")])), t762])
  thm_store.set("norm_neg", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, euclid_norm(-f) == euclid_norm(f)"), t763))
}

///|
/// cauchy_schwartz
fn step_86() -> Unit raise {
  let t777 = @simp.asm_rewrite_tac(@list.List([]))
  let t778 = @tactics.match_mp_tac(@bool.spec(@term_syntax.parse_term("(a : Real)"), @real.thm("REAL_LE_LCANCEL_IMP")))
  let t779 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) <= (a : Real) * (a * (c : Real)) + -(b : Real) * (a * b)) == (a * (b * b) <= a * (a * c))"))]))
  let t780 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + real_of_num(0) == x"))]))
  let t781 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(b : Real) * ((a : Real) * b) + b * (b * a) == real_of_num(0)"))]))
  let t782 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (-(b : Real) * (c : Real)) == -(a * (b * c)) && -(-a * b) == a * b"))]))
  let t783 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (x : Real) == x + x")), @calc_int.thm("REAL_ADD_AC")]))
  let t784 = @tactics.pop_assum_list(fn(x775 : @list.List[@kernel.Thm]) -> (@tactics.Tactic) {
    let _ = x775
    @tactics.all_tac
  })
  let t785 = @simp.abbrev_tac(@term_syntax.parse_term("(c : Real) == euclid_dot((g : (Num) -> Real), g)"))
  let t786 = @simp.abbrev_tac(@term_syntax.parse_term("(b : Real) == euclid_dot((f : (Num) -> Real), (g : (Num) -> Real))"))
  let t787 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == euclid_dot((f : (Num) -> Real), f)"))
  let t773 = @term_syntax.parse_term("real_le")
  let t788 = @tactics.repeat_tac((x774 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t773, x774))
  let t789 = @meson.asm_meson_tac(@list.List([thm_store.get("dot_zero_euclidean")]))
  let t790 = @simp.asm_rewrite_tac(@list.List([]))
  let t791 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) == real_of_num(0)) && real_of_num(0) <= x → real_of_num(0) < x")))
  let t792 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < euclid_dot((f : (Num) -> Real), f)"))
  let t793 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LE_SQUARE")]))
  let t794 = @tactics.match_mp_tac(@real.thm("SQRT_MONO_LE"))
  let t795 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("POW_2_SQRT_ABS")), @analysis.thm("POW_2")]))
  let t796 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("SQRT_MUL"))]))
  let t797 = @tactics.assume_tac(@bool.spec(@term_syntax.parse_term("(g : (Num) -> Real)"), thm_store.get("dot_nonneg")))
  let t798 = @tactics.assume_tac(@bool.spec(@term_syntax.parse_term("(f : (Num) -> Real)"), thm_store.get("dot_nonneg")))
  let t799 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("norm")]))
  let t800 = @tactics_ext2.clean_then(@bool.spec(@term_syntax.parse_term("euclid_euclid_scale(-euclid_dot((f : (Num) -> Real), (g : (Num) -> Real)), f) + euclid_euclid_scale(euclid_dot(f, f), g)"), thm_store.get("dot_nonneg")), (x770 : @kernel.Thm) => @tactics.assume_tac(x770))
  let t801 = @tactics.first_assum(fn(x767 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let th = x767
    let t769 = @term_syntax.parse_term("euclid_dot((f : (Num) -> Real), f)")
    @tactics.assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("-euclid_dot((f : (Num) -> Real), (g : (Num) -> Real))"), t769]), th))
  })
  let t802 = @simp.rewrite_tac(@list.List([thm_store.get("dot_comm")]))
  let t803 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) → a + b == a * real_of_num(2)")))
  let t804 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t805 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("REAL_LDISTRIB"))]))
  let t806 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (c : Real) == (e : Real) → (a : Real) + (b + (c + (d : Real))) == a + (e + d)")))
  let t807 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC"), @calc_int.thm("REAL_ADD_AC"), @realax.thm("REAL_ADD_LDISTRIB")]))
  let t808 = @simp.asm_simp_tac(@list.List([thm_store.get("euclidean_scale_closure"), thm_store.get("euclidean_add_closure"), thm_store.get("dot_linear_euclidean"), thm_store.get("dot_linear2_euclidean"), thm_store.get("dot_scale_euclidean"), thm_store.get("dot_scale2_euclidean")]))
  let t809 = @tactics.repeat_tac(@tactics.gen_tac)
  let t810 = @tactics.subgoal_then(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, euclid_dot(euclid_euclid_scale(a, (f : (Num) -> Real)) + euclid_euclid_scale(b, (g : (Num) -> Real)), euclid_euclid_scale(a, f) + euclid_euclid_scale(b, g)) == a * (a * euclid_dot(f, f)) + (real_of_num(2) * (a * (b * euclid_dot(f, g))) + b * (b * euclid_dot(g, g)))"), (x764 : @kernel.Thm) => @tactics.assume_tac(x764))
  let t811 = @simp.rewrite_tac(@list.List([@analysis.thm("ABS_0"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= x"))]))
  let t812 = @simp.asm_rewrite_tac(@list.List([thm_store.get("dot_lzero"), @misc_defs_and_lemmas.thm("norm"), @real.thm("SQRT_0"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) * (x : Real) == real_of_num(0)"))]))
  let t813 = @list.List([@tactics_ext.disch_all_tac, @tactics.disj_cases_tac(@class.taut(@term_syntax.parse_term("(f : (Num) -> Real) == euclid_euclid0 || !(f == euclid_euclid0)"))), t812, t811, t810, t809, t808, t807, t806, t805, t804, t803, t802, t801, t800, t799, t798, t797, t796, t795, t794, t793, t792, t791, t790, t789, t788, t787, t786, t785, t784, t783, t782, t781, t780, t779, @tactics_ext.disch_all_tac, t778, t777])
  thm_store.set("cauchy_schwartz", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, euclid_euclidean(f) && euclid_euclidean(g) → abs(euclid_dot(f, g)) <= euclid_norm(f) * euclid_norm(g)"), t813))
}

///|
/// norm_dot
fn step_87() -> Unit raise {
  let t814 = @simp.rewrite_tac(@list.List([@real.thm("SQRT_POW2"), thm_store.get("dot_nonneg")]))
  let t815 = @simp.once_rewrite_tac(@list.List([@equal.gsym(@analysis.thm("POW_2"))]))
  let t816 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("norm")])), t815, t814])
  thm_store.set("norm_dot", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ h : (Num) -> Real, euclid_norm(h) * euclid_norm(h) == euclid_dot(h, h)"), t816))
}

///|
/// norm_triangle
fn step_88() -> Unit raise {
  let t817 = @meson.asm_meson_tac(@list.List([thm_store.get("cauchy_schwartz"), @analysis.thm("REAL_LE_TRANS"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= abs(x)"))]))
  let t818 = @simp.rewrite_tac(@list.List([thm_store.get("dot_comm")]))
  let t819 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (b : Real) && a <= (e : Real) → a + (b + (c : Real)) <= c + (e + e)")))
  let t820 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= (c : Real) → (a : Real) + b <= a + c")))
  let t821 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ADD_AC")]))
  let t822 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t823 = @simp.asm_simp_tac(@list.List([thm_store.get("euclidean_add_closure"), thm_store.get("dot_linear_euclidean"), thm_store.get("dot_linear2_euclidean")]))
  let t824 = @simp.rewrite_tac(@list.List([thm_store.get("norm_dot")]))
  let t825 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_ADD_LDISTRIB"), @real.thm("REAL_ADD_RDISTRIB"), @calc_int.thm("REAL_ADD_AC")]))
  let t826 = @simp.rewrite_tac(@list.List([thm_store.get("norm_nonneg")]))
  let t827 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (x : Real) && real_of_num(0) <= (y : Real) → real_of_num(0) <= x + y")))
  let t828 = @simp.rewrite_tac(@list.List([thm_store.get("norm_nonneg")]))
  let t829 = @list.List([@tactics_ext.disch_all_tac, @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("square_le")), t828, @tactics.conj_tac, t827, t826, t825, t824, t823, t822, t821, t820, t819, @tactics.conj_tac, t818, t817])
  thm_store.set("norm_triangle", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num) -> Real, ∀ g : (Num) -> Real, euclid_euclidean(f) && euclid_euclidean(g) → euclid_norm(f + g) <= euclid_norm(f) + euclid_norm(g)"), t829))
}

///|
/// metric_space_zero
fn step_89() -> Unit raise {
  let t830 = @list.List([@meson.meson_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space")]))])
  thm_store.set("metric_space_zero", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, euclid_metric_space((X, d)) && X(a) → d(a, a) == real_of_num(0)"), t830))
}

///|
/// metric_space_symm
fn step_90() -> Unit raise {
  let t831 = @list.List([@meson.meson_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space")]))])
  thm_store.set("metric_space_symm", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ b : A, euclid_metric_space((X, d)) && X(a) && X(b) → d(a, b) == d(b, a)"), t831))
}

///|
/// metric_space_triangle
fn step_91() -> Unit raise {
  let t832 = @list.List([@meson.meson_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space")]))])
  thm_store.set("metric_space_triangle", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ b : A, ∀ c : A, euclid_metric_space((X, d)) && X(a) && X(b) && X(c) → d(a, c) <= d(a, b) + d(b, c)"), t832))
}

///|
/// metric_subspace
fn step_92() -> Unit raise {
  let t839 = @simp.asm_simp_tac(@list.List([]))
  let t837 = @term_syntax.parse_term("op_slash_bslash")
  let t840 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("metric_space"), @sets.thm("IN")])), @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, (x838 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t837, fn(x833 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x833
    let t835 = @term_syntax.parse_term("(z : A)")
    let t836 = @term_syntax.parse_term("(y : A)")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : A)"), t836, t835]), t))
  }, x838), t839])
  thm_store.set("metric_subspace", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ Y : (A) -> Bool, ∀ d : (A, A) -> Real, SUBSET(Y, X) && euclid_metric_space((X, d)) → euclid_metric_space((Y, d))"), t840))
}

///|
/// metric_euclidean
fn step_93() -> Unit raise {
  let t852 = @simp.asm_simp_tac(@list.List([thm_store.get("norm_triangle"), thm_store.get("euclidean_sub_closure"), thm_store.get("euclidean_sub_closure")]))
  let t853 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.thm("EQ_EXT")), @tactics.gen_tac), @tactics.beta_tac), @calc_rat.real_arith_tac)
  let t854 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @misc_defs_and_lemmas.thm("euclid_minus")]))
  let t855 = @tactics.subgoal_then(@term_syntax.parse_term("(x : (Num) -> Real) - (z : (Num) -> Real) == x - (y : (Num) -> Real) + (y - z)"), fn(x850 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_3 = x850
    @simp.rewrite_tac(@list.List([t_3]))
  })
  let t856 = @meson.asm_meson_tac(@list.List([thm_store.get("norm_neg")]))
  let t857 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@class.thm("EQ_EXT")), @tactics.gen_tac), @tactics.beta_tac)
  let t858 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_neg"), @misc_defs_and_lemmas.thm("euclid_minus")]))
  let t859 = @tactics.subgoal_then(@term_syntax.parse_term("(x : (Num) -> Real) - (y : (Num) -> Real) == -(y - x)"), (x847 : @kernel.Thm) => @tactics.assume_tac(x847))
  let t860 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("norm"), thm_store.get("dot_lzero"), @real.thm("SQRT_0")]))
  let t861 = @tactics.then_tac(@tactics.gen_tac, @tactics.beta_tac)
  let t862 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t863 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid0"), @misc_defs_and_lemmas.thm("euclid_minus")]))
  let t864 = @tactics.subgoal_then(@term_syntax.parse_term("(y : (Num) -> Real) - y == euclid_euclid0"), fn(x845 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x845
    @simp.rewrite_tac(@list.List([t_2]))
  })
  let t865 = @tactics.disch_then(fn(x843 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x843
    @simp.rewrite_tac(@list.List([t_1]))
  })
  let t866 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) == (b : Real)) == (a - b == real_of_num(0))"))]))
  let t867 = @tactics.first_assum(fn(x841 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x841
    @tactics.assume_tac(@equal.beta_rule(@equal.ap_thm(t, @term_syntax.parse_term("(n : Num)"))))
  })
  let t868 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t869 = @tactics.then_tac(@tactics.disch_tac, @tactics.match_mp_tac(@class.thm("EQ_EXT")))
  let t870 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_minus"), @misc_defs_and_lemmas.thm("euclid0")]))
  let t871 = @meson.asm_meson_tac(@list.List([thm_store.get("dot_zero_euclidean"), thm_store.get("euclidean_sub_closure")]))
  let t872 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(x : (Num) -> Real) - (y : (Num) -> Real) == euclid_euclid0"))
  let t873 = @simp.asm_simp_tac(@list.List([thm_store.get("dot_nonneg"), @real.thm("SQRT_EQ_0")]))
  let t874 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) == (x : Real)) == (x == real_of_num(0))"))]))
  let t875 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("norm")]))
  let t876 = @simp.rewrite_tac(@list.List([thm_store.get("norm_nonneg")]))
  let t877 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space"), @misc_defs_and_lemmas.thm("d_euclid")])), @tactics_ext.disch_all_tac, @tactics.conj_tac, t876, @tactics.conj_tac, @tactics.eq_tac, t875, t874, t873, @tactics.disch_tac, t872, t871, t870, t869, t868, t867, t866, t865, t864, t863, t862, t861, @calc_rat.real_arith_tac, t860, @tactics.conj_tac, t859, t858, t857, @calc_rat.real_arith_tac, t856, t855, t854, t853, t852])
  thm_store.set("metric_euclidean", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("euclid_metric_space((euclid_euclidean, euclid_d_euclid))"), t877))
}

///|
/// metric_euclid
fn step_94() -> Unit raise {
  let t878 = @meson.meson_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")]))
  let t879 = @simp.rewrite_tac(@list.List([thm_store.get("metric_euclidean"), @sets.thm("SUBSET"), @sets.thm("IN")]))
  let t880 = @list.List([@tactics.gen_tac, @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("euclid_euclidean"), thm_store.get("metric_subspace"))), t879, t878])
  thm_store.set("metric_euclid", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, euclid_metric_space((euclid_euclid(n), euclid_d_euclid))"), t880))
}

///|
/// euclid1_abs
fn step_95() -> Unit raise {
  let t886 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_POW_2"), @real.thm("POW_2_SQRT_ABS")]))
  let t887 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_minus")]))
  let t888 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 + 0 == 0"))]))
  let t889 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) + (x : Real) == x"))]))
  let t890 = @simp.rewrite_tac(@list.List([@analysis.thm("sum")]))
  let t891 = @simp.rewrite_tac(@list.List([@tactics_refine.prove(@term_syntax.parse_term("1 == SUC(0)"), @int.arith_tac)]))
  let t892 = @tactics.disch_then(fn(x884 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x884
    @simp.rewrite_tac(@list.List([t]))
  })
  let t893 = @simp.asm_rewrite_tac(@list.List([]))
  let t881 = @term_syntax.parse_term("1")
  let t882 = @term_syntax.parse_term("1")
  let t883 = @term_syntax.parse_term("(x : (Num) -> Real) - (y : (Num) -> Real)")
  let t894 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : (Num) -> Real) - (y : (Num) -> Real)"), t883, t882, t881]), thm_store.get("dot_updim")))
  let t895 = @tactics.assume_tac(@tactics_refine.prove(@term_syntax.parse_term("1 <= 1"), @int.arith_tac))
  let t896 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_sub_closure")]))
  let t897 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid(1, (x : (Num) -> Real) - (y : (Num) -> Real))"))
  let t898 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("d_euclid"), @misc_defs_and_lemmas.thm("norm")])), @tactics_ext.disch_all_tac, t897, t896, @tactics.disch_tac, t895, t894, t893, t892, t891, t890, t889, t888, t887, t886])
  thm_store.set("euclid1_abs", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : (Num) -> Real, ∀ y : (Num) -> Real, euclid_euclid(1, x) && euclid_euclid(1, y) → euclid_d_euclid(x, y) == abs(x(0) - y(0))"), t898))
}

///|
/// coord_dirac
fn step_96() -> Unit raise {
  let t899 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("coord"), @misc_defs_and_lemmas.thm("dirac_delta"), @misc_defs_and_lemmas.thm("euclid_scale")])), @int.arith_tac])
  thm_store.set("coord_dirac", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ i : Num, ∀ t : Real, euclid_coord(i, euclid_euclid_scale(t, dirac_delta(i))) == t"), t899))
}

///|
/// dirac_0
fn step_97() -> Unit raise {
  let t900 = @list.List([@tactics.gen_tac, @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("dirac_delta"), @misc_defs_and_lemmas.thm("euclid_scale")])), @tactics_ext2.reduce_tac])
  thm_store.set("dirac_0", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, euclid_euclid_scale(x, dirac_delta(0), 0) == x"), t900))
}

///|
/// euclid1_dirac
fn step_98() -> Unit raise {
  let t901 = @simp.asm_rewrite_tac(@list.List([]))
  let t902 = @tactics.asm_tac(@simp.once_rewrite_tac)(@list.List([]))
  let t903 = @tactics_ext2.use_(1L, @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 <= (m : Num) → !(0 == m)"))))
  let t904 = @simp.asm_simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!(0 == (m : Num)) → 1 <= m"))]))
  let t905 = @simp.asm_rewrite_tac(@list.List([]))
  let t906 = @tactics.x_gen_tac(@term_syntax.parse_term("(n : Num)"))
  let t907 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t908 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_scale"), @misc_defs_and_lemmas.thm("dirac_delta")])), @tactics.eq_tac, @tactics_ext.disch_all_tac, t907, t906, @tactics.beta_tac, @class.cond_cases_tac, @tactics_ext2.reduce_tac, t905, @tactics_ext2.reduce_tac, t904, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t903, t902, t901, @tactics_ext2.reduce_tac])
  thm_store.set("euclid1_dirac", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : (Num) -> Real, euclid_euclid(1, x) == (x == euclid_euclid_scale(x(0), dirac_delta(0)))"), t908))
}

///|
/// proj
fn step_99() -> Unit raise {
  thm_store.set("proj", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(proj : (Num, (Num) -> Real, Num) -> Real)((i : Num), (x : (Num) -> Real)) == ((j : Num) => if j == 0 { x(i) } else { real_of_num(0) })")))
}

///|
/// proj_euclid1
fn step_100() -> Unit raise {
  let t909 = @simp.asm_rewrite_tac(@list.List([]))
  let t910 = @tactics.repeat_tac(@tactics.gen_tac)
  let t911 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("proj"), @misc_defs_and_lemmas.thm("euclid")])), t910, @class.cond_cases_tac, t909, @int.arith_tac, @int.arith_tac])
  thm_store.set("proj_euclid1", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ i : Num, ∀ x : (Num) -> Real, euclid_euclid(1, euclid_proj(i, x))"), t911))
}

///|
/// d_euclid_n
fn step_101() -> Unit raise {
  let t915 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_minus")]))
  let t912 = @term_syntax.parse_term("(n : Num)")
  let t913 = @term_syntax.parse_term("(n : Num)")
  let t914 = @term_syntax.parse_term("(x : (Num) -> Real) - (y : (Num) -> Real)")
  let t916 = @tactics_ext2.clean_assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("(x : (Num) -> Real) - (y : (Num) -> Real)"), t914, t913, t912]), thm_store.get("dot_updim")))
  let t917 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_sub_closure")]))
  let t918 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num), (x : (Num) -> Real) - (y : (Num) -> Real))"))
  let t919 = @tactics.assume_tac(@int.arith_rule(@term_syntax.parse_term("(n : Num) <= n")))
  let t920 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("d_euclid"), @misc_defs_and_lemmas.thm("norm")]))
  let t921 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), t920, @tactics_ext.disch_all_tac, t919, t918, t917, @tactics.disch_tac, t916, t915])
  thm_store.set("d_euclid_n", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, ∀ y : (Num) -> Real, euclid_euclid(n, x) && euclid_euclid(n, y) → euclid_d_euclid(x, y) == sqrt(sum((0, n), (i : Num) => (x(i) - y(i)) * (x(i) - y(i))))"), t921))
}

///|
/// norm_n
fn step_102() -> Unit raise {
  let t922 = @term_syntax.parse_term("(n : _)")
  let t923 = @term_syntax.parse_term("(n : _)")
  let t924 = @term_syntax.parse_term("(x : _)")
  let t928 = @list.List([@term_syntax.parse_term("(x : _)"), t924, t923, t922])
  let t930 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), (x929 : @tactics.Goal) => @tactics_ext2.typel_then(t928, fn(x925 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x925
    let t927 = @int.arith_rule(@term_syntax.parse_term("(n : Num) <= n"))
    @simp.simp_tac(@list.List([@misc_defs_and_lemmas.thm("norm"), @bool.ispecl(t, thm_store.get("dot_updim")), t927]))
  }, x929)])
  thm_store.set("norm_n", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, euclid_euclid(n, x) → euclid_norm(x) == sqrt(sum((0, n), (i : Num) => x(i) * x(i)))"), t930))
}

///|
/// proj_d_euclid
fn step_103() -> Unit raise {
  let t931 = @meson.meson_tac(@list.List([@real.thm("POW_2_SQRT_ABS"), @realarith.thm("REAL_POW_2")]))
  let t932 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) + (x : Real) == x"))]))
  let t933 = @simp.rewrite_tac(@list.List([thm_store.get("proj")]))
  let t934 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 == SUC(0)")), @analysis.thm("sum")]))
  let t935 = @simp.simp_tac(@list.List([@bool.spec(@term_syntax.parse_term("1"), thm_store.get("d_euclid_n")), thm_store.get("proj_euclid1")]))
  let t936 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), t935, t934, @calc_num.num_reduce_tac, t933, t932, t931])
  thm_store.set("proj_d_euclid", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ i : Num, ∀ x : (Num) -> Real, ∀ y : (Num) -> Real, euclid_d_euclid(euclid_proj(i, x), euclid_proj(i, y)) == abs(x(i) - y(i))"), t936))
}

///|
/// d_euclid_pos
fn step_104() -> Unit raise {
  let t937 = @meson.asm_meson_tac(@list.List([]))
  let t938 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space"), @misc_defs_and_lemmas.thm("euclidean")]))
  let t939 = @list.List([@tactics_ext.disch_all_tac, @tactics.mp_tac(thm_store.get("metric_euclid")), t938, t937])
  thm_store.set("d_euclid_pos", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : (Num) -> Real, ∀ y : (Num) -> Real, ∀ n : Num, euclid_euclid(n, x) && euclid_euclid(n, y) → real_of_num(0) <= euclid_d_euclid(x, y)"), t939))
}

///|
/// proj_contraction
fn step_105() -> Unit raise {
  let t944 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_minus")]))
  let t942 = @term_syntax.parse_term("(x : (Num) -> Real) - (y : (Num) -> Real)")
  let t943 = @term_syntax.parse_term("(n : Num) - (i : Num) - 1")
  let t945 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("SUC((i : Num))"), t943, t942]), thm_store.get("REAL_SUM_SQUARE_POS")))
  let t946 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_minus")]))
  let t940 = @term_syntax.parse_term("(x : (Num) -> Real) - (y : (Num) -> Real)")
  let t941 = @term_syntax.parse_term("(i : Num)")
  let t947 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("0"), t941, t940]), thm_store.get("REAL_SUM_SQUARE_POS")))
  let t948 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t949 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) == (c : Real) && real_of_num(0) <= (b : Real) → a <= b + c")))
  let t950 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 + (i : Num) == i"))]))
  let t951 = @simp.rewrite_tac(@list.List([@analysis.thm("sum_DEF")]))
  let t952 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) && real_of_num(0) <= (c : Real) → a <= b + c")))
  let t953 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("SUM_TWO"))]))
  let t954 = @tactics.asm_tac(@simp.once_rewrite_tac)(@list.List([]))
  let t955 = @tactics.then_tac(@simp.asm_rewrite_tac(@list.List([])), @tactics_ext.disch_all_tac)
  let t956 = @tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= (i : Num)) → i < n && n == SUC(i) + (n - i - 1)")))
  let t957 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_minus")]))
  let t958 = @simp.rewrite_tac(@list.List([@real_ext.thm("REAL_PROP_ZERO_POW")]))
  let t959 = @simp.asm_rewrite_tac(@list.List([]))
  let t960 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == real_of_num(0) && real_of_num(0) <= (y : Real) → x <= y")))
  let t961 = @class.asm_cases_tac(@term_syntax.parse_term("(n : Num) <= (i : Num)"))
  let t962 = @simp.simp_tac(@list.List([@real.thm("SQRT_POW_2")]))
  let t963 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LE_SQUARE")]))
  let t964 = @tactics.then_tac(@tactics_ext.disch_all_tac, @tactics.beta_tac)
  let t965 = @tactics.match_mp_tac(@analysis.thm("SUM_POS_GEN"))
  let t966 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) <= sum((0, (n : Num)), (i : Num) => ((x : (Num) -> Real)(i) - (y : (Num) -> Real)(i)) * (x(i) - y(i)))"))
  let t967 = @meson.asm_meson_tac(@list.List([]))
  let t968 = @tactics.match_mp_tac(thm_store.get("euclid_sub_closure"))
  let t969 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num), (x : (Num) -> Real) - (y : (Num) -> Real))"))
  let t970 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW2_ABS")]))
  let t971 = @simp.asm_simp_tac(@list.List([@bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("d_euclid_n"))]))
  let t972 = @meson.asm_meson_tac(@list.List([thm_store.get("d_euclid_pos")]))
  let t973 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_POS")]))
  let t974 = @list.List([@tactics_ext.disch_all_tac, @tactics.match_mp_tac(@tactics_ext2.thm("REAL_POW_2_LE")), t973, @tactics.conj_tac, t972, t971, t970, t969, t968, t967, @tactics.disch_tac, t966, t965, t964, t963, t962, @tactics.disch_tac, t961, t960, t959, t958, @calc_num.num_reduce_tac, t957, t956, t955, t954, t953, t952, @tactics.conj_tac, t951, t950, t949, t948, t947, @tactics.beta_tac, t946, t945, @tactics.beta_tac, t944])
  thm_store.set("proj_contraction", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, ∀ y : (Num) -> Real, ∀ i : Num, euclid_euclid(n, x) && euclid_euclid(n, y) → abs(x(i) - y(i)) <= euclid_d_euclid(x, y)"), t974))
}

///|
/// euclid_dirac
fn step_106() -> Unit raise {
  let t975 = @simp.asm_rewrite_tac(@list.List([]))
  let t976 = @tactics_ext2.use_(0L, @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("1 <= (m : Num) → !(0 == m)"))))
  let t977 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("dirac_delta"), @misc_defs_and_lemmas.thm("euclid_scale")])), @tactics_ext.disch_all_tac, t976, t975, @tactics_ext2.reduce_tac])
  thm_store.set("euclid_dirac", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : Real, euclid_euclid(1, euclid_euclid_scale(x, dirac_delta(0)))"), t977))
}

///|
/// d_euclid_pow2
fn step_107() -> Unit raise {
  let t978 = @tactics.match_mp_tac(@analysis.thm("SUM_POS_GEN"))
  let t979 = @simp.rewrite_tac(@list.List([@real.thm("SQRT_POW2")]))
  let t980 = @list.List([@tactics_ext.disch_all_tac, @simp.asm_simp_tac(@list.List([thm_store.get("d_euclid_n")])), t979, t978, @tactics.beta_tac, @tactics_ext2.reduce_tac])
  thm_store.set("d_euclid_pow2", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, ∀ y : (Num) -> Real, euclid_euclid(n, x) && euclid_euclid(n, y) → pow(euclid_d_euclid(x, y), 2) == sum((0, n), (i : Num) => (x(i) - y(i)) * (x(i) - y(i)))"), t980))
}

///|
/// D_EUCLID_BOUND
fn step_108() -> Unit raise {
  let t987 = @meson.asm_meson_tac(@list.List([]))
  let t988 = @simp.rewrite_tac(@list.List([@analysis.thm("POW_2")]))
  let t989 = @tactics.match_mp_tac(@analysis.thm("SUM_BOUND"))
  let t990 = @simp.asm_rewrite_tac(@list.List([]))
  let t991 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([@equal.gsym(@real.thm("SQRT_POW2"))])))
  let t986 = @tactics_ext2.reduce_conv(@term_syntax.parse_term("real_of_num(0) <= real_of_num((n : Num))"))
  let t992 = @tactics.assume_tac(@simp.rewrite_rule(@list.List([]))(t986))
  let t993 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_MUL")]))
  let t994 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("ABS_SQUARE_LE")]))
  let t995 = @simp.abbrev_tac(@term_syntax.parse_term("(t : Real) == (x : (Num) -> Real)((i : Num)) - (y : (Num) -> Real)(i)"))
  let t983 = @term_syntax.parse_term("(i : Num)")
  let t996 = @tactics_ext2.use_(2L, (x984 : @kernel.Thm) => @bool.spec(t983, x984))
  let t997 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ i : Num, ((x : (Num) -> Real)(i) - (y : (Num) -> Real)(i)) * (x(i) - y(i)) <= (eps : Real) * eps"))
  let t998 = @simp.asm_simp_tac(@list.List([thm_store.get("d_euclid_pow2")]))
  let t999 = @simp.asm_rewrite_tac(@list.List([]))
  let t1000 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LE"))
  let t1001 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("REAL_MUL_NN")]))
  let t1002 = @tactics_ext2.use_(4L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("abs((x : Real)) <= (eps : Real) → real_of_num(0) <= eps"))))
  let t981 = @term_syntax.parse_term("0")
  let t1003 = @tactics_ext2.with_(2L, (x982 : @kernel.Thm) => @bool.spec(t981, x982))
  let t1004 = @simp.asm_rewrite_tac(@list.List([]))
  let t1005 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("d_euclid_pos")))
  let t1006 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.square_tac, @tactics_ext2.subconj_tac, @tactics_ext2.join(0L, 1L), t1005, t1004, @tactics.disch_tac, t1003, t1002, @tactics_ext2.subconj_tac, @tactics.all_tac, t1001, @tactics.disj1_tac, @tactics.conj_tac, t1000, @tactics_ext2.reduce_tac, t999, @tactics.disch_tac, t998, t997, @tactics.gen_tac, @tactics.all_tac, t996, t995, (x985 : @tactics.Goal) => @tactics_ext2.und(2L, x985), t994, t993, t992, t991, t990, @tactics.disch_tac, @tactics.all_tac, t989, @tactics.gen_tac, @tactics.disch_tac, @tactics.beta_tac, t988, t987])
  thm_store.set("D_EUCLID_BOUND", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, ∀ y : (Num) -> Real, ∀ eps : Real, euclid_euclid(n, x) && euclid_euclid(n, y) && (∀ i : Num, abs(x(i) - y(i)) <= eps) → euclid_d_euclid(x, y) <= sqrt(real_of_num(n)) * eps"), t1006))
}

///|
/// metric_translate
fn step_109() -> Unit raise {
  let t1015 = @tactics.disch_then(fn(x1013 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1013
    @simp.rewrite_tac(@list.List([t]))
  })
  let t1016 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_minus"), @misc_defs_and_lemmas.thm("euclid_plus")]))
  let t1017 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1018 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t1011 = @term_syntax.parse_term("(x : (Num) -> Real) + (z : (Num) -> Real) - ((y : (Num) -> Real) + z) == x - y")
  let t1019 = @simp.asm_simp_tac(@list.List([@bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("dot_euclid"))]))
  let t1020 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_sub_closure"), thm_store.get("euclid_add_closure")]))
  let t1009 = @term_syntax.parse_term("euclid_euclid((n : Num), (x : (Num) -> Real) + (z : (Num) -> Real) - ((y : (Num) -> Real) + z))")
  let t1021 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_sub_closure")]))
  let t1007 = @term_syntax.parse_term("euclid_euclid((n : Num), (x : (Num) -> Real) - (y : (Num) -> Real))")
  let t1022 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("d_euclid"), @misc_defs_and_lemmas.thm("norm")])), @tactics_ext.disch_all_tac, (x1008 : @tactics.Goal) => @tactics_ext2.type_then(t1007, @tactics_ext.subgoal_tac, x1008), t1021, @tactics.disch_tac, (x1010 : @tactics.Goal) => @tactics_ext2.type_then(t1009, @tactics_ext.subgoal_tac, x1010), t1020, @tactics_ext.disch_all_tac, t1019, (x1012 : @tactics.Goal) => @tactics_ext2.type_then(t1011, @tactics_ext.subgoal_tac, x1012), t1018, t1017, t1016, @calc_rat.real_arith_tac, t1015])
  thm_store.set("metric_translate", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, ∀ y : (Num) -> Real, ∀ z : (Num) -> Real, euclid_euclid(n, x) && euclid_euclid(n, y) && euclid_euclid(n, z) → euclid_d_euclid(x + z, y + z) == euclid_d_euclid(x, y)"), t1022))
}

///|
/// metric_translate_LEFT
fn step_110() -> Unit raise {
  let t1031 = @tactics.disch_then(fn(x1029 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1029
    @simp.rewrite_tac(@list.List([t]))
  })
  let t1032 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_minus"), @misc_defs_and_lemmas.thm("euclid_plus")]))
  let t1033 = @tactics.x_gen_tac(@term_syntax.parse_term("(i : Num)"))
  let t1034 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t1027 = @term_syntax.parse_term("(z : (Num) -> Real) + (x : (Num) -> Real) - (z + (y : (Num) -> Real)) == x - y")
  let t1035 = @simp.asm_simp_tac(@list.List([@bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("dot_euclid"))]))
  let t1036 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_sub_closure"), thm_store.get("euclid_add_closure")]))
  let t1025 = @term_syntax.parse_term("euclid_euclid((n : Num), (z : (Num) -> Real) + (x : (Num) -> Real) - (z + (y : (Num) -> Real)))")
  let t1037 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_sub_closure")]))
  let t1023 = @term_syntax.parse_term("euclid_euclid((n : Num), (x : (Num) -> Real) - (y : (Num) -> Real))")
  let t1038 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("d_euclid"), @misc_defs_and_lemmas.thm("norm")])), @tactics_ext.disch_all_tac, (x1024 : @tactics.Goal) => @tactics_ext2.type_then(t1023, @tactics_ext.subgoal_tac, x1024), t1037, @tactics.disch_tac, (x1026 : @tactics.Goal) => @tactics_ext2.type_then(t1025, @tactics_ext.subgoal_tac, x1026), t1036, @tactics_ext.disch_all_tac, t1035, (x1028 : @tactics.Goal) => @tactics_ext2.type_then(t1027, @tactics_ext.subgoal_tac, x1028), t1034, t1033, t1032, @calc_rat.real_arith_tac, t1031])
  thm_store.set("metric_translate_LEFT", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, ∀ y : (Num) -> Real, ∀ z : (Num) -> Real, euclid_euclid(n, x) && euclid_euclid(n, y) && euclid_euclid(n, z) → euclid_d_euclid(z + x, z + y) == euclid_d_euclid(x, y)"), t1038))
}

///|
/// norm_scale
fn step_111() -> Unit raise {
  let t1039 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t1040 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_MUL"), thm_store.get("REAL_SUM_SQUARE_POS"), @analysis.thm("REAL_LE_SQUARE_POW"), @real.thm("POW_2_SQRT_ABS")]))
  let t1041 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * (a * (b : Real)) == b * (a * a)")), @analysis.thm("SUM_CMUL")]))
  let t1042 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t1043 = @simp.asm_simp_tac(@list.List([thm_store.get("d_euclid_n"), thm_store.get("norm_n"), thm_store.get("euclid_scale_closure"), @misc_defs_and_lemmas.thm("euclid_scale"), @equal.gsym(@analysis.thm("REAL_SUB_RDISTRIB")), @real.thm("REAL_MUL_AC")]))
  let t1044 = @tactics_ext2.left_tac("n")
  let t1045 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")])), t1044, @tactics_ext.disch_all_tac, t1043, t1042, t1041, t1040, t1039])
  thm_store.set("norm_scale", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ t : Real, ∀ t' : Real, ∀ x : (Num) -> Real, euclid_euclidean(x) → euclid_d_euclid(euclid_euclid_scale(t, x), euclid_euclid_scale(t', x)) == abs(t - t') * euclid_norm(x)"), t1045))
}

///|
/// norm_scale_vec
fn step_112() -> Unit raise {
  let t1061 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t1062 = @simp.asm_simp_tac(@list.List([@real.thm("SQRT_MUL"), thm_store.get("REAL_SUM_SQUARE_POS"), @analysis.thm("REAL_LE_SQUARE_POW"), @real.thm("POW_2_SQRT_ABS")]))
  let t1063 = @simp.gen_rewrite_tac(fn(x1060 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x1056 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      (fn(x1052 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        (fn(x1046 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1047 = @equal.land_conv(x1046)
          fn(x1048 : @kernel.Term) -> @kernel.Thm raise {
            s1047(x1048)
          }
        })((fn(x1049 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
          let s1050 = @equal.rand_conv(x1049)
          fn(x1051 : @kernel.Term) -> @kernel.Thm raise {
            s1050(x1051)
          }
        })(x1052))
      })((fn(x1053 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
        let s1054 = @equal.rand_conv(x1053)
        fn(x1055 : @kernel.Term) -> @kernel.Thm raise {
          s1054(x1055)
        }
      })(x1056))
    })((fn(x1057 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s1058 = @equal.once_depth_conv(x1057)
      fn(x1059 : @kernel.Term) -> @kernel.Thm raise {
        s1058(x1059)
      }
    })(x1060))
  }, @list.List([@realarith.thm("REAL_POW_2")]))
  let t1064 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2")), @analysis.thm("SUM_CMUL")]))
  let t1065 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) * (t * (b : Real)) == t * t * b"))]))
  let t1066 = @list.List([@tactics_ext.disch_all_tac, @simp.asm_simp_tac(@list.List([thm_store.get("d_euclid_n"), thm_store.get("norm_n"), thm_store.get("euclid_scale_closure"), @misc_defs_and_lemmas.thm("euclid_scale"), @equal.gsym(@analysis.thm("REAL_SUB_LDISTRIB")), @real.thm("REAL_MUL_AC")])), t1065, t1064, t1063, t1062, t1061])
  thm_store.set("norm_scale_vec", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ t : Real, ∀ x : (Num) -> Real, ∀ x' : (Num) -> Real, euclid_euclid(n, x) && euclid_euclid(n, x') → euclid_d_euclid(euclid_euclid_scale(t, x), euclid_euclid_scale(t, x')) == abs(t) * euclid_d_euclid(x, x')"), t1066))
}

///|
/// topology
fn step_113() -> Unit raise {
  thm_store.set("topology", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(topology_ : (((A) -> Bool) -> Bool) -> Bool)((U : ((A) -> Bool) -> Bool)) == (∀ A : (A) -> Bool, ∀ B : (A) -> Bool, ∀ V : ((A) -> Bool) -> Bool, U({}) && (U(A) && U(B) → U(INTER(A, B))) && (SUBSET(V, U) → U(UNIONS(V))))")))
}

///|
/// open_DEF
fn step_114() -> Unit raise {
  thm_store.set("open_DEF", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(open_ : (((A) -> Bool) -> Bool, (A) -> Bool) -> Bool)((U : ((A) -> Bool) -> Bool), (A : (A) -> Bool)) == U(A)")))
}

///|
/// closed
fn step_115() -> Unit raise {
  thm_store.set("closed", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(closed_ : (((A) -> Bool) -> Bool, (A) -> Bool) -> Bool)((U : ((A) -> Bool) -> Bool), (B : (A) -> Bool)) == (SUBSET(B, UNIONS(U)) && euclid_open_(U, DIFF(UNIONS(U), B)))")))
}

///|
/// closure
fn step_116() -> Unit raise {
  thm_store.set("closure", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(closure : (((A) -> Bool) -> Bool, (A) -> Bool, A) -> Bool)((U : ((A) -> Bool) -> Bool), (A : (A) -> Bool)) == INTERS({(B : (A) -> Bool) | euclid_closed_(U, B) && SUBSET(A, B)})")))
}

///|
/// induced_top
fn step_117() -> Unit raise {
  thm_store.set("induced_top", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(induced_top : (((A) -> Bool) -> Bool, (A) -> Bool, (A) -> Bool) -> Bool)((U : ((A) -> Bool) -> Bool), (A : (A) -> Bool)) == IMAGE((B : (A) -> Bool) => INTER(B, A), U)")))
}

///|
/// open_ball
fn step_118() -> Unit raise {
  thm_store.set("open_ball", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(open_ball : (((A) -> Bool, (A, A) -> Real), A, Real, A) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real)), (x : A), (r : Real)) == {(y : A) | X(x) && X(y) && d(x, y) < r}")))
}

///|
/// closed_ball
fn step_119() -> Unit raise {
  thm_store.set("closed_ball", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(closed_ball : (((A) -> Bool, (A, A) -> Real), A, Real, A) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real)), (x : A), (r : Real)) == {(y : A) | X(x) && X(y) && d(x, y) <= r}")))
}

///|
/// open_balls
fn step_120() -> Unit raise {
  thm_store.set("open_balls", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(open_balls : (((A) -> Bool, (A, A) -> Real), (A) -> Bool) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real))) == {(B : (A) -> Bool) | ∃ x : A, ∃ r : Real, B == euclid_open_ball((X, d), x, r)}")))
}

///|
/// top_of_metric
fn step_121() -> Unit raise {
  thm_store.set("top_of_metric", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(top_of_metric : (((A) -> Bool, (A, A) -> Real), (A) -> Bool) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real))) == {(A : (A) -> Bool) | ∃ F : ((A) -> Bool) -> Bool, SUBSET(F, euclid_open_balls((X, d))) && A == UNIONS(F)}")))
}

///|
/// open_EMPTY
fn step_122() -> Unit raise {
  let t1067 = @meson.meson_tac(@list.List([]))
  let t1068 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("topology"), thm_store.get("open_DEF")])), t1067])
  thm_store.set("open_EMPTY", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, euclid_topology_(U) → euclid_open_(U, {})"), t1068))
}

///|
/// open_closed
fn step_123() -> Unit raise {
  let t1072 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_DIFF")]))
  let t1073 = @simp.asm_simp_tac(@list.List([@misc_defs_and_lemmas.thm("DIFF_DIFF2")]))
  let t1074 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("sub_union")]))
  let t1075 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((A : (A) -> Bool), UNIONS((U : ((A) -> Bool) -> Bool)))"), (x1069 : @kernel.Thm) => @tactics.assume_tac(x1069))
  let t1076 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("closed"), thm_store.get("open_DEF")])), @tactics_ext.disch_all_tac, t1075, t1074, t1073, t1072])
  thm_store.set("open_closed", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, euclid_topology_(U) && euclid_open_(U, A) → euclid_closed_(U, DIFF(UNIONS(U), A))"), t1076))
}

///|
/// closed_UNIV
fn step_124() -> Unit raise {
  let t1086 = @meson.meson_tac(@list.List([@sets.thm("DIFF_EQ_EMPTY")]))
  let t1087 = @tactics_ext2.and_(0L)
  let t1083 = @tactics_ext2.quant_right_conv("A")
  let t1088 = @tactics_ext2.use_(0L, (x1084 : @kernel.Thm) => @equal.conv_rule(t1083, x1084))
  let t1081 = @tactics_ext2.quant_right_conv("B")
  let t1089 = @tactics_ext2.use_(0L, (x1082 : @kernel.Thm) => @equal.conv_rule(t1081, x1082))
  let t1079 = @tactics_ext2.quant_right_conv("V")
  let t1090 = @tactics_ext2.use_(0L, (x1080 : @kernel.Thm) => @equal.conv_rule(t1079, x1080))
  let t1091 = @meson.meson_tac(@list.List([@sets.thm("SUBSET")]))
  let t1092 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("topology")])))
  let t1077 = @term_syntax.parse_term("(a : (_) -> Bool) == UNIONS((U : ((_) -> Bool) -> Bool))")
  let t1093 = @simp.rewrite_tac(@list.List([thm_store.get("closed"), thm_store.get("open_DEF")]))
  let t1094 = @list.List([@tactics_ext.disch_all_tac, @simp.asm_simp_tac(@list.List([thm_store.get("open_closed")])), t1093, (x1078 : @tactics.Goal) => @tactics_ext2.type_then(t1077, @simp.abbrev_tac, x1078), t1092, @tactics.conj_tac, t1091, t1090, t1089, t1088, t1087, (x1085 : @tactics.Goal) => @tactics_ext2.und(2L, x1085), t1086])
  thm_store.set("closed_UNIV", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, euclid_topology_(U) → euclid_closed_(U, UNIONS(U))"), t1094))
}

///|
/// top_univ
fn step_125() -> Unit raise {
  let t1095 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t1096 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("topology")])), @tactics_ext.disch_all_tac, t1095])
  thm_store.set("top_univ", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, euclid_topology_(U) → U(UNIONS(U))"), t1096))
}

///|
/// empty_closed
fn step_126() -> Unit raise {
  let t1097 = @meson.asm_meson_tac(@list.List([thm_store.get("top_univ")]))
  let t1098 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("closed"), @sets.thm("EMPTY_SUBSET"), @sets.thm("DIFF_EMPTY"), thm_store.get("open_DEF")])), t1097])
  thm_store.set("empty_closed", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, euclid_topology_(U) → euclid_closed_(U, {})"), t1098))
}

///|
/// closed_open
fn step_127() -> Unit raise {
  let t1099 = @list.List([@meson.meson_tac(@list.List([thm_store.get("closed")]))])
  thm_store.set("closed_open", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, euclid_closed_(U, A) → euclid_open_(U, DIFF(UNIONS(U), A))"), t1099))
}

///|
/// closed_inter
fn step_128() -> Unit raise {
  let t1114 = @simp.rewrite_tac(@list.List([]))
  let t1112 = @term_syntax.parse_term("(euclid_open_ : (((_) -> Bool) -> Bool, (_) -> Bool) -> Bool)")
  let t1115 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("UNIONS_INTERS")]))
  let t1116 = @tactics.subgoal_then(@term_syntax.parse_term("DIFF(UNIONS((U : ((A) -> Bool) -> Bool)), INTERS((V : ((A) -> Bool) -> Bool))) == UNIONS((VCOMP : ((A) -> Bool) -> Bool))"), fn(x1110 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x1110
    @simp.rewrite_tac(@list.List([t_1]))
  })
  let t1117 = @meson.asm_meson_tac(@list.List([thm_store.get("topology"), thm_store.get("open_DEF")]))
  let t1118 = @tactics.subgoal_then(@term_syntax.parse_term("euclid_open_((U : ((A) -> Bool) -> Bool), UNIONS((VCOMP : ((A) -> Bool) -> Bool)))"), (x1107 : @kernel.Thm) => @tactics.assume_tac(x1107))
  let t1119 = @meson.asm_meson_tac(@list.List([thm_store.get("open_DEF")]))
  let t1120 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t1121 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @sets.thm("IMAGE")]))
  let t1122 = @tactics.subgoal_then(@term_syntax.parse_term("SUBSET((VCOMP : ((A) -> Bool) -> Bool), (U : ((A) -> Bool) -> Bool))"), (x1104 : @kernel.Thm) => @tactics.assume_tac(x1104))
  let t1102 = @term_syntax.parse_term("(VCOMP : _)")
  let t1123 = @simp.abbrev_tac(@term_syntax.parse_term("(VCOMP : ((A) -> Bool) -> Bool) == IMAGE(DIFF(UNIONS((U : ((A) -> Bool) -> Bool))), (V : ((A) -> Bool) -> Bool))"))
  let t1124 = @meson.asm_meson_tac(@list.List([]))
  let t1125 = @tactics.exists_tac(@term_syntax.parse_term("(u : (A) -> Bool)"))
  let t1126 = @tactics_ext2.cho(2L)
  let t1127 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t1128 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t1129 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("INTERS_SUBSET2"))
  let t1130 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("closed")])), @tactics_ext.disch_all_tac, @tactics.conj_tac, t1129, t1128, t1127, t1126, t1125, t1124, t1123, (x1103 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1102, fn(x1100 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1100
    @tactics.assume_tac(@equal.gsym(t))
  }, x1103), t1122, t1121, t1120, @tactics.gen_tac, t1119, t1118, t1117, t1116, t1115, (x1113 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1112, x1113), t1114])
  thm_store.set("closed_inter", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ V : ((A) -> Bool) -> Bool, euclid_topology_(U) && (∀ a : (A) -> Bool, V(a) → euclid_closed_(U, a)) && !(V == {}) → euclid_closed_(U, INTERS(V))"), t1130))
}

///|
/// open_nbd
fn step_129() -> Unit raise {
  let t1143 = @meson.asm_meson_tac(@list.List([thm_store.get("topology")]))
  let t1144 = @tactics_ext2.kill(2L)
  let t1141 = @term_syntax.parse_term("(W : (_) -> Bool) == IMAGE((B : (_) -> _), (A : (_) -> Bool))")
  let t1145 = @meson.asm_meson_tac(@list.List([]))
  let t1146 = @simp.asm_rewrite_tac(@list.List([]))
  let t1147 = @tactics.disch_then(@tactics.choose_tac)
  let t1148 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t1149 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t1139 = @term_syntax.parse_term("SUBSET(IMAGE((B : (_) -> _), (A : (_) -> Bool)), (U : (_) -> Bool))")
  let t1150 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t1151 = @simp.asm_rewrite_tac(@list.List([]))
  let t1137 = @term_syntax.parse_term("(B : (_) -> _)((x : _))")
  let t1152 = @tactics.exists_tac(@term_syntax.parse_term("(x : A)"))
  let t1153 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x'"))
  let t1154 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t1155 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_UNIONS"), @sets.thm("IN_IMAGE")]))
  let t1156 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t1157 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t1158 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("UNIONS_SUBSET"))
  let t1159 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t1132 = @term_syntax.parse_term("UNIONS(IMAGE((B : (_, _) -> Bool), (A : (_) -> Bool))) == A")
  let t1160 = @tactics_ext2.use_(1L, (x1131 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.name_conflict_conv, x1131))
  let t1161 = @tactics.disch_then(@tactics.choose_tac)
  let t1162 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("B"))
  let t1163 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET")]))
  let t1164 = @list.List([@tactics_ext.disch_all_tac, @tactics.eq_tac, @tactics_ext.disch_all_tac, @tactics.gen_tac, @tactics.exists_tac(@term_syntax.parse_term("(A : (A) -> Bool)")), t1163, t1162, t1161, t1160, (x1133 : @tactics.Goal) => @tactics_ext2.type_then(t1132, @tactics_ext.subgoal_tac, x1133), t1159, @tactics.conj_tac, t1158, t1157, t1156, t1155, @tactics_ext.disch_all_tac, @tactics_ext2.name_conflict_tac, t1154, t1153, t1152, (x1138 : @tactics.Goal) => @tactics_ext2.type_then(t1137, (x1134 : @kernel.Term) => @tactics.exists_tac(x1134), x1138), t1151, t1150, (x1140 : @tactics.Goal) => @tactics_ext2.type_then(t1139, @tactics_ext.subgoal_tac, x1140), t1149, t1148, @tactics_ext2.name_conflict_tac, @tactics.gen_tac, t1147, t1146, t1145, (x1142 : @tactics.Goal) => @tactics_ext2.type_then(t1141, @simp.abbrev_tac, x1142), t1144, t1143])
  thm_store.set("open_nbd", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, euclid_topology_(U) → U(A) == (∀ x : A, ∃ B : (A) -> Bool, A(x) → SUBSET(B, A) && B(x) && U(B))"), t1164))
}

///|
/// open_inters
fn step_130() -> Unit raise {
  let t1211 = @meson.asm_meson_tac(@list.List([]))
  let t1212 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t1213 = @simp.asm_rewrite_tac(@list.List([]))
  let t1214 = @tactics.disch_then(@tactics.match_mp_tac)
  let t1215 = @tactics_ext2.and_(1L)
  let t1216 = @tactics_ext2.and_(1L)
  let t1200 = @term_syntax.parse_term("(U : _)")
  let t1201 = @term_syntax.parse_term("(u : _)")
  let t1206 = @list.List([@term_syntax.parse_term("INTERS(DELETE((V : ((_) -> Bool) -> Bool), (u : (_) -> Bool)))"), t1201, t1200])
  let t1217 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([thm_store.get("topology")])))
  let t1218 = @simp.asm_rewrite_tac(@list.List([]))
  let t1219 = @tactics_ext2.use_(9L, @drule.match_mp(thm_store.get("delete_inters")))
  let t1220 = @tactics_ext2.use_(9L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t1221 = @tactics_ext2.copy(6L)
  let t1222 = @tactics_ext2.rewr(0L)
  let t1223 = @meson.asm_meson_tac(@list.List([@sets.thm("DELETE_SUBSET"), @sets.thm("SUBSET_TRANS")]))
  let t1198 = @term_syntax.parse_term("SUBSET(DELETE((V : (_) -> Bool), (u : _)), (U : (_) -> Bool))")
  let t1224 = @tactics_ext2.rewr(0L)
  let t1225 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("FINITE_DELETE")])))
  let t1226 = @tactics_ext2.rewr(0L)
  let t1227 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("delete_empty")])))
  let t1228 = @meson.meson_tac(@list.List([]))
  let t1229 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t1230 = @simp.asm_rewrite_tac(@list.List([thm_store.get("inters_singleton")]))
  let t1194 = @term_syntax.parse_term("(V : (_) -> Bool) == {(u : _)}")
  let t1231 = @tactics_ext2.rewr(0L)
  let t1192 = @term_syntax.parse_term("DELETE((V : (_) -> Bool), (u : _))")
  let t1232 = @tactics_ext2.rewr(5L)
  let t1186 = @term_syntax.parse_term("(u : _)")
  let t1233 = @tactics_ext2.cho(6L)
  let t1234 = @tactics_ext2.and_(5L)
  let t1235 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@sets.thm("HAS_SIZE_SUC"), @misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t1180 = @term_syntax.parse_term("(U : _)")
  let t1236 = @meson.asm_meson_tac(@list.List([@sets.thm("HAS_SIZE_0")]))
  let t1237 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("n"))
  let t1238 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("n"))
  let t1174 = @term_syntax.parse_term("(U : _)")
  let t1172 = @term_syntax.parse_term("(V : _)")
  let t1239 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("n"))
  let t1240 = @meson.asm_meson_tac(@list.List([]))
  let t1241 = @simp.rewrite_tac(@list.List([@sets.thm("HAS_SIZE")]))
  let t1165 = @term_syntax.parse_term("∃ n : Num, HAS_SIZE((V : (_) -> Bool), n)")
  thm_store.set("open_inters", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ V : ((A) -> Bool) -> Bool, euclid_topology_(U) && SUBSET(V, U) && FINITE(V) && !(V == {}) → U(INTERS(V))"), @list.List([@tactics_ext.rep_gen_tac, @tactics_ext.disch_all_tac, (x1166 : @tactics.Goal) => @tactics_ext2.type_then(t1165, @tactics_ext.subgoal_tac, x1166), t1241, t1240, @tactics_ext.disch_all_tac, (x1167 : @tactics.Goal) => @tactics_ext2.und(0L, x1167), (x1168 : @tactics.Goal) => @tactics_ext2.und(1L, x1168), (x1169 : @tactics.Goal) => @tactics_ext2.und(2L, x1169), (x1170 : @tactics.Goal) => @tactics_ext2.und(3L, x1170), (x1171 : @tactics.Goal) => @tactics_ext2.und(4L, x1171), t1239, (x1173 : @tactics.Goal) => @tactics_ext2.type_then(t1172, @tactics_ext2.spec2_tac, x1173), (x1175 : @tactics.Goal) => @tactics_ext2.type_then(t1174, @tactics_ext2.spec2_tac, x1175), t1238, t1237, @nums.induct_tac, @tactics_ext.disch_all_tac, t1236, @tactics_ext.disch_all_tac, (x1181 : @tactics.Goal) => @tactics_ext2.type_then(t1180, fn(x1179 : @kernel.Term) -> (@tactics.Tactic) {
    ((x1176 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x1176))((fn(x1177 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x1178 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x1177, x1178)
      }
    })(x1179))
  }, x1181), t1235, t1234, t1233, (x1187 : @tactics.Goal) => @tactics_ext2.type_then(t1186, fn(x1185 : @kernel.Term) -> (@tactics.Tactic) {
    ((x1182 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(5L, x1182))((fn(x1183 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x1184 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x1183, x1184)
      }
    })(x1185))
  }, x1187), t1232, (x1193 : @tactics.Goal) => @tactics_ext2.type_then(t1192, fn(x1191 : @kernel.Term) -> (@tactics.Tactic) {
    ((x1188 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x1188))((fn(x1189 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x1190 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x1189, x1190)
      }
    })(x1191))
  }, x1193), t1231, (x1195 : @tactics.Goal) => @tactics_ext2.type_then(t1194, @class.asm_cases_tac, x1195), t1230, (x1196 : @tactics.Goal) => @tactics_ext2.und(6L, x1196), (x1197 : @tactics.Goal) => @tactics_ext2.und(2L, x1197), t1229, t1228, @tactics.all_tac, t1227, t1226, t1225, t1224, (x1199 : @tactics.Goal) => @tactics_ext2.type_then(t1198, @tactics_ext.subgoal_tac, x1199), t1223, @tactics_ext.disch_all_tac, t1222, @tactics.all_tac, t1221, t1220, t1219, t1218, t1217, (x1207 : @tactics.Goal) => @tactics_ext2.typel_then(t1206, fn(x1205 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x1202 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x1202))((fn(x1203 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x1204 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x1203, x1204)
      }
    })(x1205))
  }, x1207), t1216, t1215, (x1208 : @tactics.Goal) => @tactics_ext2.und(11L, x1208), t1214, t1213, (x1209 : @tactics.Goal) => @tactics_ext2.und(6L, x1209), (x1210 : @tactics.Goal) => @tactics_ext2.und(2L, x1210), t1212, t1211])))
}

///|
/// top_unions
fn step_131() -> Unit raise {
  let t1242 = @list.List([@meson.meson_tac(@list.List([thm_store.get("topology")]))])
  thm_store.set("top_unions", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ V : ((A) -> Bool) -> Bool, euclid_topology_(U) && SUBSET(V, U) → U(UNIONS(V))"), t1242))
}

///|
/// top_inter
fn step_132() -> Unit raise {
  let t1243 = @list.List([@meson.meson_tac(@list.List([thm_store.get("topology")]))])
  thm_store.set("top_inter", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, ∀ B : (A) -> Bool, euclid_topology_(U) && U(A) && U(B) → U(INTER(A, B))"), t1243))
}

///|
/// open_ball_nonempty
fn step_133() -> Unit raise {
  let t1254 = @meson.asm_meson_tac(@list.List([]))
  let t1247 = @term_syntax.parse_term("(a : A)")
  let t1248 = @term_syntax.parse_term("(a : A)")
  let t1249 = @list.List([@term_syntax.parse_term("(a : A)"), t1248, t1247])
  let t1252 = @term_syntax.parse_term("op_slash_bslash")
  let t1255 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space"), @sets.thm("IN_ELIM_THM"), thm_store.get("open_ball")])), @tactics_ext.disch_all_tac, (x1253 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1252, fn(x1251 : @kernel.Thm) -> (@tactics.Tactic) raise {
    ((x1244 : @kernel.Thm) => @tactics.assume_tac(x1244))(((x1250 : @kernel.Thm) => @bool.specl(t1249, x1250))(x1251))
  }, x1253), t1254])
  thm_store.set("open_ball_nonempty", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ r : Real, euclid_metric_space((X, d)) && real_of_num(0) < r && X(a) → IN(a, euclid_open_ball((X, d), a, r))"), t1255))
}

///|
/// open_ball_subset
fn step_134() -> Unit raise {
  let t1256 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t1257 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), thm_store.get("open_ball"), @sets.thm("IN_ELIM_THM")])), t1256])
  thm_store.set("open_ball_subset", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ r : Real, SUBSET(euclid_open_ball((X, d), a, r), X)"), t1257))
}

///|
/// open_ball_subspace
fn step_135() -> Unit raise {
  let t1258 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t1259 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), thm_store.get("open_ball"), @sets.thm("IN_ELIM_THM")])), t1258])
  thm_store.set("open_ball_subspace", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ Y : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ r : Real, SUBSET(Y, X) → SUBSET(euclid_open_ball((Y, d), a, r), euclid_open_ball((X, d), a, r))"), t1259))
}

///|
/// open_ball_empty
fn step_136() -> Unit raise {
  let t1260 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t1261 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("EMPTY")]))
  let t1262 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t1263 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("open_ball")])), t1262, t1261, t1260])
  thm_store.set("open_ball_empty", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ r : Real, !IN(a, X) → {} == euclid_open_ball((X, d), a, r)"), t1263))
}

///|
/// open_ball_intersect
fn step_137() -> Unit raise {
  let t1264 = @meson.meson_tac(@list.List([]))
  let t1265 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM")]))
  let t1266 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @sets.thm("INTER"), thm_store.get("open_ball")])), t1265, t1264])
  thm_store.set("open_ball_intersect", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ Y : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ r : Real, SUBSET(Y, X) && IN(a, Y) → euclid_open_ball((Y, d), a, r) == INTER(euclid_open_ball((X, d), a, r), Y)"), t1266))
}

///|
/// open_ball_center
fn step_138() -> Unit raise {
  let t1275 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LET_TRANS"), @analysis.thm("REAL_LTE_TRANS")]))
  let t1276 = @simp.asm_rewrite_tac(@list.List([]))
  let t1277 = @tactics.disch_then(fn(x1271 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1271
    let t1273 = @term_syntax.parse_term("(x : A)")
    let t1274 = @term_syntax.parse_term("(a : A)")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(b : A)"), t1274, t1273]), t))
  })
  let t1269 = @term_syntax.parse_term("(forall : ((_) -> Bool) -> Bool)")
  let t1278 = @simp.asm_rewrite_tac(@list.List([]))
  let t1279 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((u : Real) < (v : Real) - (w : Real)) == (w + u < v)"))]))
  let t1280 = @simp.asm_rewrite_tac(@list.List([]))
  let t1281 = @meson.asm_meson_tac(@list.List([]))
  let t1282 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(real_of_num(0) < (r : Real) - (s : Real)) == (s < r)"))]))
  let t1283 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1267 = @term_syntax.parse_term("(IN : (_, (_) -> Bool) -> Bool)")
  let t1284 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1285 = @tactics.exists_tac(@term_syntax.parse_term("(r : Real) - (d : (A, A) -> Real)((a : A), (b : A))"))
  let t1286 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space"), thm_store.get("open_ball")])), @tactics_ext.disch_all_tac, t1285, t1284, (x1268 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1267, x1268), t1283, @tactics_ext.disch_all_tac, @tactics.conj_tac, t1282, t1281, @tactics.gen_tac, t1280, t1279, @tactics_ext.disch_all_tac, t1278, (x1270 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1269, x1270), t1277, t1276, t1275])
  thm_store.set("open_ball_center", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ b : A, ∀ r : Real, euclid_metric_space((X, d)) && IN(a, euclid_open_ball((X, d), b, r)) → (∃ r' : Real, real_of_num(0) < r' && SUBSET(euclid_open_ball((X, d), a, r'), euclid_open_ball((X, d), b, r)))"), t1286))
}

///|
/// open_ball_nonempty_center
fn step_139() -> Unit raise {
  let t1298 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LET_TRANS"), @analysis.thm("REAL_LTE_TRANS")]))
  let t1296 = @term_syntax.parse_term("real_add")
  let t1299 = @tactics.first_assum(fn(x1288 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1288
    let t1290 = @term_syntax.parse_term("(a : A)")
    let t1291 = @term_syntax.parse_term("(x : A)")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : A)"), t1291, t1290]), t))
  })
  let t1300 = @simp.asm_rewrite_tac(@list.List([]))
  let t1301 = @tactics.disch_then(@tactics.choose_tac)
  let t1302 = @meson.meson_tac(@list.List([]))
  let t1303 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("NOT_IN_EMPTY"), @class.thm("NOT_FORALL_THM")]))
  let t1304 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")]))
  let t1287 = @term_syntax.parse_term("IN((a : A), {(y : A) | (X : (A) -> Bool)(a) && X(y) && (d : (A, A) -> Real)(a, y) < (r : Real)})")
  let t1305 = @simp.rewrite_tac(@list.List([@simp.rewrite_conv(@list.List([@sets.thm("IN_ELIM_THM")]))(t1287)]))
  let t1306 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball")]))
  let t1307 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space")])), @tactics_ext.disch_all_tac, t1306, t1305, t1304, t1303, @tactics.eq_tac, t1302, t1301, t1300, t1299, (x1297 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1296, fn(x1292 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x1292
    let t1294 = @term_syntax.parse_term("(a : A)")
    let t1295 = @term_syntax.parse_term("(a : A)")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : A)"), t1295, t1294]), t_1))
  }, x1297), t1298])
  thm_store.set("open_ball_nonempty_center", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ r : Real, euclid_metric_space((X, d)) → IN(a, euclid_open_ball((X, d), a, r)) == !(euclid_open_ball((X, d), a, r) == {})"), t1307))
}

///|
/// open_ball_neg_radius
fn step_140() -> Unit raise {
  let t1312 = @meson.asm_meson_tac(@list.List([]))
  let t1313 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ d : Real, ∀ r : Real, !(d < r && r < real_of_num(0) && real_of_num(0) <= d)")))
  let t1314 = @tactics.first_assum(fn(x1308 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1308
    let t1310 = @term_syntax.parse_term("(a : A)")
    let t1311 = @term_syntax.parse_term("(x : A)")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(a : A)"), t1311, t1310]), t))
  })
  let t1315 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY"), @sets.thm("IN_ELIM_THM")]))
  let t1316 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t1317 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("metric_space")])), @tactics_ext.disch_all_tac, t1316, @tactics.gen_tac, t1315, t1314, t1313, t1312])
  thm_store.set("open_ball_neg_radius", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ r : Real, euclid_metric_space((X, d)) && r < real_of_num(0) → {} == euclid_open_ball((X, d), a, r)"), t1317))
}

///|
/// open_ball_nest
fn step_141() -> Unit raise {
  let t1318 = @meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(r : Real) < (r' : Real) && (a : Real) < r → a < r'"))]))
  let t1319 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), thm_store.get("open_ball"), @sets.thm("IN_ELIM_THM")])), t1318])
  thm_store.set("open_ball_nest", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ r : Real, ∀ r' : Real, r < r' → SUBSET(euclid_open_ball((X, d), a, r), euclid_open_ball((X, d), a, r'))"), t1319))
}

///|
/// open_ball_inter
fn step_142() -> Unit raise {
  let t1337 = @meson.asm_meson_tac(@list.List([]))
  let t1338 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_nest"), @sets.thm("SUBSET_TRANS")]))
  let t1336 = @calc_rat.real_arith(@term_syntax.parse_term("!((r'' : Real) < (r''' : Real)) → r''' < r'' || r''' == r''"))
  let t1339 = @tactics.imp_res_then(@tactics.disj_cases_tac)(t1336)
  let t1340 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_nest"), @sets.thm("SUBSET_TRANS")]))
  let t1341 = @tactics.exists_tac(@term_syntax.parse_term("if (r'' : Real) < (r''' : Real) { r'' } else { r''' }"))
  let t1342 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_INTER")]))
  let t1335 = @tactics.disch_then(@tactics.choose_tac)
  let t1334 = @simp.asm_rewrite_tac(@list.List([]))
  let t1330 = @term_syntax.parse_term("(r : Real)")
  let t1331 = @term_syntax.parse_term("(a : A)")
  let t1332 = @term_syntax.parse_term("(c : A)")
  let t1333 = @term_syntax.parse_term("(d : (A, A) -> Real)")
  let t1343 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (A) -> Bool)"), t1333, t1332, t1331, t1330]), thm_store.get("open_ball_center"))), t1334), t1335)
  let t1329 = @tactics.disch_then(@tactics.choose_tac)
  let t1328 = @simp.asm_rewrite_tac(@list.List([]))
  let t1324 = @term_syntax.parse_term("(r' : Real)")
  let t1325 = @term_syntax.parse_term("(b : A)")
  let t1326 = @term_syntax.parse_term("(c : A)")
  let t1327 = @term_syntax.parse_term("(d : (A, A) -> Real)")
  let t1344 = @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (A) -> Bool)"), t1327, t1326, t1325, t1324]), thm_store.get("open_ball_center"))), t1328), t1329)
  let t1345 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), thm_store.get("open_ball_subset"), @sets.thm("IN")]))
  let t1346 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(X : (A) -> Bool)((c : A))"))
  let t1322 = @term_syntax.parse_term("(INTER : ((_) -> Bool, (_) -> Bool, _) -> Bool)")
  thm_store.set("open_ball_inter", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ a : A, ∀ b : A, ∀ c : A, ∀ r : Real, ∀ r' : Real, euclid_metric_space((X, d)) && X(a) && X(b) && IN(c, INTER(euclid_open_ball((X, d), a, r), euclid_open_ball((X, d), b, r'))) → (∃ r'' : Real, real_of_num(0) < r'' && SUBSET(euclid_open_ball((X, d), c, r''), INTER(euclid_open_ball((X, d), a, r), euclid_open_ball((X, d), b, r'))))"), @list.List([@tactics_ext.disch_all_tac, (x1323 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1322, fn(x1320 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1320
    @tactics.then_tac(@tactics.mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN_INTER")]))(t)), @tactics_ext.disch_all_tac)
  }, x1323), t1346, t1345, @tactics.disch_tac, t1344, t1343, t1342, t1341, @class.cond_cases_tac, t1340, t1339, t1338, t1337])))
}

///|
/// BALL_DIST
fn step_143() -> Unit raise {
  let t1355 = @simp.asm_rewrite_tac(@list.List([]))
  let t1356 = @tactics.then_tac((x1351 : @tactics.Goal) => @tactics_ext2.und(0L, x1351), @tactics_ext.disch_all_tac)
  let t1357 = @tactics_ext2.rewr(0L)
  let t1347 = @term_syntax.parse_term("(y : A)")
  let t1348 = @term_syntax.parse_term("(z : A)")
  let t1349 = @list.List([@term_syntax.parse_term("(x : A)"), t1348, t1347])
  let t1358 = @tactics_ext2.use_(0L, (x1350 : @kernel.Thm) => @bool.specl(t1349, x1350))
  let t1359 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space"), thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), @tactics_ext.disch_all_tac, t1358, t1357, t1356, (x1352 : @tactics.Goal) => @tactics_ext2.und(9L, x1352), (x1353 : @tactics.Goal) => @tactics_ext2.und(6L, x1353), t1355, (x1354 : @tactics.Goal) => @tactics_ext2.und(3L, x1354), @calc_rat.real_arith_tac])
  thm_store.set("BALL_DIST", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ x : A, ∀ y : A, ∀ z : A, ∀ r : Real, euclid_metric_space((X, d)) && euclid_open_ball((X, d), z, r, x) && euclid_open_ball((X, d), z, r, y) → d(x, y) < real_of_num(2) * r"), t1359))
}

///|
/// BALL_DIST_CLOSED
fn step_144() -> Unit raise {
  let t1368 = @simp.asm_rewrite_tac(@list.List([]))
  let t1369 = @tactics.then_tac((x1364 : @tactics.Goal) => @tactics_ext2.und(0L, x1364), @tactics_ext.disch_all_tac)
  let t1370 = @tactics_ext2.rewr(0L)
  let t1360 = @term_syntax.parse_term("(y : A)")
  let t1361 = @term_syntax.parse_term("(z : A)")
  let t1362 = @list.List([@term_syntax.parse_term("(x : A)"), t1361, t1360])
  let t1371 = @tactics_ext2.use_(0L, (x1363 : @kernel.Thm) => @bool.specl(t1362, x1363))
  let t1372 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space"), thm_store.get("closed_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), @tactics_ext.disch_all_tac, t1371, t1370, t1369, (x1365 : @tactics.Goal) => @tactics_ext2.und(9L, x1365), (x1366 : @tactics.Goal) => @tactics_ext2.und(6L, x1366), t1368, (x1367 : @tactics.Goal) => @tactics_ext2.und(3L, x1367), @calc_rat.real_arith_tac])
  thm_store.set("BALL_DIST_CLOSED", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ x : A, ∀ y : A, ∀ z : A, ∀ r : Real, euclid_metric_space((X, d)) && euclid_closed_ball((X, d), z, r, x) && euclid_closed_ball((X, d), z, r, y) → d(x, y) <= real_of_num(2) * r"), t1372))
}

///|
/// open_ball_sub_closed
fn step_145() -> Unit raise {
  let t1374 = @simp.asm_rewrite_tac(@list.List([]))
  let t1375 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), thm_store.get("open_ball"), thm_store.get("closed_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), @tactics_ext.disch_all_tac, t1374, (x1373 : @tactics.Goal) => @tactics_ext2.und(2L, x1373), @calc_rat.real_arith_tac])
  thm_store.set("open_ball_sub_closed", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ x : A, ∀ r : Real, SUBSET(euclid_open_ball((X, d), x, r), euclid_closed_ball((X, d), x, r))"), t1375))
}

///|
/// ball_symm
fn step_146() -> Unit raise {
  let t1376 = @meson.asm_meson_tac(@list.List([thm_store.get("metric_space_symm")]))
  let t1377 = @simp.asm_rewrite_tac(@list.List([]))
  let t1378 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), t1377, t1376])
  thm_store.set("ball_symm", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ x : A, ∀ y : A, ∀ r : Real, euclid_metric_space((X, d)) && X(x) && X(y) → euclid_open_ball((X, d), x, r, y) == euclid_open_ball((X, d), y, r, x)"), t1378))
}

///|
/// ball_subset_ball
fn step_147() -> Unit raise {
  let t1385 = @meson.asm_meson_tac(@list.List([thm_store.get("BALL_DIST")]))
  let t1386 = @meson.asm_meson_tac(@list.List([thm_store.get("ball_symm")]))
  let t1383 = @term_syntax.parse_term("euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (z : _), (r : Real), (x : _))")
  let t1387 = @meson.meson_tac(@list.List([]))
  let t1388 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1379 = @term_syntax.parse_term("(X : (_) -> Bool)((z : _)) && X((x' : _)) && X((x : _))")
  let t1389 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1390 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])), @tactics_ext.disch_all_tac, t1389, (x1380 : @tactics.Goal) => @tactics_ext2.type_then(t1379, @tactics_ext.subgoal_tac, x1380), (x1381 : @tactics.Goal) => @tactics_ext2.und(2L, x1381), (x1382 : @tactics.Goal) => @tactics_ext2.und(1L, x1382), t1388, t1387, @tactics_ext.disch_all_tac, (x1384 : @tactics.Goal) => @tactics_ext2.type_then(t1383, @tactics_ext.subgoal_tac, x1384), t1386, t1385])
  thm_store.set("ball_subset_ball", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ x : A, ∀ z : A, ∀ r : Real, euclid_metric_space((X, d)) && euclid_open_ball((X, d), x, r, z) → SUBSET(euclid_open_ball((X, d), z, r), euclid_open_ball((X, d), x, real_of_num(2) * r))"), t1390))
}

///|
/// top_of_metric_unions
fn step_148() -> Unit raise {
  let t1406 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t1407 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM")]))
  let t1408 = @simp.asm_rewrite_tac(@list.List([]))
  let t1409 = @tactics.disch_then(@tactics.choose_then((x1403 : @kernel.Thm) => @tactics.assume_tac(x1403)))
  let t1410 = @tactics.disch_then(@tactics.choose_then((x1400 : @kernel.Thm) => @tactics.mp_tac(x1400)))
  let t1411 = @simp.rewrite_tac(@list.List([thm_store.get("open_balls"), @sets.thm("IN_ELIM_THM")]))
  let t1412 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1413 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((B : (A) -> Bool), euclid_open_balls(((X : (A) -> Bool), (d : (A, A) -> Real))))"))
  let t1414 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : (A) -> Bool)"))
  let t1415 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("UNIONS_SUBSET"))
  let t1416 = @simp.asm_rewrite_tac(@list.List([]))
  let t1417 = @tactics.disch_then(@tactics.choose_tac)
  let t1418 = @simp.rewrite_tac(@list.List([thm_store.get("top_of_metric"), @sets.thm("IN_ELIM_THM")]))
  let t1419 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("UNIONS_SUBSET"))
  let t1420 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(1)"))]))
  let t1421 = @tactics.disch_then(fn(x1396 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1396
    let t1398 = @term_syntax.parse_term("(x : A)")
    let t1399 = @term_syntax.parse_term("(x : A)")
    @tactics.mp_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(x : A)"), t1399, t1398]), t))
  })
  let t1422 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space")]))
  let t1394 = @term_syntax.parse_term("(euclid_metric_space : (((_) -> Bool, (_, _) -> Real)) -> Bool)")
  let t1423 = @simp.asm_rewrite_tac(@list.List([]))
  let t1424 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t1392 = @term_syntax.parse_term("(IN : (_, (_) -> Bool) -> Bool)")
  let t1425 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("open_ball")]))
  let t1426 = @meson.meson_tac(@list.List([]))
  let t1427 = @simp.rewrite_tac(@list.List([thm_store.get("open_balls"), @sets.thm("IN_ELIM_THM")]))
  let t1428 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("UNIONS_1")), @sets.thm("INSERT_SUBSET"), @sets.thm("EMPTY_SUBSET")]))
  let t1429 = @tactics.exists_tac(@term_syntax.parse_term("{euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (x : A), real_of_num(1))}"))
  let t1391 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1430 = @tactics.then_tac(@tactics.undisch_tac(@term_syntax.parse_term("IN((x : A), (X : (A) -> Bool))")), t1391)
  let t1431 = @tactics.exists_tac(@term_syntax.parse_term("euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (x : A), real_of_num(1))"))
  let t1432 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS"), thm_store.get("top_of_metric")]))
  let t1433 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t1434 = @tactics.then_tac(@tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM")), @tactics.conj_tac)
  let t1435 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac, t1434, t1433, t1432, @tactics_ext.disch_all_tac, t1431, t1430, @tactics_ext.disch_all_tac, @tactics.conj_tac, t1429, t1428, t1427, t1426, t1425, (x1393 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1392, x1393), t1424, @tactics.disch_tac, t1423, (x1395 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1394, x1395), t1422, t1421, t1420, t1419, @tactics.gen_tac, t1418, t1417, t1416, t1415, t1414, @tactics.disch_tac, t1413, t1412, t1411, t1410, t1409, t1408, t1407, t1406])
  thm_store.set("top_of_metric_unions", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) → X == UNIONS(euclid_top_of_metric((X, d)))"), t1435))
}

///|
/// top_of_metric_empty
fn step_149() -> Unit raise {
  let t1436 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS_0"), @sets.thm("EMPTY_SUBSET")]))
  let t1437 = @tactics.exists_tac(@term_syntax.parse_term("({} : ((A) -> Bool) -> Bool)"))
  let t1438 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1439 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1440 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("top_of_metric")])), t1439, t1438, t1437, t1436])
  thm_store.set("top_of_metric_empty", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_top_of_metric((X, d), {})"), t1440))
}

///|
/// top_of_metric_open
fn step_150() -> Unit raise {
  let t1441 = @meson.meson_tac(@list.List([]))
  let t1442 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("top_of_metric"), @sets.thm("IN_ELIM_THM")])), t1441])
  thm_store.set("top_of_metric_open", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ F : ((A) -> Bool) -> Bool, SUBSET(F, euclid_open_balls((X, d))) → IN(UNIONS(F), euclid_top_of_metric((X, d)))"), t1442))
}

///|
/// top_of_metric_open_balls
fn step_151() -> Unit raise {
  let t1443 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1444 = @tactics.exists_tac(@term_syntax.parse_term("{(x : (A) -> Bool)}"))
  let t1445 = @simp.rewrite_tac(@list.List([thm_store.get("top_of_metric"), @sets.thm("IN_ELIM_THM")]))
  let t1446 = @list.List([@simp.rewrite_tac(@list.List([@sets.thm("SUBSET")])), t1445, @tactics_ext.disch_all_tac, t1444, t1443])
  thm_store.set("top_of_metric_open_balls", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, SUBSET(euclid_open_balls((X, d)), euclid_top_of_metric((X, d)))"), t1446))
}

///|
/// open_ball_open
fn step_152() -> Unit raise {
  let t1452 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t1453 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([thm_store.get("open_balls"), @sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t1447 = @term_syntax.parse_term("(d : _)")
  let t1450 = @list.List([@term_syntax.parse_term("(X : _)"), t1447])
  thm_store.set("open_ball_open", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ x : A, ∀ r : Real, euclid_metric_space((X, d)) → euclid_top_of_metric((X, d), euclid_open_ball((X, d), x, r))"), @list.List([@tactics_ext.disch_all_tac, (x1451 : @tactics.Goal) => @tactics_ext2.typel_then(t1450, fn(x1448 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x1448
    @tactics.assume_tac(@bool.ispecl(t, thm_store.get("top_of_metric_open_balls")))
  }, x1451), t1453, t1452])))
}

///|
/// top_of_metric_nbd
fn step_153() -> Unit raise {
  let t1493 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t1494 = @simp.asm_rewrite_tac(@list.List([]))
  let t1495 = @tactics.disch_then(fn(x1491 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x1491
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x : A)"), t_2))
  })
  let t1489 = @term_syntax.parse_term("(forall : ((_) -> Bool) -> Bool)")
  let t1496 = @tactics.disch_then(@tactics.choose_then((x1486 : @kernel.Thm) => @tactics.mp_tac(x1486)))
  let t1484 = @term_syntax.parse_term("(op_q : ((_) -> Bool) -> Bool)")
  let t1497 = @tactics.disch_then(@tactics.choose_then((x1481 : @kernel.Thm) => @tactics.mp_tac(x1481)))
  let t1498 = @meson.asm_meson_tac(@list.List([thm_store.get("metric_space_zero"), @sets.thm("IN"), @sets.thm("SUBSET")]))
  let t1499 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1500 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), thm_store.get("open_ball")]))
  let t1501 = @simp.asm_rewrite_tac(@list.List([]))
  let t1502 = @tactics.exists_tac(@term_syntax.parse_term("(a : A)"))
  let t1503 = @tactics.exists_tac(@term_syntax.parse_term("euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (a : A), (r : (A) -> Real)(a))"))
  let t1504 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1505 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS")]))
  let t1506 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : A)"))
  let t1507 = @simp.gen_rewrite_tac(fn(x1480 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1480
  }, @list.List([@sets.thm("EXTENSION")]))
  let t1508 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE")]))
  let t1509 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t1510 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("open_balls")]))
  let t1511 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("SUBSET")]))
  let t1512 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((b : A) => euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), b, (r : (A) -> Real)(b)), (A : (A) -> Bool))"))
  let t1513 = @simp.rewrite_tac(@list.List([thm_store.get("top_of_metric"), @sets.thm("IN_ELIM_THM")]))
  let t1514 = @tactics.disch_then(@tactics.choose_tac)
  let t1515 = @simp.rewrite_tac(@list.List([@class.thm("SKOLEM_THM")]))
  let t1516 = @tactics.disch_then(fn(x1478 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x1478
    @tactics.mp_tac(@simp.rewrite_rule(@list.List([@class.thm("RIGHT_IMP_EXISTS_THM")]))(t_1))
  })
  let t1517 = @tactics.disch_then(fn(x1475 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1475
    let t1477 = @tactics.mp_tac(@bool.conjunct2(t))
    @tactics.then_tac(@tactics.assume_tac(@bool.conjunct1(t)), t1477)
  })
  let t1518 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t1519 = @sets.set_tac(@list.List([]))
  let t1520 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ s : (A) -> Bool, IN(s, (F' : ((A) -> Bool) -> Bool)) → SUBSET(s, UNIONS(F'))"))
  let t1521 = @simp.asm_rewrite_tac(@list.List([]))
  let t1522 = @tactics.exists_tac(@term_syntax.parse_term("(r' : Real)"))
  let t1523 = @tactics.disch_then(@tactics.choose_tac)
  let t1524 = @tactics.then_tac(@tactics.disch_tac, @simp.asm_rewrite_tac(@list.List([])))
  let t1525 = @meson.asm_meson_tac(@list.List([]))
  let t1526 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((a : A), euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (x : A), (r : Real)))"))
  let t1527 = @simp.asm_rewrite_tac(@list.List([]))
  let t1471 = @term_syntax.parse_term("(r : Real)")
  let t1472 = @term_syntax.parse_term("(x : A)")
  let t1473 = @term_syntax.parse_term("(a : A)")
  let t1474 = @term_syntax.parse_term("(d : (A, A) -> Real)")
  let t1528 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (A) -> Bool)"), t1474, t1473, t1472, t1471]), thm_store.get("open_ball_center")))
  let t1529 = @tactics.repeat_tac(@tactics.disch_then(@tactics.choose_then((x1468 : @kernel.Thm) => @tactics.mp_tac(x1468))))
  let t1530 = @simp.rewrite_tac(@list.List([thm_store.get("open_balls"), @sets.thm("IN_ELIM_THM")]))
  let t1531 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET")]))
  let t1532 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((t : (A) -> Bool), euclid_open_balls(((X : (A) -> Bool), (d : (A, A) -> Real))))"))
  let t1533 = @tactics.disch_then(@tactics.choose_then((x1465 : @kernel.Thm) => @tactics.assume_tac(x1465)))
  let t1534 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS")]))
  let t1535 = @simp.asm_rewrite_tac(@list.List([]))
  let t1463 = @term_syntax.parse_term("(IN : (_, (_) -> Bool) -> Bool)")
  let t1536 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS"), @misc_defs_and_lemmas.thm("UNIONS_SUBSET")]))
  let t1537 = @tactics.then_tac(@tactics_ext.disch_all_tac, @simp.asm_rewrite_tac(@list.List([])))
  let t1538 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS"), thm_store.get("top_of_metric_open_balls")]))
  let t1539 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("UNIONS_UNIONS"))
  let t1540 = @tactics.asm_tac(@simp.once_rewrite_tac)(@list.List([]))
  let t1541 = @tactics.imp_res_then((x1460 : @kernel.Thm) => @tactics.assume_tac(x1460))(thm_store.get("top_of_metric_open"))
  let t1542 = @simp.asm_rewrite_tac(@list.List([]))
  let t1543 = @tactics.imp_res_then((x1457 : @kernel.Thm) => @tactics.assume_tac(x1457))(thm_store.get("top_of_metric_unions"))
  let t1544 = @tactics.disch_then(@tactics.choose_then((x1454 : @kernel.Thm) => @tactics.mp_tac(x1454)))
  let t1545 = @list.List([@tactics_ext.disch_all_tac, @tactics.eq_tac, @simp.rewrite_tac(@list.List([thm_store.get("top_of_metric"), @sets.thm("IN_ELIM_THM")])), t1544, @tactics_ext.disch_all_tac, @tactics.conj_tac, t1543, t1542, t1541, t1540, t1539, t1538, t1537, t1536, (x1464 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1463, x1464), t1535, t1534, t1533, t1532, t1531, t1530, t1529, @tactics.disch_tac, t1528, t1527, t1526, t1525, t1524, t1523, t1522, t1521, t1520, t1519, t1518, t1517, t1516, t1515, t1514, t1513, t1512, @tactics.conj_tac, t1511, t1510, t1509, t1508, t1507, t1506, t1505, t1504, @tactics.eq_tac, @tactics.disch_tac, t1503, @tactics.conj_tac, t1502, t1501, t1500, t1499, t1498, t1497, @tactics_ext.disch_all_tac, (x1485 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1484, x1485), t1496, @tactics_ext.disch_all_tac, (x1490 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1489, x1490), t1495, t1494, @tactics_ext.disch_all_tac, t1493])
  thm_store.set("top_of_metric_nbd", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ A : (A) -> Bool, euclid_metric_space((X, d)) → euclid_top_of_metric((X, d), A) == (SUBSET(A, X) && (∀ a : A, IN(a, A) → (∃ r : Real, real_of_num(0) < r && SUBSET(euclid_open_ball((X, d), a, r), A))))"), t1545))
}

///|
/// top_of_metric_inter
fn step_154() -> Unit raise {
  let t1570 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_INTER")]))
  let t1571 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_nest"), @sets.thm("SUBSET_TRANS")]))
  let t1572 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_INTER")]))
  let t1573 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t1569 = @simp.asm_rewrite_tac(@list.List([]))
  let t1574 = @tactics.then_tac(@tactics.mp_tac(@int.arith_rule(@term_syntax.parse_term("!((r : Real) < (r' : Real)) → r' < r || r' == r"))), t1569)
  let t1575 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_nest"), @sets.thm("SUBSET_TRANS")]))
  let t1576 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_INTER")]))
  let t1577 = @tactics.exists_tac(@term_syntax.parse_term("if (r : Real) < (r' : Real) { r } else { r' }"))
  let t1578 = @tactics.disch_then(@tactics.choose_tac)
  let t1579 = @tactics.disch_then(@tactics.choose_tac)
  let t1567 = @term_syntax.parse_term("(IN : (_, (_) -> Bool) -> Bool)")
  let t1560 = @term_syntax.parse_term("(IN : (_, (_) -> Bool) -> Bool)")
  let t1553 = @term_syntax.parse_term("(INTER : ((_) -> Bool, (_) -> Bool, _) -> Bool)")
  let t1580 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t1581 = @simp.asm_rewrite_tac(@list.List([]))
  let t1582 = @tactics.undisch_tac(@term_syntax.parse_term("euclid_top_of_metric(((X : (A) -> Bool), (d : (A, A) -> Real)), (A : (A) -> Bool))"))
  let t1583 = @tactics.undisch_tac(@term_syntax.parse_term("euclid_top_of_metric(((X : (A) -> Bool), (d : (A, A) -> Real)), (B : (A) -> Bool))"))
  let t1549 = @term_syntax.parse_term("(d : (A, A) -> Real)")
  let t1550 = @bool.specl(@list.List([@term_syntax.parse_term("(X : (A) -> Bool)"), t1549]), thm_store.get("top_of_metric_nbd"))
  let t1584 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, @tactics.imp_res_then((x1546 : @kernel.Thm) => @tactics.assume_tac(x1546))(t1550), t1583, t1582, t1581, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, @tactics.conj_tac, t1580, @tactics_ext.disch_all_tac, (x1554 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1553, fn(x1551 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1551
    @tactics.then_tac(@tactics.mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN_INTER")]))(t)), @tactics_ext.disch_all_tac)
  }, x1554), (x1561 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1560, fn(x1555 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x1555
    @tactics.ante_res_then((x1557 : @kernel.Thm) => @tactics.mp_tac(x1557))(t_1)
  }, x1561), (x1568 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1567, fn(x1562 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x1562
    @tactics.ante_res_then((x1564 : @kernel.Thm) => @tactics.mp_tac(x1564))(t_2)
  }, x1568), t1579, t1578, t1577, @class.cond_cases_tac, t1576, t1575, t1574, t1573, t1572, t1571, t1570])
  thm_store.set("top_of_metric_inter", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) → (∀ A : (A) -> Bool, ∀ B : (A) -> Bool, euclid_top_of_metric((X, d), A) && euclid_top_of_metric((X, d), B) → euclid_top_of_metric((X, d), INTER(A, B)))"), t1584))
}

///|
/// top_of_metric_union
fn step_155() -> Unit raise {
  let t1596 = @tactics.asm_tac(@sets.set_tac)(@list.List([@sets.thm("UNIONS")]))
  let t1597 = @simp.asm_rewrite_tac(@list.List([]))
  let t1598 = @tactics.exists_tac(@term_syntax.parse_term("(r : Real)"))
  let t1599 = @tactics.disch_then(@tactics.choose_tac)
  let t1600 = @simp.asm_rewrite_tac(@list.List([]))
  let t1594 = @term_syntax.parse_term("(forall : ((_) -> Bool) -> Bool)")
  let t1601 = @simp.asm_rewrite_tac(@list.List([]))
  let t1602 = @simp.asm_rewrite_tac(@list.List([]))
  let t1591 = @term_syntax.parse_term("(d : (A, A) -> Real)")
  let t1603 = @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (A) -> Bool)"), t1591]), thm_store.get("top_of_metric_nbd")))
  let t1604 = @meson.asm_meson_tac(@list.List([@sets.thm("IN"), @sets.thm("SUBSET")]))
  let t1605 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_top_of_metric(((X : (A) -> Bool), (d : (A, A) -> Real)), (t : (A) -> Bool))"))
  let t1606 = @tactics.disch_then(@tactics.choose_then((x1588 : @kernel.Thm) => @tactics.mp_tac(x1588)))
  let t1607 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS")]))
  let t1608 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("UNIONS_UNIONS"), thm_store.get("top_of_metric_unions")]))
  let t1609 = @tactics.disch_then(fn(x1586 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1586
    @simp.rewrite_tac(@list.List([t]))
  })
  let t1610 = @simp.asm_rewrite_tac(@list.List([]))
  let t1585 = @term_syntax.parse_term("(d : (A, A) -> Real)")
  let t1611 = @list.List([@tactics_ext.disch_all_tac, @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(X : (A) -> Bool)"), t1585]), thm_store.get("top_of_metric_nbd"))), t1610, t1609, @tactics_ext.disch_all_tac, @tactics.conj_tac, t1608, @tactics.gen_tac, t1607, t1606, @tactics_ext.disch_all_tac, t1605, t1604, t1603, t1602, @tactics.disch_tac, t1601, @tactics_ext.disch_all_tac, (x1595 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1594, fn(x1592 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x1592
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(a : A)"), t_1))
  }, x1595), t1600, t1599, t1598, t1597, t1596])
  thm_store.set("top_of_metric_union", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) → (∀ V : ((A) -> Bool) -> Bool, SUBSET(V, euclid_top_of_metric((X, d))) → euclid_top_of_metric((X, d), UNIONS(V)))"), t1611))
}

///|
/// top_of_metric_top
fn step_156() -> Unit raise {
  let t1612 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_empty"), thm_store.get("top_of_metric_inter"), thm_store.get("top_of_metric_union")]))
  let t1613 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1614 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("topology")])), t1613, t1612])
  thm_store.set("top_of_metric_top", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) → euclid_topology_(euclid_top_of_metric((X, d)))"), t1614))
}

///|
/// closed_ball_closed
fn step_157() -> Unit raise {
  let t1646 = @meson.asm_meson_tac(@list.List([thm_store.get("empty_closed"), thm_store.get("top_of_metric_top")]))
  let t1647 = @tactics.disch_then(@tactics_ext2.rewrt_tac)
  let t1648 = @simp.asm_rewrite_tac(@list.List([thm_store.get("closed_ball"), @sets.thm("IN_ELIM_THM"), @sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY")]))
  let t1644 = @term_syntax.parse_term("euclid_closed_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (x : _), (r : Real)) == {}")
  let t1649 = @meson.asm_meson_tac(@list.List([]))
  let t1650 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@tactics_ext2.inr(@sets.thm("IN_DIFF")), thm_store.get("closed_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t1651 = @tactics_ext2.use_(8L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("!(real_of_num(0) < (d : (_, _) -> Real)((x : _), (x' : _)) - (r : Real)) → d(x, x') <= r"))))
  let t1652 = @analysis.expand_tac("R")
  let t1653 = @simp.asm_rewrite_tac(@list.List([]))
  let t1654 = @tactics.match_mp_tac(@tactics_ext2.inr(thm_store.get("open_ball_nonempty")))
  let t1655 = @simp.asm_simp_tac(@list.List([thm_store.get("open_ball_open")]))
  let t1656 = @analysis.expand_tac("R")
  let t1657 = @tactics_ext2.and_(3L)
  let t1658 = @tactics_ext2.and_(3L)
  let t1659 = @tactics_ext2.and_(3L)
  let t1660 = @simp.asm_rewrite_tac(@list.List([]))
  let t1636 = @term_syntax.parse_term("(d : _)")
  let t1639 = @list.List([@term_syntax.parse_term("(X : _)"), t1636])
  let t1634 = @term_syntax.parse_term("(d : (_, _) -> _)((x' : _), (y : _)) == d(y, x')")
  let t1661 = @tactics_ext2.rewr(3L)
  let t1626 = @term_syntax.parse_term("(x' : _)")
  let t1627 = @term_syntax.parse_term("(y : _)")
  let t1632 = @list.List([@term_syntax.parse_term("(x : _)"), t1627, t1626])
  let t1662 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("metric_space")])))
  let t1663 = @tactics_ext2.copy(3L)
  let t1664 = @tactics_ext2.rewr(7L)
  let t1665 = @tactics_ext2.and_(7L)
  let t1666 = @tactics_ext2.use_(7L, @simp.rewrite_rule(@list.List([])))
  let t1667 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @equal.gsym(@theorems.thm("CONJ_ASSOC"))]))
  let t1668 = @simp.asm_rewrite_tac(@list.List([thm_store.get("open_ball"), thm_store.get("closed_ball")]))
  let t1669 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t1670 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t1671 = @simp.rewrite_tac(@list.List([thm_store.get("DIFF_SUBSET"), thm_store.get("open_ball_subset"), @sets.thm("INTER"), thm_store.get("EQ_EMPTY"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1672 = @simp.asm_rewrite_tac(@list.List([]))
  let t1673 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@tactics_ext2.inr(@sets.thm("IN_DIFF"))])))
  let t1624 = @term_syntax.parse_term("(X : (_) -> _)((x' : _))")
  let t1622 = @term_syntax.parse_term("(R : Real) == (d : (_, _) -> Real)((x : _), (x' : _)) - (r : Real)")
  let t1620 = @term_syntax.parse_term("euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (x' : _), d((x : _), x') - (r : Real))")
  let t1674 = @simp.once_asm_simp_tac(@list.List([thm_store.get("open_nbd")]))
  let t1675 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("top_of_metric_top")))
  let t1676 = @tactics_ext2.copy(0L)
  let t1677 = @simp.rewrite_tac(@list.List([thm_store.get("open_DEF")]))
  let t1678 = @meson.meson_tac(@list.List([]))
  let t1679 = @simp.rewrite_tac(@list.List([thm_store.get("closed_ball"), @sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1680 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions"))]))
  let t1681 = @simp.rewrite_tac(@list.List([thm_store.get("closed")]))
  let t1615 = @term_syntax.parse_term("(X : (_) -> _)((x : _))")
  thm_store.set("closed_ball_closed", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ x : A, ∀ r : Real, euclid_metric_space((X, d)) → euclid_closed_(euclid_top_of_metric((X, d)), euclid_closed_ball((X, d), x, r))"), @list.List([@tactics_ext.disch_all_tac, (x1616 : @tactics.Goal) => @tactics_ext2.type_then(t1615, @class.asm_cases_tac, x1616), t1681, t1680, @tactics_ext2.subconj_tac, t1679, t1678, @tactics_ext.disch_all_tac, t1677, t1676, t1675, t1674, @tactics.gen_tac, (x1621 : @tactics.Goal) => @tactics_ext2.type_then(t1620, (x1617 : @kernel.Term) => @tactics.exists_tac(x1617), x1621), (x1623 : @tactics.Goal) => @tactics_ext2.type_then(t1622, @simp.abbrev_tac, x1623), @tactics_ext.disch_all_tac, (x1625 : @tactics.Goal) => @tactics_ext2.type_then(t1624, @tactics_ext.subgoal_tac, x1625), t1673, t1672, @tactics_ext.disch_all_tac, @tactics_ext2.subconj_tac, t1671, t1670, t1669, t1668, t1667, @tactics_ext2.proof_by_contr_tac, t1666, t1665, t1664, t1663, t1662, (x1633 : @tactics.Goal) => @tactics_ext2.typel_then(t1632, fn(x1631 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x1628 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x1628))((fn(x1629 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x1630 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x1629, x1630)
      }
    })(x1631))
  }, x1633), t1661, @tactics.all_tac, (x1635 : @tactics.Goal) => @tactics_ext2.type_then(t1634, @tactics_ext.subgoal_tac, x1635), (x1640 : @tactics.Goal) => @tactics_ext2.typel_then(t1639, fn(x1637 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x1637
    @tactics.match_mp_tac(@bool.specl(t, thm_store.get("metric_space_symm")))
  }, x1640), t1660, @tactics.disch_tac, (x1641 : @tactics.Goal) => @tactics_ext2.und(7L, x1641), (x1642 : @tactics.Goal) => @tactics_ext2.und(10L, x1642), t1659, t1658, t1657, (x1643 : @tactics.Goal) => @tactics_ext2.und(3L, x1643), t1656, @tactics.all_tac, @calc_rat.real_arith_tac, @tactics.all_tac, @tactics.disch_tac, t1655, t1654, t1653, t1652, @tactics_ext2.proof_by_contr_tac, t1651, t1650, t1649, (x1645 : @tactics.Goal) => @tactics_ext2.type_then(t1644, @tactics_ext.subgoal_tac, x1645), t1648, t1647, @tactics.all_tac, t1646])))
}

///|
/// open_ball_nbd
fn step_158() -> Unit raise {
  let t1701 = @meson.asm_meson_tac(@list.List([]))
  let t1702 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t1703 = @tactics_ext2.and_(4L)
  let t1704 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIONS"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1705 = @simp.asm_rewrite_tac(@list.List([]))
  let t1699 = @term_syntax.parse_term("(r' : _)")
  let t1706 = @tactics_ext2.cho(4L)
  let t1707 = @tactics_ext2.rewr(4L)
  let t1708 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t1688 = @term_syntax.parse_term("(r : _)")
  let t1689 = @term_syntax.parse_term("(x' : _)")
  let t1690 = @term_syntax.parse_term("(x : _)")
  let t1691 = @term_syntax.parse_term("(d : _)")
  let t1694 = @list.List([@term_syntax.parse_term("(X : _)"), t1691, t1690, t1689, t1688])
  let t1709 = @tactics_ext2.rewr(1L)
  let t1710 = @tactics_ext2.cho(3L)
  let t1711 = @tactics_ext2.cho(3L)
  let t1712 = @tactics_ext2.rewr(3L)
  let t1686 = @term_syntax.parse_term("(u : _)")
  let t1713 = @tactics_ext2.cho(1L)
  let t1714 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@sets.thm("UNIONS"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t1715 = @tactics_ext2.rewr(1L)
  let t1716 = @simp.asm_rewrite_tac(@list.List([]))
  let t1717 = @tactics_ext2.and_(2L)
  let t1718 = @tactics_ext2.cho(2L)
  let t1719 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("top_of_metric"), thm_store.get("open_balls"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("SUBSET"), @sets.thm("IN")])))
  let t1720 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.right_tac("e"), @tactics_ext.disch_all_tac, t1719, t1718, t1717, t1716, t1715, t1714, t1713, (x1687 : @tactics.Goal) => @tactics_ext2.type_then(t1686, fn(x1685 : @kernel.Term) -> (@tactics.Tactic) {
    ((x1682 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x1682))((fn(x1683 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x1684 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x1683, x1684)
      }
    })(x1685))
  }, x1687), t1712, t1711, t1710, t1709, (x1695 : @tactics.Goal) => @tactics_ext2.typel_then(t1694, fn(x1692 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x1692
    @tactics.assume_tac(@bool.ispecl(t, thm_store.get("open_ball_center")))
  }, x1695), t1708, t1707, t1706, (x1700 : @tactics.Goal) => @tactics_ext2.type_then(t1699, (x1696 : @kernel.Term) => @tactics.exists_tac(x1696), x1700), t1705, t1704, @tactics_ext.disch_all_tac, t1703, t1702, t1701])
  thm_store.set("open_ball_nbd", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ C : (A) -> Bool, ∀ x : A, ∃ e : Real, euclid_metric_space((X, d)) && C(x) && euclid_top_of_metric((X, d), C) → real_of_num(0) < e && SUBSET(euclid_open_ball((X, d), x, e), C)"), t1720))
}

///|
/// closure_closed
fn step_159() -> Unit raise {
  let t1726 = @simp.asm_simp_tac(@list.List([thm_store.get("closed_UNIV")]))
  let t1727 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1724 = @term_syntax.parse_term("UNIONS((U : ((_) -> Bool) -> Bool))")
  let t1728 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")]))
  let t1729 = @meson.meson_tac(@list.List([]))
  let t1730 = @simp.asm_rewrite_tac(@list.List([]))
  let t1731 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1732 = @tactics.match_mp_tac(thm_store.get("closed_inter"))
  let t1733 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("closure")])), t1732, t1731, t1730, @tactics.conj_tac, t1729, t1728, (x1725 : @tactics.Goal) => @tactics_ext2.type_then(t1724, (x1721 : @kernel.Term) => @tactics.exists_tac(x1721), x1725), t1727, t1726])
  thm_store.set("closure_closed", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, euclid_topology_(U) && SUBSET(A, UNIONS(U)) → euclid_closed_(U, euclid_closure(U, A))"), t1733))
}

///|
/// subset_closure
fn step_160() -> Unit raise {
  let t1734 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t1735 = @tactics.x_gen_tac(@term_syntax.parse_term("(a : A)"))
  let t1736 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("closure"), @sets.thm("SUBSET"), @sets.thm("IN_INTERS"), @sets.thm("IN_ELIM_THM")])), t1735, t1734])
  thm_store.set("subset_closure", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, euclid_topology_(U) → SUBSET(A, euclid_closure(U, A))"), t1736))
}

///|
/// closure_subset
fn step_161() -> Unit raise {
  let t1737 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1738 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("INTERS_SUBSET"))
  let t1739 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("closure")])), @tactics_ext.disch_all_tac, t1738, t1737])
  thm_store.set("closure_subset", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, ∀ B : (A) -> Bool, euclid_topology_(U) && euclid_closed_(U, B) && SUBSET(A, B) → SUBSET(euclid_closure(U, A), B)"), t1739))
}

///|
/// closure_self
fn step_162() -> Unit raise {
  let t1740 = @simp.asm_simp_tac(@list.List([thm_store.get("closure_subset"), @sets.thm("SUBSET_REFL")]))
  let t1741 = @simp.asm_simp_tac(@list.List([thm_store.get("subset_closure")]))
  let t1742 = @list.List([@tactics_ext.disch_all_tac, @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM")), t1741, t1740])
  thm_store.set("closure_self", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, euclid_topology_(U) && euclid_closed_(U, A) → euclid_closure(U, A) == A"), t1742))
}

///|
/// closure_close
fn step_163() -> Unit raise {
  let t1743 = @simp.asm_rewrite_tac(@list.List([]))
  let t1744 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1745 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("INTERS_SUBSET"))
  let t1746 = @meson.asm_meson_tac(@list.List([]))
  let t1747 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1748 = @simp.rewrite_tac(@list.List([thm_store.get("SUBSET_INTERS")]))
  let t1749 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t1750 = @simp.rewrite_tac(@list.List([thm_store.get("closure")]))
  let t1751 = @simp.asm_simp_tac(@list.List([thm_store.get("subset_closure"), thm_store.get("closure_closed"), thm_store.get("closure_subset")]))
  let t1752 = @list.List([@tactics_ext.disch_all_tac, @tactics.eq_tac, @tactics.disch_then(@tactics_ext2.rewrt_tac), t1751, @tactics_ext.disch_all_tac, t1750, t1749, @tactics.conj_tac, t1748, t1747, t1746, t1745, t1744, t1743])
  thm_store.set("closure_close", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ Z : (A) -> Bool, ∀ A : (A) -> Bool, euclid_topology_(U) && SUBSET(Z, UNIONS(U)) → (A == euclid_closure(U, Z)) == (SUBSET(Z, A) && euclid_closed_(U, A) && (∀ B : (A) -> Bool, euclid_closed_(U, B) && SUBSET(Z, B) → SUBSET(A, B)))"), t1752))
}

///|
/// closure_open
fn step_164() -> Unit raise {
  let t1764 = @meson.meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t1765 = @sets.set_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("INTER")]))
  let t1766 = @tactics_ext2.and_(2L)
  let t1767 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("closed")])))
  let t1761 = @term_syntax.parse_term("SUBSET((A : (_) -> Bool), INTER(UNIONS((U : ((_) -> Bool) -> Bool)), A))")
  let t1768 = @simp.asm_simp_tac(@list.List([thm_store.get("SUB_IMP_INTER")]))
  let t1769 = @simp.rewrite_tac(@list.List([thm_store.get("DIFF_INTER")]))
  let t1770 = @simp.asm_simp_tac(@list.List([thm_store.get("closed_open")]))
  let t1758 = @term_syntax.parse_term("DIFF(UNIONS((U : ((A) -> Bool) -> Bool)), (B : (A) -> Bool))")
  let t1771 = @tactics_ext2.use_(3L, (x1759 : @kernel.Thm) => @bool.spec(t1758, x1759))
  let t1772 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_COMM")]))
  let t1773 = @simp.asm_rewrite_tac(@list.List([thm_store.get("DIFF_SUBSET")]))
  let t1774 = @simp.asm_simp_tac(@list.List([thm_store.get("open_closed")]))
  let t1753 = @term_syntax.parse_term("DIFF(UNIONS((U : ((A) -> Bool) -> Bool)), (B : (A) -> Bool))")
  let t1775 = @tactics_ext2.use_(3L, (x1754 : @kernel.Thm) => @bool.spec(t1753, x1754))
  let t1776 = @simp.asm_rewrite_tac(@list.List([]))
  let t1777 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("closed")])))
  let t1778 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((A : Bool) → (B : Bool) == (C : Bool)) → (A && B) == (A && C)")))
  let t1779 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((A : Bool) → (B : Bool) == (C : Bool)) → (A && B) == (A && C)")))
  let t1780 = @list.List([@tactics_ext.rep_gen_tac, @tactics.disch_tac, @simp.asm_simp_tac(@list.List([thm_store.get("closure_close")])), t1779, @tactics.disch_tac, t1778, @tactics.disch_tac, @tactics.eq_tac, @tactics.disch_tac, t1777, t1776, @tactics.gen_tac, t1775, @tactics_ext.disch_all_tac, (x1755 : @tactics.Goal) => @tactics_ext2.und(3L, x1755), t1774, t1773, @tactics.disch_tac, (x1756 : @tactics.Goal) => @tactics_ext2.und(5L, x1756), (x1757 : @tactics.Goal) => @tactics_ext2.und(3L, x1757), t1772, @tactics.all_tac, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t1771, (x1760 : @tactics.Goal) => @tactics_ext2.und(3L, x1760), t1770, t1769, t1768, (x1762 : @tactics.Goal) => @tactics_ext2.type_then(t1761, @tactics_ext.subgoal_tac, x1762), t1767, t1766, (x1763 : @tactics.Goal) => @tactics_ext2.und(3L, x1763), @tactics.all_tac, t1765, t1764])
  thm_store.set("closure_open", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ Z : (A) -> Bool, ∀ A : (A) -> Bool, euclid_topology_(U) && SUBSET(Z, UNIONS(U)) → (A == euclid_closure(U, Z)) == (SUBSET(Z, A) && euclid_closed_(U, A) && (∀ B : (A) -> Bool, euclid_open_(U, B) && INTER(B, Z) == {} → INTER(B, A) == {}))"), t1780))
}

///|
/// image_top
fn step_165() -> Unit raise {
  let t1785 = @simp.asm_simp_tac(@list.List([@sets.thm("IN")]))
  let t1786 = @tactics.exists_tac(@term_syntax.parse_term("UNIONS((Z : ((A) -> Bool) -> Bool))"))
  let t1787 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN_ELIM_THM")]))
  let t1788 = @simp.asm_simp_tac(@list.List([]))
  let t1789 = @simp.asm_rewrite_tac(@list.List([]))
  let t1790 = @tactics.disch_then(@tactics.choose_tac)
  let t1791 = @tactics.disch_then(fn(x1783 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1783
    @tactics.mp_tac(@drule.match_mp(@misc_defs_and_lemmas.thm("SUBSET_PREIMAGE"))(t))
  })
  let t1792 = @simp.asm_simp_tac(@list.List([@sets.thm("IN")]))
  let t1793 = @tactics.exists_tac(@term_syntax.parse_term("INTER((x : (A) -> Bool), (x' : (A) -> Bool))"))
  let t1794 = @simp.asm_rewrite_tac(@list.List([]))
  let t1781 = @term_syntax.parse_term("(op_q : ((_) -> Bool) -> Bool)")
  let t1795 = @tactics.repeat_tac((x1782 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1781, @tactics.choose_tac, x1782))
  let t1796 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1797 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN")]))
  let t1798 = @meson.asm_meson_tac(@list.List([]))
  let t1799 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1800 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN")]))
  let t1801 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("topology")])), @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, @tactics.conj_tac, t1800, t1799, t1798, @tactics.conj_tac, t1797, t1796, @tactics_ext.disch_all_tac, t1795, t1794, t1793, t1792, t1791, t1790, t1789, t1788, t1787, t1786, t1785])
  thm_store.set("image_top", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ f : ((A) -> Bool, B) -> Bool, euclid_topology_(U) && {} == f({}) && (∀ a : (A) -> Bool, ∀ b : (A) -> Bool, IN(a, U) && IN(b, U) → INTER(f(a), f(b)) == f(INTER(a, b))) && (∀ V : ((A) -> Bool) -> Bool, SUBSET(V, U) → UNIONS(IMAGE(f, V)) == f(UNIONS(V))) → euclid_topology_(IMAGE(f, U))"), t1801))
}

///|
/// induced_top_support
fn step_166() -> Unit raise {
  let t1802 = @sets.set_tac(@list.List([]))
  let t1803 = @tactics.then_tac(@tactics.match_mp_tac(@class.thm("EQ_EXT")), @tactics.beta_tac)
  let t1804 = @simp.rewrite_tac(@list.List([thm_store.get("induced_top")]))
  let t1805 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("UNIONS_INTER")])), @tactics_ext.disch_all_tac, @tactics.ap_term_tac, t1804, @tactics.ap_thm_tac, @tactics.ap_term_tac, t1803, t1802])
  thm_store.set("induced_top_support", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ C : (A) -> Bool, UNIONS(euclid_induced_top(U, C)) == INTER(UNIONS(U), C)"), t1805))
}

///|
/// induced_top_top
fn step_167() -> Unit raise {
  let t1806 = @sets.set_tac(@list.List([]))
  let t1807 = @tactics.then_tac(@tactics.match_mp_tac(@class.thm("EQ_EXT")), @tactics.beta_tac)
  let t1808 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("UNIONS_INTER")]))
  let t1809 = @sets.set_tac(@list.List([]))
  let t1810 = @sets.set_tac(@list.List([]))
  let t1811 = @simp.asm_rewrite_tac(@list.List([]))
  let t1812 = @tactics.match_mp_tac(thm_store.get("image_top"))
  let t1813 = @simp.rewrite_tac(@list.List([thm_store.get("induced_top")]))
  let t1814 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac, t1813, t1812, t1811, @tactics.conj_tac, t1810, @tactics.conj_tac, t1809, t1808, @tactics_ext.disch_all_tac, @tactics.ap_term_tac, @tactics.ap_thm_tac, @tactics.ap_term_tac, t1807, t1806])
  thm_store.set("induced_top_top", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ C : (A) -> Bool, euclid_topology_(U) → euclid_topology_(euclid_induced_top(U, C))"), t1814))
}

///|
/// induced_top_open
fn step_168() -> Unit raise {
  let t1815 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t1816 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1817 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("induced_top"), @sets.thm("IMAGE")])), t1816, t1815])
  thm_store.set("induced_top_open", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ C : (A) -> Bool, ∀ A : (A) -> Bool, euclid_topology_(U) → euclid_induced_top(U, C, A) == (∃ B : (A) -> Bool, U(B) && INTER(B, C) == A)"), t1817))
}

///|
/// induced_trans
fn step_169() -> Unit raise {
  let t1818 = @meson.asm_meson_tac(@list.List([thm_store.get("top_inter")]))
  let t1819 = @tactics_ext2.cho(2L)
  let t1820 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("induced_top"), @sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), @tactics_ext.disch_all_tac, t1819, t1818])
  thm_store.set("induced_trans", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ A : (A) -> Bool, ∀ B : (A) -> Bool, euclid_topology_(U) && U(A) && euclid_induced_top(U, A, B) → U(B)"), t1820))
}

///|
/// induced_top_unions
fn step_170() -> Unit raise {
  let t1830 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_INTER_ABSORPTION")]))
  let t1831 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("sub_union")]))
  let t1828 = @term_syntax.parse_term("SUBSET((x : (_) -> Bool), UNIONS((U : ((_) -> Bool) -> Bool)))")
  let t1832 = @simp.asm_rewrite_tac(@list.List([]))
  let t1826 = @term_syntax.parse_term("(x : _)")
  let t1833 = @meson.asm_meson_tac(@list.List([]))
  let t1834 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_INTER_ABSORPTION")]))
  let t1835 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("sub_union")]))
  let t1821 = @term_syntax.parse_term("SUBSET((B : (_) -> Bool), UNIONS((U : ((_) -> Bool) -> Bool)))")
  let t1836 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("topology")])))
  let t1837 = @tactics_ext2.cho(1L)
  let t1838 = @simp.asm_simp_tac(@list.List([thm_store.get("induced_top_open")]))
  let t1839 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT")), @tactics.gen_tac, t1838, @tactics.eq_tac, @tactics_ext.disch_all_tac, t1837, t1836, (x1822 : @tactics.Goal) => @tactics_ext2.type_then(t1821, @tactics_ext.subgoal_tac, x1822), t1835, t1834, @tactics.disch_tac, t1833, @tactics.disch_tac, (x1827 : @tactics.Goal) => @tactics_ext2.type_then(t1826, (x1823 : @kernel.Term) => @tactics.exists_tac(x1823), x1827), t1832, (x1829 : @tactics.Goal) => @tactics_ext2.type_then(t1828, @tactics_ext.subgoal_tac, x1829), t1831, t1830])
  thm_store.set("induced_top_unions", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, euclid_topology_(U) → euclid_induced_top(U, UNIONS(U)) == U"), t1839))
}

///|
/// gen
fn step_171() -> Unit raise {
  thm_store.set("gen", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(gen : (((A) -> Bool) -> Bool, (A) -> Bool) -> Bool)((X : ((A) -> Bool) -> Bool)) == {(A : (A) -> Bool) | ∃ Y : ((A) -> Bool) -> Bool, SUBSET(Y, X) && A == UNIONS(Y)}")))
}

///|
/// top_of_metric_gen
fn step_172() -> Unit raise {
  let t1840 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("gen"), thm_store.get("top_of_metric")]))])
  thm_store.set("top_of_metric_gen", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_gen(euclid_open_balls((X, d))) == euclid_top_of_metric((X, d))"), t1840))
}

///|
/// gen_subset
fn step_173() -> Unit raise {
  let t1845 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t1846 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @trivia.thm("o_THM")]))
  let t1847 = @tactics.x_gen_tac(@term_syntax.parse_term("(A : (A) -> Bool)"))
  let t1848 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")]))
  let t1849 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("IMAGE_o"))]))
  let t1850 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("UNIONS_IMAGE_UNIONS")]))
  let t1851 = @simp.asm_rewrite_tac(@list.List([]))
  let t1852 = @meson.asm_meson_tac(@list.List([@sets.thm("IN"), @sets.thm("SUBSET")]))
  let t1853 = @tactics.disch_then(@tactics.choose_tac)
  let t1854 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t1855 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("UNIONS_SUBSET"))
  let t1856 = @tactics.exists_tac(@term_syntax.parse_term("UNIONS(IMAGE((Y' : ((A) -> Bool, (A) -> Bool) -> Bool), (Y : ((A) -> Bool) -> Bool)))"))
  let t1857 = @tactics.disch_then(@tactics.choose_tac)
  let t1843 = @term_syntax.parse_term("(op_q : ((_) -> Bool) -> Bool)")
  let t1858 = @tactics.disch_then(@tactics.choose_tac)
  let t1859 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("gen")]))
  let t1860 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t1861 = @tactics.disch_then(@tactics.choose_tac)
  let t1862 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), thm_store.get("gen")]))
  let t1863 = @tactics.then_tac(@tactics.gen_tac, @tactics.eq_tac)
  let t1864 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")])), t1863, t1862, t1861, t1860, t1859, t1858, (x1844 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1843, fn(x1841 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1841
    @tactics.mp_tac(@simp.rewrite_rule(@list.List([@class.thm("RIGHT_IMP_EXISTS_THM"), @class.thm("SKOLEM_THM")]))(t))
  }, x1844), t1857, t1856, @tactics.conj_tac, t1855, t1854, @tactics.gen_tac, t1853, t1852, t1851, t1850, @tactics.ap_term_tac, t1849, t1848, t1847, t1846, t1845])
  thm_store.set("gen_subset", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ V : ((A) -> Bool) -> Bool, SUBSET(U, V) && (∀ A : (A) -> Bool, IN(A, V) → (∃ Y : ((A) -> Bool) -> Bool, SUBSET(Y, U) && A == UNIONS(Y))) → euclid_gen(U) == euclid_gen(V)"), t1864))
}

///|
/// gen_subspace
fn step_174() -> Unit raise {
  let t1886 = @meson.asm_meson_tac(@list.List([]))
  let t1887 = @simp.rewrite_tac(@list.List([thm_store.get("top_of_metric"), @sets.thm("IN_ELIM_THM")]))
  let t1888 = @meson.asm_meson_tac(@list.List([]))
  let t1889 = @simp.rewrite_tac(@list.List([thm_store.get("INTER_THM")]))
  let t1884 = @term_syntax.parse_term("(SUBSET : ((_) -> Bool, (_) -> Bool) -> Bool)")
  let t1882 = @term_syntax.parse_term("(UNIONS : (((_) -> Bool) -> Bool, _) -> Bool)")
  let t1890 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("UNIONS_INTER")]))
  let t1891 = @tactics.exists_tac(@term_syntax.parse_term("UNIONS((Z : ((A) -> Bool) -> Bool))"))
  let t1892 = @tactics.disch_then(@tactics.choose_tac)
  let t1893 = @tactics.imp_res_then((x1877 : @kernel.Thm) => @tactics.mp_tac(x1877))(@misc_defs_and_lemmas.thm("SUBSET_PREIMAGE"))
  let t1894 = @tactics.disch_then(@tactics.choose_then((x1874 : @kernel.Thm) => @tactics.mp_tac(x1874)))
  let t1895 = @simp.rewrite_tac(@list.List([thm_store.get("gen"), @sets.thm("IN_ELIM_THM")]))
  let t1896 = @simp.asm_rewrite_tac(@list.List([]))
  let t1897 = @tactics.match_mp_tac(@sets.thm("IMAGE_SUBSET"))
  let t1898 = @simp.rewrite_tac(@list.List([thm_store.get("INTER_THM")]))
  let t1899 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE(INTER((Y : (A) -> Bool)), (F' : ((A) -> Bool) -> Bool))"))
  let t1900 = @simp.rewrite_tac(@list.List([thm_store.get("gen"), @sets.thm("IN_ELIM_THM")]))
  let t1901 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("UNIONS_INTER")]))
  let t1872 = @term_syntax.parse_term("(INTER : ((_) -> Bool, (_) -> Bool, _) -> Bool)")
  let t1902 = @tactics.disch_then(@tactics.choose_tac)
  let t1870 = @term_syntax.parse_term("(op_q : ((_) -> Bool) -> Bool)")
  let t1903 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1904 = @simp.rewrite_tac(@list.List([thm_store.get("top_of_metric")]))
  let t1905 = @tactics.first_assum((x1867 : @kernel.Thm) => @tactics.mp_tac(x1867))
  let t1865 = @term_syntax.parse_term("(C : (A) -> Bool)")
  let t1906 = @tactics.disch_then((x1866 : @kernel.Thm) => @tactics.x_choose_tac(t1865, x1866))
  let t1907 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t1908 = @tactics.x_gen_tac(@term_syntax.parse_term("(B : (A) -> Bool)"))
  let t1909 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION")]))
  let t1910 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("induced_top")])), t1909, t1908, t1907, @tactics.eq_tac, t1906, t1905, t1904, t1903, @tactics_ext.disch_all_tac, (x1871 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1870, x1871), t1902, (x1873 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1872, x1873), t1901, t1900, t1899, @tactics.conj_tac, t1898, t1897, t1896, @tactics.refl_tac, t1895, t1894, @tactics_ext.disch_all_tac, t1893, t1892, t1891, @tactics.conj_tac, t1890, (x1883 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t1882, fn(x1880 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x1880
    @simp.rewrite_tac(@list.List([t]))
  }, x1883), @tactics.ap_term_tac, (x1885 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t1884, x1885), t1889, t1888, t1887, t1886])
  thm_store.set("gen_subspace", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ Y : (A) -> Bool, ∀ d : (A, A) -> Real, SUBSET(Y, X) && euclid_metric_space((X, d)) → euclid_induced_top(euclid_top_of_metric((X, d)), Y) == euclid_gen(euclid_induced_top(euclid_open_balls((X, d)), Y))"), t1910))
}

///|
/// gen_induced
fn step_175() -> Unit raise {
  let t1938 = @meson.asm_meson_tac(@list.List([]))
  let t1939 = @tactics.disch_then(@tactics.choose_tac)
  let t1940 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t1941 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("UNIONS_SUBSET"))
  let t1942 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_INTER"), @sets.thm("IN"), thm_store.get("metric_subspace")]))
  let t1943 = @simp.asm_simp_tac(@list.List([thm_store.get("metric_subspace")]))
  let t1944 = @tactics.match_mp_tac(thm_store.get("open_ball_nonempty"))
  let t1945 = @simp.asm_rewrite_tac(@list.List([]))
  let t1946 = @tactics.exists_tac(@term_syntax.parse_term("(x'' : A)"))
  let t1947 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t1948 = @tactics.exists_tac(@term_syntax.parse_term("euclid_open_ball(((Y : (A) -> Bool), (d : (A, A) -> Real)), (x'' : A), (s : (A) -> Real)(x''))"))
  let t1949 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS")]))
  let t1950 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t1951 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t1952 = @meson.meson_tac(@list.List([]))
  let t1953 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t1954 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1955 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_INTER")]))
  let t1956 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((t : A) => euclid_open_ball(((Y : (A) -> Bool), (d : (A, A) -> Real)), t, (s : (A) -> Real)(t)), INTER((x : (A) -> Bool), Y))"))
  let t1957 = @tactics.disch_then(@tactics.choose_tac)
  let t1958 = @tactics.disch_then(fn(x1936 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x1936
    @tactics.mp_tac(@simp.rewrite_rule(@list.List([@class.thm("RIGHT_IMP_EXISTS_THM"), @class.thm("SKOLEM_THM")]))(t_2))
  })
  let t1959 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_subspace"), @sets.thm("SUBSET_TRANS")]))
  let t1960 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_INTER"), thm_store.get("open_ball_subset")]))
  let t1961 = @tactics.exists_tac(@term_syntax.parse_term("(r' : Real)"))
  let t1962 = @tactics.disch_then(@tactics.choose_tac)
  let t1963 = @tactics.disch_then(fn(x1931 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x1931
    @tactics.ante_res_then((x1933 : @kernel.Thm) => @tactics.mp_tac(x1933))(t_1)
  })
  let t1964 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_INTER")]))
  let t1965 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((a : A), euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (x' : A), (r : Real)))"))
  let t1923 = @term_syntax.parse_term("(r : _)")
  let t1924 = @term_syntax.parse_term("(x' : _)")
  let t1925 = @term_syntax.parse_term("(a : _)")
  let t1926 = @term_syntax.parse_term("(d : _)")
  let t1929 = @list.List([@term_syntax.parse_term("(X : _)"), t1926, t1925, t1924, t1923])
  let t1966 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ a : A, IN(a, INTER((x : (A) -> Bool), (Y : (A) -> Bool))) → (∃ s : Real, real_of_num(0) < s && SUBSET(euclid_open_ball((Y, (d : (A, A) -> Real)), a, s), INTER(x, Y)))"))
  let t1967 = @tactics.first_assum(@tactics.choose_then((x1920 : @kernel.Thm) => @tactics.assume_tac(x1920)))
  let t1968 = @tactics.first_assum(@tactics.choose_then((x1917 : @kernel.Thm) => @tactics.assume_tac(x1917)))
  let t1969 = @simp.asm_rewrite_tac(@list.List([]))
  let t1970 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t1971 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), thm_store.get("open_balls")]))
  let t1972 = @tactics.disch_then(@tactics.choose_then((x1914 : @kernel.Thm) => @tactics.mp_tac(x1914)))
  let t1973 = @simp.rewrite_tac(@list.List([thm_store.get("induced_top"), @sets.thm("IN_IMAGE")]))
  let t1974 = @meson.meson_tac(@list.List([]))
  let t1975 = @meson.asm_meson_tac(@list.List([@sets.thm("IN"), @sets.thm("INTER_EMPTY"), thm_store.get("open_ball_empty"), thm_store.get("open_ball_neg_radius"), @calc_rat.real_arith(@term_syntax.parse_term("-real_of_num(1) < real_of_num(0)"))]))
  let t1976 = @tactics.exists_tac(@term_syntax.parse_term("euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (x : A), -real_of_num(1))"))
  let t1977 = @meson.meson_tac(@list.List([]))
  let t1978 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t1979 = @tactics.match_mp_tac(thm_store.get("open_ball_intersect"))
  let t1980 = @tactics.exists_tac(@term_syntax.parse_term("euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (x : A), (r : Real))"))
  let t1981 = @tactics.conv_tac(@tactics_ext2.relabel_bound_conv)
  let t1982 = @class.asm_cases_tac(@term_syntax.parse_term("(Y : (A) -> Bool)((x : A))"))
  let t1983 = @simp.asm_rewrite_tac(@list.List([]))
  let t1984 = @tactics.repeat_tac(@tactics.disch_then(@tactics.choose_then((x1911 : @kernel.Thm) => @tactics.mp_tac(x1911))))
  let t1985 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t1986 = @tactics.x_gen_tac(@term_syntax.parse_term("(A : (A) -> Bool)"))
  let t1987 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t1988 = @simp.rewrite_tac(@list.List([thm_store.get("induced_top"), @sets.thm("SUBSET"), thm_store.get("open_balls")]))
  let t1989 = @list.List([@tactics_ext.disch_all_tac, @tactics.match_mp_tac(thm_store.get("gen_subset")), @tactics.conj_tac, t1988, t1987, t1986, t1985, t1984, @tactics.disch_tac, t1983, t1982, t1981, t1980, @tactics.conj_tac, t1979, t1978, t1977, t1976, @tactics.conj_tac, t1975, t1974, t1973, @tactics.gen_tac, t1972, @tactics_ext2.name_conflict_tac, t1971, t1970, @tactics_ext2.name_conflict_tac, @tactics_ext.disch_all_tac, t1969, t1968, t1967, t1966, @tactics_ext.disch_all_tac, (x1930 : @tactics.Goal) => @tactics_ext2.typel_then(t1929, fn(x1927 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x1927
    @tactics_ext2.clean_assume_tac(@bool.ispecl(t, thm_store.get("open_ball_center")))
  }, x1930), t1965, t1964, t1963, t1962, t1961, t1960, t1959, t1958, t1957, t1956, t1955, @tactics.conj_tac, t1954, t1953, @tactics.gen_tac, t1952, t1951, @tactics.conj_tac, t1950, @tactics.gen_tac, t1949, @tactics.disch_tac, t1948, t1947, @tactics.conj_tac, @tactics_ext2.name_conflict_tac, t1946, t1945, t1944, t1943, t1942, t1941, @tactics.gen_tac, t1940, t1939, t1938])
  thm_store.set("gen_induced", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ Y : (A) -> Bool, ∀ d : (A, A) -> Real, SUBSET(Y, X) && euclid_metric_space((X, d)) → euclid_gen(euclid_open_balls((Y, d))) == euclid_gen(euclid_induced_top(euclid_open_balls((X, d)), Y))"), t1989))
}

///|
/// top_of_metric_induced
fn step_176() -> Unit raise {
  let t1990 = @meson.meson_tac(@list.List([thm_store.get("gen_induced")]))
  let t1991 = @simp.rewrite_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_gen"))]))
  let t1992 = @tactics.repeat_tac(@tactics.gen_tac)
  let t1993 = @list.List([@simp.simp_tac(@list.List([thm_store.get("gen_subspace")])), t1992, t1991, t1990])
  thm_store.set("top_of_metric_induced", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ Y : (A) -> Bool, ∀ d : (A, A) -> Real, SUBSET(Y, X) && euclid_metric_space((X, d)) → euclid_induced_top(euclid_top_of_metric((X, d)), Y) == euclid_top_of_metric((Y, d))"), t1993))
}

///|
/// continuous
fn step_177() -> Unit raise {
  thm_store.set("continuous", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(continuous : ((A) -> B, ((A) -> Bool) -> Bool, ((B) -> Bool) -> Bool) -> Bool)((f : (A) -> B), (U : ((A) -> Bool) -> Bool), (V : ((B) -> Bool) -> Bool)) == (∀ v : (B) -> Bool, IN(v, V) → IN(preimage(UNIONS(U), f, v), U))")))
}

///|
/// metric_continuous_pt
fn step_178() -> Unit raise {
  thm_store.set("metric_continuous_pt", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(metric_continuous_pt : ((A) -> B, ((A) -> Bool, (A, A) -> Real), ((B) -> Bool, (B, B) -> Real), A) -> Bool)((f : (A) -> B), ((X : (A) -> Bool), (dX : (A, A) -> Real)), ((Y : (B) -> Bool), (dY : (B, B) -> Real)), (x : A)) == (∀ epsilon : Real, ∃ delta : Real, real_of_num(0) < epsilon → real_of_num(0) < delta && (∀ y : A, IN(x, X) && IN(y, X) && dX(x, y) < delta → dY(f(x), f(y)) < epsilon))")))
}

///|
/// metric_continuous
fn step_179() -> Unit raise {
  thm_store.set("metric_continuous", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(metric_continuous : ((A) -> B, ((A) -> Bool, (A, A) -> Real), ((B) -> Bool, (B, B) -> Real)) -> Bool)((f : (A) -> B), ((X : (A) -> Bool), (dX : (A, A) -> Real)), ((Y : (B) -> Bool), (dY : (B, B) -> Real))) == (∀ x : A, euclid_metric_continuous_pt(f, (X, dX), (Y, dY), x))")))
}

///|
/// metric_continuous_pt_domain
fn step_180() -> Unit raise {
  let t1994 = @meson.meson_tac(@list.List([]))
  let t1995 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("metric_continuous_pt")])), t1994])
  thm_store.set("metric_continuous_pt_domain", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ X : (A) -> Bool, ∀ dX : (A, A) -> Real, ∀ Y : (B) -> Bool, ∀ dY : (B, B) -> Real, ∀ x : A, !IN(x, X) → euclid_metric_continuous_pt(f, (X, dX), (Y, dY), x)"), t1995))
}

///|
/// metric_continuous_continuous
fn step_181() -> Unit raise {
  let t2030 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t2031 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t2032 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t2028 = @term_syntax.parse_term("(IMAGE : ((_) -> _, (_) -> Bool, _) -> Bool)")
  let t2033 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ x : A, (X : (A) -> Bool)(x) → (Y : (B) -> Bool)((f : (A) -> B)(x))"))
  let t2034 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2035 = @tactics.disch_then(fn(x2026 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_6 = x2026
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(f : (A) -> B)((y : A))"), t_6))
  })
  let t2036 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t2037 = @tactics.disch_then(fn(x2024 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_5 = x2024
    @tactics.mp_tac(@bool.conjunct2(t_5))
  })
  let t2038 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball")]))
  let t2022 = @term_syntax.parse_term("(euclid_open_ball : (((_) -> Bool, (_, _) -> Real), _, Real, _) -> Bool)")
  let t2039 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2040 = @tactics.first_assum(fn(x2020 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_4 = x2020
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(y : A)"), t_4))
  })
  let t2041 = @tactics.thenl(@tactics.conj_tac, @list.List([@simp.asm_rewrite_tac(@list.List([@sets.thm("IN")])), @tactics.all_tac]))
  let t2042 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t2043 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2044 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("in_preimage"), thm_store.get("open_ball")]))
  let t2045 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t2046 = @tactics.exists_tac(@term_syntax.parse_term("(delta : Real)"))
  let t2047 = @simp.asm_rewrite_tac(@list.List([]))
  let t2048 = @tactics.disch_then(@tactics.choose_then((x2017 : @kernel.Thm) => @tactics.mp_tac(x2017)))
  let t2049 = @tactics.disch_then(fn(x2015 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_3 = x2015
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(eps : Real)"), t_3))
  })
  let t2050 = @simp.rewrite_tac(@list.List([thm_store.get("metric_continuous_pt")]))
  let t2051 = @tactics.first_assum(fn(x2013 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x2013
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(a : A)"), t_2))
  })
  let t2052 = @tactics.disch_then(@tactics.choose_tac)
  let t2053 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_nbd")]))
  let t2054 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2011 = @term_syntax.parse_term("IN((v : (_) -> Bool), euclid_top_of_metric(((Y : (_) -> Bool), (dY : (_, _) -> Real))))")
  let t2055 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∃ eps : Real, real_of_num(0) < eps && SUBSET(euclid_open_ball(((Y : (B) -> Bool), (dY : (B, B) -> Real)), (f : (A) -> B)((a : A)), eps), (v : (B) -> Bool))"))
  let t2056 = @tactics.disch_then(fn(x2008 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x2008
    let t2010 = @tactics.mp_tac(@simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("in_preimage")]))(t_1))
    @tactics.then_tac(@tactics.assume_tac(t_1), t2010)
  })
  let t2057 = @meson.meson_tac(@list.List([]))
  let t2058 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("in_preimage")]))
  let t2059 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions"))]))
  let t2060 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_nbd")]))
  let t2061 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2062 = @simp.rewrite_tac(@list.List([thm_store.get("continuous")]))
  let t2063 = @simp.rewrite_tac(@list.List([thm_store.get("metric_continuous")]))
  let t2064 = @meson.meson_tac(@list.List([]))
  let t2065 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2066 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("in_preimage")]))
  let t2067 = @tactics.disch_then(fn(x2006 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x2006
    @simp.rewrite_tac(@list.List([@equal.gsym(t)]))
  })
  let t2004 = @term_syntax.parse_term("(preimage : ((_) -> Bool, (_) -> _, (_) -> Bool, _) -> Bool)")
  let t2068 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t2069 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2070 = @simp.asm_rewrite_tac(@list.List([]))
  let t2071 = @tactics.exists_tac(@term_syntax.parse_term("euclid_open_ball(((X : (A) -> Bool), (dX : (A, A) -> Real)), (x : A), (r : Real))"))
  let t2003 = @list.List([@sets.set_tac(@list.List([]))])
  let t2072 = @tactics.match_mp_tac(@tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : A, ∀ B : (A) -> Bool, (∃ A : (A) -> Bool, IN(x, A) && SUBSET(A, B)) → IN(x, B)"), t2003))
  let t2073 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((y : A), (B : (A) -> Bool))"))
  let t2074 = @simp.asm_rewrite_tac(@list.List([]))
  let t2075 = @tactics.exists_tac(@term_syntax.parse_term("(r : Real)"))
  let t2076 = @tactics.disch_then(@tactics.choose_tac)
  let t2077 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t2078 = @tactics.assume_tac(thm_store.get("top_of_metric_nbd"))
  let t2079 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∃ r : Real, real_of_num(0) < r && SUBSET(euclid_open_ball(((X : (A) -> Bool), (dX : (A, A) -> Real)), (x : A), r), (B : (A) -> Bool))"))
  let t2080 = @simp.abbrev_tac(@term_syntax.parse_term("(B : (A) -> Bool) == preimage(UNIONS(euclid_top_of_metric(((X : (A) -> Bool), (dX : (A, A) -> Real)))), (f : (A) -> B), euclid_open_ball(((Y : (B) -> Bool), (dY : (B, B) -> Real)), f((x : A)), (epsilon : Real)))"))
  let t2081 = @meson.asm_meson_tac(@list.List([thm_store.get("top_of_metric_unions"), thm_store.get("open_ball_nonempty")]))
  let t2082 = @meson.meson_tac(@list.List([]))
  let t2083 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2084 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2085 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IMAGE")]))
  let t2086 = @tactics.undisch_tac(@term_syntax.parse_term("IN((x : A), (X : (A) -> Bool))"))
  let t2001 = @term_syntax.parse_term("(IMAGE : ((_) -> _, (_) -> Bool, _) -> Bool)")
  let t2087 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(Y : (B) -> Bool)((f : (A) -> B)((x : A)))"))
  let t2088 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("in_preimage")]))
  let t2089 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((x : A), preimage(UNIONS(euclid_top_of_metric(((X : (A) -> Bool), (dX : (A, A) -> Real)))), (f : (A) -> B), euclid_open_ball(((Y : (B) -> Bool), (dY : (B, B) -> Real)), f(x), (epsilon : Real))))"))
  let t2090 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("RIGHT_IMP_EXISTS_THM"))]))
  let t2091 = @tactics.disch_then(@tactics.ante_res_then((x1998 : @kernel.Thm) => @tactics.assume_tac(x1998)))
  let t2092 = @meson.meson_tac(@list.List([]))
  let t2093 = @simp.rewrite_tac(@list.List([thm_store.get("open_balls"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2094 = @simp.rewrite_tac(@list.List([thm_store.get("top_of_metric_open_balls")]))
  let t2095 = @tactics.exists_tac(@term_syntax.parse_term("euclid_open_balls(((Y : (B) -> Bool), (dY : (B, B) -> Real)))"))
  let t1997 = @list.List([@sets.set_tac(@list.List([]))])
  let t2096 = @tactics.match_mp_tac(@tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : A, ∀ B : (A) -> Bool, (∃ A : (A) -> Bool, IN(x, A) && SUBSET(A, B)) → IN(x, B)"), t1997))
  let t2097 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN(euclid_open_ball(((Y : (B) -> Bool), (dY : (B, B) -> Real)), (f : (A) -> B)((x : A)), (epsilon : Real)), euclid_top_of_metric((Y, dY)))"))
  let t2098 = @simp.rewrite_tac(@list.List([thm_store.get("metric_continuous_pt")]))
  let t1996 = @list.List([@tactics.all_tac, @simp.asm_simp_tac(@list.List([thm_store.get("metric_continuous_pt_domain")]))])
  let t2099 = @tactics.thenl(@class.asm_cases_tac(@term_syntax.parse_term("IN((x : A), (X : (A) -> Bool))")), t1996)
  let t2100 = @list.List([@tactics_ext.disch_all_tac, @tactics.eq_tac, @simp.rewrite_tac(@list.List([thm_store.get("continuous"), thm_store.get("metric_continuous")])), @tactics.disch_tac, @tactics.gen_tac, t2099, t2098, @tactics.gen_tac, t2097, t2096, t2095, t2094, t2093, t2092, t2091, t2090, @tactics.disch_tac, t2089, t2088, t2087, (x2002 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2001, x2002), t2086, t2085, t2084, @tactics_ext2.name_conflict_tac, t2083, t2082, t2081, t2080, @tactics.disch_tac, t2079, t2078, t2077, t2076, t2075, t2074, @tactics.gen_tac, @tactics_ext.disch_all_tac, t2073, t2072, t2071, t2070, t2069, t2068, (x2005 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2004, x2005), t2067, t2066, t2065, t2064, t2063, @tactics.disch_tac, t2062, @tactics.gen_tac, @tactics.disch_tac, t2061, t2060, t2059, @tactics.conj_tac, t2058, t2057, @tactics.gen_tac, t2056, @tactics_ext.disch_all_tac, t2055, (x2012 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2011, x2012), t2054, t2053, t2052, t2051, t2050, t2049, t2048, t2047, @tactics_ext.disch_all_tac, t2046, t2045, t2044, t2043, t2042, @tactics_ext.disch_all_tac, t2041, t2040, t2039, (x2023 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2022, x2023), t2038, t2037, t2036, t2035, t2034, t2033, (x2029 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2028, x2029), t2032, @tactics_ext2.name_conflict_tac, t2031, t2030])
  thm_store.set("metric_continuous_continuous", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ X : (A) -> Bool, ∀ Y : (B) -> Bool, ∀ dX : (A, A) -> Real, ∀ dY : (B, B) -> Real, SUBSET(IMAGE(f, X), Y) && euclid_metric_space((X, dX)) && euclid_metric_space((Y, dY)) → euclid_continuous(f, euclid_top_of_metric((X, dX)), euclid_top_of_metric((Y, dY))) == euclid_metric_continuous(f, (X, dX), (Y, dY))"), t2100))
}

///|
/// continuous_induced
fn step_182() -> Unit raise {
  let t2101 = @meson.asm_meson_tac(@list.List([thm_store.get("top_inter"), @sets.thm("IN")]))
  let t2102 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("continuous"), thm_store.get("induced_top"), @sets.thm("IN_IMAGE"), thm_store.get("Q_ELIM_THM''")])), t2101])
  thm_store.set("continuous_induced", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ U : ((A) -> Bool) -> Bool, ∀ V : ((B) -> Bool) -> Bool, ∀ A : (B) -> Bool, euclid_topology_(V) && euclid_continuous(f, U, V) && V(A) → euclid_continuous(f, U, euclid_induced_top(V, A))"), t2102))
}

///|
/// metric_cont
fn step_183() -> Unit raise {
  let t2110 = @meson.asm_meson_tac(@list.List([]))
  let t2111 = @tactics_ext2.cho(4L)
  let t2112 = @tactics_ext2.cho(4L)
  let t2113 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([thm_store.get("open_balls"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t2114 = @tactics_ext2.rewr(4L)
  let t2108 = @term_syntax.parse_term("(x' : _)")
  let t2115 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t2116 = @simp.rewrite_tac(@list.List([thm_store.get("Q_ELIM_THM'")]))
  let t2117 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2118 = @tactics_ext2.imatch_mp_tac(thm_store.get("top_unions"))
  let t2119 = @simp.rewrite_tac(@list.List([thm_store.get("preimage_unions")]))
  let t2120 = @simp.asm_rewrite_tac(@list.List([]))
  let t2121 = @tactics_ext2.and_(3L)
  let t2122 = @tactics_ext2.cho(3L)
  let t2123 = @simp.rewrite_tac(@list.List([thm_store.get("top_of_metric"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2124 = @simp.rewrite_tac(@list.List([thm_store.get("continuous"), @sets.thm("IN")]))
  let t2125 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_open")]))
  let t2126 = @tactics.then_tac((x2103 : @tactics.Goal) => @tactics_ext2.und(2L, x2103), @tactics.disch_then(@tactics.match_mp_tac))
  let t2127 = @list.List([@tactics_ext.disch_all_tac, @tactics.eq_tac, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("continuous"), @sets.thm("IN")]))), t2126, t2125, t2124, @tactics_ext.disch_all_tac, t2123, @tactics_ext.disch_all_tac, t2122, t2121, t2120, t2119, t2118, t2117, @tactics_ext2.name_conflict_tac, t2116, t2115, @tactics_ext.disch_all_tac, (x2109 : @tactics.Goal) => @tactics_ext2.type_then(t2108, fn(x2107 : @kernel.Term) -> (@tactics.Tactic) {
    ((x2104 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x2104))((fn(x2105 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x2106 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x2105, x2106)
      }
    })(x2107))
  }, x2109), t2114, t2113, t2112, t2111, t2110])
  thm_store.set("metric_cont", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ X : (B) -> Bool, ∀ d : (B, B) -> Real, ∀ f : (A) -> B, euclid_metric_space((X, d)) && euclid_topology_(U) → euclid_continuous(f, U, euclid_top_of_metric((X, d))) == (∀ x : B, ∀ r : Real, U(preimage(UNIONS(U), f, euclid_open_ball((X, d), x, r))))"), t2127))
}

///|
/// continuous_sum
fn step_184() -> Unit raise {
  let t2174 = @simp.asm_rewrite_tac(@list.List([]))
  let t2175 = @tactics_ext2.imatch_mp_tac(thm_store.get("top_inter"))
  let t2176 = @analysis.expand_tac("B")
  let t2177 = @meson.asm_meson_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(thm_store.get("open_ball_nonempty"))]))
  let t2178 = @tactics_ext2.use_(8L, @simp.once_rewrite_rule(@list.List([@equal.gsym(@analysis.thm("REAL_LT_HALF1"))])))
  let t2179 = @simp.rewrite_tac(@list.List([thm_store.get("Q_ELIM_THM''")]))
  let t2180 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2181 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2182 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @misc_defs_and_lemmas.thm("in_preimage"), @sets.thm("IN_ELIM_THM")]))
  let t2183 = @analysis.expand_tac("B")
  let t2184 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_add_closure"), thm_store.get("metric_translate_LEFT")]))
  let t2185 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_add_closure"), @bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("metric_translate"))]))
  let t2186 = @tactics_ext2.imatch_mp_tac(thm_store.get("real_half_LT"))
  let t2187 = @tactics_ext2.imatch_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) + (C : Real) < (d : Real) → (a : Real) <= b + C → a < d")))
  let t2188 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_add_closure")]))
  let t2189 = @tactics.then_tac((x2171 : @tactics.Goal) => @tactics_ext2.und(17L, x2171), @tactics.disch_then(@tactics_ext2.imatch_mp_tac))
  let t2190 = @tactics_ext2.rewr(17L)
  let t2166 = @term_syntax.parse_term("euclid_d_euclid")
  let t2169 = @list.List([@term_syntax.parse_term("euclid_euclid((n : Num))"), t2166])
  let t2164 = @term_syntax.parse_term("euclid_d_euclid((f : (_, Num) -> Real)((t : _)) + (g : (_, Num) -> Real)(t), f((x' : _)) + g(x')) <= euclid_d_euclid(f(t) + g(t), f(x') + g(t)) + euclid_d_euclid(f(x') + g(t), f(x') + g(x'))")
  let t2191 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_add_closure")]))
  let t2192 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2193 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @misc_defs_and_lemmas.thm("in_preimage"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2194 = @analysis.expand_tac("B")
  let t2195 = @simp.rewrite_tac(@list.List([thm_store.get("Q_ELIM_THM'")]))
  let t2196 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2197 = @meson.asm_meson_tac(@list.List([]))
  let t2198 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @misc_defs_and_lemmas.thm("in_preimage"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2199 = @analysis.expand_tac("B")
  let t2200 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2201 = @simp.rewrite_tac(@list.List([thm_store.get("subset_preimage")]))
  let t2163 = @list.List([@meson.meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))])
  let t2202 = @tactics_ext2.imatch_mp_tac(@tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ D : (A) -> Bool, ∀ B : (A) -> Bool, ∀ C : (A) -> Bool, SUBSET(B, D) → SUBSET(D, C) → SUBSET(B, C)"), t2163))
  let t2155 = @term_syntax.parse_term("UNIONS((U : ((_) -> Bool) -> Bool))")
  let t2160 = @list.List([@term_syntax.parse_term("(t : _) => (f : (_, Num) -> Real)(t) + (g : (_, Num) -> Real)(t)"), t2155])
  let t2203 = @tactics_ext2.use_(6L, @drule.match_mp(thm_store.get("preimage_subset")))
  let t2153 = @term_syntax.parse_term("(B : _)")
  let t2148 = @term_syntax.parse_term("(B : (_) -> Bool) == INTER(preimage(UNIONS((U : ((_) -> Bool) -> Bool)), (f : (_, Num) -> Real), euclid_open_ball((euclid_euclid((n : Num)), euclid_d_euclid), f((t : _)), (r' : Real) / real_of_num(2))), preimage(UNIONS(U), (g : (_, Num) -> Real), euclid_open_ball((euclid_euclid(n), euclid_d_euclid), g(t), r' / real_of_num(2))))")
  let t2204 = @simp.asm_simp_tac(@list.List([thm_store.get("open_ball_open")]))
  let t2205 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2144 = @term_syntax.parse_term("euclid_open_ball((euclid_euclid((n : Num)), euclid_d_euclid), (g : (_, Num) -> Real)((t : _)), (r' : Real) / real_of_num(2))")
  let t2138 = @term_syntax.parse_term("euclid_open_ball((euclid_euclid((n : Num)), euclid_d_euclid), (f : (_, Num) -> Real)((t : _)), (r' : Real) / real_of_num(2))")
  let t2206 = @tactics_ext2.and_(6L)
  let t2207 = @tactics_ext2.cho(6L)
  let t2208 = @tactics_ext2.use_(6L, @drule.match_mp(@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(thm_store.get("open_ball_center"))))
  let t2209 = @tactics_ext2.join(8L, 6L)
  let t2210 = @tactics_ext2.copy(0L)
  let t2132 = @term_syntax.parse_term("(n : _)")
  let t2211 = @tactics_ext2.and_(6L)
  let t2212 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([thm_store.get("continuous")])))
  let t2213 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("continuous")])))
  let t2214 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@misc_defs_and_lemmas.thm("in_preimage"))])))
  let t2215 = @tactics_ext2.right_tac("B")
  let t2216 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : A)"))
  let t2217 = @simp.once_asm_simp_tac(@list.List([thm_store.get("open_nbd")]))
  let t2218 = @simp.asm_simp_tac(@list.List([thm_store.get("metric_cont")]))
  let t2219 = @list.List([@tactics.assume_tac(thm_store.get("metric_euclid")), @tactics_ext.disch_all_tac, t2218, @tactics_ext.disch_all_tac, t2217, t2216, t2215, @tactics_ext.disch_all_tac, t2214, t2213, t2212, t2211, (x2133 : @tactics.Goal) => @tactics_ext2.type_then(t2132, fn(x2131 : @kernel.Term) -> (@tactics.Tactic) {
    ((x2128 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x2128))((fn(x2129 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x2130 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x2129, x2130)
      }
    })(x2131))
  }, x2133), t2210, t2209, t2208, t2207, t2206, (x2139 : @tactics.Goal) => @tactics_ext2.type_then(t2138, fn(x2137 : @kernel.Term) -> (@tactics.Tactic) {
    ((x2134 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x2134))((fn(x2135 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x2136 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x2135, x2136)
      }
    })(x2137))
  }, x2139), (x2145 : @tactics.Goal) => @tactics_ext2.type_then(t2144, fn(x2143 : @kernel.Term) -> (@tactics.Tactic) {
    ((x2140 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x2140))((fn(x2141 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x2142 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x2141, x2142)
      }
    })(x2143))
  }, x2145), (x2146 : @tactics.Goal) => @tactics_ext2.und(3L, x2146), (x2147 : @tactics.Goal) => @tactics_ext2.und(2L, x2147), t2205, t2204, @tactics_ext.disch_all_tac, (x2149 : @tactics.Goal) => @tactics_ext2.type_then(t2148, @simp.abbrev_tac, x2149), (x2154 : @tactics.Goal) => @tactics_ext2.type_then(t2153, (x2150 : @kernel.Term) => @tactics.exists_tac(x2150), x2154), @tactics.conj_tac, t2203, (x2161 : @tactics.Goal) => @tactics_ext2.typel_then(t2160, fn(x2159 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x2156 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x2156))((fn(x2157 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x2158 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x2157, x2158)
      }
    })(x2159))
  }, x2161), (x2162 : @tactics.Goal) => @tactics_ext2.und(6L, x2162), t2202, t2201, @tactics.conj_tac, t2200, t2199, t2198, t2197, t2196, t2195, t2194, t2193, t2192, @tactics_ext.disch_all_tac, t2191, (x2165 : @tactics.Goal) => @tactics_ext2.type_then(t2164, @tactics_ext.subgoal_tac, x2165), (x2170 : @tactics.Goal) => @tactics_ext2.typel_then(t2169, fn(x2167 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x2167
    @tactics.assume_tac(@bool.ispecl(t, thm_store.get("metric_space_triangle")))
  }, x2170), t2190, t2189, t2188, t2187, t2186, @tactics.conj_tac, t2185, t2184, @tactics.conj_tac, t2183, t2182, t2181, (x2172 : @tactics.Goal) => @tactics_ext2.und(4L, x2172), (x2173 : @tactics.Goal) => @tactics_ext2.und(5L, x2173), t2180, @tactics_ext2.name_conflict_tac, t2179, t2178, t2177, t2176, t2175, t2174])
  thm_store.set("continuous_sum", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ f : (A, Num) -> Real, ∀ g : (A, Num) -> Real, ∀ n : Num, euclid_topology_(U) && euclid_continuous(f, U, euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid))) && euclid_continuous(g, U, euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid))) && SUBSET(IMAGE(f, UNIONS(U)), euclid_euclid(n)) && SUBSET(IMAGE(g, UNIONS(U)), euclid_euclid(n)) → euclid_continuous((t : A) => f(t) + g(t), U, euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid)))"), t2219))
}

///|
/// sequence
fn step_185() -> Unit raise {
  thm_store.set("sequence", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(sequence : ((A) -> Bool, (Num) -> A) -> Bool)((X : (A) -> Bool), (f : (Num) -> A)) == SUBSET(IMAGE(f, UNIV), X)")))
}

///|
/// converge
fn step_186() -> Unit raise {
  thm_store.set("converge", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(converge : (((A) -> Bool, (A, A) -> Real), (Num) -> A) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real)), (f : (Num) -> A)) == (∃ x : A, IN(x, X) && (∀ eps : Real, ∃ n : Num, real_of_num(0) < eps → (∀ i : Num, n <= i → d(x, f(i)) < eps)))")))
}

///|
/// cauchy_seq
fn step_187() -> Unit raise {
  thm_store.set("cauchy_seq", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(cauchy_seq : (((A) -> Bool, (A, A) -> Real), (Num) -> A) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real)), (f : (Num) -> A)) == (euclid_sequence(X, f) && (∀ eps : Real, ∃ n : Num, ∀ i : Num, ∀ j : Num, real_of_num(0) < eps && n <= i && n <= j → d(f(i), f(j)) < eps))")))
}

///|
/// complete
fn step_188() -> Unit raise {
  thm_store.set("complete", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(complete : (((A) -> Bool, (A, A) -> Real)) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real))) == (∀ f : (Num) -> A, euclid_cauchy_seq((X, d), f) → euclid_converge((X, d), f))")))
}

///|
/// converge_cauchy
fn step_189() -> Unit raise {
  let t2241 = @meson.asm_meson_tac(@list.List([@realarith.thm("REAL_LET_TRANS"), @analysis.thm("REAL_LT_ADD2"), @analysis.thm("REAL_HALF_DOUBLE")]))
  let t2242 = @tactics.disch_then(fn(x2239 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x2239
    @simp.rewrite_tac(@list.List([t_2]))
  })
  let t2243 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t2244 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(X : (A) -> Bool)((f : (Num) -> A)((i : Num))) && X((x : A)) && X(f((j : Num)))"))
  let t2245 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2246 = @simp.rewrite_tac(@list.List([thm_store.get("sequence"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")]))
  let t2237 = @term_syntax.parse_term("(euclid_sequence : ((_) -> Bool, (Num) -> _) -> Bool)")
  let t2247 = @tactics.first_assum(fn(x2233 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x2233
    let t2235 = @term_syntax.parse_term("(f : (Num) -> A)((j : Num))")
    let t2236 = @term_syntax.parse_term("(x : A)")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(f : (Num) -> A)((i : Num))"), t2236, t2235]), t_1))
  })
  let t2248 = @tactics.disch_then(@tactics.ante_res_then((x2230 : @kernel.Thm) => @tactics.assume_tac(x2230)))
  let t2249 = @tactics.undisch_tac(@term_syntax.parse_term("(n : Num) <= (j : Num)"))
  let t2250 = @tactics.disch_then(@tactics.ante_res_then((x2227 : @kernel.Thm) => @tactics.assume_tac(x2227)))
  let t2251 = @tactics.undisch_tac(@term_syntax.parse_term("(n : Num) <= (i : Num)"))
  let t2252 = @tactics.disch_then(@tactics.ante_res_then((x2224 : @kernel.Thm) => @tactics.assume_tac(x2224)))
  let t2253 = @simp.asm_rewrite_tac(@list.List([]))
  let t2254 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t2255 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < (eps : Real) / real_of_num(2)"))
  let t2256 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2257 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t2258 = @tactics.disch_then(@tactics.choose_tac)
  let t2259 = @tactics.first_assum(fn(x2222 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x2222
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(eps : Real) / real_of_num(2)"), t))
  })
  let t2220 = @term_syntax.parse_term("(IN : (_, (_) -> Bool) -> Bool)")
  let t2260 = @tactics.first_assum(@tactics.choose_tac)
  let t2261 = @simp.asm_rewrite_tac(@list.List([]))
  let t2262 = @simp.rewrite_tac(@list.List([thm_store.get("cauchy_seq")]))
  let t2263 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("converge"), @misc_defs_and_lemmas.thm("metric_space")])), @tactics_ext.disch_all_tac, t2262, t2261, t2260, @tactics.gen_tac, (x2221 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2220, x2221), @tactics_ext.disch_all_tac, t2259, t2258, t2257, t2256, @tactics_ext.disch_all_tac, t2255, t2254, t2253, @calc_rat.real_arith_tac, t2252, t2251, t2250, t2249, t2248, t2247, (x2238 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2237, x2238), t2246, @tactics_ext2.name_conflict_tac, t2245, @tactics.disch_tac, t2244, t2243, t2242, @tactics_ext.disch_all_tac, t2241])
  thm_store.set("converge_cauchy", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ f : (Num) -> A, euclid_metric_space((X, d)) && euclid_sequence(X, f) && euclid_converge((X, d), f) → euclid_cauchy_seq((X, d), f)"), t2263))
}

///|
/// cauchy_seq_cauchy
fn step_190() -> Unit raise {
  let t2266 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid1_abs")]))
  let t2267 = @meson.asm_meson_tac(@list.List([]))
  let t2268 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid(1, (f : (Num, Num) -> Real)((m : Num))) && euclid_euclid(1, f((n' : Num)))"))
  let t2269 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) >= (b : Num)) == (b <= a)"))]))
  let t2270 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2271 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t2272 = @tactics.disch_then(@tactics.choose_tac)
  let t2273 = @tactics.first_assum(fn(x2264 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x2264
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(e : Real)"), t))
  })
  let t2274 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2275 = @list.List([@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("cauchy_seq"), @analysis.thm("cauchy"), thm_store.get("sequence"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])), t2274, @tactics_ext2.name_conflict_tac, @tactics_ext.disch_all_tac, @tactics.gen_tac, @tactics.disch_tac, t2273, t2272, t2271, t2270, t2269, t2268, t2267, t2266])
  thm_store.set("cauchy_seq_cauchy", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (Num, Num) -> Real, euclid_cauchy_seq((euclid_euclid(1), euclid_d_euclid), f) → cauchy((x : Num) => f(x, 0))"), t2275))
}

///|
/// complete_real
fn step_191() -> Unit raise {
  let t2291 = @meson.asm_meson_tac(@list.List([]))
  let t2292 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((n : Num) >= (N : Num)) == (N <= n)"))]))
  let t2293 = @analysis.expand_tac("c")
  let t2294 = @simp.simp_tac(@list.List([thm_store.get("euclid1_abs")]))
  let t2295 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2289 = @term_syntax.parse_term("(IN : (_, (_) -> Bool) -> Bool)")
  let t2296 = @meson.meson_tac(@list.List([]))
  let t2297 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2298 = @tactics.disch_then(fn(x2287 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_4 = x2287
    @tactics.mp_tac(@bool.conjunct1(t_4))
  })
  let t2299 = @simp.rewrite_tac(@list.List([thm_store.get("cauchy_seq"), thm_store.get("sequence"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")]))
  let t2285 = @term_syntax.parse_term("(euclid_cauchy_seq : (((_) -> Bool, (_, _) -> Real), (Num) -> _) -> Bool)")
  let t2300 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid(1, (f : (Num, Num) -> Real)((i : Num)))"))
  let t2301 = @tactics.exists_tac(@term_syntax.parse_term("(N : Num)"))
  let t2302 = @tactics.disch_then(@tactics.choose_tac)
  let t2303 = @tactics.first_assum(fn(x2283 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_3 = x2283
    @simp.rewrite_tac(@list.List([t_3]))
  })
  let t2304 = @tactics.first_assum(fn(x2281 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x2281
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(eps : Real)"), t_2))
  })
  let t2305 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("RIGHT_IMP_EXISTS_THM"))]))
  let t2306 = @simp.asm_rewrite_tac(@list.List([]))
  let t2307 = @simp.asm_rewrite_tac(@list.List([]))
  let t2308 = @analysis.expand_tac("c")
  let t2309 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("euclid")]))
  let t2310 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((c : (Num) -> Real), euclid_euclid(1))"))
  let t2311 = @tactics.exists_tac(@term_syntax.parse_term("(c : (Num) -> Real)"))
  let t2312 = @simp.abbrev_tac(@term_syntax.parse_term("(c : (Num) -> Real) == ((j : Num) => if j == 0 { (z : Real) } else { real_of_num(0) })"))
  let t2313 = @simp.rewrite_tac(@list.List([@analysis.thm("MR1_DEF")]))
  let t2314 = @simp.abbrev_tac(@term_syntax.parse_term("(z : Real) == lim((x : Num) => (f : (Num, Num) -> Real)(x, 0))"))
  let t2315 = @simp.rewrite_tac(@list.List([@analysis.thm("SEQ_CAUCHY"), @analysis.thm("SEQ_LIM"), @analysis.thm("tends_num_real"), @analysis.thm("SEQ_TENDS")]))
  let t2316 = @tactics.disch_then(fn(x2279 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x2279
    @tactics.mp_tac(@drule.match_mp(thm_store.get("cauchy_seq_cauchy"))(t_1))
  })
  let t2317 = @tactics.disch_then(fn(x2276 : @kernel.Thm) -> (@tactics.Tactic) {
    let t = x2276
    let t2278 = @tactics.mp_tac(t)
    @tactics.then_tac(@tactics.assume_tac(t), t2278)
  })
  let t2318 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("complete"), thm_store.get("converge")])), @tactics.gen_tac, t2317, t2316, t2315, t2314, t2313, @tactics.disch_tac, t2312, t2311, t2310, t2309, t2308, @tactics.gen_tac, @class.cond_cases_tac, t2307, @int.arith_tac, @int.arith_tac, @tactics.disch_tac, t2306, @tactics.gen_tac, t2305, @tactics.disch_tac, t2304, t2303, t2302, t2301, @tactics.gen_tac, t2300, (x2286 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2285, x2286), t2299, t2298, t2297, t2296, (x2290 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2289, x2290), t2295, t2294, @tactics_ext.disch_all_tac, t2293, @class.cond_cases_tac, t2292, t2291])
  thm_store.set("complete_real", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("euclid_complete((euclid_euclid(1), euclid_d_euclid))"), t2318))
}

///|
/// sequence_in
fn step_192() -> Unit raise {
  let t2319 = @meson.meson_tac(@list.List([]))
  let t2320 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2321 = @simp.rewrite_tac(@list.List([thm_store.get("sequence"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")]))
  let t2322 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), t2321, t2320, t2319])
  thm_store.set("sequence_in", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ f : (Num) -> A, ∀ i : Num, euclid_sequence(X, f) → X(f(i))"), t2322))
}

///|
/// proj_cauchy
fn step_193() -> Unit raise {
  let t2332 = @meson.asm_meson_tac(@list.List([thm_store.get("sequence_in")]))
  let t2333 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t2334 = @tactics.match_mp_tac(thm_store.get("proj_contraction"))
  let t2335 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), thm_store.get("proj_d_euclid")]))
  let t2336 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → b < (eps : Real) → a < eps")))
  let t2337 = @simp.asm_rewrite_tac(@list.List([]))
  let t2330 = @term_syntax.parse_term("euclid_d_euclid")
  let t2338 = @tactics.first_assum(fn(x2325 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x2325
    let t2327 = @term_syntax.parse_term("(j : Num)")
    @tactics.mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(i' : Num)"), t2327]), t_1))
  })
  let t2339 = @tactics.exists_tac(@term_syntax.parse_term("(n' : Num)"))
  let t2340 = @tactics.first_assum(fn(x2323 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x2323
    @tactics.choose_tac(@bool.spec(@term_syntax.parse_term("(eps : Real)"), t))
  })
  let t2341 = @simp.asm_rewrite_tac(@list.List([]))
  let t2342 = @meson.meson_tac(@list.List([@sets.thm("IN"), thm_store.get("proj_euclid1")]))
  let t2343 = @simp.rewrite_tac(@list.List([thm_store.get("sequence"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @trivia.thm("o_DEF"), @sets.thm("IN_UNIV")]))
  let t2344 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_sequence(euclid_euclid(1), o(euclid_proj((i : Num)), (f : (Num, Num) -> Real)))"))
  let t2345 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("cauchy_seq")])), @tactics_ext.disch_all_tac, t2344, t2343, @tactics_ext2.name_conflict_tac, t2342, @tactics.disch_tac, t2341, @tactics.gen_tac, t2340, t2339, @tactics_ext.disch_all_tac, t2338, (x2331 : @tactics.Goal) => @tactics_ext2.undisch_find_then(t2330, fn(x2328 : @kernel.Thm) -> (@tactics.Tactic) {
    let _ = x2328
    @tactics.all_tac
  }, x2331), t2337, t2336, t2335, t2334, t2333, t2332])
  thm_store.set("proj_cauchy", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ i : Num, ∀ f : (Num, Num) -> Real, ∀ n : Num, euclid_cauchy_seq((euclid_euclid(n), euclid_d_euclid), f) → euclid_cauchy_seq((euclid_euclid(1), euclid_d_euclid), o(euclid_proj(i), f))"), t2345))
}

///|
/// complete_euclid
fn step_194() -> Unit raise {
  let t2389 = @simp.rewrite_tac(@list.List([@arith.thm("LE_MULT_LCANCEL")]))
  let t2390 = @simp.once_rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("0 == (n : Num) * 0"))]))
  let t2391 = @tactics.match_mp_tac(@int.arith_rule(@term_syntax.parse_term("0 <= (a : Num) && 0 <= (b : Num) && 0 < 1 → a < 1 + (a + (a + b))")))
  let t2392 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 + (n : Num)) * ((1 + n) * 1) == 1 + (n + (n + n * n))"))]))
  let t2393 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @real.thm("REAL_OF_NUM_LT"), @realax.thm("REAL_OF_NUM_MUL")]))
  let t2394 = @simp.simp_tac(@list.List([@misc_defs_and_lemmas.thm("REAL_INV_LT")]))
  let t2395 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @real.thm("REAL_OF_NUM_LT")]))
  let t2396 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + real_of_num((n : Num))"))
  let t2397 = @simp.asm_rewrite_tac(@list.List([]))
  let t2398 = @tactics.match_mp_tac(@real_ext.thm("REAL_PROP_LT_LMUL"))
  let t2399 = @simp.asm_rewrite_tac(@list.List([]))
  let t2400 = @tactics.match_mp_tac(@real_ext.thm("REAL_PROP_LT_LMUL"))
  let t2401 = @tactics.disch_then(fn(x2387 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_5 = x2387
    @simp.rewrite_tac(@list.List([t_5]))
  })
  let t2402 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t2403 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("pow((eps : Real), 2) == eps * (eps * real_of_num(1))"))
  let t2404 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC"), @realax.thm("real_div")]))
  let t2405 = @simp.rewrite_tac(@list.List([@analysis.thm("SUM_CONST")]))
  let t2406 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) < (c : Real) → (a : Real) <= b → a < c")))
  let t2407 = @simp.rewrite_tac(@list.List([@equal.gsym(@real.thm("REAL_LE_SQUARE_ABS"))]))
  let t2408 = @simp.rewrite_tac(@list.List([@equal.gsym(@realarith.thm("REAL_POW_2"))]))
  let t2409 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Real) == (L : (Num, Num) -> Real)((r : Num), 0) - (f : (Num, Num) -> Real)((i : Num), r)"))
  let t2410 = @simp.abbrev_tac(@term_syntax.parse_term("(b : Real) == (eps : Real) / (real_of_num(1) + real_of_num((n : Num)))"))
  let t2411 = @simp.rewrite_tac(@list.List([@arith.thm("LE_TRANS")]))
  let t2412 = @tactics_ext2.join(7L, 10L)
  let t2384 = @term_syntax.parse_term("(r : Num)")
  let t2413 = @tactics_ext2.use_(9L, (x2385 : @kernel.Thm) => @bool.spec(t2384, x2385))
  let t2414 = @simp.asm_rewrite_tac(@list.List([]))
  let t2415 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2380 = @term_syntax.parse_term("(i : Num)")
  let t2381 = @list.List([@term_syntax.parse_term("(r : Num)"), t2380])
  let t2416 = @tactics_ext2.use_(7L, (x2382 : @kernel.Thm) => @bool.specl(t2381, x2382))
  let t2417 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("abs((L : (Num, Num) -> Real)((r : Num), 0) - (f : (Num, Num) -> Real)((i : Num), r)) < (eps : Real) / (real_of_num(1) + real_of_num((n : Num)))"))
  let t2418 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 0 == n"))]))
  let t2419 = @analysis.expand_tac("t")
  let t2420 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(c : (Num) -> Num)((r : Num)) == (t : (Num) -> Num)(r)"))
  let t2421 = @tactics.match_mp_tac(@analysis.thm("SUM_LE"))
  let t2422 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("sum((0, (n : Num)), (i' : Num) => ((L : (Num, Num) -> Real)(i', 0) - (f : (Num, Num) -> Real)((i : Num), i')) * (L(i', 0) - f(i, i'))) <= sum((0, n), (i' : Num) => (eps : Real) / (real_of_num(1) + real_of_num(n)) * (eps / (real_of_num(1) + real_of_num(n))))"))
  let t2423 = @simp.simp_tac(@list.List([thm_store.get("REAL_SUM_SQUARE_POS"), @real.thm("SQRT_POW_2")]))
  let t2424 = @simp.rewrite_tac(@list.List([thm_store.get("REAL_SUM_SQUARE_POS")]))
  let t2425 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LE"))
  let t2426 = @tactics.match_mp_tac(@tactics_ext2.thm("REAL_POW_2_LT"))
  let t2427 = @tactics.exists_tac(@term_syntax.parse_term("(M : Num)"))
  let t2428 = @tactics.disch_then(@tactics.choose_tac)
  let t2429 = @simp.rewrite_tac(@list.List([]))
  let t2430 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(m : Num) < (n : Num) → !(n <= m)"))]))
  let t2431 = @analysis.expand_tac("t")
  let t2432 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t2433 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("max_num_sequence"))
  let t2434 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∃ M : Num, ∀ j : Num, (t : (Num) -> Num)(j) <= M"))
  let t2435 = @simp.abbrev_tac(@term_syntax.parse_term("(t : (Num) -> Num) == ((u : Num) => if u < (n : Num) { (c : (Num) -> Num)(u) } else { 0 })"))
  let t2436 = @tactics.disch_then(@tactics.choose_tac)
  let t2437 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("c"))
  let t2438 = @simp.rewrite_tac(@list.List([thm_store.get("proj"), @trivia.thm("o_DEF")]))
  let t2439 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid1_abs")]))
  let t2440 = @simp.asm_rewrite_tac(@list.List([]))
  let t2376 = @term_syntax.parse_term("(i : Num)")
  let t2441 = @tactics_ext2.use_(8L, (x2377 : @kernel.Thm) => @bool.spec(t2376, x2377))
  let t2373 = @term_syntax.parse_term("(j : Num)")
  let t2442 = @tactics_ext2.use_(2L, (x2374 : @kernel.Thm) => @bool.spec(t2373, x2374))
  let t2443 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2444 = @tactics.exists_tac(@term_syntax.parse_term("(n' : (Num) -> Num)"))
  let t2445 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("c"))
  let t2446 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ j : Num, ∃ c : Num, ∀ i : Num, c <= i → abs((L : (Num, Num) -> Real)(j, 0) - (f : (Num, Num) -> Real)(i, j)) < (eps : Real) / (real_of_num(1) + real_of_num((n : Num)))"))
  let t2447 = @simp.asm_simp_tac(@list.List([thm_store.get("d_euclid_n")]))
  let t2448 = @meson.asm_meson_tac(@list.List([thm_store.get("cauchy_seq"), thm_store.get("sequence_in")]))
  let t2449 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ i : Num, euclid_euclid((n : Num), (f : (Num, Num) -> Real)(i))"))
  let t2450 = @meson.asm_meson_tac(@list.List([thm_store.get("cauchy_seq"), thm_store.get("sequence_in")]))
  let t2451 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ i : Num, ∀ j : Num, euclid_euclid(1, o(euclid_proj(i), (f : (Num, Num) -> Real), j))"))
  let t2452 = @tactics.disch_then(fn(x2371 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_4 = x2371
    @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([t_4])))
  })
  let t2453 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @real.thm("REAL_OF_NUM_LT")]))
  let t2454 = @tactics.match_mp_tac(@real.thm("REAL_LT_DIV"))
  let t2455 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < (eps : Real) / (real_of_num(1) + real_of_num((n : Num)))"))
  let t2456 = @tactics_ext2.cho(2L)
  let t2369 = @tactics_ext2.quant_left_conv("n'")
  let t2457 = @tactics_ext2.use_(2L, (x2370 : @kernel.Thm) => @equal.conv_rule(t2369, x2370))
  let t2367 = @tactics_ext2.quant_left_conv("n'")
  let t2458 = @tactics_ext2.use_(2L, (x2368 : @kernel.Thm) => @equal.conv_rule(t2367, x2368))
  let t2365 = @term_syntax.parse_term("(eps : Real) / (real_of_num(1) + real_of_num((n : Num)))")
  let t2459 = @tactics_ext2.use_(2L, (x2366 : @kernel.Thm) => @bool.spec(t2365, x2366))
  let t2363 = @tactics_ext2.quant_left_conv("eps")
  let t2460 = @tactics_ext2.use_(2L, (x2364 : @kernel.Thm) => @equal.conv_rule(t2363, x2364))
  let t2361 = @tactics_ext2.quant_left_conv("eps")
  let t2461 = @tactics_ext2.use_(2L, (x2362 : @kernel.Thm) => @equal.conv_rule(t2361, x2362))
  let t2462 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("n"))
  let t2463 = @tactics.disch_then(fn(x2359 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_3 = x2359
    @simp.asm_simp_tac(@list.List([t_3]))
  })
  let t2464 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid")]))
  let t2465 = @meson.asm_meson_tac(@list.List([thm_store.get("cauchy_seq"), thm_store.get("sequence_in")]))
  let t2466 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num), (f : (Num, Num) -> Real)(n + (n' : Num)))"))
  let t2467 = @simp.rewrite_tac(@list.List([thm_store.get("proj")]))
  let t2468 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) == (x : Real) → abs((u : Real) - x) == abs(u)")))
  let t2469 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid1_abs")]))
  let t2470 = @simp.rewrite_tac(@list.List([thm_store.get("proj_euclid1")]))
  let t2471 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid(1, euclid_proj((m : Num), (f : (Num, Num) -> Real)((n : Num) + (n' : Num))))"))
  let t2472 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == (y : Real) → !(x < y)")))
  let t2473 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n' : Num) <= (n : Num) + n'"))]))
  let t2474 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t2475 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num) + (n' : Num)"))
  let t2476 = @simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("EXISTS_NOT_THM"))]))
  let t2477 = @simp.asm_simp_tac(@list.List([]))
  let t2357 = @term_syntax.parse_term("euclid_d_euclid")
  let t2478 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ x : Real, !(x == real_of_num(0)) → real_of_num(0) < abs(x)")))
  let t2479 = @tactics.disch_then(@tactics.choose_tac)
  let t2480 = @tactics.first_assum(fn(x2355 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x2355
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("abs((L : (Num, Num) -> Real)((m : Num), 0))"), t_2))
  })
  let t2481 = @tactics.first_assum(fn(x2353 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x2353
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num)"), t_1))
  })
  let t2482 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid")]))
  let t2483 = @tactics.exists_tac(@term_syntax.parse_term("(j : Num) => (L : (Num, Num) -> Real)(j, 0)"))
  let t2351 = @term_syntax.parse_term("(L : (Num, Num) -> Real)")
  let t2484 = @tactics.disch_then((x2352 : @kernel.Thm) => @tactics.x_choose_tac(t2351, x2352))
  let t2485 = @tactics.disch_then(fn(x2349 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x2349
    @tactics.mp_tac(@simp.once_rewrite_rule(@list.List([@class.thm("SKOLEM_THM")]))(t))
  })
  let t2486 = @simp.rewrite_tac(@list.List([thm_store.get("converge"), @sets.thm("IN")]))
  let t2487 = @meson.asm_meson_tac(@list.List([thm_store.get("complete"), thm_store.get("complete_real")]))
  let t2488 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ i : Num, euclid_converge((euclid_euclid(1), euclid_d_euclid), o(euclid_proj(i), (f : (Num, Num) -> Real)))"))
  let t2489 = @tactics.imp_res_then((x2346 : @kernel.Thm) => @tactics.mp_tac(x2346))(thm_store.get("proj_cauchy"))
  let t2490 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2491 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("complete"), @sets.thm("IN")])), t2490, @tactics_ext.disch_all_tac, t2489, @tactics.disch_tac, t2488, @tactics.gen_tac, t2487, t2486, t2485, t2484, t2483, @tactics_ext2.subconj_tac, t2482, @tactics.gen_tac, t2481, @tactics_ext.disch_all_tac, t2480, t2479, @tactics_ext2.proof_by_contr_tac, t2478, (x2358 : @tactics.Goal) => @tactics_ext2.undisch_find_tac(t2357, x2358), t2477, t2476, t2475, t2474, t2473, t2472, @tactics.all_tac, t2471, t2470, t2469, @tactics.disch_tac, t2468, t2467, t2466, t2465, t2464, t2463, @tactics.all_tac, @tactics.disch_tac, @tactics.gen_tac, t2462, @tactics.disch_tac, t2461, t2460, t2459, t2458, t2457, t2456, t2455, t2454, t2453, @int.arith_tac, t2452, t2451, t2450, @tactics.disch_tac, t2449, @tactics.gen_tac, t2448, @tactics.disch_tac, t2447, t2446, t2445, t2444, t2443, t2442, (x2375 : @tactics.Goal) => @tactics_ext2.und(2L, x2375), @tactics_ext.disch_all_tac, t2441, (x2378 : @tactics.Goal) => @tactics_ext2.und(8L, x2378), t2440, t2439, t2438, t2437, t2436, t2435, t2434, t2433, t2432, @tactics.gen_tac, t2431, @class.cond_cases_tac, t2430, t2429, t2428, t2427, @tactics.gen_tac, @tactics.all_tac, @tactics.disch_tac, t2426, @tactics.conj_tac, t2425, t2424, @tactics.conj_tac, (x2379 : @tactics.Goal) => @tactics_ext2.und(4L, x2379), @calc_rat.real_arith_tac, t2423, t2422, t2421, @tactics.beta_tac, @tactics.gen_tac, @tactics_ext.disch_all_tac, t2420, t2419, @class.cond_cases_tac, @tactics.refl_tac, t2418, @tactics.disch_tac, t2417, t2416, (x2383 : @tactics.Goal) => @tactics_ext2.und(7L, x2383), t2415, t2414, t2413, t2412, (x2386 : @tactics.Goal) => @tactics_ext2.und(7L, x2386), t2411, @tactics.all_tac, t2410, t2409, t2408, t2407, @calc_rat.real_arith_tac, t2406, t2405, t2404, t2403, t2402, @calc_rat.real_arith_tac, t2401, t2400, t2399, t2398, t2397, t2396, t2395, @int.arith_tac, @tactics.all_tac, t2394, @tactics.disch_tac, t2393, t2392, t2391, @tactics.conj_tac, @int.arith_tac, @tactics.conj_tac, t2390, t2389, @int.arith_tac, @int.arith_tac])
  thm_store.set("complete_euclid", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, euclid_complete((euclid_euclid(n), euclid_d_euclid))"), t2491))
}

///|
/// subset_sequence
fn step_195() -> Unit raise {
  let t2492 = @sets.set_tac(@list.List([]))
  let t2493 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("sequence")])), t2492])
  thm_store.set("subset_sequence", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ S : (A) -> Bool, ∀ f : (Num) -> A, SUBSET(S, X) && euclid_sequence(S, f) → euclid_sequence(X, f)"), t2493))
}

///|
/// subset_cauchy
fn step_196() -> Unit raise {
  let t2494 = @meson.asm_meson_tac(@list.List([thm_store.get("subset_sequence")]))
  let t2495 = @simp.rewrite_tac(@list.List([thm_store.get("cauchy_seq")]))
  let t2496 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), t2495, @tactics_ext.disch_all_tac, t2494])
  thm_store.set("subset_cauchy", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ S : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ f : (Num) -> A, SUBSET(S, X) && euclid_cauchy_seq((S, d), f) → euclid_cauchy_seq((X, d), f)"), t2496))
}

///|
/// complete_closed
fn step_197() -> Unit raise {
  let t2516 = @meson.asm_meson_tac(@list.List([]))
  let t2517 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @sets.thm("SUBSET")]))
  let t2518 = @simp.rewrite_tac(@list.List([@sets.thm("IN_DIFF")]))
  let t2519 = @simp.abbrev_tac(@term_syntax.parse_term("(a : (Num) -> Real) == (f : (Num, Num) -> Real)((n' : Num))"))
  let t2520 = @simp.abbrev_tac(@term_syntax.parse_term("(X : ((Num) -> Real) -> Bool) == euclid_euclid((n : Num))"))
  let t2521 = @meson.asm_meson_tac(@list.List([thm_store.get("cauchy_seq"), thm_store.get("sequence_in")]))
  let t2522 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(S : ((Num) -> Real) -> Bool)((f : (Num, Num) -> Real)((n' : Num)))"))
  let t2523 = @simp.asm_rewrite_tac(@list.List([]))
  let t2524 = @tactics_ext2.use_(9L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t2512 = @term_syntax.parse_term("(f : (Num, Num) -> Real)((n' : Num))")
  let t2525 = @tactics_ext2.use_(0L, (x2513 : @kernel.Thm) => @bool.spec(t2512, x2513))
  let t2526 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) <= n"))])))
  let t2510 = @term_syntax.parse_term("(n' : Num)")
  let t2527 = @tactics_ext2.use_(10L, (x2511 : @kernel.Thm) => @bool.spec(t2510, x2511))
  let t2528 = @tactics_ext.h_match_mp((x2508 : @tactics.Goal) => @tactics_ext.hyp("4", x2508))((x2509 : @tactics.Goal) => @tactics_ext.hyp("8", x2509))
  let t2529 = @tactics_ext2.cho(4L)
  let t2506 = @term_syntax.parse_term("(r : Real)")
  let t2530 = @tactics_ext2.use_(4L, (x2507 : @kernel.Thm) => @bool.spec(t2506, x2507))
  let t2531 = @tactics_ext2.and_(4L)
  let t2532 = @tactics_ext2.and_(0L)
  let t2533 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), thm_store.get("open_ball")])))
  let t2534 = @tactics_ext2.cho(0L)
  let t2535 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([])))
  let t2536 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_DIFF")]))
  let t2503 = @term_syntax.parse_term("(x : (Num) -> Real)")
  let t2537 = @tactics_ext2.use_(0L, (x2504 : @kernel.Thm) => @bool.spec(t2503, x2504))
  let t2501 = @tactics_ext2.quant_left_conv("a")
  let t2538 = @tactics_ext2.use_(0L, (x2502 : @kernel.Thm) => @equal.conv_rule(t2501, x2502))
  let t2500 = @bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("metric_euclid"))
  let t2539 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@drule.match_mp(@equal.conv_rule(@tactics_ext2.quant_right_conv("A"), thm_store.get("top_of_metric_nbd")))(t2500)])))
  let t2540 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("open_DEF")])))
  let t2541 = @tactics_ext.h_match_mp((x2498 : @tactics.Goal) => @tactics_ext.hyp("6", x2498))((x2499 : @tactics.Goal) => @tactics_ext.hyp("5", x2499))
  let t2542 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t2543 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("!IN((x : (Num) -> Real), (S : ((Num) -> Real) -> Bool)) → IN(x, DIFF(euclid_euclid((n : Num)), S))"))
  let t2544 = @simp.asm_rewrite_tac(@list.List([]))
  let t2545 = @tactics.exists_tac(@term_syntax.parse_term("(x : (Num) -> Real)"))
  let t2546 = @tactics.disch_then(@tactics.choose_tac)
  let t2547 = @simp.rewrite_tac(@list.List([thm_store.get("converge")]))
  let t2548 = @meson.asm_meson_tac(@list.List([thm_store.get("complete_euclid"), thm_store.get("complete")]))
  let t2549 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_converge((euclid_euclid((n : Num)), euclid_d_euclid), (f : (Num, Num) -> Real))"))
  let t2550 = @meson.asm_meson_tac(@list.List([thm_store.get("subset_cauchy")]))
  let t2551 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_cauchy_seq((euclid_euclid((n : Num)), euclid_d_euclid), (f : (Num, Num) -> Real))"))
  let t2552 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions")), thm_store.get("metric_euclid")]))
  let t2553 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("closed_open")))
  let t2554 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2555 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("complete")])), t2554, @tactics_ext.disch_all_tac, @tactics.gen_tac, @tactics.disch_tac, t2553, (x2497 : @tactics.Goal) => @tactics_ext2.und(0L, x2497), t2552, @tactics.disch_tac, t2551, t2550, @tactics.disch_tac, t2549, t2548, t2547, t2546, t2545, t2544, @tactics_ext2.proof_by_contr_tac, t2543, t2542, @tactics.disch_tac, t2541, t2540, t2539, t2538, t2537, (x2505 : @tactics.Goal) => @tactics_ext2.und(0L, x2505), t2536, @tactics.all_tac, @tactics_ext2.proof_by_contr_tac, t2535, t2534, t2533, t2532, t2531, t2530, t2529, t2528, t2527, t2526, t2525, (x2514 : @tactics.Goal) => @tactics_ext2.und(0L, x2514), t2524, t2523, t2522, t2521, (x2515 : @tactics.Goal) => @tactics_ext2.und(1L, x2515), t2520, t2519, t2518, t2517, t2516])
  thm_store.set("complete_closed", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ S : ((Num) -> Real) -> Bool, euclid_closed_(euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid)), S) && SUBSET(S, euclid_euclid(n)) → euclid_complete((S, euclid_d_euclid))"), t2555))
}

///|
/// totally_bounded
fn step_198() -> Unit raise {
  thm_store.set("totally_bounded", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(totally_bounded : (((A) -> Bool, (A, A) -> Real)) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real))) == (∀ eps : Real, ∃ B : ((A) -> Bool) -> Bool, real_of_num(0) < eps → FINITE(B) && (∀ b : (A) -> Bool, B(b) → (∃ x : A, b == euclid_open_ball((X, d), x, eps))) && X == UNIONS(B))")))
}

///|
/// totally_bounded_subset
fn step_199() -> Unit raise {
  let t2593 = @meson.meson_tac(@list.List([]))
  let t2594 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2595 = @simp.asm_rewrite_tac(@list.List([]))
  let t2596 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("u'"))
  let t2597 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : (A) -> Bool)"))
  let t2598 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t2599 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t2600 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t2601 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2602 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2603 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(eps : Real)"), @analysis.thm("REAL_HALF_DOUBLE")))
  let t2604 = @simp.asm_rewrite_tac(@list.List([]))
  let t2605 = @tactics.then_tac((x2589 : @tactics.Goal) => @tactics_ext2.und(22L, x2589), @tactics.disch_then(@tactics.match_mp_tac))
  let t2587 = @term_syntax.parse_term("(eps : Real)")
  let t2606 = @tactics_ext2.use_(22L, (x2588 : @kernel.Thm) => @bool.spec(t2587, x2588))
  let t2607 = @tactics_ext2.use_(22L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) + (c : Real) → (∀ e : Real, b + c < e → a < e)"))))
  let t2608 = @simp.asm_rewrite_tac(@list.List([]))
  let t2582 = @term_syntax.parse_term("(u : A)")
  let t2583 = @term_syntax.parse_term("(x : A)")
  let t2584 = @list.List([@term_syntax.parse_term("(v : A)"), t2583, t2582])
  let t2609 = @tactics_ext2.use_(0L, (x2585 : @kernel.Thm) => @bool.specl(t2584, x2585))
  let t2610 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2611 = @tactics.disch_then(fn(x2579 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x2579
    let t2581 = @simp.rewrite_tac(@list.List([t_1]))
    @tactics.then_tac(@tactics.assume_tac(t_1), t2581)
  })
  let t2612 = @tactics_ext2.kill(6L)
  let t2613 = @tactics_ext2.kill(11L)
  let t2614 = @tactics_ext2.kill(7L)
  let t2615 = @tactics_ext2.kill(1L)
  let t2616 = @tactics_ext2.copy(16L)
  let t2617 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("metric_space")])))
  let t2618 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t2619 = @simp.asm_rewrite_tac(@list.List([]))
  let t2620 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(X : (A) -> Bool)((x : A)) && X((u : A)) && X((v : A))"))
  let t2621 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2622 = @simp.asm_rewrite_tac(@list.List([]))
  let t2623 = @tactics_ext2.copy(9L)
  let t2624 = @simp.abbrev_tac(@term_syntax.parse_term("(v : A) == (s : ((A) -> Bool) -> A)((b : (A) -> Bool))"))
  let t2625 = @tactics_ext2.cho(14L)
  let t2626 = @tactics_ext.h_match_mp((x2573 : @tactics.Goal) => @tactics_ext.hyp("5", x2573))((x2574 : @tactics.Goal) => @tactics_ext.hyp("13", x2574))
  let t2571 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t2627 = @tactics_ext2.use_(5L, (x2572 : @kernel.Thm) => @bool.spec(t2571, x2572))
  let t2628 = @tactics_ext2.and_(9L)
  let t2629 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t2630 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER")]))
  let t2631 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(b : (A) -> Bool)((s : ((A) -> Bool) -> A)(b))"))
  let t2632 = @simp.asm_rewrite_tac(@list.List([]))
  let t2633 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t2634 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER")]))
  let t2635 = @simp.asm_rewrite_tac(@list.List([]))
  let t2636 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(S : (A) -> Bool)((s : ((A) -> Bool) -> A)((b : (A) -> Bool)))"))
  let t2637 = @tactics.exists_tac(@term_syntax.parse_term("(u : A)"))
  let t2638 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("t"))
  let t2639 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("t"))
  let t2640 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t2641 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER")]))
  let t2642 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((u : A), INTER((b : (A) -> Bool), (S : (A) -> Bool)))"))
  let t2643 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2644 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball")]))
  let t2645 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2646 = @tactics.exists_tac(@term_syntax.parse_term("euclid_open_ball(((S : (A) -> Bool), (d : (A, A) -> Real)), (s : ((A) -> Bool) -> A)((b : (A) -> Bool)), (eps : Real))"))
  let t2647 = @tactics.exists_tac(@term_syntax.parse_term("(b : (A) -> Bool)"))
  let t2648 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t2649 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t2650 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2651 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE")]))
  let t2565 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t2652 = @tactics_ext2.use_(7L, (x2566 : @kernel.Thm) => @bool.spec(t2565, x2566))
  let t2563 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t2653 = @tactics.disch_then((x2564 : @kernel.Thm) => @tactics.x_choose_tac(t2563, x2564))
  let t2654 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("IN_UNIONS"))]))
  let t2655 = @simp.asm_rewrite_tac(@list.List([]))
  let t2656 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t2657 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(X : (A) -> Bool)((u : A))"))
  let t2658 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : A)"))
  let t2659 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t2660 = @meson.asm_meson_tac(@list.List([]))
  let t2561 = @term_syntax.parse_term("(c : (A) -> Bool)")
  let t2661 = @tactics.disch_then((x2562 : @kernel.Thm) => @tactics.x_choose_tac(t2561, x2562))
  let t2662 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2663 = @simp.asm_rewrite_tac(@list.List([]))
  let t2664 = @tactics.match_mp_tac(@sets.thm("FINITE_IMAGE"))
  let t2665 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((c : (A) -> Bool) => euclid_open_ball(((S : (A) -> Bool), (d : (A, A) -> Real)), (s : ((A) -> Bool) -> A)(c), (eps : Real)), (B : ((A) -> Bool) -> Bool))"))
  let t2666 = @tactics.disch_then(@tactics.choose_tac)
  let t2667 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("s"))
  let t2668 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t2669 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("t"))
  let t2670 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ b : (A) -> Bool, ∃ s : A, (∃ t : A, IN(t, INTER(b, (S : (A) -> Bool)))) → IN(s, INTER(b, S))"))
  let t2671 = @tactics.then_tac(@tactics.then_tac((x2560 : @tactics.Goal) => @tactics_ext2.und(1L, x2560), @simp.asm_rewrite_tac(@list.List([]))), @tactics_ext.disch_all_tac)
  let t2672 = @simp.asm_rewrite_tac(@list.List([]))
  let t2673 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_DIV_LZERO")]))
  let t2674 = @tactics.disch_then(fn(x2558 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x2558
    @tactics.mp_tac(@simp.once_rewrite_rule(@list.List([@equal.gsym(@analysis.thm("REAL_HALF_DOUBLE"))]))(t))
  })
  let t2675 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < (eps : Real) → real_of_num(0) < eps / real_of_num(2)"))
  let t2676 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("B"))
  let t2677 = @tactics_ext2.cho(1L)
  let t2556 = @term_syntax.parse_term("(eps : Real) / real_of_num(2)")
  let t2678 = @tactics_ext2.use_(1L, (x2557 : @kernel.Thm) => @bool.spec(t2556, x2557))
  let t2679 = @simp.rewrite_tac(@list.List([thm_store.get("totally_bounded")]))
  let t2680 = @list.List([@tactics.repeat_tac(@tactics.gen_tac), t2679, @tactics_ext.disch_all_tac, @tactics.gen_tac, t2678, t2677, t2676, @tactics.disch_tac, t2675, t2674, t2673, @calc_rat.real_arith_tac, t2672, @tactics.disch_tac, t2671, t2670, @tactics.gen_tac, t2669, t2668, t2667, t2666, @tactics.all_tac, t2665, @tactics.conj_tac, t2664, t2663, @tactics.conj_tac, @tactics.gen_tac, t2662, @tactics_ext2.name_conflict_tac, t2661, t2660, t2659, t2658, @tactics.eq_tac, @tactics.disch_tac, t2657, t2656, t2655, t2654, t2653, t2652, t2651, t2650, t2649, t2648, t2647, t2646, t2645, t2644, t2643, @tactics.all_tac, t2642, t2641, t2640, (x2567 : @tactics.Goal) => @tactics_ext2.und(7L, x2567), t2639, t2638, t2637, @tactics.disch_tac, @tactics.disch_tac, t2636, (x2568 : @tactics.Goal) => @tactics_ext2.und(7L, x2568), t2635, t2634, t2633, @tactics.disch_tac, t2632, t2631, (x2569 : @tactics.Goal) => @tactics_ext2.und(11L, x2569), (x2570 : @tactics.Goal) => @tactics_ext2.und(7L, x2570), t2630, t2629, @tactics.all_tac, @tactics.disch_tac, t2628, t2627, t2626, t2625, t2624, t2623, (x2575 : @tactics.Goal) => @tactics_ext2.und(9L, x2575), (x2576 : @tactics.Goal) => @tactics_ext2.und(12L, x2576), t2622, t2621, @tactics_ext.disch_all_tac, t2620, t2619, t2618, @tactics_ext.disch_all_tac, t2617, t2616, t2615, t2614, t2613, (x2577 : @tactics.Goal) => @tactics_ext2.und(21L, x2577), t2612, (x2578 : @tactics.Goal) => @tactics_ext2.und(14L, x2578), t2611, t2610, @tactics_ext.disch_all_tac, t2609, (x2586 : @tactics.Goal) => @tactics_ext2.und(0L, x2586), t2608, @tactics_ext.disch_all_tac, t2607, t2606, t2605, t2604, (x2590 : @tactics.Goal) => @tactics_ext2.und(11L, x2590), (x2591 : @tactics.Goal) => @tactics_ext2.und(17L, x2591), t2603, @calc_rat.real_arith_tac, t2602, t2601, t2600, t2599, @tactics_ext2.name_conflict_tac, t2598, t2597, t2596, @tactics.gen_tac, @tactics_ext.disch_all_tac, (x2592 : @tactics.Goal) => @tactics_ext2.und(10L, x2592), t2595, t2594, t2593])
  thm_store.set("totally_bounded_subset", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ S : (A) -> Bool, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) && SUBSET(S, X) → euclid_totally_bounded((S, d))"), t2680))
}

///|
/// integer_cube_finite
fn step_200() -> Unit raise {
  let t2696 = @simp.asm_rewrite_tac(@list.List([]))
  let t2697 = @tactics_ext2.use_(6L, @drule.match_mp(@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= (q : Num)) → q < n"))))
  let t2698 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("euclid")]))
  let t2699 = @analysis.expand_tac("G")
  let t2700 = @tactics.x_gen_tac(@term_syntax.parse_term("(q : Num)"))
  let t2701 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t2702 = @simp.rewrite_tac(@list.List([]))
  let t2703 = @simp.rewrite_tac(@list.List([]))
  let t2704 = @meson.meson_tac(@list.List([]))
  let t2705 = @tactics.disch_then(fn(x2693 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_4 = x2693
    @simp.rewrite_tac(@list.List([t_4]))
  })
  let t2706 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("SUPP"), @sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2707 = @tactics.exists_tac(@term_syntax.parse_term("(p : Num) => if p < (n : Num) { (x : (Num) -> Real)(p) } else { CHOICE(UNIV) }"))
  let t2708 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((n : Num) <= (i : Num)) → i < n"))]))
  let t2691 = @term_syntax.parse_term("(i : Num)")
  let t2709 = @tactics_ext2.use_(8L, (x2692 : @kernel.Thm) => @bool.spec(t2691, x2692))
  let t2710 = @tactics_ext2.and_(6L)
  let t2711 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t2712 = @analysis.expand_tac("G")
  let t2713 = @tactics_ext2.and_(4L)
  let t2714 = @tactics.then_tac(@tactics.disch_tac, @simp.asm_rewrite_tac(@list.List([])))
  let t2715 = @tactics.disch_then(fn(x2689 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_3 = x2689
    @simp.rewrite_tac(@list.List([t_3]))
  })
  let t2716 = @tactics.disch_then(fn(x2687 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x2687
    @simp.rewrite_tac(@list.List([t_2]))
  })
  let t2717 = @analysis.expand_tac("G")
  let t2718 = @tactics_ext2.and_(4L)
  let t2719 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid")]))
  let t2720 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num), (x : (Num) -> Real))"))
  let t2721 = @tactics.disch_then(@tactics.choose_tac)
  let t2722 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("FUN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2723 = @analysis.expand_tac("fs")
  let t2724 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2725 = @analysis.expand_tac("gs")
  let t2726 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t2727 = @tactics.disch_then(fn(x2684 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x2684
    @tactics.match_mp_tac(t_1)
  })
  let t2728 = @tactics.disch_then(fn(x2682 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x2682
    @simp.rewrite_tac(@list.List([t]))
  })
  let t2729 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ a : ((Num) -> Real) -> Bool, ∀ b : ((Num) -> Real) -> Bool, a == b → FINITE(a) → FINITE(b)"))
  let t2730 = @simp.asm_rewrite_tac(@list.List([]))
  let t2731 = @tactics.match_mp_tac(@sets.thm("FINITE_IMAGE_EXPAND"))
  let t2732 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("FINITE({(y : (Num) -> Real) | ∃ x : (Num) -> Real, IN(x, (fs : ((Num) -> Real) -> Bool)) && y == (G : ((Num) -> Real, Num) -> Real)(x)})"))
  let t2733 = @simp.abbrev_tac(@term_syntax.parse_term("(G : ((Num) -> Real, Num) -> Real) == ((u : (Num) -> Real) => (j : Num) => if (n : Num) <= j { real_of_num(0) } else { u(j) })"))
  let t2734 = @simp.rewrite_tac(@list.List([thm_store.get("interval_finite"), @sets.thm("FINITE_NUMSEG_LT")]))
  let t2735 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2681 = @meson.meson_tac(@list.List([@sets.thm("HAS_SIZE"), @misc_defs_and_lemmas.thm("FUN_SIZE")]))
  let t2736 = @tactics.mp_tac(@tactics_refine.prove(@term_syntax.parse_term("∀ a : (Num) -> Bool, ∀ b : (Real) -> Bool, FINITE(a) && FINITE(b) → FINITE(FUN(a, b))"), t2681))
  let t2737 = @analysis.expand_tac("fs")
  let t2738 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("FINITE((fs : ((Num) -> Real) -> Bool))"))
  let t2739 = @simp.abbrev_tac(@term_syntax.parse_term("(gs : ((Num) -> Real) -> Bool) == {(f : (Num) -> Real) | euclid_euclid((n : Num), f) && (∀ i : Num, ∃ j : Num, abs(f(i)) == real_of_num(j) && j <= (N : Num))}"))
  let t2740 = @list.List([@tactics_ext.rep_gen_tac, @simp.abbrev_tac(@term_syntax.parse_term("(fs : ((Num) -> Real) -> Bool) == FUN({(m : Num) | m < (n : Num)}, {(x : Real) | ∃ j : Num, abs(x) == real_of_num(j) && j <= (N : Num)})")), t2739, t2738, t2737, t2736, t2735, t2734, @tactics.disch_tac, t2733, t2732, t2731, t2730, t2729, @tactics_ext.rep_gen_tac, t2728, t2727, t2726, @tactics.gen_tac, t2725, t2724, t2723, t2722, @tactics_ext2.name_conflict_tac, @tactics.eq_tac, t2721, t2720, t2719, @tactics.gen_tac, t2718, (x2686 : @tactics.Goal) => @tactics_ext2.und(4L, x2686), t2717, t2716, t2715, t2714, @tactics.gen_tac, t2713, t2712, @class.cond_cases_tac, @tactics_ext2.reduce_tac, t2711, @tactics_ext2.reduce_tac, t2710, t2709, t2708, @tactics_ext.disch_all_tac, t2707, @tactics.conj_tac, t2706, @tactics_ext2.name_conflict_tac, @tactics.conj_tac, @tactics.gen_tac, t2705, (x2695 : @tactics.Goal) => @tactics_ext2.und(5L, x2695), t2704, @tactics.gen_tac, @class.cond_cases_tac, t2703, t2702, t2701, t2700, t2699, @class.cond_cases_tac, t2698, t2697, t2696])
  thm_store.set("integer_cube_finite", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ N : Num, FINITE({(f : (Num) -> Real) | euclid_euclid(n, f) && (∀ i : Num, ∃ j : Num, abs(f(i)) == real_of_num(j) && j <= N)})"), t2740))
}

///|
/// FINITE_scaled_lattice
fn step_201() -> Unit raise {
  let t2761 = @simp.rewrite_tac(@list.List([thm_store.get("euclid_scale_one")]))
  let t2762 = @tactics_ext2.join(0L, 2L)
  let t2763 = @tactics_ext2.use_(0L, @drule.match_mp(@real.thm("REAL_LE_LMUL")))
  let t2764 = @tactics_ext2.join(0L, 4L)
  let t2765 = @tactics_ext2.use_(0L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (s' : Real) → real_of_num(0) <= s'"))))
  let t2766 = @simp.abbrev_tac(@term_syntax.parse_term("(s' : Real) == inv((s : Real))"))
  let t2767 = @tactics_ext2.use_(0L, @drule.match_mp(@real.thm("REAL_LT_INV")))
  let t2768 = @tactics.then_tac((x2757 : @tactics.Goal) => @tactics_ext2.und(7L, x2757), @tactics.disch_then(fn(x2758 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x2758
    @simp.rewrite_tac(@list.List([t_1]))
  }))
  let t2769 = @tactics_ext2.use_(7L, @equal.gsym)
  let t2770 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_LE"))]))
  let t2771 = @simp.simp_tac(@list.List([@realax.thm("REAL_MUL_LINV")]))
  let t2772 = @simp.rewrite_tac(@list.List([@equal.gsym(@bool.conjunct1(@bool.conjunct2(@real.thm("REAL_MUL_AC"))))]))
  let t2773 = @simp.asm_rewrite_tac(@list.List([]))
  let t2774 = @tactics.exists_tac(@term_syntax.parse_term("(j : Num)"))
  let t2775 = @tactics.disch_then(fn(x2754 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x2754
    @simp.rewrite_tac(@list.List([t]))
  })
  let t2776 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("abs((s : Real)) == s"))
  let t2777 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_scale"), @real.thm("REAL_ABS_MUL"), @real.thm("REAL_ABS_INV")]))
  let t2778 = @tactics_ext2.cho(6L)
  let t2779 = @tactics_ext2.and_(4L)
  let t2751 = @term_syntax.parse_term("(i : Num)")
  let t2780 = @tactics_ext2.use_(4L, (x2752 : @kernel.Thm) => @bool.spec(t2751, x2752))
  let t2781 = @simp.asm_simp_tac(@list.List([@analysis.thm("REAL_MUL_RINV")]))
  let t2782 = @tactics_ext2.with_(0L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (s : Real) → !(s == real_of_num(0))"))))
  let t2783 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_scale_closure")]))
  let t2784 = @simp.rewrite_tac(@list.List([thm_store.get("euclid_scale_act")]))
  let t2785 = @tactics.exists_tac(@term_syntax.parse_term("euclid_euclid_scale(inv((s : Real)), (c : (Num) -> Real))"))
  let t2786 = @analysis.expand_tac("map")
  let t2787 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2788 = @tactics.x_gen_tac(@term_syntax.parse_term("(c : (Num) -> Real)"))
  let t2789 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t2750 = @list.List([@meson.meson_tac(@list.List([@sets.thm("FINITE_SUBSET")]))])
  let t2790 = @tactics.match_mp_tac(@tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : (A) -> Bool, ∀ b : (A) -> Bool, SUBSET(b, a) → FINITE(a) → FINITE(b)"), t2750))
  let t2791 = @tactics_ext2.use_(3L, @drule.match_mp(@bool.ispec(@term_syntax.parse_term("(map : ((Num) -> Real, Num) -> Real)"), @sets.thm("FINITE_IMAGE_EXPAND"))))
  let t2746 = @term_syntax.parse_term("(M : Num)")
  let t2747 = @list.List([@term_syntax.parse_term("(n : Num)"), t2746])
  let t2792 = @tactics_ext2.use_(3L, (x2748 : @kernel.Thm) => @bool.specl(t2747, x2748))
  let t2793 = @tactics.assume_tac(thm_store.get("integer_cube_finite"))
  let t2744 = @term_syntax.parse_term("(M : Num)")
  let t2794 = @tactics.then_tac((x2743 : @tactics.Goal) => @tactics_ext2.und(2L, x2743), @tactics.disch_then((x2745 : @kernel.Thm) => @tactics.x_choose_tac(t2744, x2745)))
  let t2741 = @term_syntax.parse_term("inv((s : Real)) * real_of_num((N : Num))")
  let t2795 = @tactics_ext2.use_(2L, (x2742 : @kernel.Thm) => @bool.spec(t2741, x2742))
  let t2796 = @tactics.assume_tac(@analysis.thm("REAL_ARCH_SIMPLE"))
  let t2797 = @list.List([@tactics_ext.disch_all_tac, @simp.abbrev_tac(@term_syntax.parse_term("(map : ((Num) -> Real, Num) -> Real) == euclid_euclid_scale((s : Real))")), t2796, t2795, t2794, t2793, t2792, t2791, (x2749 : @tactics.Goal) => @tactics_ext2.und(3L, x2749), t2790, t2789, t2788, t2787, t2786, @tactics_ext.disch_all_tac, t2785, t2784, t2783, t2782, t2781, @tactics.conj_tac, @tactics.gen_tac, t2780, t2779, t2778, t2777, t2776, (x2753 : @tactics.Goal) => @tactics_ext2.und(0L, x2753), @calc_rat.real_arith_tac, t2775, t2774, @tactics.all_tac, @tactics_ext2.subconj_tac, t2773, (x2756 : @tactics.Goal) => @tactics_ext2.und(5L, x2756), t2772, t2771, @calc_rat.real_arith_tac, @tactics.disch_tac, t2770, t2769, t2768, t2767, t2766, t2765, t2764, t2763, t2762, (x2760 : @tactics.Goal) => @tactics_ext2.und(0L, x2760), @calc_rat.real_arith_tac, t2761])
  thm_store.set("FINITE_scaled_lattice", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ N : Num, ∀ s : Real, real_of_num(0) < s → FINITE({(x : (Num) -> Real) | euclid_euclid(n, x) && (∀ i : Num, (∃ j : Num, abs(x(i)) == s * real_of_num(j)) && abs(x(i)) <= real_of_num(N))})"), t2797))
}

///|
/// totally_bounded_cube
fn step_202() -> Unit raise {
  let t2859 = @meson.meson_tac(@list.List([]))
  let t2860 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t2861 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t2862 = @tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(cube : ((Num) -> Real) -> Bool)"), thm_store.get("open_ball_subset")))
  let t2863 = @simp.asm_rewrite_tac(@list.List([]))
  let t2864 = @tactics_ext2.and_(11L)
  let t2865 = @tactics_ext2.cho(11L)
  let t2866 = @tactics_ext2.and_(10L)
  let t2867 = @tactics.disch_then(@tactics.choose_tac)
  let t2868 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2869 = @simp.abbrev_tac(@term_syntax.parse_term("(m : Num) == (n : Num) * n + n"))
  let t2870 = @simp.rewrite_tac(@list.List([@arith.thm("LEFT_ADD_DISTRIB"), @arith.thm("RIGHT_ADD_DISTRIB")]))
  let t2871 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POW_2")]))
  let t2857 = @meson.meson_tac(@list.List([@real.thm("SQRT_POW2")]))
  let t2872 = @simp.simp_tac(@list.List([@tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → pow(sqrt(x), 2) == x"), t2857)]))
  let t2873 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) <= real_of_num((n : Num))"))
  let t2874 = @tactics.match_mp_tac(@real.thm("SQRT_POS_LE"))
  let t2875 = @simp.simp_tac(@list.List([@analysis.thm("REAL_MUL_RINV")]))
  let t2876 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) * ((b : Real) * (c : Real)) == a * b * c"))]))
  let t2877 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("!(real_of_num((n : Num) + 1) == real_of_num(0))"))
  let t2878 = @tactics.disch_then(@tactics.match_mp_tac)
  let t2854 = @term_syntax.parse_term("real_of_num((n : Num)) + real_of_num(1)")
  let t2879 = @tactics_ext2.use_(16L, (x2855 : @kernel.Thm) => @bool.spec(t2854, x2855))
  let t2880 = @tactics.assume_tac(@real_ext.thm("REAL_PROP_LT_LCANCEL"))
  let t2881 = @simp.asm_rewrite_tac(@list.List([]))
  let t2882 = @tactics.match_mp_tac(@real.thm("REAL_LT_LMUL"))
  let t2883 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) < (e : Real) * real_of_num(1) → t < e")))
  let t2884 = @simp.rewrite_tac(@list.List([@realax.thm("real_div"), @real.thm("REAL_MUL_AC")]))
  let t2885 = @analysis.expand_tac("s")
  let t2886 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) < (c : Real) → (a : Real) <= b → a < c")))
  let t2887 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("∀ u : Real, !(real_of_num(0) <= u) → real_of_num(0) <= -u"))]))
  let t2888 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) + (y : Real) == x - -y"))]))
  let t2889 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("-(x : Real) - (y : Real) == -(x + y)")), @calc_int.thm("REAL_ABS_NEG")]))
  let t2890 = @meson.asm_meson_tac(@list.List([]))
  let t2891 = @simp.asm_rewrite_tac(@list.List([]))
  let t2892 = @tactics_ext2.use_(19L, (x2853 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.reduce_conv, x2853))
  let t2893 = @tactics_ext2.use_(19L, @simp.rewrite_rule(@list.List([@equal.gsym(@analysis.thm("REAL_SUB_RDISTRIB"))])))
  let t2894 = @tactics_ext.h_match_mp((x2851 : @tactics.Goal) => @tactics_ext.hyp("16", x2851))((x2852 : @tactics.Goal) => @tactics_ext.hyp("18", x2852))
  let t2895 = @tactics_ext.h_match_mp((x2849 : @tactics.Goal) => @tactics_ext.hyp("11", x2849))((x2850 : @tactics.Goal) => @tactics_ext.hyp("17", x2850))
  let t2847 = @term_syntax.parse_term("(x' : Real)")
  let t2896 = @tactics_ext2.use_(11L, (x2848 : @kernel.Thm) => @bool.spec(t2847, x2848))
  let t2897 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ x : Real, real_of_num(0) <= x → abs(real_of_num((cs : (Real) -> Num)(x)) * (s : Real) - x) <= s"))
  let t2898 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, a <= x && x < b → abs(a - x) <= b - a")))
  let t2899 = @analysis.expand_tac("cx")
  let t2900 = @simp.asm_rewrite_tac(@list.List([]))
  let t2901 = @tactics_ext2.use_(14L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t2902 = @tactics.match_mp_tac(thm_store.get("D_EUCLID_BOUND"))
  let t2903 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_d_euclid((cx : (Num) -> Real), (x : (Num) -> Real)) <= sqrt(real_of_num((n : Num))) * (s : Real)"))
  let t2904 = @meson.meson_tac(@list.List([]))
  let t2905 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t2906 = @simp.asm_rewrite_tac(@list.List([]))
  let t2907 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2908 = @meson.meson_tac(@list.List([@analysis.thm("REAL_LE_TRANS")]))
  let t2909 = @simp.asm_simp_tac(@list.List([]))
  let t2910 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x")))
  let t2844 = @meson.meson_tac(@list.List([@real.thm("REAL_ABS_REFL")]))
  let t2911 = @tactics.assume_tac(@tactics_refine.prove(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x"), t2844))
  let t2912 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t2913 = @tactics.mp_tac(@tactics_refine.prove(@term_syntax.parse_term("∀ v : Real, -v <= abs(v)"), @calc_rat.real_arith_tac))
  let t2841 = @term_syntax.parse_term("(i : Num)")
  let t2914 = @tactics_ext2.use_(10L, (x2842 : @kernel.Thm) => @bool.spec(t2841, x2842))
  let t2915 = @tactics.disch_then(fn(x2839 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_5 = x2839
    @tactics.assume_tac(@bool.conjunct2(t_5))
  })
  let t2916 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2917 = @analysis.expand_tac("cube")
  let t2918 = @simp.asm_simp_tac(@list.List([]))
  let t2919 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("∀ x : Real, !(real_of_num(0) <= x) → real_of_num(0) <= -x")))
  let t2835 = @term_syntax.parse_term("-(x : (Num) -> Real)((i : Num))")
  let t2920 = @tactics_ext2.use_(11L, (x2836 : @kernel.Thm) => @bool.spec(t2835, x2836))
  let t2921 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t2922 = @simp.asm_simp_tac(@list.List([]))
  let t2923 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x")))
  let t2834 = @meson.meson_tac(@list.List([@real.thm("REAL_ABS_REFL")]))
  let t2924 = @tactics.assume_tac(@tactics_refine.prove(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x"), t2834))
  let t2925 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t2926 = @tactics.exists_tac(@term_syntax.parse_term("(cs : (Real) -> Num)(-(x : (Num) -> Real)((i : Num)))"))
  let t2927 = @simp.rewrite_tac(@list.List([@calc_int.thm("REAL_ABS_NEG")]))
  let t2928 = @meson.meson_tac(@list.List([@analysis.thm("REAL_LE_TRANS")]))
  let t2929 = @simp.asm_simp_tac(@list.List([]))
  let t2833 = @meson.meson_tac(@list.List([@real.thm("REAL_ABS_REFL")]))
  let t2930 = @tactics.assume_tac(@tactics_refine.prove(@term_syntax.parse_term("real_of_num(0) <= (x : Real) → abs(x) == x"), t2833))
  let t2830 = @term_syntax.parse_term("(i : Num)")
  let t2931 = @tactics_ext2.use_(10L, (x2831 : @kernel.Thm) => @bool.spec(t2830, x2831))
  let t2932 = @tactics.disch_then(fn(x2828 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_4 = x2828
    @tactics.assume_tac(@bool.conjunct2(t_4))
  })
  let t2933 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2934 = @analysis.expand_tac("cube")
  let t2935 = @simp.asm_rewrite_tac(@list.List([]))
  let t2824 = @term_syntax.parse_term("(x : (Num) -> Real)((i : Num))")
  let t2936 = @tactics_ext2.use_(11L, (x2825 : @kernel.Thm) => @bool.spec(t2824, x2825))
  let t2937 = @tactics.disch_then(fn(x2822 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_3 = x2822
    @simp.rewrite_tac(@list.List([t_3]))
  })
  let t2938 = @tactics.disch_then(fn(x2820 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x2820
    @tactics.mp_tac(@simp.rewrite_rule(@list.List([@equal.gsym(@real.thm("REAL_ABS_REFL"))]))(t_2))
  })
  let t2939 = @tactics.then_tac((x2819 : @tactics.Goal) => @tactics_ext2.und(4L, x2819), @calc_rat.real_arith_tac)
  let t2940 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("REAL_MUL_NN")]))
  let t2941 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) <= real_of_num((cs : (Real) -> Num)((x : (Num) -> Real)((i : Num)))) * (s : Real)"))
  let t2942 = @simp.rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t2943 = @simp.rewrite_tac(@list.List([@real.thm("REAL_ABS_MUL")]))
  let t2944 = @tactics.exists_tac(@term_syntax.parse_term("(cs : (Real) -> Num)((x : (Num) -> Real)((i : Num)))"))
  let t2945 = @analysis.expand_tac("cx")
  let t2946 = @simp.asm_rewrite_tac(@list.List([]))
  let t2947 = @tactics_ext2.use_(14L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t2948 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2949 = @analysis.expand_tac("cent")
  let t2950 = @simp.abbrev_tac(@term_syntax.parse_term("(q : Real) == real_of_num((a : Num)) * (s : Real)"))
  let t2951 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("REAL_MUL_NN")]))
  let t2952 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) <= real_of_num((a : Num)) * (s : Real)"))
  let t2953 = @simp.abbrev_tac(@term_syntax.parse_term("(a : Num) == (cs : (Real) -> Num)(real_of_num(0))"))
  let t2814 = @term_syntax.parse_term("real_of_num(0)")
  let t2954 = @tactics_ext2.use_(11L, (x2815 : @kernel.Thm) => @bool.spec(t2814, x2815))
  let t2955 = @tactics.disch_then(fn(x2812 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x2812
    @simp.rewrite_tac(@list.List([t_1]))
  })
  let t2956 = @simp.asm_rewrite_tac(@list.List([]))
  let t2957 = @tactics.disch_then(fn(x2810 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x2810
    @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(m : Num)"), t))
  })
  let t2958 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid")]))
  let t2959 = @analysis.expand_tac("cx")
  let t2960 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("euclid")]))
  let t2961 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((cx : (Num) -> Real), euclid_euclid((n : Num)))"))
  let t2962 = @meson.meson_tac(@list.List([]))
  let t2963 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2964 = @analysis.expand_tac("cube")
  let t2965 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("euclid_euclid((n : Num), (x : (Num) -> Real))"))
  let t2966 = @simp.asm_rewrite_tac(@list.List([]))
  let t2967 = @tactics.exists_tac(@term_syntax.parse_term("euclid_open_ball(((cube : ((Num) -> Real) -> Bool), euclid_d_euclid), (cx : (Num) -> Real), (eps : Real))"))
  let t2968 = @tactics.exists_tac(@term_syntax.parse_term("(cx : (Num) -> Real)"))
  let t2969 = @simp.abbrev_tac(@term_syntax.parse_term("(cx : (Num) -> Real) == ((i : Num) => if real_of_num(0) <= (x : (Num) -> Real)(i) { real_of_num((cs : (Real) -> Num)(x(i))) * (s : Real) } else { -(real_of_num(cs(-x(i))) * s) })"))
  let t2970 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x'"))
  let t2971 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t2806 = @term_syntax.parse_term("(cs : (Real) -> Num)")
  let t2972 = @tactics.then_tac((x2805 : @tactics.Goal) => @tactics_ext2.und(11L, x2805), @tactics.disch_then((x2807 : @kernel.Thm) => @tactics.x_choose_tac(t2806, x2807)))
  let t2803 = @tactics_ext2.quant_left_conv("n")
  let t2973 = @tactics_ext2.use_(11L, (x2804 : @kernel.Thm) => @equal.conv_rule(t2803, x2804))
  let t2801 = @tactics_ext2.quant_left_conv("n")
  let t2974 = @tactics_ext2.use_(11L, (x2802 : @kernel.Thm) => @equal.conv_rule(t2801, x2802))
  let t2975 = @tactics.then_tac(@tactics.then_tac((x2800 : @tactics.Goal) => @tactics_ext2.und(11L, x2800), @simp.asm_rewrite_tac(@list.List([]))), @tactics.disch_tac)
  let t2798 = @term_syntax.parse_term("(s : Real)")
  let t2976 = @tactics_ext2.use_(11L, (x2799 : @kernel.Thm) => @bool.spec(t2798, x2799))
  let t2977 = @tactics.assume_tac(@analysis.thm("REAL_ARCH_LEAST"))
  let t2978 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2979 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t2980 = @meson.meson_tac(@list.List([]))
  let t2981 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2982 = @analysis.expand_tac("cube")
  let t2983 = @analysis.expand_tac("cent")
  let t2984 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t2985 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("SUBSET((cent : ((Num) -> Real) -> Bool), (cube : ((Num) -> Real) -> Bool))"))
  let t2986 = @meson.asm_meson_tac(@list.List([]))
  let t2987 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t2988 = @meson.asm_meson_tac(@list.List([@sets.thm("FINITE_IMAGE")]))
  let t2989 = @tactics.exists_tac(@term_syntax.parse_term("IMAGE((c : (Num) -> Real) => euclid_open_ball(((cube : ((Num) -> Real) -> Bool), euclid_d_euclid), c, (eps : Real)), (cent : ((Num) -> Real) -> Bool))"))
  let t2990 = @simp.abbrev_tac(@term_syntax.parse_term("(cube : ((Num) -> Real) -> Bool) == {(x : (Num) -> Real) | euclid_euclid((n : Num), x) && (∀ i : Num, abs(x(i)) <= real_of_num((N : Num)))}"))
  let t2991 = @simp.asm_simp_tac(@list.List([thm_store.get("FINITE_scaled_lattice")]))
  let t2992 = @analysis.expand_tac("cent")
  let t2993 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("FINITE((cent : ((Num) -> Real) -> Bool))"))
  let t2994 = @simp.asm_simp_tac(@list.List([@real.thm("REAL_LT_DIV")]))
  let t2995 = @analysis.expand_tac("s")
  let t2996 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < (s : Real)"))
  let t2997 = @simp.abbrev_tac(@term_syntax.parse_term("(s : Real) == (eps : Real) / (real_of_num((n : Num)) + real_of_num(1))"))
  let t2998 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < real_of_num((n : Num)) + real_of_num(1)"))
  let t2999 = @simp.abbrev_tac(@term_syntax.parse_term("(cent : ((Num) -> Real) -> Bool) == {(x : (Num) -> Real) | euclid_euclid((n : Num), x) && (∀ i : Num, (∃ j : Num, abs(x(i)) == (eps : Real) / (real_of_num(n) + real_of_num(1)) * real_of_num(j)) && abs(x(i)) <= real_of_num((N : Num)))}"))
  let t3000 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("B"))
  let t3001 = @list.List([@tactics_ext.rep_gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("totally_bounded")])), @tactics.gen_tac, t3000, @tactics.disch_tac, t2999, t2998, @tactics_ext2.reduce_tac, @int.arith_tac, @tactics.disch_tac, t2997, t2996, t2995, t2994, @tactics.disch_tac, t2993, t2992, t2991, @tactics.disch_tac, t2990, t2989, @tactics_ext2.subconj_tac, t2988, @tactics.disch_tac, @tactics_ext2.subconj_tac, @tactics.gen_tac, t2987, t2986, @tactics.disch_tac, @tactics.all_tac, t2985, t2984, t2983, t2982, t2981, t2980, @tactics.disch_tac, t2979, @tactics.gen_tac, @tactics.eq_tac, @tactics.disch_tac, t2978, t2977, t2976, t2975, t2974, t2973, t2972, @tactics_ext2.name_conflict_tac, t2971, t2970, t2969, t2968, t2967, t2966, @tactics.all_tac, t2965, (x2808 : @tactics.Goal) => @tactics_ext2.und(10L, x2808), t2964, t2963, t2962, @tactics.disch_tac, t2961, t2960, @tactics_ext.disch_all_tac, t2959, (x2809 : @tactics.Goal) => @tactics_ext2.und(13L, x2809), t2958, t2957, t2956, t2955, @tactics_ext2.reduce_tac, t2954, (x2816 : @tactics.Goal) => @tactics_ext2.und(11L, x2816), @tactics_ext2.reduce_tac, t2953, t2952, t2951, @tactics.disj1_tac, @tactics_ext2.reduce_tac, (x2817 : @tactics.Goal) => @tactics_ext2.und(4L, x2817), @calc_rat.real_arith_tac, t2950, @calc_rat.real_arith_tac, @tactics.disch_tac, @tactics.all_tac, @tactics_ext2.subconj_tac, t2949, t2948, t2947, t2946, @tactics.gen_tac, t2945, @tactics.beta_tac, @class.cond_cases_tac, @tactics_ext2.subconj_tac, t2944, t2943, @tactics_ext2.reduce_tac, t2942, @tactics.ap_thm_tac, @tactics.ap_term_tac, (x2818 : @tactics.Goal) => @tactics_ext2.und(4L, x2818), @calc_rat.real_arith_tac, @tactics.disch_tac, @tactics.all_tac, t2941, t2940, @tactics.disj1_tac, @tactics_ext2.reduce_tac, t2939, t2938, t2937, t2936, (x2826 : @tactics.Goal) => @tactics_ext2.und(11L, x2826), t2935, (x2827 : @tactics.Goal) => @tactics_ext2.und(10L, x2827), t2934, t2933, t2932, t2931, (x2832 : @tactics.Goal) => @tactics_ext2.und(10L, x2832), t2930, t2929, t2928, @tactics.all_tac, t2927, @tactics_ext2.subconj_tac, t2926, t2925, @tactics_ext2.reduce_tac, t2924, t2923, t2922, t2921, @tactics.disch_tac, t2920, (x2837 : @tactics.Goal) => @tactics_ext2.und(11L, x2837), t2919, t2918, (x2838 : @tactics.Goal) => @tactics_ext2.und(10L, x2838), t2917, t2916, t2915, t2914, (x2843 : @tactics.Goal) => @tactics_ext2.und(10L, x2843), t2913, t2912, @tactics_ext2.reduce_tac, t2911, t2910, t2909, t2908, @tactics.all_tac, @tactics.disch_tac, t2907, t2906, @tactics.conj_tac, (x2845 : @tactics.Goal) => @tactics_ext2.und(15L, x2845), (x2846 : @tactics.Goal) => @tactics_ext2.und(9L, x2846), t2905, t2904, t2903, t2902, t2901, t2900, @tactics.gen_tac, t2899, @tactics.beta_tac, t2898, t2897, @tactics_ext.disch_all_tac, t2896, t2895, t2894, t2893, @tactics.all_tac, t2892, t2891, @tactics.disch_tac, @class.cond_cases_tac, t2890, t2889, t2888, t2887, @tactics.all_tac, t2886, t2885, t2884, t2883, t2882, t2881, t2880, t2879, (x2856 : @tactics.Goal) => @tactics_ext2.und(16L, x2856), t2878, @tactics_ext2.reduce_tac, t2877, @tactics_ext2.reduce_tac, @int.arith_tac, t2876, @tactics.all_tac, t2875, @tactics_ext2.reduce_tac, @tactics.disch_tac, @tactics.conj_tac, @int.arith_tac, @tactics_ext2.square_tac, @tactics_ext2.subconj_tac, t2874, @tactics_ext2.reduce_tac, @tactics.disch_tac, @tactics_ext2.subconj_tac, @tactics_ext2.reduce_tac, @tactics.disch_tac, t2873, @tactics_ext2.reduce_tac, t2872, @tactics.disch_tac, t2871, @tactics_ext2.reduce_tac, t2870, @tactics_ext2.reduce_tac, t2869, @int.arith_tac, @tactics.all_tac, t2868, t2867, t2866, t2865, t2864, (x2858 : @tactics.Goal) => @tactics_ext2.und(10L, x2858), t2863, t2862, t2861, t2860, t2859])
  thm_store.set("totally_bounded_cube", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ N : Num, euclid_totally_bounded(({(x : (Num) -> Real) | euclid_euclid(n, x) && (∀ i : Num, abs(x(i)) <= real_of_num(N))}, euclid_d_euclid))"), t3001))
}

///|
/// center_FINITE
fn step_203() -> Unit raise {
  let t3025 = @meson.meson_tac(@list.List([@sets.thm("IN"), @sets.thm("EMPTY")]))
  let t3026 = @simp.abbrev_tac(@term_syntax.parse_term("(E : (A) -> Bool) == euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (a : A), (eps : Real))"))
  let t3027 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("open_ball_nonempty")))
  let t3028 = @tactics_ext2.join(0L, 2L)
  let t3029 = @tactics_ext2.join(2L, 7L)
  let t3030 = @simp.abbrev_tac(@term_syntax.parse_term("(a : A) == (x : ((A) -> Bool) -> A)((b : (A) -> Bool))"))
  let t3031 = @simp.asm_rewrite_tac(@list.List([]))
  let t3032 = @simp.asm_rewrite_tac(@list.List([]))
  let t3033 = @tactics_ext2.kill(1L)
  let t3034 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t3035 = @tactics_ext2.rewr(1L)
  let t3021 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t3036 = @tactics_ext2.use_(4L, (x3022 : @kernel.Thm) => @bool.spec(t3021, x3022))
  let t3037 = @tactics_ext2.kill(9L)
  let t3038 = @simp.asm_rewrite_tac(@list.List([]))
  let t3039 = @tactics_ext2.kill(1L)
  let t3040 = @tactics_ext2.and_(8L)
  let t3041 = @tactics_ext2.cho(8L)
  let t3042 = @tactics.disch_then(@tactics.choose_tac)
  let t3043 = @meson.meson_tac(@list.List([thm_store.get("open_ball_empty"), @sets.thm("IN")]))
  let t3044 = @simp.asm_rewrite_tac(@list.List([]))
  let t3045 = @simp.asm_rewrite_tac(@list.List([]))
  let t3046 = @tactics_ext2.kill(1L)
  let t3047 = @simp.abbrev_tac(@term_syntax.parse_term("(a : A) == (x : ((A) -> Bool) -> A)((x' : (A) -> Bool))"))
  let t3048 = @tactics_ext.h_match_mp((x3017 : @tactics.Goal) => @tactics_ext.hyp("4", x3017))((x3018 : @tactics.Goal) => @tactics_ext.hyp("7", x3018))
  let t3049 = @tactics_ext2.use_(7L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t3050 = @simp.rewrite_tac(@list.List([]))
  let t3051 = @tactics.exists_tac(@term_syntax.parse_term("(x : ((A) -> Bool) -> A)((x' : (A) -> Bool))"))
  let t3052 = @tactics.exists_tac(@term_syntax.parse_term("(x' : (A) -> Bool)"))
  let t3053 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("b"))
  let t3054 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("b"))
  let t3055 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("b"))
  let t3015 = @term_syntax.parse_term("(x' : (A) -> Bool)")
  let t3056 = @tactics_ext2.use_(4L, (x3016 : @kernel.Thm) => @bool.spec(t3015, x3016))
  let t3057 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3058 = @analysis.expand_tac("C'")
  let t3059 = @simp.rewrite_tac(@list.List([@sets.thm("DELETE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IMAGE")]))
  let t3060 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t3061 = @simp.gen_rewrite_tac(fn(x3012 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3013 = @equal.land_conv(x3012)
    fn(x3014 : @kernel.Term) -> @kernel.Thm raise {
      s3013(x3014)
    }
  }, @list.List([@misc_defs_and_lemmas.thm("UNIONS_DELETE")]))
  let t3062 = @tactics.asm_tac((x3011 : @list.List[@kernel.Thm]) => @simp.gen_rewrite_tac(fn(x3008 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    let s3009 = @equal.land_conv(x3008)
    fn(x3010 : @kernel.Term) -> @kernel.Thm raise {
      s3009(x3010)
    }
  }, x3011))(@list.List([]))
  let t3063 = @meson.asm_meson_tac(@list.List([@sets.thm("FINITE_SUBSET")]))
  let t3064 = @meson.asm_meson_tac(@list.List([@sets.thm("FINITE_IMAGE")]))
  let t3065 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("FINITE(IMAGE((x : ((A) -> Bool) -> A), (B : ((A) -> Bool) -> Bool)))"))
  let t3066 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t3067 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3068 = @analysis.expand_tac("C'")
  let t3069 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("SUBSET((C' : (A) -> Bool), IMAGE((x : ((A) -> Bool) -> A), (B : ((A) -> Bool) -> Bool)))"))
  let t3070 = @meson.meson_tac(@list.List([]))
  let t3071 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t3072 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3073 = @analysis.expand_tac("C'")
  let t3074 = @tactics.exists_tac(@term_syntax.parse_term("(C' : (A) -> Bool)"))
  let t3075 = @simp.abbrev_tac(@term_syntax.parse_term("(C' : (A) -> Bool) == {(z : A) | (X : (A) -> Bool)(z) && (∃ b : (A) -> Bool, (B : ((A) -> Bool) -> Bool)(b) && z == (x : ((A) -> Bool) -> A)(b))}"))
  let t3076 = @tactics_ext2.cho(4L)
  let t3006 = @tactics_ext2.quant_left_conv("x")
  let t3077 = @tactics_ext2.use_(4L, (x3007 : @kernel.Thm) => @equal.conv_rule(t3006, x3007))
  let t3004 = @tactics_ext2.quant_left_conv("x")
  let t3078 = @tactics_ext2.use_(4L, (x3005 : @kernel.Thm) => @equal.conv_rule(t3004, x3005))
  let t3079 = @tactics_ext2.and_(1L)
  let t3080 = @tactics_ext2.and_(1L)
  let t3081 = @tactics_ext2.rewr(1L)
  let t3082 = @tactics_ext2.cho(1L)
  let t3002 = @term_syntax.parse_term("(eps : Real)")
  let t3083 = @tactics_ext2.use_(1L, (x3003 : @kernel.Thm) => @bool.spec(t3002, x3003))
  let t3084 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("totally_bounded")])), @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t3083, t3082, t3081, t3080, t3079, t3078, t3077, t3076, t3075, t3074, @tactics_ext2.subconj_tac, t3073, t3072, t3071, t3070, @tactics.disch_tac, @tactics.conj_tac, t3069, t3068, t3067, @tactics_ext2.name_conflict_tac, t3066, @tactics.disch_tac, t3065, t3064, t3063, @tactics.all_tac, t3062, t3061, @tactics.ap_term_tac, t3060, @tactics.gen_tac, t3059, t3058, t3057, @tactics_ext2.name_conflict_tac, @tactics.eq_tac, @tactics_ext.disch_all_tac, t3056, t3055, t3054, t3053, t3052, t3051, t3050, t3049, t3048, @tactics.all_tac, t3047, t3046, t3045, (x3019 : @tactics.Goal) => @tactics_ext2.und(8L, x3019), t3044, t3043, @tactics.all_tac, t3042, (x3020 : @tactics.Goal) => @tactics_ext2.und(7L, x3020), @tactics_ext.disch_all_tac, t3041, t3040, @tactics.conj_tac, t3039, t3038, t3037, t3036, t3035, t3034, t3033, t3032, (x3023 : @tactics.Goal) => @tactics_ext2.und(7L, x3023), t3031, t3030, @tactics.disch_tac, t3029, t3028, t3027, (x3024 : @tactics.Goal) => @tactics_ext2.und(0L, x3024), t3026, t3025])
  thm_store.set("center_FINITE", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) → (∀ eps : Real, real_of_num(0) < eps → (∃ C : (A) -> Bool, SUBSET(C, X) && FINITE(C) && X == UNIONS(IMAGE((x : A) => euclid_open_ball((X, d), x, eps), C))))"), t3084))
}

///|
/// open_ball_dist
fn step_204() -> Unit raise {
  let t3085 = @simp.asm_rewrite_tac(@list.List([]))
  let t3086 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), @tactics_ext.disch_all_tac, t3085])
  thm_store.set("open_ball_dist", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ x : A, ∀ y : A, ∀ r : Real, euclid_open_ball((X, d), x, r, y) → d(x, y) < r"), t3086))
}

///|
/// totally_bounded_bounded
fn step_205() -> Unit raise {
  let t3112 = @tactics.then_tac((x3108 : @tactics.Goal) => @tactics_ext2.und(2L, x3108), @tactics_ext.disch_all_tac)
  let t3113 = @tactics_ext2.rewr(2L)
  let t3114 = @sets.set_tac(@list.List([@sets.thm("IN"), @sets.thm("SUBSET")]))
  let t3115 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(X : (A) -> Bool)((x' : A))"))
  let t3116 = @tactics_ext2.rewr(2L)
  let t3117 = @tactics_ext2.kill(4L)
  let t3102 = @term_syntax.parse_term("(x : A)")
  let t3103 = @term_syntax.parse_term("(x' : A)")
  let t3104 = @list.List([@term_syntax.parse_term("CHOICE((X : (A) -> Bool))"), t3103, t3102])
  let t3118 = @tactics_ext2.use_(2L, (x3105 : @kernel.Thm) => @bool.specl(t3104, x3105))
  let t3119 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("metric_space")])))
  let t3120 = @tactics_ext.h_match_mp((x3100 : @tactics.Goal) => @tactics_ext.hyp("6", x3100))((x3101 : @tactics.Goal) => @tactics_ext.hyp("11", x3101))
  let t3121 = @meson.asm_meson_tac(@list.List([]))
  let t3122 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t3123 = @analysis.expand_tac("dset")
  let t3124 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("IN((d : (A, A) -> Real)(CHOICE((X : (A) -> Bool)), (x' : A)), (dset : (Real) -> Bool))"))
  let t3125 = @tactics_ext2.and_(9L)
  let t3126 = @tactics_ext2.use_(8L, @drule.match_mp(thm_store.get("open_ball_dist")))
  let t3127 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t3128 = @tactics_ext2.rewr(8L)
  let t3129 = @tactics_ext2.cho(9L)
  let t3130 = @tactics_ext2.use_(9L, (x3099 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.name_conflict_conv, x3099))
  let t3131 = @tactics_ext2.and_(8L)
  let t3132 = @tactics_ext2.cho(8L)
  let t3133 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t3134 = @tactics.disch_then(fn(x3095 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x3095
    let t3098 = @tactics.assume_tac(t_1)
    let t3097 = @simp.asm_rewrite_tac(@list.List([]))
    @tactics.then_tac(@tactics.then_tac(@tactics.mp_tac(t_1), t3097), t3098)
  })
  let t3135 = @tactics_ext2.use_(4L, fn(x3093 : @kernel.Thm) -> @kernel.Thm raise {
    let t = x3093
    @equal.ap_thm(t, @term_syntax.parse_term("(x : A)"))
  })
  let t3136 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t3137 = @simp.asm_rewrite_tac(@list.List([]))
  let t3138 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t3139 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3140 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t3141 = @tactics.exists_tac(@term_syntax.parse_term("(a : Real) + real_of_num(1)"))
  let t3142 = @tactics_ext2.cho(6L)
  let t3143 = @tactics_ext2.use_(6L, @drule.match_mp(@misc_defs_and_lemmas.thm("real_FINITE")))
  let t3144 = @simp.asm_rewrite_tac(@list.List([]))
  let t3145 = @tactics.match_mp_tac(@sets.thm("FINITE_IMAGE"))
  let t3146 = @analysis.expand_tac("dset")
  let t3147 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("FINITE((dset : (Real) -> Bool))"))
  let t3148 = @simp.abbrev_tac(@term_syntax.parse_term("(dset : (Real) -> Bool) == IMAGE((c : A) => (d : (A, A) -> Real)(CHOICE((X : (A) -> Bool)), c), (C : (A) -> Bool))"))
  let t3149 = @tactics.then_tac((x3090 : @tactics.Goal) => @tactics_ext2.und(0L, x3090), @tactics_ext.disch_all_tac)
  let t3150 = @tactics_ext2.use_(1L, @drule.match_mp(@sets.thm("CHOICE_DEF")))
  let t3151 = @simp.asm_rewrite_tac(@list.List([@sets.thm("EMPTY_SUBSET")]))
  let t3152 = @class.asm_cases_tac(@term_syntax.parse_term("(X : (A) -> Bool) == {}"))
  let t3153 = @tactics.exists_tac(@term_syntax.parse_term("CHOICE((X : (A) -> Bool))"))
  let t3154 = @tactics_ext2.cho(0L)
  let t3155 = @tactics_ext2.use_(0L, (x3089 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.reduce_conv, x3089))
  let t3087 = @term_syntax.parse_term("real_of_num(1)")
  let t3156 = @tactics_ext2.use_(0L, (x3088 : @kernel.Thm) => @bool.spec(t3087, x3088))
  let t3157 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("center_FINITE")))
  let t3158 = @tactics_ext2.join(0L, 1L)
  let t3159 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.copy(0L), t3158, t3157, t3156, t3155, t3154, t3153, t3152, t3151, t3150, t3149, t3148, t3147, t3146, t3145, t3144, @tactics.disch_tac, t3143, t3142, t3141, t3140, @tactics.gen_tac, t3139, (x3091 : @tactics.Goal) => @tactics_ext2.und(1L, x3091), t3138, @tactics_ext.disch_all_tac, (x3092 : @tactics.Goal) => @tactics_ext2.und(4L, x3092), t3137, @tactics.disch_tac, t3136, t3135, (x3094 : @tactics.Goal) => @tactics_ext2.und(1L, x3094), t3134, @tactics.disch_tac, t3133, t3132, t3131, t3130, t3129, @tactics.all_tac, t3128, t3127, t3126, t3125, t3124, t3123, t3122, t3121, @tactics.disch_tac, t3120, t3119, t3118, t3117, t3116, t3115, (x3106 : @tactics.Goal) => @tactics_ext2.und(9L, x3106), (x3107 : @tactics.Goal) => @tactics_ext2.und(0L, x3107), t3114, @tactics.disch_tac, t3113, t3112, (x3109 : @tactics.Goal) => @tactics_ext2.und(8L, x3109), (x3110 : @tactics.Goal) => @tactics_ext2.und(12L, x3110), (x3111 : @tactics.Goal) => @tactics_ext2.und(15L, x3111), @int.arith_tac])
  thm_store.set("totally_bounded_bounded", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) → (∃ a : A, ∃ r : Real, SUBSET(X, euclid_open_ball((X, d), a, r)))"), t3159))
}

///|
/// subsequence_rec
fn step_206() -> Unit raise {
  let t3189 = @simp.rewrite_tac(@list.List([@float.thm("REAL_INV2"), @real.thm("REAL_POW_1")]))
  let t3190 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t3191 = @simp.rewrite_tac(@list.List([@real.thm("REAL_POW_ADD"), @real.thm("REAL_INV_MUL")]))
  let t3192 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) + 2 == 1 + SUC(n)"))]))
  let t3193 = @simp.rewrite_tac(@list.List([@float.thm("TWOPOW_NEG")]))
  let t3194 = @simp.asm_rewrite_tac(@list.List([]))
  let t3195 = @tactics_ext2.use_(4L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (r : Real) → !(r == real_of_num(0))"))))
  let t3196 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_EQ_LMUL")]))
  let t3197 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t3198 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(2) * (r : Real) == r * real_of_num(2)"))]))
  let t3199 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_MUL_ASSOC")]))
  let t3200 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) == (c : Real) → (a : Real) < b → a < c")))
  let t3201 = @tactics_ext2.use_(5L, @drule.match_mp(thm_store.get("BALL_DIST")))
  let t3202 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t3203 = @tactics_ext.h_rewrite_rule(@list.List([(x3186 : @tactics.Goal) => @tactics_ext.hyp("2", x3186)]), (x3187 : @tactics.Goal) => @tactics_ext.hyp("0", x3187))
  let t3204 = @tactics_ext2.join(0L, 5L)
  let t3205 = @tactics_ext2.join(22L, 24L)
  let t3206 = @tactics_ext2.cho(2L)
  let t3207 = @tactics_ext.h_rewrite_rule(@list.List([(x3184 : @tactics.Goal) => @tactics_ext.hyp("14", x3184)]), (x3185 : @tactics.Goal) => @tactics_ext.hyp("1", x3185))
  let t3182 = @term_syntax.parse_term("(b : (A) -> Bool)")
  let t3208 = @tactics_ext2.use_(9L, (x3183 : @kernel.Thm) => @bool.spec(t3182, x3183))
  let t3209 = @meson.meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t3210 = @tactics.then_tac(@tactics.then_tac((x3179 : @tactics.Goal) => @tactics_ext2.und(21L, x3179), (x3180 : @tactics.Goal) => @tactics_ext2.und(23L, x3180)), (x3181 : @tactics.Goal) => @tactics_ext2.und(3L, x3181))
  let t3211 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(X : (A) -> Bool)((x : A)) && X((y : A))"))
  let t3178 = @tactics_ext2.kill(12L)
  let t3177 = @tactics_ext2.kill(13L)
  let t3176 = @tactics_ext2.kill(1L)
  let t3175 = @tactics_ext2.kill(2L)
  let t3212 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics_ext2.kill(5L), t3175), t3176), t3177), t3178)
  let t3213 = @simp.asm_rewrite_tac(@list.List([]))
  let t3214 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3215 = @analysis.expand_tac("J")
  let t3216 = @simp.abbrev_tac(@term_syntax.parse_term("(s' : Num) == CHOICE((J : (Num) -> Bool))"))
  let t3217 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_RULES")]))
  let t3218 = @tactics_ext.h_rewrite_rule(@list.List([(x3172 : @tactics.Goal) => @tactics_ext.hyp("17", x3172)]), (x3173 : @tactics.Goal) => @tactics_ext.hyp("15", x3173))
  let t3219 = @tactics_ext2.use_(17L, @simp.rewrite_rule(@list.List([])))
  let t3220 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("CHOICE_DEF")))
  let t3221 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(J : (Num) -> Bool)(CHOICE(J))"))
  let t3222 = @tactics.exists_tac(@term_syntax.parse_term("CHOICE((J : (Num) -> Bool))"))
  let t3223 = @simp.abbrev_tac(@term_syntax.parse_term("(J : (Num) -> Bool) == INTER({(i : Num) | INTER((C : (A) -> Bool), (b : (A) -> Bool), (f : (Num) -> A)(i))}, {(i : Num) | (s : Num) < i})"))
  let t3224 = @simp.asm_rewrite_tac(@list.List([]))
  let t3225 = @tactics_ext2.use_(15L, @drule.match_mp(@misc_defs_and_lemmas.thm("num_above_finite")))
  let t3226 = @tactics_ext2.use_(15L, @simp.rewrite_rule(@list.List([])))
  let t3227 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("!FINITE(INTER({(i : Num) | INTER((C : (A) -> Bool), (b : (A) -> Bool), (f : (Num) -> A)(i))}, {(i : Num) | (s : Num) < i}))"))
  let t3228 = @simp.asm_rewrite_tac(@list.List([]))
  let t3229 = @tactics_ext2.and_(12L)
  let t3230 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_SUBSET")]))
  let t3231 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("s'"))
  let t3232 = @tactics.exists_tac(@term_syntax.parse_term("INTER((C : (A) -> Bool), (b : (A) -> Bool))"))
  let t3233 = @tactics.disch_then(@tactics.choose_tac)
  let t3234 = @simp.asm_rewrite_tac(@list.List([]))
  let t3235 = @tactics_ext.h_rewrite_rule(@list.List([(x3169 : @tactics.Goal) => @tactics_ext.hyp("10", x3169)]), (x3170 : @tactics.Goal) => @tactics_ext.hyp("3", x3170))
  let t3236 = @simp.asm_simp_tac(@list.List([@sets.thm("UNIV")]))
  let t3165 = @term_syntax.parse_term("(C : (A) -> Bool)")
  let t3166 = @term_syntax.parse_term("(B : ((A) -> Bool) -> Bool)")
  let t3167 = @term_syntax.parse_term("(f : (Num) -> A)")
  let t3237 = @tactics.assume_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("(UNIV : (Num) -> Bool)"), t3167, t3166, t3165]), @misc_defs_and_lemmas.thm("INFINITE_PIGEONHOLE")))
  let t3238 = @tactics.then_tac((x3164 : @tactics.Goal) => @tactics_ext2.und(1L, x3164), @tactics_ext.disch_all_tac)
  let t3239 = @tactics_ext2.rewr(1L)
  let t3240 = @tactics_ext2.use_(8L, @drule.match_mp(@real.thm("REAL_LT_MUL")))
  let t3241 = @tactics_ext2.join(9L, 8L)
  let t3242 = @tactics_ext2.copy(4L)
  let t3162 = @term_syntax.parse_term("-int_of_num((n : Num) + 2)")
  let t3243 = @tactics_ext2.use_(8L, (x3163 : @kernel.Thm) => @bool.spec(t3162, x3163))
  let t3244 = @tactics.assume_tac(thm_store.get("twopow_pos"))
  let t3245 = @tactics_ext2.cho(1L)
  let t3160 = @term_syntax.parse_term("(r : Real) * twopow(-int_of_num((n : Num) + 2))")
  let t3246 = @tactics_ext2.use_(1L, (x3161 : @kernel.Thm) => @bool.spec(t3160, x3161))
  let t3247 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([thm_store.get("totally_bounded")]))), t3246, t3245, t3244, t3243, @tactics.all_tac, t3242, t3241, t3240, t3239, t3238, @tactics.all_tac, t3237, (x3168 : @tactics.Goal) => @tactics_ext2.und(11L, x3168), t3236, t3235, t3234, t3233, t3232, t3231, @tactics_ext2.subconj_tac, t3230, @tactics.disch_tac, t3229, t3228, t3227, @tactics_ext2.proof_by_contr_tac, t3226, t3225, (x3171 : @tactics.Goal) => @tactics_ext2.und(12L, x3171), t3224, @tactics.disch_tac, t3223, t3222, t3221, t3220, @tactics_ext2.proof_by_contr_tac, t3219, t3218, (x3174 : @tactics.Goal) => @tactics_ext2.und(18L, x3174), t3217, @tactics.all_tac, t3216, t3215, t3214, @tactics_ext.disch_all_tac, t3213, @tactics_ext.disch_all_tac, t3212, t3211, t3210, t3209, t3208, t3207, t3206, @tactics.all_tac, t3205, t3204, t3203, t3202, t3201, @tactics_ext.disch_all_tac, (x3188 : @tactics.Goal) => @tactics_ext2.und(5L, x3188), t3200, @tactics.all_tac, t3199, t3198, t3197, t3196, t3195, t3194, t3193, t3192, t3191, t3190, t3189, @tactics_ext2.reduce_tac])
  thm_store.set("subsequence_rec", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ f : (Num) -> A, ∀ C : (A) -> Bool, ∀ s : Num, ∀ n : Num, ∀ r : Real, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) && euclid_sequence(X, f) && SUBSET(C, X) && real_of_num(0) < r && !FINITE({(j : Num) | C(f(j))}) && C(f(s)) && (∀ x : A, ∀ y : A, C(x) && C(y) → d(x, y) < r * twopow(-int_of_num(n))) → (∃ C' : (A) -> Bool, ∃ s' : Num, SUBSET(C', C) && s < s' && !FINITE({(j : Num) | C'(f(j))}) && C'(f(s')) && (∀ x : A, ∀ y : A, C'(x) && C'(y) → d(x, y) < r * twopow(-int_of_num(SUC(n)))))"), t3247))
}

///|
/// sequence_subseq
fn step_207() -> Unit raise {
  let t3248 = @meson.meson_tac(@list.List([]))
  let t3249 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t3250 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("sequence"), @sets.thm("IMAGE"), @sets.thm("IN_UNIV"), @sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @trivia.thm("o_DEF")])), t3249, t3248])
  thm_store.set("sequence_subseq", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ f : (Num) -> A, ∀ ss : (Num) -> Num, euclid_sequence(X, f) → euclid_sequence(X, o(f, ss))"), t3250))
}

///|
/// cauchy_subseq
fn step_208() -> Unit raise {
  let t3320 = @meson.meson_tac(@list.List([@sets.thm("IN"), @sets.thm("SUBSET")]))
  let t3321 = @simp.asm_rewrite_tac(@list.List([]))
  let t3322 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3323 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(c : Real) < (a : Real) → a < (b : Real) → c < b")))
  let t3311 = @term_syntax.parse_term("(j : Num)")
  let t3312 = @list.List([@term_syntax.parse_term("(n : Num)"), t3311])
  let t3324 = @tactics_ext2.use_(6L, (x3313 : @kernel.Thm) => @bool.specl(t3312, x3313))
  let t3308 = @term_syntax.parse_term("(i : Num)")
  let t3309 = @list.List([@term_syntax.parse_term("(n : Num)"), t3308])
  let t3325 = @tactics_ext2.use_(8L, (x3310 : @kernel.Thm) => @bool.specl(t3309, x3310))
  let t3326 = @tactics_ext2.copy(8L)
  let t3327 = @tactics_ext2.kill(28L)
  let t3328 = @tactics_ext2.kill(6L)
  let t3329 = @tactics_ext2.kill(9L)
  let t3330 = @tactics_ext2.kill(16L)
  let t3331 = @tactics_ext2.kill(21L)
  let t3332 = @tactics_ext2.kill(25L)
  let t3333 = @tactics_ext2.kill(23L)
  let t3334 = @tactics_ext2.kill(27L)
  let t3302 = @term_syntax.parse_term("(f : (_) -> _)((sn : (_) -> _)((j : _)))")
  let t3306 = @list.List([@term_syntax.parse_term("(f : (_) -> _)((sn : (_) -> _)((i : _)))"), t3302])
  let t3335 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t3336 = @simp.abbrev_tac(@term_syntax.parse_term("(e2 : Real) == (R : Real) * twopow(-int_of_num((n : Num)))"))
  let t3337 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t3338 = @analysis.expand_tac("cond")
  let t3339 = @tactics_ext2.and_(20L)
  let t3299 = @term_syntax.parse_term("(j : Num)")
  let t3340 = @tactics_ext2.use_(20L, (x3300 : @kernel.Thm) => @bool.spec(t3299, x3300))
  let t3341 = @tactics_ext2.copy(20L)
  let t3342 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t3343 = @analysis.expand_tac("cond")
  let t3344 = @tactics_ext2.and_(15L)
  let t3296 = @term_syntax.parse_term("(i : Num)")
  let t3345 = @tactics_ext2.use_(15L, (x3297 : @kernel.Thm) => @bool.spec(t3296, x3297))
  let t3346 = @tactics_ext2.copy(15L)
  let t3347 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t3348 = @analysis.expand_tac("cond")
  let t3349 = @tactics_ext2.and_(3L)
  let t3293 = @term_syntax.parse_term("(n : Num)")
  let t3350 = @tactics_ext2.use_(3L, (x3294 : @kernel.Thm) => @bool.spec(t3293, x3294))
  let t3351 = @tactics_ext2.copy(3L)
  let t3352 = @tactics_ext2.rewr(11L)
  let t3353 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t3354 = @tactics_ext2.cho(11L)
  let t3290 = @term_syntax.parse_term("(eps : Real)")
  let t3291 = @list.List([@term_syntax.parse_term("(R : Real)"), t3290])
  let t3355 = @tactics_ext2.use_(11L, (x3292 : @kernel.Thm) => @bool.specl(t3291, x3292))
  let t3356 = @meson.meson_tac(@list.List([@analysis.thm("POW_2_LT"), @realarith.thm("REAL_LET_TRANS")]))
  let t3357 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t3358 = @tactics_ext2.cho(14L)
  let t3359 = @tactics.assume_tac(@bool.spec(@term_syntax.parse_term("(R' : Real) / (e : Real)"), @analysis.thm("REAL_ARCH_SIMPLE")))
  let t3360 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("n"))
  let t3361 = @simp.asm_simp_tac(@list.List([@equal.gsym(@real.thm("REAL_LT_LDIV_EQ"))]))
  let t3362 = @simp.asm_simp_tac(@list.List([@misc_defs_and_lemmas.thm("REAL_INV_LT")]))
  let t3363 = @simp.once_rewrite_tac(@list.List([@real.thm("REAL_MUL_AC")]))
  let t3288 = @tactics.then_tac(@tactics_ext2.reduce_tac, @int.arith_tac)
  let t3364 = @tactics.assume_tac(@tactics_refine.prove(@term_syntax.parse_term("∀ n : Num, real_of_num(0) < pow(real_of_num(2), n)"), t3288))
  let t3365 = @simp.rewrite_tac(@list.List([@float.thm("TWOPOW_NEG")]))
  let t3366 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ R : Real, ∀ e : Real, ∃ n : Num, real_of_num(0) < R && real_of_num(0) < e → R * twopow(-int_of_num(n)) < e"))
  let t3367 = @simp.asm_rewrite_tac(@list.List([]))
  let t3368 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("SUBSET_SUC2"))
  let t3286 = @term_syntax.parse_term("∀ i : Num, ∀ j : Num, i <= j → SUBSET((Cn : (Num, _) -> Bool)(j), Cn(i))")
  let t3369 = @simp.asm_simp_tac(@list.List([thm_store.get("sequence_subseq")]))
  let t3370 = @simp.asm_rewrite_tac(@list.List([thm_store.get("cauchy_seq")]))
  let t3371 = @simp.asm_rewrite_tac(@list.List([@analysis.thm("SUBSEQ_SUC")]))
  let t3372 = @tactics_ext2.rewr(13L)
  let t3373 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t3374 = @simp.asm_rewrite_tac(@list.List([]))
  let t3375 = @tactics_ext2.rewr(5L)
  let t3284 = @term_syntax.parse_term("(n : Num)")
  let t3376 = @tactics_ext2.use_(13L, (x3285 : @kernel.Thm) => @bool.spec(t3284, x3285))
  let t3377 = @sets.set_tac(@list.List([@sets.thm("SUBSET")]))
  let t3378 = @simp.asm_rewrite_tac(@list.List([]))
  let t3282 = @term_syntax.parse_term("∀ n : _, SUBSET((Cn : (_, _) -> Bool)(n), (X : (_) -> Bool)) && (cond : (((_) -> Bool, _), _) -> Bool)((Cn(n), (sn : (_) -> _)(n)), n)")
  let t3379 = @tactics_ext2.kill(5L)
  let t3380 = @tactics_ext2.kill(3L)
  let t3381 = @tactics_ext2.kill(7L)
  let t3382 = @tactics_ext2.kill(8L)
  let t3383 = @tactics_ext2.kill(15L)
  let t3384 = @tactics_ext2.kill(16L)
  let t3385 = @tactics_ext2.kill(11L)
  let t3386 = @tactics_ext2.kill(14L)
  let t3387 = @tactics_ext2.kill(12L)
  let t3388 = @tactics_ext.h_rewrite_rule(@list.List([(x3280 : @tactics.Goal) => @tactics_ext.hyp("11", x3280)]), (x3281 : @tactics.Goal) => @tactics_ext.hyp("14", x3281))
  let t3389 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR")]))
  let t3390 = @analysis.expand_tac("Cn")
  let t3391 = @analysis.expand_tac("sn")
  let t3392 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ n : Num, (fn_ : (Num) -> ((A) -> Bool, Num))(n) == ((Cn : (Num, A) -> Bool)(n), (sn : (Num) -> Num)(n))"))
  let t3393 = @tactics_ext2.kill(11L)
  let t3394 = @tactics_ext2.kill(13L)
  let t3395 = @meson.meson_tac(@list.List([@pair.thm("FST"), @pair.thm("SND")]))
  let t3396 = @analysis.expand_tac("Cn")
  let t3397 = @analysis.expand_tac("sn")
  let t3398 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(sn : (Num) -> Num)(0) == 0 && (Cn : (Num, A) -> Bool)(0) == (X : (A) -> Bool)"))
  let t3399 = @simp.abbrev_tac(@term_syntax.parse_term("(Cn : (Num, A) -> Bool) == ((i : Num) => FST((fn_ : (Num) -> ((A) -> Bool, Num))(i)))"))
  let t3400 = @simp.abbrev_tac(@term_syntax.parse_term("(sn : (Num) -> Num) == ((i : Num) => SND((fn_ : (Num) -> ((A) -> Bool, Num))(i)))"))
  let t3401 = @tactics_ext2.use_(14L, @bool.gen_all)
  let t3402 = @tactics_ext.h_rewrite_rule(@list.List([fn(x3277 : @tactics.Goal) -> @kernel.Thm raise {
    @equal.gsym(((x3276 : @tactics.Goal) => @tactics_ext.hyp("12", x3276))(x3277))
  }]), (x3278 : @tactics.Goal) => @tactics_ext.hyp("11", x3278))
  let t3403 = @tactics_ext2.and_(12L)
  let t3274 = @term_syntax.parse_term("(fn_ : (Num) -> ((A) -> Bool, Num))((n : Num))")
  let t3404 = @tactics_ext2.use_(11L, (x3275 : @kernel.Thm) => @bool.spec(t3274, x3275))
  let t3272 = @term_syntax.parse_term("(n : Num)")
  let t3405 = @tactics_ext2.use_(11L, (x3273 : @kernel.Thm) => @bool.spec(t3272, x3273))
  let t3270 = @tactics_ext2.quant_left_conv("n")
  let t3406 = @tactics_ext2.use_(11L, (x3271 : @kernel.Thm) => @equal.conv_rule(t3270, x3271))
  let t3407 = @tactics.exists_tac(@term_syntax.parse_term("(i : Num) => SND((fn_ : (Num) -> ((A) -> Bool, Num))(i))"))
  let t3408 = @tactics_ext2.cho(12L)
  let t3269 = @term_syntax.parse_term("(cs' : (((A) -> Bool, Num), Num) -> ((A) -> Bool, Num))")
  let t3409 = @tactics.assume_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("((X : (A) -> Bool), 0)"), t3269]), @nums.thm("num_RECURSION")))
  let t3410 = @tactics_ext2.cho(11L)
  let t3411 = @tactics_ext2.use_(11L, @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")])))
  let t3412 = @simp.asm_rewrite_tac(@list.List([]))
  let t3413 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t3414 = @analysis.expand_tac("cond")
  let t3415 = @simp.asm_rewrite_tac(@list.List([@pair.thm("FST"), @pair.thm("SND")]))
  let t3416 = @tactics.exists_tac(@term_syntax.parse_term("((C' : (A) -> Bool), (s' : Num))"))
  let t3417 = @tactics_ext2.cho(0L)
  let t3418 = @tactics_ext2.cho(0L)
  let t3419 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("subsequence_rec")))
  let t3420 = @tactics_ext2.join(0L, 1L)
  let t3421 = @tactics_ext2.join(1L, 2L)
  let t3422 = @tactics_ext2.join(2L, 10L)
  let t3423 = @tactics_ext2.join(12L, 10L)
  let t3424 = @tactics_ext2.join(10L, 13L)
  let t3267 = @equal.top_depth_conv(@pair.gen_beta_conv)
  let t3425 = @tactics_ext2.use_(13L, (x3268 : @kernel.Thm) => @equal.conv_rule(t3267, x3268))
  let t3265 = @equal.subs_conv(@list.List([@equal.gsym(@bool.ispec(@term_syntax.parse_term("(cs : ((A) -> Bool, Num))"), @pair.thm("PAIR")))]))
  let t3426 = @tactics_ext2.use_(13L, (x3266 : @kernel.Thm) => @equal.conv_rule(t3265, x3266))
  let t3427 = @tactics_ext.h_rewrite_rule(@list.List([fn(x3263 : @tactics.Goal) -> @kernel.Thm raise {
    @equal.gsym(((x3262 : @tactics.Goal) => @tactics_ext.hyp("6", x3262))(x3263))
  }]), (x3264 : @tactics.Goal) => @tactics_ext.hyp("11", x3264))
  let t3428 = @tactics_ext2.and_(11L)
  let t3429 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("cs'"))
  let t3430 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ cs : ((A) -> Bool, Num), ∀ n : Num, ∃ cs' : ((A) -> Bool, Num), SUBSET(FST(cs), (X : (A) -> Bool)) && (cond : (((A) -> Bool, Num), Num) -> Bool)(cs, n) → SUBSET(FST(cs'), FST(cs)) && SND(cs) < SND(cs') && cond(cs', SUC(n))"))
  let t3431 = @analysis.expand_tac("R")
  let t3432 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < (R : Real)"))
  let t3433 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("num_infinite")]))
  let t3434 = @simp.asm_rewrite_tac(@list.List([]))
  let t3435 = @tactics.disch_then(@tactics_ext2.rewrt_tac)
  let t3436 = @simp.asm_rewrite_tac(@list.List([]))
  let t3437 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("UNIV")]))
  let t3438 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t3439 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("{(j : Num) | (X : (A) -> Bool)((f : (Num) -> A)(j))} == UNIV"))
  let t3440 = @simp.asm_rewrite_tac(@list.List([]))
  let t3441 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("TWOPOW_0")])), @tactics_ext2.reduce_tac)
  let t3442 = @meson.asm_meson_tac(@list.List([]))
  let t3443 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ x : Num, (X : (A) -> Bool)((f : (Num) -> A)(x))"))
  let t3444 = @tactics_ext2.use_(2L, (x3260 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.name_conflict_conv, x3260))
  let t3445 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t3446 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("sequence"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])))
  let t3447 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t3448 = @analysis.expand_tac("cond")
  let t3449 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t3450 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("SUBSET((X : (A) -> Bool), X) && (cond : (((A) -> Bool, Num), Num) -> Bool)((X, 0), 0)"))
  let t3451 = @simp.abbrev_tac(@term_syntax.parse_term("(R : Real) == real_of_num(2) * (r' : Real)"))
  let t3452 = @simp.abbrev_tac(@term_syntax.parse_term("(cond : (((A) -> Bool, Num), Num) -> Bool) == fn { (C, s) => (n : Num) => !FINITE({(j : Num) | C((f : (Num) -> A)(j))}) && C(f(s)) && (∀ x : A, ∀ y : A, C(x) && C(y) → (d : (A, A) -> Real)(x, y) < real_of_num(2) * (r' : Real) * twopow(-int_of_num(n))) }"))
  let t3453 = @simp.asm_rewrite_tac(@list.List([]))
  let t3454 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("BALL_DIST")))
  let t3455 = @tactics_ext2.join(0L, 8L)
  let t3456 = @tactics_ext2.join(9L, 8L)
  let t3457 = @tactics_ext.h_match_mp((x3258 : @tactics.Goal) => @tactics_ext.hyp("7", x3258))((x3259 : @tactics.Goal) => @tactics_ext.hyp("4", x3259))
  let t3458 = @tactics_ext.h_match_mp((x3256 : @tactics.Goal) => @tactics_ext.hyp("3", x3256))((x3257 : @tactics.Goal) => @tactics_ext.hyp("6", x3257))
  let t3254 = @term_syntax.parse_term("(y : A)")
  let t3459 = @tactics_ext2.use_(3L, (x3255 : @kernel.Thm) => @bool.spec(t3254, x3255))
  let t3252 = @term_syntax.parse_term("(x : A)")
  let t3460 = @tactics_ext2.use_(7L, (x3253 : @kernel.Thm) => @bool.spec(t3252, x3253))
  let t3461 = @tactics_ext2.copy(3L)
  let t3462 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t3463 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ x : A, ∀ y : A, (X : (A) -> Bool)(x) && X(y) → (d : (A, A) -> Real)(x, y) < real_of_num(2) * (r' : Real)"))
  let t3464 = @tactics_ext2.kill(4L)
  let t3465 = @tactics_ext2.kill(6L)
  let t3466 = @tactics_ext2.use_(3L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t3467 = @tactics_ext2.join(3L, 7L)
  let t3468 = @simp.asm_simp_tac(@list.List([thm_store.get("open_ball_nest")]))
  let t3469 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("SUBSET(euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (a : A), (r : Real)), euclid_open_ball((X, d), a, (r' : Real)))"))
  let t3470 = @simp.abbrev_tac(@term_syntax.parse_term("(r' : Real) == real_of_num(1) + abs((r : Real))"))
  let t3471 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + abs((r : Real))")))
  let t3472 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("(r : Real) < real_of_num(1) + abs(r)")))
  let t3473 = @tactics_ext2.cho(3L)
  let t3474 = @tactics_ext2.cho(3L)
  let t3475 = @tactics_ext2.use_(3L, @drule.match_mp(thm_store.get("totally_bounded_bounded")))
  let t3476 = @tactics_ext2.join(4L, 3L)
  let t3251 = @tactics_ext2.copy(1L)
  let t3477 = @list.List([@tactics_ext.disch_all_tac, @tactics.then_tac(@tactics_ext2.copy(0L), t3251), t3476, t3475, t3474, t3473, @tactics.all_tac, @tactics.all_tac, t3472, t3471, t3470, t3469, t3468, @tactics.disch_tac, t3467, t3466, t3465, t3464, @tactics.all_tac, t3463, @tactics_ext.disch_all_tac, t3462, t3461, t3460, t3459, t3458, t3457, t3456, t3455, t3454, t3453, @tactics.disch_tac, t3452, t3451, @tactics.all_tac, @tactics.all_tac, t3450, t3449, t3448, t3447, t3446, t3445, t3444, t3443, t3442, @tactics_ext2.reduce_tac, t3441, t3440, @tactics.disch_tac, t3439, t3438, t3437, t3436, t3435, t3434, t3433, @tactics.all_tac, t3432, t3431, (x3261 : @tactics.Goal) => @tactics_ext2.und(5L, x3261), @calc_rat.real_arith_tac, @tactics_ext.disch_all_tac, t3430, @tactics_ext.disch_all_tac, t3429, @tactics.disch_tac, t3428, t3427, t3426, t3425, t3424, t3423, t3422, t3421, t3420, t3419, t3418, t3417, t3416, t3415, t3414, t3413, t3412, @tactics.disch_tac, @tactics.all_tac, t3411, t3410, t3409, t3408, t3407, t3406, t3405, t3404, t3403, t3402, t3401, t3400, t3399, t3398, t3397, t3396, (x3279 : @tactics.Goal) => @tactics_ext2.und(13L, x3279), t3395, @tactics.disch_tac, t3394, t3393, t3392, t3391, t3390, t3389, @tactics.disch_tac, t3388, t3387, t3386, t3385, t3384, t3383, @tactics.all_tac, @tactics.all_tac, t3382, t3381, t3380, t3379, @tactics.all_tac, (x3283 : @tactics.Goal) => @tactics_ext2.type_then(t3282, @tactics_ext.subgoal_tac, x3283), @nums.induct_tac, t3378, t3377, t3376, t3375, t3374, t3373, @tactics.disch_tac, t3372, @tactics_ext2.subconj_tac, t3371, @tactics.disch_tac, t3370, t3369, @tactics.gen_tac, (x3287 : @tactics.Goal) => @tactics_ext2.type_then(t3286, @tactics_ext.subgoal_tac, x3287), t3368, t3367, @tactics.disch_tac, @tactics.all_tac, t3366, @tactics_ext.disch_all_tac, t3365, t3364, t3363, t3362, t3361, t3360, @tactics_ext.disch_all_tac, t3359, t3358, t3357, (x3289 : @tactics.Goal) => @tactics_ext2.und(14L, x3289), t3356, @tactics.disch_tac, t3355, t3354, t3353, @tactics_ext.disch_all_tac, t3352, @tactics.all_tac, t3351, t3350, t3349, (x3295 : @tactics.Goal) => @tactics_ext2.und(3L, x3295), t3348, t3347, @tactics_ext.disch_all_tac, t3346, t3345, t3344, (x3298 : @tactics.Goal) => @tactics_ext2.und(15L, x3298), t3343, t3342, @tactics_ext.disch_all_tac, t3341, t3340, t3339, (x3301 : @tactics.Goal) => @tactics_ext2.und(20L, x3301), t3338, t3337, @tactics_ext.disch_all_tac, t3336, t3335, (x3307 : @tactics.Goal) => @tactics_ext2.typel_then(t3306, fn(x3303 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    let t = x3303
    @tactics_ext2.use_(19L, (x3305 : @kernel.Thm) => @bool.specl(t, x3305))
  }, x3307), t3334, t3333, t3332, t3331, t3330, t3329, t3328, t3327, t3326, t3325, t3324, (x3314 : @tactics.Goal) => @tactics_ext2.und(11L, x3314), t3323, (x3315 : @tactics.Goal) => @tactics_ext2.und(19L, x3315), t3322, (x3316 : @tactics.Goal) => @tactics_ext2.und(6L, x3316), (x3317 : @tactics.Goal) => @tactics_ext2.und(8L, x3317), t3321, (x3318 : @tactics.Goal) => @tactics_ext2.und(22L, x3318), (x3319 : @tactics.Goal) => @tactics_ext2.und(26L, x3319), t3320])
  thm_store.set("cauchy_subseq", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ f : (Num) -> A, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) && euclid_sequence(X, f) → (∃ ss : (Num) -> Num, subseq(ss) && euclid_cauchy_seq((X, d), o(f, ss)))"), t3477))
}

///|
/// convergent_subseq
fn step_209() -> Unit raise {
  let t3480 = @meson.asm_meson_tac(@list.List([]))
  let t3481 = @simp.asm_rewrite_tac(@list.List([]))
  let t3482 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("complete")])))
  let t3483 = @tactics.exists_tac(@term_syntax.parse_term("(ss : (Num) -> Num)"))
  let t3484 = @tactics_ext2.cho(4L)
  let t3485 = @meson.asm_meson_tac(@list.List([thm_store.get("cauchy_subseq")]))
  let t3478 = @term_syntax.parse_term("∃ ss : (Num) -> Num, subseq(ss) && euclid_cauchy_seq(((X : (_) -> Bool), (d : (_, _) -> Real)), o((f : (Num) -> _), ss))")
  thm_store.set("convergent_subseq", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ f : (Num) -> A, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) && euclid_complete((X, d)) && euclid_sequence(X, f) → (∃ ss : (Num) -> Num, subseq(ss) && euclid_converge((X, d), o(f, ss)))"), @list.List([@tactics_ext.disch_all_tac, (x3479 : @tactics.Goal) => @tactics_ext2.type_then(t3478, @tactics_ext.subgoal_tac, x3479), t3485, @tactics_ext.disch_all_tac, t3484, t3483, t3482, t3481, t3480])))
}

///|
/// dense
fn step_210() -> Unit raise {
  thm_store.set("dense", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ Z : (A) -> Bool, (dense : (((A) -> Bool) -> Bool, (A) -> Bool) -> Bool)(U, Z) == (euclid_closure(U, Z) == UNIONS(U))")))
}

///|
/// hausdorff
fn step_211() -> Unit raise {
  thm_store.set("hausdorff", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(hausdorff : (((A) -> Bool) -> Bool) -> Bool)((U : ((A) -> Bool) -> Bool)) == (∀ x : A, ∀ y : A, UNIONS(U, x) && UNIONS(U, y) && !(x == y) → (∃ A : (A) -> Bool, ∃ B : (A) -> Bool, U(A) && U(B) && A(x) && B(y) && INTER(A, B) == {}))")))
}

///|
/// dense_subset
fn step_212() -> Unit raise {
  let t3486 = @meson.meson_tac(@list.List([thm_store.get("subset_closure")]))
  let t3487 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("dense")])), t3486])
  thm_store.set("dense_subset", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ Z : (A) -> Bool, euclid_topology_(U) && euclid_dense(U, Z) → SUBSET(Z, UNIONS(U))"), t3487))
}

///|
/// dense_open
fn step_213() -> Unit raise {
  let t3496 = @simp.rewrite_tac(@list.List([@sets.thm("INTER_EMPTY")]))
  let t3497 = @simp.asm_rewrite_tac(@list.List([]))
  let t3498 = @tactics_ext2.rewr(2L)
  let t3494 = @term_syntax.parse_term("(B : (A) -> Bool)")
  let t3499 = @tactics_ext2.use_(2L, (x3495 : @kernel.Thm) => @bool.spec(t3494, x3495))
  let t3500 = @simp.simp_tac(@list.List([thm_store.get("closed_UNIV")]))
  let t3501 = @simp.simp_tac(@list.List([thm_store.get("closure_open")]))
  let t3502 = @tactics.match_mp_tac(@theorems.thm("EQ_SYM"))
  let t3503 = @simp.rewrite_tac(@list.List([thm_store.get("dense")]))
  let t3504 = @meson.asm_meson_tac(@list.List([]))
  let t3505 = @tactics_ext2.use_(5L, @simp.once_rewrite_rule(@list.List([@sets.thm("INTER_COMM")])))
  let t3506 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET_INTER_ABSORPTION")])))
  let t3507 = @tactics_ext2.use_(5L, @drule.match_mp(@misc_defs_and_lemmas.thm("sub_union")))
  let t3508 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([thm_store.get("open_DEF")])))
  let t3509 = @tactics_ext.h_rewrite_rule(@list.List([(x3490 : @tactics.Goal) => @tactics_ext.hyp("2", x3490)]), (x3491 : @tactics.Goal) => @tactics_ext.hyp("0", x3491))
  let t3510 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("dense")])))
  let t3511 = @tactics_ext2.and_(0L)
  let t3512 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("DIFF_SUBSET")])))
  let t3513 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("closure_subset")))
  let t3514 = @tactics_ext2.join(6L, 0L)
  let t3515 = @tactics_ext2.join(0L, 3L)
  let t3516 = @simp.asm_rewrite_tac(@list.List([]))
  let t3517 = @simp.once_rewrite_tac(@list.List([@sets.thm("INTER_COMM")]))
  let t3518 = @simp.rewrite_tac(@list.List([thm_store.get("DIFF_SUBSET")]))
  let t3488 = @term_syntax.parse_term("SUBSET((Z : (_) -> Bool), DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), (A : (_) -> Bool)))")
  let t3519 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("open_closed")))
  let t3520 = @tactics_ext2.join(0L, 3L)
  let t3521 = @tactics_ext2.copy(0L)
  let t3522 = @list.List([@tactics_ext.disch_all_tac, @tactics.eq_tac, @tactics.disch_tac, @tactics_ext.disch_all_tac, @tactics_ext2.copy(3L), t3521, t3520, t3519, (x3489 : @tactics.Goal) => @tactics_ext2.type_then(t3488, @tactics_ext.subgoal_tac, x3489), @tactics.all_tac, t3518, t3517, t3516, @tactics.disch_tac, t3515, t3514, t3513, t3512, t3511, t3510, t3509, t3508, t3507, t3506, t3505, t3504, t3503, @tactics.disch_tac, t3502, (x3492 : @tactics.Goal) => @tactics_ext2.und(0L, x3492), (x3493 : @tactics.Goal) => @tactics_ext2.und(1L, x3493), t3501, @tactics.disch_tac, t3500, @tactics.disch_tac, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t3499, t3498, t3497, t3496])
  thm_store.set("dense_open", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ Z : (A) -> Bool, euclid_topology_(U) && SUBSET(Z, UNIONS(U)) → euclid_dense(U, Z) == (∀ A : (A) -> Bool, euclid_open_(U, A) && INTER(A, Z) == {} → A == {})"), t3522))
}

///|
/// countable_dense
fn step_214() -> Unit raise {
  let t3571 = @meson.meson_tac(@list.List([]))
  let t3572 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIONS"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")]))
  let t3573 = @analysis.expand_tac("Z")
  let t3574 = @tactics_ext2.rewr(0L)
  let t3562 = @term_syntax.parse_term("(z0 : _)")
  let t3563 = @term_syntax.parse_term("(x : _)")
  let t3567 = @list.List([@term_syntax.parse_term("(z0 : _)"), t3563, t3562])
  let t3575 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("metric_space")])))
  let t3576 = @tactics.asm_tac(@sets.set_tac)(@list.List([@sets.thm("IN"), @sets.thm("SUBSET")]))
  let t3577 = @tactics.asm_tac(@sets.set_tac)(@list.List([@sets.thm("IN"), @sets.thm("SUBSET")]))
  let t3578 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3579 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t3557 = @term_syntax.parse_term("(z0 : A)")
  let t3580 = @tactics_ext2.use_(8L, (x3558 : @kernel.Thm) => @bool.spec(t3557, x3558))
  let t3581 = @tactics_ext2.and_(8L)
  let t3582 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([thm_store.get("open_ball"), @sets.thm("SUBSET")])))
  let t3583 = @tactics_ext2.use_(13L, @drule.match_mp(thm_store.get("open_ball_dist")))
  let t3584 = @tactics_ext2.use_(13L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t3585 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTER")]))
  let t3586 = @tactics.exists_tac(@term_syntax.parse_term("(z0 : A)"))
  let t3587 = @tactics_ext2.and_(14L)
  let t3588 = @tactics_ext2.rewr(13L)
  let t3589 = @tactics_ext2.x_cho(14L, @term_syntax.parse_term("(z0 : A)"))
  let t3590 = @tactics_ext2.and_(13L)
  let t3591 = @tactics.disch_then(@tactics.choose_tac)
  let t3592 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN_IMAGE")]))
  let t3593 = @tactics.asm_tac(@simp.once_rewrite_tac)(@list.List([]))
  let t3594 = @tactics.asm_tac(@sets.set_tac)(@list.List([@sets.thm("IN"), @sets.thm("SUBSET")]))
  let t3555 = @term_syntax.parse_term("IN((x : _), (X : (_) -> Bool))")
  let t3595 = @tactics_ext2.and_(2L)
  let t3596 = @tactics_ext2.and_(2L)
  let t3553 = @term_syntax.parse_term("(r : Num)")
  let t3597 = @tactics_ext2.use_(2L, (x3554 : @kernel.Thm) => @bool.spec(t3553, x3554))
  let t3598 = @tactics.disch_then(@tactics.choose_tac)
  let t3599 = @meson.asm_meson_tac(@list.List([]))
  let t3600 = @tactics_ext2.use_(10L, (x3552 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.reduce_conv, x3552))
  let t3551 = @term_syntax.parse_term("(eps : Real)")
  let t3601 = @tactics.assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num(1)"), t3551]), @misc_defs_and_lemmas.thm("twopow_eps")))
  let t3602 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∃ r : Num, twopow(-int_of_num(r)) < (eps : Real)"))
  let t3603 = @tactics_ext2.x_cho(8L, @term_syntax.parse_term("(eps : Real)"))
  let t3604 = @tactics_ext2.rewr(8L)
  let t3549 = @term_syntax.parse_term("(x : _)")
  let t3605 = @tactics_ext2.cho(9L)
  let t3606 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.thm("MEMBER_NOT_EMPTY"))]))
  let t3607 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_nbd")]))
  let t3608 = @analysis.expand_tac("U")
  let t3609 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) && !(b : Bool) → !(c : Bool)) → a && c → b")))
  let t3610 = @simp.rewrite_tac(@list.List([thm_store.get("open_DEF")]))
  let t3611 = @simp.simp_tac(@list.List([thm_store.get("dense_open")]))
  let t3612 = @meson.asm_meson_tac(@list.List([]))
  let t3613 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")]))
  let t3614 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("UNIONS_SUBSET"))
  let t3615 = @analysis.expand_tac("Z")
  let t3616 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_top"), @equal.gsym(thm_store.get("top_of_metric_unions"))]))
  let t3617 = @tactics_ext2.kill(3L)
  let t3618 = @analysis.expand_tac("U")
  let t3544 = @term_syntax.parse_term("euclid_topology_((U : ((_) -> Bool) -> Bool)) && SUBSET((Z : (_) -> Bool), UNIONS(U))")
  let t3542 = @term_syntax.parse_term("(Z : (_) -> Bool) == UNIONS(IMAGE((z : (_, _) -> Bool), UNIV))")
  let t3540 = @term_syntax.parse_term("(U : ((_) -> Bool) -> Bool) == euclid_top_of_metric(((X : (_) -> Bool), (d : (_, _) -> Real)))")
  let t3619 = @meson.asm_meson_tac(@list.List([]))
  let t3620 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")]))
  let t3621 = @sets.set_tac(@list.List([]))
  let t3538 = @term_syntax.parse_term("(z : _)")
  let t3622 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("NUM_COUNTABLE")]))
  let t3623 = @tactics.match_mp_tac(@bool.ispec(@term_syntax.parse_term("(UNIV : (Num) -> Bool)"), @misc_defs_and_lemmas.thm("COUNTABLE_IMAGE")))
  let t3624 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("COUNTABLE_UNIONS"))
  let t3533 = @term_syntax.parse_term("UNIONS(IMAGE((z : (Num, _) -> Bool), UNIV))")
  let t3625 = @tactics.disch_then(@tactics.choose_tac)
  let t3626 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("z"))
  let t3627 = @meson.asm_meson_tac(@list.List([]))
  let t3628 = @simp.asm_simp_tac(@list.List([@misc_defs_and_lemmas.thm("FINITE_COUNTABLE")]))
  let t3629 = @simp.asm_rewrite_tac(@list.List([]))
  let t3630 = @tactics.exists_tac(@term_syntax.parse_term("(z : (A) -> Bool)"))
  let t3631 = @tactics_ext2.x_cho(3L, @term_syntax.parse_term("(z : (A) -> Bool)"))
  let t3528 = @bool.spec(@term_syntax.parse_term("-int_of_num((r : Num))"), thm_store.get("twopow_pos"))
  let t3632 = @tactics_ext.h_match_mp((x3527 : @tactics.Goal) => @tactics_ext.hyp("2", x3527))((x3529 : @tactics.Goal) => @tactics_ext.thm(t3528, x3529))
  let t3525 = @term_syntax.parse_term("twopow(-int_of_num((r : Num)))")
  let t3633 = @tactics_ext2.use_(2L, (x3526 : @kernel.Thm) => @bool.spec(t3525, x3526))
  let t3634 = @tactics_ext2.use_(2L, @drule.match_mp(thm_store.get("center_FINITE")))
  let t3635 = @tactics_ext2.join(2L, 3L)
  let t3636 = @tactics_ext2.copy(1L)
  let t3637 = @tactics_ext2.copy(0L)
  let t3523 = @term_syntax.parse_term("∀ r : Num, ∃ z : (_) -> Bool, COUNTABLE(z) && SUBSET(z, (X : (_) -> Bool)) && X == UNIONS(IMAGE((x : _) => euclid_open_ball((X, (d : (_, _) -> Real)), x, twopow(-int_of_num(r))), z))")
  thm_store.set("countable_dense", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) → (∃ Z : (A) -> Bool, COUNTABLE(Z) && euclid_dense(euclid_top_of_metric((X, d)), Z))"), @list.List([@tactics_ext.disch_all_tac, (x3524 : @tactics.Goal) => @tactics_ext2.type_then(t3523, @tactics_ext.subgoal_tac, x3524), @tactics.gen_tac, t3637, t3636, t3635, t3634, t3633, t3632, t3631, t3630, t3629, t3628, t3627, t3626, t3625, (x3534 : @tactics.Goal) => @tactics_ext2.type_then(t3533, (x3530 : @kernel.Term) => @tactics.exists_tac(x3530), x3534), @tactics.conj_tac, t3624, @tactics.conj_tac, t3623, t3622, (x3539 : @tactics.Goal) => @tactics_ext2.type_then(t3538, (x3535 : @kernel.Term) => @tactics.exists_tac(x3535), x3539), t3621, @tactics.gen_tac, t3620, t3619, (x3541 : @tactics.Goal) => @tactics_ext2.type_then(t3540, @simp.abbrev_tac, x3541), (x3543 : @tactics.Goal) => @tactics_ext2.type_then(t3542, @simp.abbrev_tac, x3543), (x3545 : @tactics.Goal) => @tactics_ext2.type_then(t3544, @tactics_ext.subgoal_tac, x3545), t3618, t3617, t3616, t3615, t3614, t3613, t3612, t3611, @tactics_ext.disch_all_tac, @tactics.gen_tac, t3610, t3609, t3608, t3607, t3606, @tactics_ext.disch_all_tac, t3605, (x3550 : @tactics.Goal) => @tactics_ext2.type_then(t3549, fn(x3546 : @kernel.Term) -> (@tactics.Tactic) {
    let t = x3546
    @tactics_ext2.use_(8L, (x3548 : @kernel.Thm) => @bool.spec(t, x3548))
  }, x3550), t3604, t3603, @tactics.all_tac, t3602, t3601, t3600, t3599, t3598, t3597, t3596, t3595, (x3556 : @tactics.Goal) => @tactics_ext2.type_then(t3555, @tactics_ext.subgoal_tac, x3556), t3594, t3593, t3592, t3591, t3590, t3589, t3588, t3587, t3586, t3585, t3584, t3583, @tactics.conj_tac, t3582, t3581, t3580, t3579, (x3559 : @tactics.Goal) => @tactics_ext2.und(8L, x3559), t3578, @tactics.all_tac, @tactics_ext2.subconj_tac, t3577, @tactics.disch_tac, @tactics_ext2.subconj_tac, t3576, @tactics.disch_tac, (x3560 : @tactics.Goal) => @tactics_ext2.und(13L, x3560), (x3561 : @tactics.Goal) => @tactics_ext2.und(10L, x3561), t3575, (x3568 : @tactics.Goal) => @tactics_ext2.typel_then(t3567, fn(x3564 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    let t_1 = x3564
    @tactics_ext2.use_(0L, (x3566 : @kernel.Thm) => @bool.specl(t_1, x3566))
  }, x3568), t3574, (x3569 : @tactics.Goal) => @tactics_ext2.und(0L, x3569), @calc_rat.real_arith_tac, t3573, t3572, (x3570 : @tactics.Goal) => @tactics_ext2.und(14L, x3570), t3571])))
}

///|
/// metric_hausdorff
fn step_215() -> Unit raise {
  let t3682 = @meson.asm_meson_tac(@list.List([@realax.thm("real_lt")]))
  let t3683 = @tactics_ext2.use_(0L, (x3681 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.reduce_conv, x3681))
  let t3684 = @tactics_ext2.use_(0L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (c : Real) && (b : Real) < c → b + a < c + c"))))
  let t3685 = @tactics_ext2.join(7L, 8L)
  let t3686 = @tactics.disch_then(fn(x3679 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x3679
    @simp.rewrite_tac(@list.List([@equal.gsym(t_2)]))
  })
  let t3687 = @tactics.disch_then(@tactics_ext2.rewrt_tac)
  let t3688 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_subset"), @sets.thm("IN"), @sets.thm("SUBSET")]))
  let t3675 = @term_syntax.parse_term("(X : (_) -> _)((u : _))")
  let t3689 = @simp.asm_rewrite_tac(@list.List([]))
  let t3666 = @term_syntax.parse_term("(y : _)")
  let t3667 = @term_syntax.parse_term("(u : _)")
  let t3671 = @list.List([@term_syntax.parse_term("(y : _)"), t3667, t3666])
  let t3659 = @term_syntax.parse_term("(y : _)")
  let t3660 = @term_syntax.parse_term("(u : _)")
  let t3664 = @list.List([@term_syntax.parse_term("(x : _)"), t3660, t3659])
  let t3690 = @tactics_ext2.copy(0L)
  let t3691 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("metric_space")])))
  let t3692 = @tactics_ext2.use_(8L, @drule.match_mp(thm_store.get("open_ball_dist")))
  let t3693 = @tactics_ext2.use_(7L, @drule.match_mp(thm_store.get("open_ball_dist")))
  let t3694 = @tactics_ext2.copy(8L)
  let t3695 = @tactics_ext2.copy(7L)
  let t3696 = @tactics_ext2.and_(7L)
  let t3697 = @tactics_ext2.use_(7L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t3698 = @tactics_ext2.use_(7L, @simp.rewrite_rule(@list.List([@sets.thm("IN_INTER")])))
  let t3699 = @tactics_ext2.cho(7L)
  let t3700 = @tactics_ext2.use_(7L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t3701 = @simp.asm_simp_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(thm_store.get("open_ball_nonempty"))]))
  let t3702 = @tactics_ext2.use_(4L, @simp.once_rewrite_rule(@list.List([@equal.gsym(@analysis.thm("REAL_LT_HALF1"))])))
  let t3703 = @tactics_ext2.copy(6L)
  let t3704 = @simp.asm_simp_tac(@list.List([thm_store.get("open_ball_open")]))
  let t3705 = @tactics_ext2.kill(4L)
  let t3657 = @term_syntax.parse_term("euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (y : _), (r : Real) / real_of_num(2))")
  let t3652 = @term_syntax.parse_term("euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (x : _), (r : Real) / real_of_num(2))")
  let t3706 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < (r : Real)"))
  let t3646 = @term_syntax.parse_term("(r : _) == (d : (_, _) -> _)((x : _), (y : _))")
  let t3707 = @tactics_ext2.rewr(4L)
  let t3638 = @term_syntax.parse_term("(x : _)")
  let t3639 = @term_syntax.parse_term("(y : _)")
  let t3644 = @list.List([@term_syntax.parse_term("(x : _)"), t3639, t3638])
  let t3708 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("metric_space")])))
  let t3709 = @tactics_ext2.copy(0L)
  let t3710 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions"))]))
  let t3711 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("hausdorff")])), t3710, @tactics_ext.disch_all_tac, t3709, t3708, (x3645 : @tactics.Goal) => @tactics_ext2.typel_then(t3644, fn(x3643 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x3640 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x3640))((fn(x3641 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x3642 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x3641, x3642)
      }
    })(x3643))
  }, x3645), t3707, (x3647 : @tactics.Goal) => @tactics_ext2.type_then(t3646, @simp.abbrev_tac, x3647), t3706, (x3648 : @tactics.Goal) => @tactics_ext2.und(4L, x3648), @int.arith_tac, @tactics.disch_tac, (x3653 : @tactics.Goal) => @tactics_ext2.type_then(t3652, (x3649 : @kernel.Term) => @tactics.exists_tac(x3649), x3653), (x3658 : @tactics.Goal) => @tactics_ext2.type_then(t3657, (x3654 : @kernel.Term) => @tactics.exists_tac(x3654), x3658), @tactics.all_tac, t3705, t3704, t3703, t3702, t3701, @tactics_ext2.proof_by_contr_tac, t3700, t3699, t3698, t3697, @tactics.all_tac, t3696, t3695, t3694, t3693, t3692, t3691, t3690, (x3665 : @tactics.Goal) => @tactics_ext2.typel_then(t3664, fn(x3661 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    let t = x3661
    @tactics_ext2.use_(0L, (x3663 : @kernel.Thm) => @bool.ispecl(t, x3663))
  }, x3665), (x3672 : @tactics.Goal) => @tactics_ext2.typel_then(t3671, fn(x3668 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    let t_1 = x3668
    @tactics_ext2.use_(11L, (x3670 : @kernel.Thm) => @bool.ispecl(t_1, x3670))
  }, x3672), (x3673 : @tactics.Goal) => @tactics_ext2.und(11L, x3673), (x3674 : @tactics.Goal) => @tactics_ext2.und(0L, x3674), t3689, (x3676 : @tactics.Goal) => @tactics_ext2.type_then(t3675, @tactics_ext.subgoal_tac, x3676), t3688, t3687, @tactics_ext.disch_all_tac, (x3677 : @tactics.Goal) => @tactics_ext2.und(14L, x3677), (x3678 : @tactics.Goal) => @tactics_ext2.und(0L, x3678), t3686, t3685, t3684, t3683, t3682])
  thm_store.set("metric_hausdorff", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) → euclid_hausdorff(euclid_top_of_metric((X, d)))"), t3711))
}

///|
/// compact
fn step_216() -> Unit raise {
  thm_store.set("compact", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(compact : (((A) -> Bool) -> Bool, (A) -> Bool) -> Bool)((U : ((A) -> Bool) -> Bool), (K : (A) -> Bool)) == (SUBSET(K, UNIONS(U)) && (∀ V : ((A) -> Bool) -> Bool, SUBSET(K, UNIONS(V)) && SUBSET(V, U) → (∃ W : ((A) -> Bool) -> Bool, SUBSET(W, V) && FINITE(W) && SUBSET(K, UNIONS(W)))))")))
}

///|
/// closed_compact
fn step_217() -> Unit raise {
  let t3744 = @sets.set_tac(@list.List([@sets.thm("INTER"), @sets.thm("DIFF")]))
  let t3745 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t3746 = @tactics.match_mp_tac(thm_store.get("UNIONS_DELETE2"))
  let t3742 = @term_syntax.parse_term("(X : (_) -> Bool) == UNIONS((U : ((_) -> Bool) -> Bool))")
  let t3747 = @analysis.expand_tac("A")
  let t3748 = @tactics_ext2.and_(2L)
  let t3749 = @tactics_ext2.and_(2L)
  let t3750 = @simp.asm_rewrite_tac(@list.List([@sets.thm("FINITE_DELETE")]))
  let t3751 = @sets.set_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("INSERT"), @sets.thm("DELETE")]))
  let t3752 = @analysis.expand_tac("V'")
  let t3753 = @tactics_ext2.and_(2L)
  let t3736 = @term_syntax.parse_term("DELETE((W : (_) -> Bool), (A : _))")
  let t3754 = @tactics_ext2.cho(2L)
  let t3755 = @tactics_ext2.rewr(2L)
  let t3756 = @meson.asm_meson_tac(@list.List([@sets.thm("IN"), thm_store.get("open_DEF")]))
  let t3757 = @simp.asm_rewrite_tac(@list.List([]))
  let t3758 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_SUBSET")]))
  let t3759 = @analysis.expand_tac("A")
  let t3760 = @analysis.expand_tac("V'")
  let t3731 = @term_syntax.parse_term("SUBSET((V' : (_) -> Bool), (U : (_) -> Bool))")
  let t3761 = @sets.set_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIONS"), @sets.thm("DIFF")]))
  let t3762 = @simp.rewrite_tac(@list.List([thm_store.get("SUBSET_UNIONS_INSERT")]))
  let t3729 = @term_syntax.parse_term("(X : (_) -> Bool) == UNIONS((U : ((_) -> Bool) -> Bool))")
  let t3763 = @analysis.expand_tac("A")
  let t3764 = @analysis.expand_tac("V'")
  let t3724 = @term_syntax.parse_term("SUBSET((K : (_) -> Bool), UNIONS((V' : ((_) -> Bool) -> Bool)))")
  let t3722 = @term_syntax.parse_term("(V' : _)")
  let t3716 = @term_syntax.parse_term("(V' : (_) -> Bool) == INSERT((A : _), (V : (_) -> Bool))")
  let t3765 = @meson.asm_meson_tac(@list.List([thm_store.get("closed_open")]))
  let t3714 = @term_syntax.parse_term("euclid_open_((U : ((_) -> Bool) -> Bool), (A : (_) -> Bool))")
  let t3712 = @term_syntax.parse_term("(A : (_) -> Bool) == DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), (S : (_) -> Bool))")
  let t3766 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t3767 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("compact")])), @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, @tactics_ext2.subconj_tac, t3766, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, (x3713 : @tactics.Goal) => @tactics_ext2.type_then(t3712, @simp.abbrev_tac, x3713), (x3715 : @tactics.Goal) => @tactics_ext2.type_then(t3714, @tactics_ext.subgoal_tac, x3715), t3765, (x3717 : @tactics.Goal) => @tactics_ext2.type_then(t3716, @simp.abbrev_tac, x3717), @tactics_ext.disch_all_tac, (x3723 : @tactics.Goal) => @tactics_ext2.type_then(t3722, fn(x3721 : @kernel.Term) -> (@tactics.Tactic) {
    ((x3718 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x3718))((fn(x3719 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x3720 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x3719, x3720)
      }
    })(x3721))
  }, x3723), @tactics.all_tac, (x3725 : @tactics.Goal) => @tactics_ext2.type_then(t3724, @tactics_ext.subgoal_tac, x3725), t3764, t3763, (x3726 : @tactics.Goal) => @tactics_ext2.und(6L, x3726), (x3727 : @tactics.Goal) => @tactics_ext2.und(4L, x3727), (x3728 : @tactics.Goal) => @tactics_ext2.und(1L, x3728), (x3730 : @tactics.Goal) => @tactics_ext2.type_then(t3729, @simp.abbrev_tac, x3730), @tactics.all_tac, t3762, t3761, @tactics_ext.disch_all_tac, (x3732 : @tactics.Goal) => @tactics_ext2.type_then(t3731, @tactics_ext.subgoal_tac, x3732), t3760, t3759, t3758, t3757, t3756, @tactics_ext.disch_all_tac, t3755, t3754, (x3737 : @tactics.Goal) => @tactics_ext2.type_then(t3736, (x3733 : @kernel.Term) => @tactics.exists_tac(x3733), x3737), @tactics.conj_tac, t3753, (x3738 : @tactics.Goal) => @tactics_ext2.und(13L, x3738), t3752, t3751, t3750, t3749, t3748, (x3739 : @tactics.Goal) => @tactics_ext2.und(2L, x3739), (x3740 : @tactics.Goal) => @tactics_ext2.und(4L, x3740), (x3741 : @tactics.Goal) => @tactics_ext2.und(1L, x3741), t3747, (x3743 : @tactics.Goal) => @tactics_ext2.type_then(t3742, @simp.abbrev_tac, x3743), @tactics.all_tac, @tactics_ext.disch_all_tac, t3746, @tactics.conj_tac, t3745, t3744])
  thm_store.set("closed_compact", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ K : (A) -> Bool, ∀ S : (A) -> Bool, euclid_topology_(U) && euclid_compact(U, K) && euclid_closed_(U, S) && SUBSET(S, K) → euclid_compact(U, S)"), t3767))
}

///|
/// compact_closed
fn step_218() -> Unit raise {
  let t3870 = @meson.asm_meson_tac(@list.List([]))
  let t3871 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE")]))
  let t3868 = @term_syntax.parse_term("(A : (_) -> _)((u : _))")
  let t3872 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")]))
  let t3873 = @meson.asm_meson_tac(@list.List([@sets.thm("FINITE_IMAGE")]))
  let t3874 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t3875 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t3863 = @term_syntax.parse_term("(x'' : A)")
  let t3876 = @tactics_ext2.use_(6L, (x3864 : @kernel.Thm) => @bool.spec(t3863, x3864))
  let t3877 = @tactics.disch_then(@tactics.choose_tac)
  let t3878 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t3879 = @simp.asm_rewrite_tac(@list.List([]))
  let t3880 = @tactics.match_mp_tac(thm_store.get("open_inters"))
  let t3881 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t3882 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t3883 = @simp.asm_rewrite_tac(@list.List([]))
  let t3861 = @term_syntax.parse_term("(x' : _)")
  let t3884 = @tactics.disch_then(@tactics.choose_tac)
  let t3885 = @simp.rewrite_tac(@list.List([@sets.thm("INTERS"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3886 = @sets.set_tac(@list.List([@sets.thm("INTER"), @sets.thm("SUBSET"), @sets.thm("EMPTY")]))
  let t3855 = @term_syntax.parse_term("(b' : (_) -> Bool) == UNIONS(IMAGE((B : (_, _) -> Bool), (kc : (_) -> Bool)))")
  let t3853 = @term_syntax.parse_term("(a' : (_) -> Bool) == INTERS(IMAGE((A : (_, _) -> Bool), (kc : (_) -> Bool)))")
  let t3887 = @simp.asm_rewrite_tac(@list.List([]))
  let t3888 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t3889 = @tactics_ext2.use_(12L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t3890 = @tactics_ext2.and_(8L)
  let t3849 = @term_syntax.parse_term("(u : _)")
  let t3891 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("sub_union"))
  let t3892 = @simp.asm_rewrite_tac(@list.List([]))
  let t3843 = @term_syntax.parse_term("(u : _)")
  let t3893 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3838 = @term_syntax.parse_term("(A : (_) -> _)((u : _))")
  let t3894 = @tactics.match_mp_tac(@misc_defs_and_lemmas.thm("INTERS_SUBSET2"))
  let t3895 = @simp.rewrite_tac(@list.List([thm_store.get("DIFF_SUBSET")]))
  let t3896 = @analysis.expand_tac("C")
  let t3897 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t3898 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("EMPTY")])))
  let t3899 = @tactics_ext2.use_(6L, fn(x3834 : @kernel.Thm) -> @kernel.Thm raise {
    let t = x3834
    @equal.ap_thm(t, @term_syntax.parse_term("(x' : A)"))
  })
  let t3900 = @tactics_ext2.and_(6L)
  let t3901 = @tactics_ext2.and_(6L)
  let t3902 = @tactics_ext2.and_(6L)
  let t3903 = @tactics_ext2.and_(6L)
  let t3904 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([@sets.thm("INTER")])))
  let t3905 = @tactics_ext2.rewr(6L)
  let t3906 = @meson.meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t3907 = @tactics_ext2.and_(8L)
  let t3830 = @term_syntax.parse_term("(K : (_) -> _)((x'' : _))")
  let t3828 = @term_syntax.parse_term("(x'' : _)")
  let t3908 = @tactics_ext2.rewr(12L)
  let t3909 = @tactics_ext2.in_elim(12L)
  let t3822 = @term_syntax.parse_term("(A : (_) -> _)((x'' : _))")
  let t3816 = @term_syntax.parse_term("(x'' : _)")
  let t3810 = @tactics_ext2.quant_left_conv("x")
  let t3910 = @tactics_ext2.use_(12L, (x3811 : @kernel.Thm) => @equal.conv_rule(t3810, x3811))
  let t3808 = @tactics_ext2.quant_left_conv("x")
  let t3911 = @tactics_ext2.use_(12L, (x3809 : @kernel.Thm) => @equal.conv_rule(t3808, x3809))
  let t3912 = @tactics_ext2.rewr(11L)
  let t3913 = @tactics_ext2.in_elim(13L)
  let t3914 = @tactics_ext2.cho(13L)
  let t3915 = @tactics_ext2.and_(11L)
  let t3916 = @tactics_ext2.cho(11L)
  let t3917 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTERS"), @sets.thm("IN_IMAGE")]))
  let t3918 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → !(b : Bool)) → !(a && b)")))
  let t3919 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("EMPTY")]))
  let t3920 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t3921 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @sets.thm("UNIONS")]))
  let t3806 = @term_syntax.parse_term("INTER(INTERS(IMAGE((A : (_, _) -> Bool), (kc : (_) -> Bool))), UNIONS(IMAGE((B : (_, _) -> Bool), kc))) == {}")
  let t3804 = @term_syntax.parse_term("INTERS(IMAGE((A : (_, _) -> Bool), (kc : (_) -> Bool)))")
  let t3922 = @tactics.disch_then(@tactics.choose_tac)
  let t3923 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")]))
  let t3924 = @meson.asm_meson_tac(@list.List([]))
  let t3925 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@sets.thm("UNIONS_0"), @sets.thm("SUBSET_EMPTY")])))
  let t3926 = @tactics_ext2.rewr(3L)
  let t3927 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@sets.thm("IMAGE_CLAUSES")])))
  let t3928 = @tactics_ext2.rewr(8L)
  let t3929 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([])))
  let t3799 = @term_syntax.parse_term("!((kc : (_) -> Bool) == {})")
  let t3930 = @meson.meson_tac(@list.List([thm_store.get("topology"), @sets.thm("IN"), @sets.thm("SUBSET_REFL")]))
  let t3931 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("topology")])))
  let t3932 = @analysis.expand_tac("C")
  let t3933 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t3934 = @tactics.exists_tac(@term_syntax.parse_term("(C : (A) -> Bool)"))
  let t3935 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("DIFF_EMPTY")])))
  let t3936 = @tactics_ext2.rewr(4L)
  let t3796 = @term_syntax.parse_term("(K : (_) -> Bool) == {}")
  let t3937 = @tactics_ext2.cho(6L)
  let t3794 = @tactics_ext2.quant_left_conv("A")
  let t3938 = @tactics_ext2.use_(6L, (x3795 : @kernel.Thm) => @equal.conv_rule(t3794, x3795))
  let t3792 = @tactics_ext2.quant_left_conv("A")
  let t3939 = @tactics_ext2.use_(6L, (x3793 : @kernel.Thm) => @equal.conv_rule(t3792, x3793))
  let t3940 = @tactics_ext2.x_cho(8L, @term_syntax.parse_term("(kc : (A) -> Bool)"))
  let t3941 = @tactics_ext2.use_(8L, @drule.match_mp(thm_store.get("finite_subset")))
  let t3942 = @tactics_ext2.join(8L, 9L)
  let t3943 = @tactics_ext2.and_(3L)
  let t3944 = @tactics_ext2.and_(3L)
  let t3945 = @tactics_ext2.cho(3L)
  let t3946 = @tactics_ext2.rewr(3L)
  let t3947 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t3948 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x'"))
  let t3949 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x'"))
  let t3950 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t3951 = @meson.asm_meson_tac(@list.List([]))
  let t3952 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t3953 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t3954 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIONS"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3790 = @term_syntax.parse_term("SUBSET((K : (_) -> Bool), UNIONS(IMAGE((B : (_, _) -> Bool), K))) && SUBSET(IMAGE(B, K), (U : ((_) -> Bool) -> Bool))")
  let t3788 = @term_syntax.parse_term("IMAGE((B : (_) -> _), (K : (_) -> Bool))")
  let t3955 = @tactics_ext2.cho(6L)
  let t3782 = @tactics_ext2.quant_left_conv("B")
  let t3956 = @tactics_ext2.use_(6L, (x3783 : @kernel.Thm) => @equal.conv_rule(t3782, x3783))
  let t3780 = @tactics_ext2.quant_left_conv("B")
  let t3957 = @tactics_ext2.use_(6L, (x3781 : @kernel.Thm) => @equal.conv_rule(t3780, x3781))
  let t3778 = @tactics_ext2.quant_left_conv("B")
  let t3958 = @tactics_ext2.use_(6L, (x3779 : @kernel.Thm) => @equal.conv_rule(t3778, x3779))
  let t3959 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t3960 = @simp.rewrite_tac(@list.List([@sets.thm("DIFF"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3961 = @analysis.expand_tac("C")
  let t3962 = @tactics_ext2.rewr(5L)
  let t3963 = @tactics_ext2.rewr(1L)
  let t3964 = @meson.meson_tac(@list.List([]))
  let t3965 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t3966 = @meson.meson_tac(@list.List([]))
  let t3967 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t3968 = @simp.rewrite_tac(@list.List([@sets.thm("DIFF"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3969 = @analysis.expand_tac("C")
  let t3970 = @tactics.disch_then(@tactics.match_mp_tac)
  let t3770 = @term_syntax.parse_term("∀ y : _, (K : (_) -> Bool)(y) → (∃ A : (_) -> Bool, ∃ B : (_) -> Bool, (U : ((_) -> Bool) -> Bool)(A) && U(B) && A((x : _)) && B(y) && INTER(A, B) == {})")
  let t3971 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("B"))
  let t3768 = @term_syntax.parse_term("(C : (_) -> Bool) == DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), (K : (_) -> Bool))")
  let t3972 = @simp.once_asm_simp_tac(@list.List([thm_store.get("open_nbd")]))
  let t3973 = @simp.asm_rewrite_tac(@list.List([thm_store.get("open_DEF")]))
  let t3974 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("hausdorff"), thm_store.get("compact"), thm_store.get("closed")])), @tactics_ext.disch_all_tac, t3973, t3972, (x3769 : @tactics.Goal) => @tactics_ext2.type_then(t3768, @simp.abbrev_tac, x3769), @tactics.gen_tac, t3971, @tactics_ext.disch_all_tac, (x3771 : @tactics.Goal) => @tactics_ext2.type_then(t3770, @tactics_ext.subgoal_tac, x3771), @tactics_ext.disch_all_tac, (x3772 : @tactics.Goal) => @tactics_ext2.und(1L, x3772), t3970, @tactics.conj_tac, (x3773 : @tactics.Goal) => @tactics_ext2.und(5L, x3773), t3969, t3968, t3967, t3966, @tactics.conj_tac, (x3774 : @tactics.Goal) => @tactics_ext2.und(6L, x3774), (x3775 : @tactics.Goal) => @tactics_ext2.und(2L, x3775), t3965, t3964, @tactics_ext2.proof_by_contr_tac, t3963, t3962, (x3776 : @tactics.Goal) => @tactics_ext2.und(5L, x3776), (x3777 : @tactics.Goal) => @tactics_ext2.und(6L, x3777), t3961, t3960, t3959, @tactics_ext.disch_all_tac, t3958, t3957, t3956, t3955, (x3789 : @tactics.Goal) => @tactics_ext2.type_then(t3788, fn(x3787 : @kernel.Term) -> (@tactics.Tactic) {
    ((x3784 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x3784))((fn(x3785 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x3786 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x3785, x3786)
      }
    })(x3787))
  }, x3789), (x3791 : @tactics.Goal) => @tactics_ext2.type_then(t3790, @tactics_ext.subgoal_tac, x3791), @tactics.conj_tac, t3954, t3953, t3952, t3951, t3950, @tactics_ext2.name_conflict_tac, t3949, t3948, t3947, @tactics.disch_tac, t3946, t3945, t3944, t3943, t3942, t3941, t3940, t3939, t3938, t3937, (x3797 : @tactics.Goal) => @tactics_ext2.type_then(t3796, @class.asm_cases_tac, x3797), t3936, t3935, t3934, t3933, t3932, t3931, (x3798 : @tactics.Goal) => @tactics_ext2.und(0L, x3798), t3930, (x3800 : @tactics.Goal) => @tactics_ext2.type_then(t3799, @tactics_ext.subgoal_tac, x3800), @tactics_ext2.proof_by_contr_tac, t3929, t3928, t3927, t3926, t3925, t3924, t3923, t3922, @tactics.all_tac, (x3805 : @tactics.Goal) => @tactics_ext2.type_then(t3804, (x3801 : @kernel.Term) => @tactics.exists_tac(x3801), x3805), (x3807 : @tactics.Goal) => @tactics_ext2.type_then(t3806, @tactics_ext.subgoal_tac, x3807), t3921, t3920, @tactics.gen_tac, t3919, t3918, t3917, @tactics_ext.disch_all_tac, t3916, t3915, t3914, t3913, t3912, t3911, t3910, (x3817 : @tactics.Goal) => @tactics_ext2.type_then(t3816, fn(x3815 : @kernel.Term) -> (@tactics.Tactic) {
    ((x3812 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(12L, x3812))((fn(x3813 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x3814 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x3813, x3814)
      }
    })(x3815))
  }, x3817), (x3823 : @tactics.Goal) => @tactics_ext2.type_then(t3822, fn(x3821 : @kernel.Term) -> (@tactics.Tactic) {
    ((x3818 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(12L, x3818))((fn(x3819 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x3820 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x3819, x3820)
      }
    })(x3821))
  }, x3823), t3909, t3908, (x3829 : @tactics.Goal) => @tactics_ext2.type_then(t3828, fn(x3827 : @kernel.Term) -> (@tactics.Tactic) {
    ((x3824 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x3824))((fn(x3825 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x3826 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x3825, x3826)
      }
    })(x3827))
  }, x3829), (x3831 : @tactics.Goal) => @tactics_ext2.type_then(t3830, @tactics_ext.subgoal_tac, x3831), (x3832 : @tactics.Goal) => @tactics_ext2.und(13L, x3832), t3907, (x3833 : @tactics.Goal) => @tactics_ext2.und(13L, x3833), t3906, @tactics.disch_tac, t3905, t3904, t3903, t3902, t3901, t3900, t3899, t3898, t3897, @tactics.disch_tac, @tactics.all_tac, @tactics_ext2.subconj_tac, t3896, t3895, @tactics.conj_tac, t3894, (x3839 : @tactics.Goal) => @tactics_ext2.type_then(t3838, (x3835 : @kernel.Term) => @tactics.exists_tac(x3835), x3839), t3893, @tactics.conj_tac, (x3844 : @tactics.Goal) => @tactics_ext2.type_then(t3843, (x3840 : @kernel.Term) => @tactics.exists_tac(x3840), x3844), t3892, t3891, (x3850 : @tactics.Goal) => @tactics_ext2.type_then(t3849, fn(x3848 : @kernel.Term) -> (@tactics.Tactic) {
    ((x3845 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x3845))((fn(x3846 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x3847 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x3846, x3847)
      }
    })(x3848))
  }, x3850), t3890, t3889, t3888, (x3851 : @tactics.Goal) => @tactics_ext2.und(3L, x3851), t3887, (x3852 : @tactics.Goal) => @tactics_ext2.und(11L, x3852), (x3854 : @tactics.Goal) => @tactics_ext2.type_then(t3853, @simp.abbrev_tac, x3854), (x3856 : @tactics.Goal) => @tactics_ext2.type_then(t3855, @simp.abbrev_tac, x3856), t3886, @tactics.disch_tac, @tactics.all_tac, @tactics.conj_tac, t3885, @tactics.gen_tac, t3884, (x3862 : @tactics.Goal) => @tactics_ext2.type_then(t3861, fn(x3860 : @kernel.Term) -> (@tactics.Tactic) {
    ((x3857 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x3857))((fn(x3858 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x3859 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x3858, x3859)
      }
    })(x3860))
  }, x3862), t3883, t3882, t3881, t3880, t3879, @tactics.conj_tac, t3878, @tactics_ext2.name_conflict_tac, @tactics.gen_tac, t3877, t3876, t3875, t3874, @tactics.conj_tac, t3873, t3872, (x3869 : @tactics.Goal) => @tactics_ext2.type_then(t3868, (x3865 : @kernel.Term) => @tactics.exists_tac(x3865), x3869), t3871, t3870])
  thm_store.set("compact_closed", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ K : (A) -> Bool, euclid_topology_(U) && euclid_hausdorff(U) && euclid_compact(U, K) → euclid_closed_(U, K)"), t3974))
}

///|
/// compact_totally_bounded
fn step_219() -> Unit raise {
  let t4004 = @meson.asm_meson_tac(@list.List([thm_store.get("top_of_metric_unions")]))
  let t4005 = @tactics_ext2.use_(6L, @drule.match_mp(@misc_defs_and_lemmas.thm("UNIONS_UNIONS")))
  let t4006 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t4002 = @term_syntax.parse_term("SUBSET((W : ((_) -> Bool) -> Bool), euclid_top_of_metric(((X : (_) -> Bool), (d : (_, _) -> Real))))")
  let t4007 = @simp.asm_rewrite_tac(@list.List([]))
  let t4008 = @tactics.match_mp_tac(@sets.thm("SUBSET_ANTISYM"))
  let t4009 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t4010 = @tactics_ext2.use_(7L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")])))
  let t4011 = @tactics_ext2.and_(2L)
  let t4012 = @simp.asm_rewrite_tac(@list.List([]))
  let t4000 = @term_syntax.parse_term("(W : _)")
  let t4013 = @tactics_ext2.cho(2L)
  let t4014 = @tactics_ext2.rewr(2L)
  let t4015 = @meson.meson_tac(@list.List([@sets.thm("SUBSET_TRANS"), thm_store.get("top_of_metric_open_balls")]))
  let t4016 = @meson.meson_tac(@list.List([@sets.thm("IN")]))
  let t4017 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), thm_store.get("open_balls"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t3995 = @term_syntax.parse_term("SUBSET(IMAGE((x : _) => euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), x, (eps : Real)), X), euclid_open_balls((X, d)))")
  let t3993 = @term_syntax.parse_term("SUBSET(IMAGE((x : _) => euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), x, (eps : Real)), X), euclid_top_of_metric((X, d)))")
  let t4018 = @tactics_ext2.rewr(2L)
  let t4019 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_nonempty"), @sets.thm("IN")]))
  let t4020 = @simp.asm_rewrite_tac(@list.List([]))
  let t3991 = @term_syntax.parse_term("euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (x : _), (eps : Real))")
  let t3986 = @term_syntax.parse_term("(x : _)")
  let t4021 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x'"))
  let t4022 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t4023 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t4024 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_UNIONS"), @sets.thm("IN_IMAGE")]))
  let t3981 = @term_syntax.parse_term("SUBSET((X : (_) -> Bool), UNIONS(IMAGE((x : _) => euclid_open_ball((X, (d : (_, _) -> Real)), x, (eps : Real)), X)))")
  let t3979 = @term_syntax.parse_term("IMAGE((x : _) => euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), x, (eps : Real)), X)")
  let t4025 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("B"))
  let t4026 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("totally_bounded"), thm_store.get("compact")])), @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t4025, @tactics.disch_tac, (x3980 : @tactics.Goal) => @tactics_ext2.type_then(t3979, fn(x3978 : @kernel.Term) -> (@tactics.Tactic) {
    ((x3975 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x3975))((fn(x3976 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x3977 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x3976, x3977)
      }
    })(x3978))
  }, x3980), (x3982 : @tactics.Goal) => @tactics_ext2.type_then(t3981, @tactics_ext.subgoal_tac, x3982), t4024, @tactics.gen_tac, @tactics_ext2.name_conflict_tac, t4023, @tactics.disch_tac, t4022, t4021, (x3987 : @tactics.Goal) => @tactics_ext2.type_then(t3986, (x3983 : @kernel.Term) => @tactics.exists_tac(x3983), x3987), (x3992 : @tactics.Goal) => @tactics_ext2.type_then(t3991, (x3988 : @kernel.Term) => @tactics.exists_tac(x3988), x3992), t4020, t4019, @tactics.disch_tac, t4018, @tactics.all_tac, (x3994 : @tactics.Goal) => @tactics_ext2.type_then(t3993, @tactics_ext.subgoal_tac, x3994), (x3996 : @tactics.Goal) => @tactics_ext2.type_then(t3995, @tactics_ext.subgoal_tac, x3996), t4017, t4016, t4015, @tactics.disch_tac, t4014, t4013, (x4001 : @tactics.Goal) => @tactics_ext2.type_then(t4000, (x3997 : @kernel.Term) => @tactics.exists_tac(x3997), x4001), t4012, @tactics.conj_tac, @tactics_ext.disch_all_tac, t4011, t4010, t4009, t4008, t4007, (x4003 : @tactics.Goal) => @tactics_ext2.type_then(t4002, @tactics_ext.subgoal_tac, x4003), t4006, @tactics_ext.disch_all_tac, t4005, t4004])
  thm_store.set("compact_totally_bounded", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) && euclid_compact(euclid_top_of_metric((X, d)), X) → euclid_totally_bounded((X, d))"), t4026))
}

///|
/// finite_inters
fn step_220() -> Unit raise {
  let t4125 = @meson.asm_meson_tac(@list.List([]))
  let t4126 = @tactics_ext2.use_(11L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t4127 = @tactics_ext2.use_(11L, @simp.rewrite_rule(@list.List([thm_store.get("closed"), thm_store.get("open_DEF")])))
  let t4128 = @tactics_ext.h_match_mp((x4123 : @tactics.Goal) => @tactics_ext.hyp("3", x4123))((x4124 : @tactics.Goal) => @tactics_ext.hyp("10", x4124))
  let t4129 = @meson.asm_meson_tac(@list.List([]))
  let t4130 = @tactics_ext2.use_(11L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t4131 = @tactics_ext2.and_(6L)
  let t4132 = @tactics_ext2.and_(6L)
  let t4121 = @term_syntax.parse_term("(V : (_) -> _)((u : _))")
  let t4133 = @tactics_ext2.use_(9L, @simp.rewrite_rule(@list.List([])))
  let t4134 = @simp.asm_rewrite_tac(@list.List([]))
  let t4135 = @tactics_ext2.in_elim(7L)
  let t4119 = @term_syntax.parse_term("(u : _)")
  let t4136 = @simp.asm_rewrite_tac(@list.List([]))
  let t4137 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("IN_DIFF"))])))
  let t4138 = @simp.asm_rewrite_tac(@list.List([]))
  let t4114 = @term_syntax.parse_term("(S : _)")
  let t4139 = @tactics_ext2.rewr(10L)
  let t4140 = @tactics_ext2.and_(10L)
  let t4141 = @tactics_ext2.cho(10L)
  let t4109 = @term_syntax.parse_term("(S : (A) -> Bool)")
  let t4142 = @tactics_ext2.left(10L, "x")
  let t4143 = @tactics_ext2.left(10L, "x")
  let t4144 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t4145 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4146 = @meson.asm_meson_tac(@list.List([]))
  let t4147 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t4148 = @tactics_ext2.use_(6L, @drule.match_mp(@misc_defs_and_lemmas.thm("UNIONS_UNIONS")))
  let t4149 = @tactics_ext2.and_(6L)
  let t4150 = @tactics_ext2.and_(6L)
  let t4106 = @term_syntax.parse_term("UNIONS(IMAGE((r : (_) -> Bool) => DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), r), (s' : ((_) -> Bool) -> Bool)), (x : _))")
  let t4151 = @meson.meson_tac(@list.List([]))
  let t4152 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t4102 = @term_syntax.parse_term("UNIONS((W : ((_) -> Bool) -> Bool), (x : _))")
  let t4100 = @term_syntax.parse_term("UNIONS((U : ((_) -> Bool) -> Bool), (x : _))")
  let t4153 = @tactics_ext2.cho(7L)
  let t4154 = @tactics_ext2.use_(7L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t4155 = @simp.asm_rewrite_tac(@list.List([thm_store.get("INTERS_EQ_EMPTY")]))
  let t4098 = @term_syntax.parse_term("(s' : _)")
  let t4156 = @meson.meson_tac(@list.List([@misc_defs_and_lemmas.thm("FINITE_SING"), @sets.thm("FINITE_SUBSET")]))
  let t4157 = @meson.asm_meson_tac(@list.List([@sets.thm("IN"), @sets.thm("EMPTY")]))
  let t4158 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @sets.thm("EMPTY"), @sets.thm("SUBSET")]))
  let t4159 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4160 = @simp.rewrite_tac(@list.List([@sets.thm("INSERT_DEF")]))
  let t4093 = @term_syntax.parse_term("SUBSET((V : ((_) -> Bool) -> Bool), {{}})")
  let t4161 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_EMPTY"), thm_store.get("UNIONS_EQ_EMPTY")]))
  let t4162 = @tactics_ext2.and_(3L)
  let t4163 = @tactics_ext2.rewr(3L)
  let t4091 = @term_syntax.parse_term("(u : _)")
  let t4085 = @term_syntax.parse_term("∀ u : (_) -> Bool, (V : ((_) -> Bool) -> Bool)(u) → u == {}")
  let t4164 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("IN_SING"))])))
  let t4165 = @tactics_ext2.rewr(3L)
  let t4166 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([thm_store.get("closed"), thm_store.get("open_DEF")])))
  let t4167 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t4083 = @term_syntax.parse_term("(V : _)")
  let t4168 = @meson.asm_meson_tac(@list.List([]))
  let t4169 = @simp.rewrite_tac(@list.List([thm_store.get("EQ_EMPTY")]))
  let t4170 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("INTERS_EQ_EMPTY")])))
  let t4171 = @meson.asm_meson_tac(@list.List([]))
  let t4078 = @term_syntax.parse_term("DIFF(UNIONS({}), (u : (_) -> Bool))")
  let t4072 = @term_syntax.parse_term("(u : _)")
  let t4066 = @tactics_ext2.quant_left_conv("x'")
  let t4172 = @tactics_ext2.use_(4L, (x4067 : @kernel.Thm) => @equal.conv_rule(t4066, x4067))
  let t4064 = @tactics_ext2.quant_left_conv("x'")
  let t4173 = @tactics_ext2.use_(4L, (x4065 : @kernel.Thm) => @equal.conv_rule(t4064, x4065))
  let t4174 = @tactics_ext2.cho(8L)
  let t4175 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t4062 = @term_syntax.parse_term("(V : (_) -> Bool) == {}")
  let t4176 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET_EMPTY"), @sets.thm("IMAGE"), thm_store.get("EQ_EMPTY"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t4177 = @tactics_ext2.rewr(4L)
  let t4178 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t4179 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([thm_store.get("UNIONS_EQ_EMPTY")])))
  let t4180 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@sets.thm("UNIONS_0"), @sets.thm("SUBSET_EMPTY")])))
  let t4181 = @tactics_ext2.rewr(1L)
  let t4182 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([@sets.thm("IMAGE_CLAUSES"), @sets.thm("SUBSET_EMPTY")])))
  let t4183 = @tactics_ext2.rewr(6L)
  let t4059 = @term_syntax.parse_term("(s' : (_) -> Bool) == {}")
  let t4184 = @tactics_ext2.cho(6L)
  let t4185 = @tactics_ext2.use_(6L, @drule.match_mp(@sets.thm("FINITE_SUBSET_IMAGE_IMP")))
  let t4186 = @tactics_ext2.join(7L, 6L)
  let t4187 = @tactics_ext2.and_(1L)
  let t4188 = @tactics_ext2.and_(1L)
  let t4189 = @tactics_ext2.cho(1L)
  let t4190 = @tactics_ext2.rewr(1L)
  let t4191 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t4192 = @simp.rewrite_tac(@list.List([@sets.thm("DIFF"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN_UNIONS")]))
  let t4193 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t4057 = @term_syntax.parse_term("DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), (a : (_) -> Bool))")
  let t4052 = @term_syntax.parse_term("(a : _)")
  let t4194 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t4195 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t4196 = @tactics_ext2.cho(2L)
  let t4047 = @term_syntax.parse_term("(x : _)")
  let t4197 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("INTERS_EQ_EMPTY")])))
  let t4198 = @tactics.disch_then(@tactics.choose_tac)
  let t4199 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_UNIONS"), @sets.thm("IN_IMAGE")]))
  let t4041 = @term_syntax.parse_term("SUBSET(UNIONS((U : ((_) -> Bool) -> Bool)), UNIONS(IMAGE((r : (_) -> Bool) => DIFF(UNIONS(U), r), (V : ((_) -> Bool) -> Bool))))")
  let t4200 = @tactics_ext2.rewr(1L)
  let t4201 = @simp.asm_rewrite_tac(@list.List([]))
  let t4202 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([thm_store.get("closed"), thm_store.get("open_DEF")])))
  let t4203 = @tactics_ext2.rewr(3L)
  let t4039 = @term_syntax.parse_term("(x' : _)")
  let t4204 = @tactics_ext2.in_elim(4L)
  let t4205 = @simp.asm_simp_tac(@list.List([thm_store.get("top_univ"), @sets.thm("IN"), @sets.thm("SUBSET_DIFF")]))
  let t4206 = @simp.asm_rewrite_tac(@list.List([]))
  let t4207 = @tactics.disch_then(@tactics.choose_tac)
  let t4208 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4033 = @term_syntax.parse_term("SUBSET(IMAGE((r : (_) -> Bool) => DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), r), (V : ((_) -> Bool) -> Bool)), U)")
  let t4031 = @term_syntax.parse_term("IMAGE((r : (_) -> Bool) => DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), r), (V : ((_) -> Bool) -> Bool))")
  let t4209 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("compact"), @sets.thm("SUBSET_REFL")])), @tactics_ext.disch_all_tac, (x4032 : @tactics.Goal) => @tactics_ext2.type_then(t4031, fn(x4030 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4027 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x4027))((fn(x4028 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4029 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4028, x4029)
      }
    })(x4030))
  }, x4032), (x4034 : @tactics.Goal) => @tactics_ext2.type_then(t4033, @tactics_ext.subgoal_tac, x4034), t4208, @tactics.gen_tac, t4207, t4206, t4205, t4204, (x4040 : @tactics.Goal) => @tactics_ext2.type_then(t4039, fn(x4038 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4035 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x4035))((fn(x4036 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4037 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4036, x4037)
      }
    })(x4038))
  }, x4040), t4203, t4202, t4201, @tactics.disch_tac, t4200, @tactics.all_tac, (x4042 : @tactics.Goal) => @tactics_ext2.type_then(t4041, @tactics_ext.subgoal_tac, x4042), t4199, @tactics.gen_tac, t4198, @tactics_ext2.name_conflict_tac, t4197, (x4048 : @tactics.Goal) => @tactics_ext2.type_then(t4047, fn(x4046 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4043 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x4043))((fn(x4044 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4045 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4044, x4045)
      }
    })(x4046))
  }, x4048), t4196, t4195, t4194, (x4053 : @tactics.Goal) => @tactics_ext2.type_then(t4052, (x4049 : @kernel.Term) => @tactics.exists_tac(x4049), x4053), (x4058 : @tactics.Goal) => @tactics_ext2.type_then(t4057, (x4054 : @kernel.Term) => @tactics.exists_tac(x4054), x4058), t4193, t4192, t4191, @tactics.disch_tac, t4190, t4189, t4188, t4187, t4186, t4185, t4184, @tactics.all_tac, (x4060 : @tactics.Goal) => @tactics_ext2.type_then(t4059, @class.asm_cases_tac, x4060), t4183, t4182, t4181, t4180, t4179, (x4061 : @tactics.Goal) => @tactics_ext2.und(1L, x4061), t4178, t4177, t4176, (x4063 : @tactics.Goal) => @tactics_ext2.type_then(t4062, @tactics_ext.subgoal_tac, x4063), @tactics_ext2.proof_by_contr_tac, t4175, t4174, t4173, t4172, (x4073 : @tactics.Goal) => @tactics_ext2.type_then(t4072, fn(x4071 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4068 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x4068))((fn(x4069 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4070 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4069, x4070)
      }
    })(x4071))
  }, x4073), (x4079 : @tactics.Goal) => @tactics_ext2.type_then(t4078, fn(x4077 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4074 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x4074))((fn(x4075 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4076 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4075, x4076)
      }
    })(x4077))
  }, x4079), t4171, t4170, t4169, t4168, @tactics.all_tac, (x4084 : @tactics.Goal) => @tactics_ext2.type_then(t4083, (x4080 : @kernel.Term) => @tactics.exists_tac(x4080), x4084), t4167, t4166, t4165, t4164, (x4086 : @tactics.Goal) => @tactics_ext2.type_then(t4085, @tactics_ext.subgoal_tac, x4086), @tactics_ext.disch_all_tac, (x4092 : @tactics.Goal) => @tactics_ext2.type_then(t4091, fn(x4090 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4087 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x4087))((fn(x4088 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4089 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4088, x4089)
      }
    })(x4090))
  }, x4092), t4163, t4162, t4161, @tactics.disch_tac, (x4094 : @tactics.Goal) => @tactics_ext2.type_then(t4093, @tactics_ext.subgoal_tac, x4094), t4160, t4159, t4158, t4157, t4156, @tactics.all_tac, (x4099 : @tactics.Goal) => @tactics_ext2.type_then(t4098, (x4095 : @kernel.Term) => @tactics.exists_tac(x4095), x4099), t4155, @tactics.gen_tac, t4154, t4153, (x4101 : @tactics.Goal) => @tactics_ext2.type_then(t4100, @class.asm_cases_tac, x4101), (x4103 : @tactics.Goal) => @tactics_ext2.type_then(t4102, @tactics_ext.subgoal_tac, x4103), t4152, (x4104 : @tactics.Goal) => @tactics_ext2.und(8L, x4104), (x4105 : @tactics.Goal) => @tactics_ext2.und(1L, x4105), t4151, @tactics_ext.disch_all_tac, (x4107 : @tactics.Goal) => @tactics_ext2.type_then(t4106, @tactics_ext.subgoal_tac, x4107), t4150, t4149, t4148, t4147, t4146, t4145, t4144, @tactics_ext.disch_all_tac, t4143, t4142, (x4110 : @tactics.Goal) => @tactics_ext2.type_then(t4109, (x4108 : @kernel.Term) => @tactics_ext2.x_cho(10L, x4108), x4110), t4141, t4140, t4139, (x4115 : @tactics.Goal) => @tactics_ext2.type_then(t4114, (x4111 : @kernel.Term) => @tactics.exists_tac(x4111), x4115), t4138, t4137, t4136, (x4120 : @tactics.Goal) => @tactics_ext2.type_then(t4119, (x4116 : @kernel.Term) => @tactics.exists_tac(x4116), x4120), t4135, t4134, @tactics_ext2.proof_by_contr_tac, t4133, (x4122 : @tactics.Goal) => @tactics_ext2.type_then(t4121, @tactics_ext.subgoal_tac, x4122), t4132, t4131, t4130, t4129, @tactics.disch_tac, t4128, t4127, t4126, t4125])
  thm_store.set("finite_inters", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ V : ((A) -> Bool) -> Bool, euclid_topology_(U) && euclid_compact(U, UNIONS(U)) && INTERS(V) == {} && (∀ u : (A) -> Bool, V(u) → euclid_closed_(U, u)) → (∃ W : ((A) -> Bool) -> Bool, SUBSET(W, V) && FINITE(W) && INTERS(W) == {})"), t4209))
}

///|
/// cauchy_subseq_sublemma
fn step_221() -> Unit raise {
  let t4265 = @simp.asm_rewrite_tac(@list.List([]))
  let t4263 = @term_syntax.parse_term("(cond : _)")
  let t4258 = @term_syntax.parse_term("(sn : _)")
  let t4253 = @term_syntax.parse_term("(Cn : _)")
  let t4248 = @term_syntax.parse_term("(R : _)")
  let t4266 = @tactics_ext2.rewr(13L)
  let t4267 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t4268 = @simp.asm_rewrite_tac(@list.List([]))
  let t4269 = @tactics_ext2.rewr(5L)
  let t4243 = @term_syntax.parse_term("(n : Num)")
  let t4270 = @tactics_ext2.use_(13L, (x4244 : @kernel.Thm) => @bool.spec(t4243, x4244))
  let t4271 = @sets.set_tac(@list.List([@sets.thm("SUBSET")]))
  let t4272 = @simp.asm_rewrite_tac(@list.List([]))
  let t4241 = @term_syntax.parse_term("∀ n : _, SUBSET((Cn : (_, _) -> Bool)(n), (X : (_) -> Bool)) && (cond : (((_) -> Bool, _), _) -> Bool)((Cn(n), (sn : (_) -> _)(n)), n)")
  let t4273 = @tactics_ext2.kill(5L)
  let t4274 = @tactics_ext2.kill(3L)
  let t4275 = @tactics_ext2.kill(7L)
  let t4276 = @tactics_ext2.kill(8L)
  let t4277 = @tactics_ext2.kill(15L)
  let t4278 = @tactics_ext2.kill(16L)
  let t4279 = @tactics_ext2.kill(11L)
  let t4280 = @tactics_ext2.kill(14L)
  let t4281 = @tactics_ext2.kill(12L)
  let t4282 = @tactics_ext.h_rewrite_rule(@list.List([(x4239 : @tactics.Goal) => @tactics_ext.hyp("11", x4239)]), (x4240 : @tactics.Goal) => @tactics_ext.hyp("14", x4240))
  let t4283 = @simp.rewrite_tac(@list.List([@pair.thm("PAIR")]))
  let t4284 = @analysis.expand_tac("Cn")
  let t4285 = @analysis.expand_tac("sn")
  let t4286 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ n : Num, (fn_ : (Num) -> ((A) -> Bool, Num))(n) == ((Cn : (Num, A) -> Bool)(n), (sn : (Num) -> Num)(n))"))
  let t4287 = @tactics_ext2.kill(11L)
  let t4288 = @tactics_ext2.kill(13L)
  let t4289 = @meson.meson_tac(@list.List([@pair.thm("FST"), @pair.thm("SND")]))
  let t4290 = @analysis.expand_tac("Cn")
  let t4291 = @analysis.expand_tac("sn")
  let t4292 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("(sn : (Num) -> Num)(0) == 0 && (Cn : (Num, A) -> Bool)(0) == (X : (A) -> Bool)"))
  let t4293 = @simp.abbrev_tac(@term_syntax.parse_term("(Cn : (Num, A) -> Bool) == ((i : Num) => FST((fn_ : (Num) -> ((A) -> Bool, Num))(i)))"))
  let t4294 = @simp.abbrev_tac(@term_syntax.parse_term("(sn : (Num) -> Num) == ((i : Num) => SND((fn_ : (Num) -> ((A) -> Bool, Num))(i)))"))
  let t4295 = @tactics_ext2.use_(14L, @bool.gen_all)
  let t4296 = @tactics_ext.h_rewrite_rule(@list.List([fn(x4236 : @tactics.Goal) -> @kernel.Thm raise {
    @equal.gsym(((x4235 : @tactics.Goal) => @tactics_ext.hyp("12", x4235))(x4236))
  }]), (x4237 : @tactics.Goal) => @tactics_ext.hyp("11", x4237))
  let t4297 = @tactics_ext2.and_(12L)
  let t4233 = @term_syntax.parse_term("(fn_ : (Num) -> ((A) -> Bool, Num))((n : Num))")
  let t4298 = @tactics_ext2.use_(11L, (x4234 : @kernel.Thm) => @bool.spec(t4233, x4234))
  let t4231 = @term_syntax.parse_term("(n : Num)")
  let t4299 = @tactics_ext2.use_(11L, (x4232 : @kernel.Thm) => @bool.spec(t4231, x4232))
  let t4229 = @tactics_ext2.quant_left_conv("n")
  let t4300 = @tactics_ext2.use_(11L, (x4230 : @kernel.Thm) => @equal.conv_rule(t4229, x4230))
  let t4301 = @tactics_ext2.cho(12L)
  let t4228 = @term_syntax.parse_term("(cs' : (((A) -> Bool, Num), Num) -> ((A) -> Bool, Num))")
  let t4302 = @tactics.assume_tac(@bool.ispecl(@list.List([@term_syntax.parse_term("((X : (A) -> Bool), 0)"), t4228]), @nums.thm("num_RECURSION")))
  let t4303 = @tactics_ext2.cho(11L)
  let t4304 = @tactics_ext2.use_(11L, @simp.rewrite_rule(@list.List([@class.thm("SKOLEM_THM")])))
  let t4305 = @simp.asm_rewrite_tac(@list.List([]))
  let t4306 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t4307 = @analysis.expand_tac("cond")
  let t4308 = @simp.asm_rewrite_tac(@list.List([@pair.thm("FST"), @pair.thm("SND")]))
  let t4309 = @tactics.exists_tac(@term_syntax.parse_term("((C' : (A) -> Bool), (s' : Num))"))
  let t4310 = @tactics_ext2.cho(0L)
  let t4311 = @tactics_ext2.cho(0L)
  let t4312 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("subsequence_rec")))
  let t4313 = @tactics_ext2.join(0L, 1L)
  let t4314 = @tactics_ext2.join(1L, 2L)
  let t4315 = @tactics_ext2.join(2L, 10L)
  let t4316 = @tactics_ext2.join(12L, 10L)
  let t4317 = @tactics_ext2.join(10L, 13L)
  let t4226 = @equal.top_depth_conv(@pair.gen_beta_conv)
  let t4318 = @tactics_ext2.use_(13L, (x4227 : @kernel.Thm) => @equal.conv_rule(t4226, x4227))
  let t4224 = @equal.subs_conv(@list.List([@equal.gsym(@bool.ispec(@term_syntax.parse_term("(cs : ((A) -> Bool, Num))"), @pair.thm("PAIR")))]))
  let t4319 = @tactics_ext2.use_(13L, (x4225 : @kernel.Thm) => @equal.conv_rule(t4224, x4225))
  let t4320 = @tactics_ext.h_rewrite_rule(@list.List([fn(x4222 : @tactics.Goal) -> @kernel.Thm raise {
    @equal.gsym(((x4221 : @tactics.Goal) => @tactics_ext.hyp("6", x4221))(x4222))
  }]), (x4223 : @tactics.Goal) => @tactics_ext.hyp("11", x4223))
  let t4321 = @tactics_ext2.and_(11L)
  let t4322 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("cs'"))
  let t4323 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ cs : ((A) -> Bool, Num), ∀ n : Num, ∃ cs' : ((A) -> Bool, Num), SUBSET(FST(cs), (X : (A) -> Bool)) && (cond : (((A) -> Bool, Num), Num) -> Bool)(cs, n) → SUBSET(FST(cs'), FST(cs)) && SND(cs) < SND(cs') && cond(cs', SUC(n))"))
  let t4324 = @analysis.expand_tac("R")
  let t4325 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("real_of_num(0) < (R : Real)"))
  let t4326 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("num_infinite")]))
  let t4327 = @simp.asm_rewrite_tac(@list.List([]))
  let t4328 = @tactics.disch_then(@tactics_ext2.rewrt_tac)
  let t4329 = @simp.asm_rewrite_tac(@list.List([]))
  let t4330 = @simp.rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM"), @sets.thm("UNIV")]))
  let t4331 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t4332 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("{(j : Num) | (X : (A) -> Bool)((f : (Num) -> A)(j))} == UNIV"))
  let t4333 = @simp.asm_rewrite_tac(@list.List([]))
  let t4334 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@float.thm("TWOPOW_0")])), @tactics_ext2.reduce_tac)
  let t4335 = @meson.asm_meson_tac(@list.List([]))
  let t4336 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ x : Num, (X : (A) -> Bool)((f : (Num) -> A)(x))"))
  let t4337 = @tactics_ext2.use_(2L, (x4219 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.name_conflict_conv, x4219))
  let t4338 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t4339 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("sequence"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN_UNIV")])))
  let t4340 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t4341 = @analysis.expand_tac("cond")
  let t4342 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t4343 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("SUBSET((X : (A) -> Bool), X) && (cond : (((A) -> Bool, Num), Num) -> Bool)((X, 0), 0)"))
  let t4344 = @simp.abbrev_tac(@term_syntax.parse_term("(R : Real) == real_of_num(2) * (r' : Real)"))
  let t4345 = @simp.abbrev_tac(@term_syntax.parse_term("(cond : (((A) -> Bool, Num), Num) -> Bool) == fn { (C, s) => (n : Num) => !FINITE({(j : Num) | C((f : (Num) -> A)(j))}) && C(f(s)) && (∀ x : A, ∀ y : A, C(x) && C(y) → (d : (A, A) -> Real)(x, y) < real_of_num(2) * (r' : Real) * twopow(-int_of_num(n))) }"))
  let t4346 = @simp.asm_rewrite_tac(@list.List([]))
  let t4347 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("BALL_DIST")))
  let t4348 = @tactics_ext2.join(0L, 8L)
  let t4349 = @tactics_ext2.join(9L, 8L)
  let t4350 = @tactics_ext.h_match_mp((x4217 : @tactics.Goal) => @tactics_ext.hyp("7", x4217))((x4218 : @tactics.Goal) => @tactics_ext.hyp("4", x4218))
  let t4351 = @tactics_ext.h_match_mp((x4215 : @tactics.Goal) => @tactics_ext.hyp("3", x4215))((x4216 : @tactics.Goal) => @tactics_ext.hyp("6", x4216))
  let t4213 = @term_syntax.parse_term("(y : A)")
  let t4352 = @tactics_ext2.use_(3L, (x4214 : @kernel.Thm) => @bool.spec(t4213, x4214))
  let t4211 = @term_syntax.parse_term("(x : A)")
  let t4353 = @tactics_ext2.use_(7L, (x4212 : @kernel.Thm) => @bool.spec(t4211, x4212))
  let t4354 = @tactics_ext2.copy(3L)
  let t4355 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t4356 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("∀ x : A, ∀ y : A, (X : (A) -> Bool)(x) && X(y) → (d : (A, A) -> Real)(x, y) < real_of_num(2) * (r' : Real)"))
  let t4357 = @tactics_ext2.kill(4L)
  let t4358 = @tactics_ext2.kill(6L)
  let t4359 = @tactics_ext2.use_(3L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t4360 = @tactics_ext2.join(3L, 7L)
  let t4361 = @simp.asm_simp_tac(@list.List([thm_store.get("open_ball_nest")]))
  let t4362 = @tactics_ext.subgoal_tac(@term_syntax.parse_term("SUBSET(euclid_open_ball(((X : (A) -> Bool), (d : (A, A) -> Real)), (a : A), (r : Real)), euclid_open_ball((X, d), a, (r' : Real)))"))
  let t4363 = @simp.abbrev_tac(@term_syntax.parse_term("(r' : Real) == real_of_num(1) + abs((r : Real))"))
  let t4364 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < real_of_num(1) + abs((r : Real))")))
  let t4365 = @tactics.assume_tac(@calc_rat.real_arith(@term_syntax.parse_term("(r : Real) < real_of_num(1) + abs(r)")))
  let t4366 = @tactics_ext2.cho(3L)
  let t4367 = @tactics_ext2.cho(3L)
  let t4368 = @tactics_ext2.use_(3L, @drule.match_mp(thm_store.get("totally_bounded_bounded")))
  let t4369 = @tactics_ext2.join(4L, 3L)
  let t4210 = @tactics_ext2.copy(1L)
  let t4370 = @list.List([@tactics_ext.disch_all_tac, @tactics.then_tac(@tactics_ext2.copy(0L), t4210), t4369, t4368, t4367, t4366, @tactics.all_tac, @tactics.all_tac, t4365, t4364, t4363, t4362, t4361, @tactics.disch_tac, t4360, t4359, t4358, t4357, @tactics.all_tac, t4356, @tactics_ext.disch_all_tac, t4355, t4354, t4353, t4352, t4351, t4350, t4349, t4348, t4347, t4346, @tactics.disch_tac, t4345, t4344, @tactics.all_tac, @tactics.all_tac, t4343, t4342, t4341, t4340, t4339, t4338, t4337, t4336, t4335, @tactics_ext2.reduce_tac, t4334, t4333, @tactics.disch_tac, t4332, t4331, t4330, t4329, t4328, t4327, t4326, @tactics.all_tac, t4325, t4324, (x4220 : @tactics.Goal) => @tactics_ext2.und(5L, x4220), @calc_rat.real_arith_tac, @tactics_ext.disch_all_tac, t4323, @tactics_ext.disch_all_tac, t4322, @tactics.disch_tac, t4321, t4320, t4319, t4318, t4317, t4316, t4315, t4314, t4313, t4312, t4311, t4310, t4309, t4308, t4307, t4306, t4305, @tactics.disch_tac, @tactics.all_tac, t4304, t4303, t4302, t4301, @tactics.all_tac, t4300, t4299, t4298, t4297, t4296, t4295, t4294, t4293, t4292, t4291, t4290, (x4238 : @tactics.Goal) => @tactics_ext2.und(13L, x4238), t4289, @tactics.disch_tac, t4288, t4287, t4286, t4285, t4284, t4283, @tactics.disch_tac, t4282, t4281, t4280, t4279, t4278, t4277, @tactics.all_tac, @tactics.all_tac, t4276, t4275, t4274, t4273, @tactics.all_tac, (x4242 : @tactics.Goal) => @tactics_ext2.type_then(t4241, @tactics_ext.subgoal_tac, x4242), @nums.induct_tac, t4272, t4271, t4270, t4269, t4268, t4267, @tactics.disch_tac, t4266, @tactics.all_tac, (x4249 : @tactics.Goal) => @tactics_ext2.type_then(t4248, (x4245 : @kernel.Term) => @tactics.exists_tac(x4245), x4249), (x4254 : @tactics.Goal) => @tactics_ext2.type_then(t4253, (x4250 : @kernel.Term) => @tactics.exists_tac(x4250), x4254), (x4259 : @tactics.Goal) => @tactics_ext2.type_then(t4258, (x4255 : @kernel.Term) => @tactics.exists_tac(x4255), x4259), (x4264 : @tactics.Goal) => @tactics_ext2.type_then(t4263, (x4260 : @kernel.Term) => @tactics.exists_tac(x4260), x4264), t4265])
  thm_store.set("cauchy_subseq_sublemma", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ f : (Num) -> A, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) && euclid_sequence(X, f) → (∃ R : Real, ∃ Cn : (Num, A) -> Bool, ∃ sn : (Num) -> Num, ∃ cond : (((A) -> Bool, Num), Num) -> Bool, real_of_num(0) < R && (∀ x : A, ∀ y : A, X(x) && X(y) → d(x, y) < R) && cond((X, 0), 0) && sn(0) == 0 && Cn(0) == X && (∀ n : Num, SUBSET(Cn(n), X) && cond((Cn(n), sn(n)), n)) && (∀ n : Num, SUBSET(Cn(SUC(n)), Cn(n)) && sn(n) < sn(SUC(n))) && fn { (C, s) => (n : Num) => !FINITE({(j : Num) | C(f(j))}) && C(f(s)) && (∀ x : A, ∀ y : A, C(x) && C(y) → d(x, y) < R * twopow(-int_of_num(n))) } == cond)"), t4370))
}

///|
/// subseq_cauchy
fn step_222() -> Unit raise {
  let t4434 = @term_syntax.parse_term("(c : _) == (d : (_, _) -> _)((x : _), (f : (_) -> _)((i : _)))")
  let t4432 = @term_syntax.parse_term("(b : _) == (d : (_, _) -> _)((x : _), (f : (_) -> _)((s : (Num) -> _)((n : Num) + (n' : Num))))")
  let t4430 = @term_syntax.parse_term("(a : _) == (d : (_, _) -> _)((f : (_) -> _)((s : (Num) -> _)((n : Num) + (n' : Num))), f((i : _)))")
  let t4436 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(eps : Real)"), @analysis.thm("REAL_HALF_DOUBLE")))
  let t4437 = @tactics_ext2.rewr(9L)
  let t4438 = @tactics_ext2.use_(1L, @drule.match_mp(thm_store.get("sequence_in")))
  let t4439 = @tactics_ext2.rewr(9L)
  let t4440 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t4419 = @term_syntax.parse_term("(f : (_) -> _)((i : _))")
  let t4420 = @term_syntax.parse_term("(f : (_) -> _)((s : (Num) -> _)((n : Num) + (n' : Num)))")
  let t4421 = @term_syntax.parse_term("(x : _)")
  let t4422 = @term_syntax.parse_term("(d : _)")
  let t4425 = @list.List([@term_syntax.parse_term("(X : _)"), t4422, t4421, t4420, t4419])
  let t4441 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")])))
  let t4442 = @tactics_ext2.rewr(2L)
  let t4443 = @meson.asm_meson_tac(@list.List([@arith.thm("LE_TRANS"), @int.arith_rule(@term_syntax.parse_term("(n' : Num) <= (n : Num) + n'"))]))
  let t4417 = @term_syntax.parse_term("(n : Num) + (n' : Num)")
  let t4444 = @tactics_ext2.use_(3L, @drule.match_mp(@analysis.thm("SEQ_SUBLE")))
  let t4411 = @term_syntax.parse_term("(n' : Num) <= (s : (Num) -> Num)((n : Num) + n')")
  let t4409 = @term_syntax.parse_term("(i : _)")
  let t4403 = @term_syntax.parse_term("(s : (Num) -> _)((n : Num) + (n' : Num))")
  let t4445 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) <= n + (n' : Num)"))])))
  let t4397 = @term_syntax.parse_term("(n : Num) + (n' : Num)")
  let t4391 = @term_syntax.parse_term("(n' : _)")
  let t4446 = @tactics_ext2.rewr(4L)
  let t4447 = @tactics_ext2.rewr(2L)
  let t4448 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@analysis.thm("REAL_LT_HALF1")])))
  let t4449 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@analysis.thm("REAL_LT_HALF1")])))
  let t4450 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("n"))
  let t4451 = @tactics_ext2.cho(2L)
  let t4452 = @tactics_ext2.cho(4L)
  let t4386 = @term_syntax.parse_term("(eps : Real) / real_of_num(2)")
  let t4380 = @term_syntax.parse_term("(eps : Real) / real_of_num(2)")
  let t4453 = @tactics_ext2.and_(4L)
  let t4454 = @simp.asm_rewrite_tac(@list.List([]))
  let t4374 = @term_syntax.parse_term("(x : _)")
  let t4455 = @tactics_ext2.cho(4L)
  let t4456 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("cauchy_seq"), thm_store.get("converge"), thm_store.get("sequence_in")])), @tactics_ext.disch_all_tac, t4455, (x4375 : @tactics.Goal) => @tactics_ext2.type_then(t4374, (x4371 : @kernel.Term) => @tactics.exists_tac(x4371), x4375), t4454, @tactics_ext.disch_all_tac, t4453, (x4381 : @tactics.Goal) => @tactics_ext2.type_then(t4380, fn(x4379 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4376 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x4376))((fn(x4377 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4378 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4377, x4378)
      }
    })(x4379))
  }, x4381), (x4387 : @tactics.Goal) => @tactics_ext2.type_then(t4386, fn(x4385 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4382 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x4382))((fn(x4383 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4384 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4383, x4384)
      }
    })(x4385))
  }, x4387), t4452, t4451, t4450, @tactics_ext.disch_all_tac, t4449, t4448, t4447, t4446, (x4392 : @tactics.Goal) => @tactics_ext2.type_then(t4391, (x4388 : @kernel.Term) => @tactics.exists_tac(x4388), x4392), @tactics_ext.disch_all_tac, (x4398 : @tactics.Goal) => @tactics_ext2.type_then(t4397, fn(x4396 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4393 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x4393))((fn(x4394 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4395 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4394, x4395)
      }
    })(x4396))
  }, x4398), t4445, (x4404 : @tactics.Goal) => @tactics_ext2.type_then(t4403, fn(x4402 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4399 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x4399))((fn(x4400 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4401 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4400, x4401)
      }
    })(x4402))
  }, x4404), (x4410 : @tactics.Goal) => @tactics_ext2.type_then(t4409, fn(x4408 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4405 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x4405))((fn(x4406 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4407 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4406, x4407)
      }
    })(x4408))
  }, x4410), (x4412 : @tactics.Goal) => @tactics_ext2.type_then(t4411, @tactics_ext.subgoal_tac, x4412), t4444, (x4418 : @tactics.Goal) => @tactics_ext2.type_then(t4417, fn(x4416 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4413 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x4413))((fn(x4414 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4415 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4414, x4415)
      }
    })(x4416))
  }, x4418), t4443, @tactics.disch_tac, t4442, t4441, (x4426 : @tactics.Goal) => @tactics_ext2.typel_then(t4425, fn(x4423 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x4423
    @tactics.assume_tac(@bool.ispecl(t, thm_store.get("metric_space_triangle")))
  }, x4426), t4440, t4439, t4438, t4437, (x4427 : @tactics.Goal) => @tactics_ext2.und(9L, x4427), (x4428 : @tactics.Goal) => @tactics_ext2.und(4L, x4428), (x4429 : @tactics.Goal) => @tactics_ext2.und(2L, x4429), t4436, (x4431 : @tactics.Goal) => @tactics_ext2.type_then(t4430, @simp.abbrev_tac, x4431), (x4433 : @tactics.Goal) => @tactics_ext2.type_then(t4432, @simp.abbrev_tac, x4433), (x4435 : @tactics.Goal) => @tactics_ext2.type_then(t4434, @simp.abbrev_tac, x4435), @calc_rat.real_arith_tac])
  thm_store.set("subseq_cauchy", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ f : (Num) -> A, ∀ s : (Num) -> Num, euclid_metric_space((X, d)) && euclid_cauchy_seq((X, d), f) && subseq(s) && euclid_converge((X, d), o(f, s)) → euclid_converge((X, d), f)"), t4456))
}

///|
/// compact_complete
fn step_223() -> Unit raise {
  let t4553 = @meson.meson_tac(@list.List([thm_store.get("BALL_DIST_CLOSED")]))
  let t4554 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t4550 = @term_syntax.parse_term("(r : Real) == (R : Real) * twopow(-int_of_num((n : Num)))")
  let t4555 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC"))]))
  let t4556 = @meson.asm_meson_tac(@list.List([@sets.thm("IN"), @trivia.thm("o_DEF"), @sets.thm("SUBSET")]))
  let t4557 = @tactics_ext2.use_(0L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t4558 = @tactics_ext2.join(21L, 18L)
  let t4559 = @tactics_ext2.kill(4L)
  let t4560 = @tactics_ext2.kill(5L)
  let t4561 = @tactics_ext2.kill(3L)
  let t4562 = @tactics_ext2.kill(2L)
  let t4563 = @tactics_ext2.kill(0L)
  let t4564 = @tactics_ext2.kill(1L)
  let t4547 = @term_syntax.parse_term("IN(o((f : (_) -> _), (sn : (Num) -> _), (i : Num)), euclid_closed_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), f(sn((n : Num))), (R : Real) * twopow(-int_of_num(n))))")
  let t4565 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t4566 = @analysis.expand_tac("cond")
  let t4567 = @tactics_ext2.and_(12L)
  let t4544 = @term_syntax.parse_term("(i : Num)")
  let t4568 = @tactics_ext2.use_(12L, (x4545 : @kernel.Thm) => @bool.spec(t4544, x4545))
  let t4569 = @meson.meson_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_SUC2")]))
  let t4540 = @term_syntax.parse_term("SUBSET((Cn : (_, _) -> Bool)((i : _)), Cn((n : _)))")
  let t4570 = @meson.meson_tac(@list.List([@sets.thm("IN"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y"))]))
  let t4571 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t4572 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t4573 = @analysis.expand_tac("cond")
  let t4537 = @term_syntax.parse_term("(n : Num)")
  let t4574 = @tactics_ext2.use_(12L, (x4538 : @kernel.Thm) => @bool.spec(t4537, x4538))
  let t4575 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), thm_store.get("closed_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4535 = @term_syntax.parse_term("SUBSET((Cn : (Num, _) -> Bool)((n : Num)), euclid_closed_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (f : (_) -> _)((sn : (Num) -> _)(n)), (R : Real) * twopow(-int_of_num(n))))")
  let t4576 = @tactics_ext2.rewr(15L)
  let t4533 = @term_syntax.parse_term("(n : Num)")
  let t4577 = @tactics_ext2.use_(15L, (x4534 : @kernel.Thm) => @bool.spec(t4533, x4534))
  let t4578 = @tactics_ext2.left(15L, "n'")
  let t4579 = @tactics_ext2.use_(15L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t4531 = @term_syntax.parse_term("euclid_closed_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (f : (_) -> _)((sn : (Num) -> _)((n : Num))), (R : Real) * twopow(-int_of_num(n)))")
  let t4580 = @tactics_ext2.use_(15L, @simp.rewrite_rule(@list.List([@sets.thm("IN_INTERS")])))
  let t4581 = @tactics.match_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) <= (a : Real) → a < (b : Real) → x < b")))
  let t4582 = @tactics_ext2.rewr(18L)
  let t4583 = @simp.asm_rewrite_tac(@list.List([]))
  let t4584 = @tactics.match_mp_tac(@real_ext.thm("REAL_PROP_POS_MUL2"))
  let t4524 = @term_syntax.parse_term("real_of_num(0) < real_of_num(2) * (R : Real)")
  let t4522 = @term_syntax.parse_term("(n : _)")
  let t4585 = @tactics_ext2.rewr(18L)
  let t4586 = @tactics_ext2.cho(18L)
  let t4514 = @term_syntax.parse_term("(eps : _)")
  let t4517 = @list.List([@term_syntax.parse_term("real_of_num(2) * (R : Real)"), t4514])
  let t4587 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("n"))
  let t4588 = @simp.asm_rewrite_tac(@list.List([]))
  let t4589 = @tactics_ext2.use_(15L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t4590 = @tactics_ext2.use_(15L, @simp.rewrite_rule(@list.List([@sets.thm("IN"), thm_store.get("closed_ball")])))
  let t4512 = @term_syntax.parse_term("0")
  let t4591 = @tactics_ext2.left(15L, "n")
  let t4592 = @tactics_ext2.use_(15L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t4506 = @term_syntax.parse_term("euclid_closed_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (f : (_) -> _)((sn : (Num) -> _)(0)), (R : Real) * twopow(-int_of_num(0)))")
  let t4593 = @tactics_ext2.use_(15L, @simp.rewrite_rule(@list.List([@sets.thm("IN_INTERS")])))
  let t4594 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t4500 = @term_syntax.parse_term("(u : _)")
  let t4595 = @tactics_ext2.cho(15L)
  let t4596 = @tactics_ext2.use_(15L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t4597 = @simp.asm_rewrite_tac(@list.List([@sets.thm("NOT_IN_EMPTY")]))
  let t4598 = @meson.meson_tac(@list.List([]))
  let t4599 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t4600 = @analysis.expand_tac("cond")
  let t4601 = @tactics_ext2.and_(12L)
  let t4494 = @term_syntax.parse_term("(a : Num)")
  let t4602 = @tactics_ext2.use_(12L, (x4495 : @kernel.Thm) => @bool.spec(t4494, x4495))
  let t4603 = @tactics.disch_then(@tactics.match_mp_tac)
  let t4604 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t4605 = @meson.meson_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_SUC2")]))
  let t4490 = @term_syntax.parse_term("SUBSET((Cn : (_, _) -> Bool)((a : _)), Cn((m : _)))")
  let t4606 = @tactics.disch_then(@tactics.match_mp_tac)
  let t4607 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t4608 = @meson.meson_tac(@list.List([@sets.thm("IN"), @calc_rat.real_arith(@term_syntax.parse_term("(x : Real) < (y : Real) → x <= y"))]))
  let t4609 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t4610 = @tactics.conv_tac(@equal.top_depth_conv(@pair.gen_beta_conv))
  let t4611 = @analysis.expand_tac("cond")
  let t4487 = @term_syntax.parse_term("(m : Num)")
  let t4612 = @tactics_ext2.use_(12L, (x4488 : @kernel.Thm) => @bool.spec(t4487, x4488))
  let t4613 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), thm_store.get("closed_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4485 = @term_syntax.parse_term("SUBSET((Cn : (Num, _) -> Bool)((m : Num)), euclid_closed_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (f : (_) -> _)((sn : (Num) -> _)(m)), (R : Real) * twopow(-int_of_num(m))))")
  let t4614 = @tactics_ext2.rewr(20L)
  let t4615 = @tactics_ext2.use_(20L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t4483 = @term_syntax.parse_term("(m : Num)")
  let t4616 = @tactics_ext2.use_(20L, (x4484 : @kernel.Thm) => @bool.spec(t4483, x4484))
  let t4617 = @tactics_ext2.x_cho(19L, @term_syntax.parse_term("(m : Num)"))
  let t4618 = @tactics_ext2.rewr(19L)
  let t4619 = @tactics_ext2.use_(19L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t4481 = @term_syntax.parse_term("(t : _)")
  let t4620 = @tactics_ext2.use_(19L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")])))
  let t4621 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t4622 = @simp.rewrite_tac(@list.List([@sets.thm("IN_INTERS")]))
  let t4475 = @term_syntax.parse_term("IN((f : (_) -> _)((sn : (_) -> _)((a : _))), INTERS((W : ((_) -> Bool) -> Bool)))")
  let t4623 = @tactics_ext2.cho(20L)
  let t4473 = @simp.rewr_conv(@sets.thm("num_FINITE"))
  let t4624 = @tactics_ext2.use_(20L, (x4474 : @kernel.Thm) => @equal.conv_rule(t4473, x4474))
  let t4625 = @tactics_ext2.and_(19L)
  let t4626 = @tactics_ext2.and_(19L)
  let t4627 = @tactics_ext2.cho(19L)
  let t4628 = @tactics_ext2.use_(19L, @drule.match_mp(@sets.thm("FINITE_SUBSET_IMAGE_IMP")))
  let t4629 = @tactics_ext2.join(20L, 19L)
  let t4630 = @tactics_ext2.and_(16L)
  let t4631 = @tactics_ext2.and_(16L)
  let t4632 = @tactics_ext2.rewr(16L)
  let t4633 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @tactics_ext2.inr(@sets.thm("IN_IMAGE")), @sets.thm("UNIV")]))
  let t4634 = @tactics.match_mp_tac(@class.thm("EQ_EXT"))
  let t4471 = @term_syntax.parse_term("{(z : (_) -> Bool) | ∃ n : Num, z == euclid_closed_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (f : (_) -> _)((sn : (Num) -> _)(n)), (R : Real) * twopow(-int_of_num(n)))} == IMAGE((n : Num) => euclid_closed_ball((X, d), f(sn(n)), R * twopow(-int_of_num(n))), UNIV)")
  let t4635 = @tactics_ext2.cho(16L)
  let t4636 = @tactics_ext2.rewr(16L)
  let t4637 = @meson.asm_meson_tac(@list.List([thm_store.get("closed_ball_closed")]))
  let t4638 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4639 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_top")]))
  let t4640 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions"))]))
  let t4469 = @term_syntax.parse_term("euclid_topology_(euclid_top_of_metric(((X : (_) -> Bool), (d : (_, _) -> Real)))) && euclid_compact(euclid_top_of_metric((X, d)), UNIONS(euclid_top_of_metric((X, d)))) && (∀ u : (_) -> Bool, {(z : (_) -> Bool) | ∃ n : Num, z == euclid_closed_ball((X, d), (f : (_) -> _)((sn : (Num) -> _)(n)), (R : Real) * twopow(-int_of_num(n)))}(u) → euclid_closed_(euclid_top_of_metric((X, d)), u))")
  let t4641 = @tactics_ext2.rewr(16L)
  let t4464 = @term_syntax.parse_term("{(z : (_) -> Bool) | ∃ n : Num, z == euclid_closed_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (f : (_) -> _)((sn : (Num) -> _)(n)), (R : Real) * twopow(-int_of_num(n)))}")
  let t4467 = @list.List([@term_syntax.parse_term("euclid_top_of_metric(((X : (_) -> Bool), (d : (_, _) -> Real)))"), t4464])
  let t4642 = @tactics_ext2.rewr(15L)
  let t4462 = @term_syntax.parse_term("!(INTERS({(z : (_) -> Bool) | ∃ n : Num, z == euclid_closed_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (f : (_) -> _)((sn : (Num) -> _)(n)), (R : Real) * twopow(-int_of_num(n)))}) == {})")
  let t4643 = @meson.asm_meson_tac(@list.List([]))
  let t4644 = @simp.rewrite_tac(@list.List([@analysis.thm("SUBSEQ_SUC")]))
  let t4645 = @simp.asm_rewrite_tac(@list.List([thm_store.get("converge")]))
  let t4460 = @term_syntax.parse_term("(sn : _)")
  let t4646 = @tactics.match_mp_tac(thm_store.get("subseq_cauchy"))
  let t4647 = @tactics_ext2.and_(6L)
  let t4648 = @tactics_ext2.and_(6L)
  let t4649 = @tactics_ext2.and_(6L)
  let t4650 = @tactics_ext2.and_(6L)
  let t4651 = @tactics_ext2.and_(6L)
  let t4652 = @tactics_ext2.and_(6L)
  let t4653 = @tactics_ext2.and_(6L)
  let t4654 = @tactics_ext2.cho(6L)
  let t4655 = @tactics_ext2.cho(6L)
  let t4656 = @tactics_ext2.cho(6L)
  let t4657 = @tactics_ext2.cho(6L)
  let t4658 = @tactics_ext2.use_(6L, @drule.match_mp(thm_store.get("cauchy_subseq_sublemma")))
  let t4659 = @tactics_ext2.join(6L, 7L)
  let t4660 = @tactics_ext2.join(7L, 8L)
  let t4661 = @tactics_ext2.copy(5L)
  let t4662 = @tactics_ext2.copy(3L)
  let t4663 = @tactics_ext2.copy(0L)
  let t4664 = @tactics_ext2.and_(4L)
  let t4665 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([thm_store.get("cauchy_seq")])))
  let t4666 = @tactics_ext2.copy(2L)
  let t4667 = @tactics_ext2.use_(3L, @drule.match_mp(thm_store.get("compact_totally_bounded")))
  let t4668 = @tactics_ext2.join(3L, 4L)
  let t4669 = @tactics_ext2.copy(1L)
  let t4670 = @tactics_ext2.copy(0L)
  let t4671 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("complete")])), @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t4670, t4669, t4668, t4667, t4666, t4665, t4664, t4663, t4662, t4661, t4660, t4659, t4658, t4657, t4656, t4655, t4654, t4653, t4652, t4651, t4650, t4649, t4648, t4647, @tactics.all_tac, t4646, (x4461 : @tactics.Goal) => @tactics_ext2.type_then(t4460, (x4457 : @kernel.Term) => @tactics.exists_tac(x4457), x4461), t4645, @tactics_ext2.subconj_tac, t4644, t4643, @tactics_ext.disch_all_tac, (x4463 : @tactics.Goal) => @tactics_ext2.type_then(t4462, @tactics_ext.subgoal_tac, x4463), @tactics_ext2.proof_by_contr_tac, t4642, (x4468 : @tactics.Goal) => @tactics_ext2.typel_then(t4467, fn(x4465 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x4465
    @tactics.assume_tac(@bool.ispecl(t, thm_store.get("finite_inters")))
  }, x4468), t4641, (x4470 : @tactics.Goal) => @tactics_ext2.type_then(t4469, @tactics_ext.subgoal_tac, x4470), t4640, t4639, t4638, t4637, @tactics.disch_tac, t4636, t4635, @tactics.all_tac, (x4472 : @tactics.Goal) => @tactics_ext2.type_then(t4471, @tactics_ext.subgoal_tac, x4472), t4634, @tactics.gen_tac, t4633, @tactics.disch_tac, t4632, t4631, t4630, t4629, t4628, t4627, t4626, t4625, t4624, t4623, (x4476 : @tactics.Goal) => @tactics_ext2.type_then(t4475, @tactics_ext.subgoal_tac, x4476), t4622, t4621, @tactics_ext.disch_all_tac, t4620, (x4482 : @tactics.Goal) => @tactics_ext2.type_then(t4481, fn(x4480 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4477 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(19L, x4477))((fn(x4478 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4479 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4478, x4479)
      }
    })(x4480))
  }, x4482), t4619, t4618, t4617, t4616, t4615, t4614, (x4486 : @tactics.Goal) => @tactics_ext2.type_then(t4485, @tactics_ext.subgoal_tac, x4486), t4613, t4612, (x4489 : @tactics.Goal) => @tactics_ext2.und(12L, x4489), t4611, t4610, t4609, t4608, t4607, t4606, @tactics.all_tac, (x4491 : @tactics.Goal) => @tactics_ext2.type_then(t4490, @tactics_ext.subgoal_tac, x4491), (x4492 : @tactics.Goal) => @tactics_ext2.und(13L, x4492), (x4493 : @tactics.Goal) => @tactics_ext2.und(20L, x4493), t4605, t4604, t4603, t4602, t4601, (x4496 : @tactics.Goal) => @tactics_ext2.und(12L, x4496), t4600, t4599, t4598, t4597, @tactics.disch_tac, @tactics.all_tac, t4596, t4595, (x4501 : @tactics.Goal) => @tactics_ext2.type_then(t4500, (x4497 : @kernel.Term) => @tactics.exists_tac(x4497), x4501), t4594, @tactics_ext2.subconj_tac, t4593, (x4507 : @tactics.Goal) => @tactics_ext2.type_then(t4506, fn(x4505 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4502 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(15L, x4502))((fn(x4503 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4504 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4503, x4504)
      }
    })(x4505))
  }, x4507), t4592, t4591, (x4513 : @tactics.Goal) => @tactics_ext2.type_then(t4512, fn(x4511 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4508 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(15L, x4508))((fn(x4509 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4510 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4509, x4510)
      }
    })(x4511))
  }, x4513), t4590, t4589, t4588, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t4587, @tactics_ext.disch_all_tac, (x4518 : @tactics.Goal) => @tactics_ext2.typel_then(t4517, fn(x4515 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t_1 = x4515
    @tactics.assume_tac(@bool.ispecl(t_1, @misc_defs_and_lemmas.thm("twopow_eps")))
  }, x4518), t4586, t4585, (x4523 : @tactics.Goal) => @tactics_ext2.type_then(t4522, (x4519 : @kernel.Term) => @tactics.exists_tac(x4519), x4523), @tactics_ext.disch_all_tac, (x4525 : @tactics.Goal) => @tactics_ext2.type_then(t4524, @tactics_ext.subgoal_tac, x4525), t4584, @tactics_ext2.reduce_tac, t4583, @int.arith_tac, @tactics_ext.disch_all_tac, t4582, (x4526 : @tactics.Goal) => @tactics_ext2.und(18L, x4526), t4581, t4580, (x4532 : @tactics.Goal) => @tactics_ext2.type_then(t4531, fn(x4530 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4527 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(15L, x4527))((fn(x4528 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4529 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4528, x4529)
      }
    })(x4530))
  }, x4532), t4579, t4578, t4577, t4576, (x4536 : @tactics.Goal) => @tactics_ext2.type_then(t4535, @tactics_ext.subgoal_tac, x4536), t4575, t4574, (x4539 : @tactics.Goal) => @tactics_ext2.und(12L, x4539), t4573, t4572, t4571, t4570, @tactics.disch_tac, (x4541 : @tactics.Goal) => @tactics_ext2.type_then(t4540, @tactics_ext.subgoal_tac, x4541), (x4542 : @tactics.Goal) => @tactics_ext2.und(13L, x4542), (x4543 : @tactics.Goal) => @tactics_ext2.und(19L, x4543), t4569, @tactics.all_tac, @tactics_ext.disch_all_tac, t4568, t4567, (x4546 : @tactics.Goal) => @tactics_ext2.und(12L, x4546), t4566, t4565, @tactics_ext.disch_all_tac, (x4548 : @tactics.Goal) => @tactics_ext2.type_then(t4547, @tactics_ext.subgoal_tac, x4548), t4564, t4563, t4562, t4561, t4560, t4559, t4558, t4557, @tactics.all_tac, t4556, t4555, (x4549 : @tactics.Goal) => @tactics_ext2.und(15L, x4549), (x4551 : @tactics.Goal) => @tactics_ext2.type_then(t4550, @simp.abbrev_tac, x4551), (x4552 : @tactics.Goal) => @tactics_ext2.und(0L, x4552), t4554, t4553])
  thm_store.set("compact_complete", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) && euclid_compact(euclid_top_of_metric((X, d)), X) → euclid_complete((X, d))"), t4671))
}

///|
/// countable_cover
fn step_224() -> Unit raise {
  let t4831 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t4829 = @term_syntax.parse_term("GABS((f : ((_, _)) -> _) => ∀ z : _, ∀ n : _, GEQ(f((z, n)), (A : (_, _) -> _)(z, n)))")
  let t4832 = @simp.asm_rewrite_tac(@list.List([]))
  let t4824 = @term_syntax.parse_term("(S : _)")
  let t4833 = @simp.asm_rewrite_tac(@list.List([]))
  let t4819 = @term_syntax.parse_term("(x : _)")
  let t4834 = @tactics_ext2.and_(13L)
  let t4835 = @tactics_ext2.rewr(13L)
  let t4836 = @simp.asm_rewrite_tac(@list.List([]))
  let t4813 = @term_syntax.parse_term("(t : _)")
  let t4837 = @simp.asm_rewrite_tac(@list.List([]))
  let t4808 = @term_syntax.parse_term("(n : Num) + 1")
  let t4803 = @term_syntax.parse_term("(z : _)")
  let t4838 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4839 = @analysis.expand_tac("S")
  let t4798 = @term_syntax.parse_term("(S : ((_, Num)) -> _)(((z : _), (n : Num) + 1))")
  let t4840 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")])))
  let t4791 = @term_syntax.parse_term("(n : Num) + 1")
  let t4795 = @list.List([@term_syntax.parse_term("(z : _)"), t4791])
  let t4841 = @meson.meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))
  let t4842 = @simp.asm_rewrite_tac(@list.List([]))
  let t4843 = @tactics_ext2.imatch_mp_tac(thm_store.get("ball_subset_ball"))
  let t4844 = @tactics.conv_tac(@equal.rand_conv(@simp.once_rewrite_conv(@list.List([@equal.gsym(thm_store.get("twopow_double"))]))))
  let t4788 = @term_syntax.parse_term("SUBSET(euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (z : _), twopow(-int_of_num((n : Num) + 1))), euclid_open_ball((X, d), (x : _), twopow(-int_of_num(n))))")
  let t4845 = @simp.asm_rewrite_tac(@list.List([]))
  let t4786 = @term_syntax.parse_term("(t : _)")
  let t4846 = @tactics_ext2.left_tac("A")
  let t4847 = @simp.rewrite_tac(@list.List([]))
  let t4781 = @term_syntax.parse_term("(n : Num) + 1")
  let t4848 = @tactics_ext2.left_tac("n'")
  let t4776 = @term_syntax.parse_term("(z : _)")
  let t4849 = @tactics_ext2.left_tac("z'")
  let t4850 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4851 = @analysis.expand_tac("S")
  let t4771 = @term_syntax.parse_term("(A : (_, Num) -> _)((z : _), (n : Num) + 1)")
  let t4766 = @term_syntax.parse_term("((z : _), (n : Num) + 1)")
  let t4852 = @tactics_ext2.left_tac("x")
  let t4853 = @tactics_ext2.left_tac("x")
  let t4854 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t4855 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4856 = @meson.asm_meson_tac(@list.List([thm_store.get("ball_symm")]))
  let t4761 = @term_syntax.parse_term("euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (z : _), twopow(-int_of_num((n : Num) + 1)), (x : _))")
  let t4857 = @meson.meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t4757 = @term_syntax.parse_term("(X : (_) -> _)((z : _))")
  let t4858 = @tactics_ext2.rewr(7L)
  let t4859 = @tactics_ext2.use_(20L, @equal.sym)
  let t4860 = @tactics_ext2.with_(3L, @drule.match_mp(thm_store.get("top_of_metric_unions")))
  let t4861 = @tactics_ext2.and_(18L)
  let t4862 = @tactics_ext2.cho(18L)
  let t4863 = @meson.meson_tac(@list.List([]))
  let t4864 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4865 = @simp.rewrite_tac(@list.List([thm_store.get("EMPTY_NOT_EXISTS")]))
  let t4866 = @tactics.pop_assum_list(fn(x4755 : @list.List[@kernel.Thm]) -> (@tactics.Tactic) {
    let _ = x4755
    @tactics.all_tac
  })
  let t4867 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @sets.thm("IN")]))
  let t4753 = @term_syntax.parse_term("(B : (_) -> Bool) == euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (x : _), twopow(-int_of_num((n : Num) + 1)))")
  let t4868 = @simp.asm_simp_tac(@list.List([thm_store.get("open_ball_open")]))
  let t4869 = @simp.rewrite_tac(@list.List([thm_store.get("open_DEF")]))
  let t4749 = @term_syntax.parse_term("∃ z : _, (Z : (_) -> Bool)(z) && euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (x : _), twopow(-int_of_num((n : Num) + 1)), z)")
  let t4870 = @simp.asm_rewrite_tac(@list.List([]))
  let t4871 = @tactics_ext2.imatch_mp_tac(thm_store.get("open_ball_nonempty"))
  let t4747 = @term_syntax.parse_term("euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (x : _), twopow(-int_of_num((n : Num) + 1)), x)")
  let t4745 = @term_syntax.parse_term("euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), (x : _), twopow(-int_of_num((n : Num) + 1)))")
  let t4872 = @simp.asm_simp_tac(@list.List([thm_store.get("dense_open")]))
  let t4873 = @tactics_ext2.use_(7L, @drule.match_mp(thm_store.get("dense_subset")))
  let t4874 = @tactics_ext2.join(14L, 7L)
  let t4875 = @tactics_ext2.copy(14L)
  let t4876 = @tactics_ext2.copy(7L)
  let t4877 = @tactics_ext2.and_(7L)
  let t4878 = @tactics_ext2.with_(3L, @drule.match_mp(thm_store.get("top_of_metric_top")))
  let t4879 = @tactics.assume_tac(@bool.spec(@term_syntax.parse_term("-int_of_num((n : Num))"), thm_store.get("twopow_pos")))
  let t4880 = @tactics_ext2.use_(0L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t4881 = @tactics_ext2.join(13L, 0L)
  let t4734 = @term_syntax.parse_term("(x : _)")
  let t4735 = @term_syntax.parse_term("(d : _)")
  let t4738 = @list.List([@term_syntax.parse_term("(X : _)"), t4735, t4734])
  let t4882 = @tactics_ext2.rewr(13L)
  let t4883 = @tactics_ext2.use_(13L, (x4733 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.reduce_conv, x4733))
  let t4884 = @tactics_ext2.cho(13L)
  let t4732 = @term_syntax.parse_term("(r : Real)")
  let t4885 = @tactics.assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("real_of_num(1)"), t4732]), @misc_defs_and_lemmas.thm("twopow_eps")))
  let t4886 = @tactics_ext2.and_(0L)
  let t4887 = @tactics_ext2.cho(0L)
  let t4888 = @tactics_ext2.rewr(0L)
  let t4729 = @term_syntax.parse_term("(x : _)")
  let t4889 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_nbd")]))
  let t4890 = @meson.meson_tac(@list.List([]))
  let t4891 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t4892 = @tactics_ext2.and_(6L)
  let t4721 = @term_syntax.parse_term("euclid_top_of_metric(((X : (_) -> Bool), (d : (_, _) -> Real)), (t : (_) -> Bool))")
  let t4893 = @tactics_ext2.cho(6L)
  let t4894 = @tactics_ext2.rewr(6L)
  let t4719 = @term_syntax.parse_term("(x : _)")
  let t4895 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_UNIONS")])))
  let t4896 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET")]))
  let t4897 = @meson.asm_meson_tac(@list.List([]))
  let t4711 = @term_syntax.parse_term("(n : _) == SND((zn : (_, _)))")
  let t4709 = @term_syntax.parse_term("(z : _) == FST((zn : (_, _)))")
  let t4898 = @tactics_ext2.use_(8L, @tactics_ext2.gbeta_rule)
  let t4706 = @equal.gsym(@pair.thm("PAIR"))
  let t4707 = @list.List([@bool.ispec(@term_syntax.parse_term("(zn : (A, Num))"), t4706)])
  let t4899 = @tactics_ext2.use_(8L, (x4708 : @kernel.Thm) => @equal.subs(t4707, x4708))
  let t4704 = @term_syntax.parse_term("(zn : (A, Num))")
  let t4900 = @tactics.disch_then((x4705 : @kernel.Thm) => @tactics.x_choose_tac(t4704, x4705))
  let t4702 = @term_syntax.parse_term("(Azn : (A) -> Bool)")
  let t4901 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t4700 = @term_syntax.parse_term("IMAGE(GABS((f : ((_, _)) -> _) => ∀ z : _, ∀ n : _, GEQ(f((z, n)), (A : (_, _) -> _)(z, n))), (S : ((_, _)) -> Bool))")
  let t4902 = @tactics_ext2.cho(7L)
  let t4903 = @tactics_ext2.left(7L, "A")
  let t4904 = @tactics_ext2.left(7L, "A")
  let t4905 = @tactics_ext2.left(7L, "A")
  let t4906 = @meson.asm_meson_tac(@list.List([@pair.thm("PAIR_EQ")]))
  let t4695 = @term_syntax.parse_term("(A : _)")
  let t4907 = @tactics_ext2.cho(8L)
  let t4908 = @tactics_ext2.and_(7L)
  let t4909 = @tactics_ext2.cho(7L)
  let t4910 = @tactics_ext2.cho(7L)
  let t4911 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4912 = @analysis.expand_tac("S")
  let t4690 = @term_syntax.parse_term("∀ z : _, ∀ n : Num, (S : ((_, Num)) -> Bool)((z, n)) → (∃ A : (_) -> Bool, (Z : (_) -> Bool)(z) && SUBSET(euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), z, twopow(-int_of_num(n))), A) && (U : ((_) -> Bool) -> Bool)(A))")
  let t4913 = @meson.asm_meson_tac(@list.List([@sets.thm("GSPEC")]))
  let t4914 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4915 = @analysis.expand_tac("S")
  let t4916 = @simp.rewrite_tac(@list.List([thm_store.get("IMAGE_I"), @sets.thm("UNIV"), @sets.thm("SUBSET")]))
  let t4687 = @term_syntax.parse_term("(I : ((A, Num)) -> (A, Num))")
  let t4917 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("NUM_COUNTABLE")]))
  let t4918 = @tactics_ext2.imatch_mp_tac(thm_store.get("countable_prod"))
  let t4682 = @term_syntax.parse_term("{((z : _), (n : Num)) | (Z : (_) -> Bool)(z) && UNIV(n)}")
  let t4678 = @term_syntax.parse_type("A")
  let t4919 = @tactics_ext2.imatch_mp_tac(@kernel.inst_type(@list.List([(@term_syntax.parse_type("(A, Num)"), t4678)]), @misc_defs_and_lemmas.thm("COUNTABLE_IMAGE")))
  let t4676 = @term_syntax.parse_term("COUNTABLE((S : (_) -> Bool))")
  let t4674 = @term_syntax.parse_term("(S : ((_, Num)) -> Bool) == {((z : _), (n : Num)) | ∃ A : (_) -> Bool, (Z : (_) -> Bool)(z) && SUBSET(euclid_open_ball(((X : (_) -> Bool), (d : (_, _) -> Real)), z, twopow(-int_of_num(n))), A) && (U : ((_) -> Bool) -> Bool)(A)}")
  let t4920 = @tactics_ext2.cho(4L)
  let t4921 = @meson.asm_meson_tac(@list.List([thm_store.get("countable_dense")]))
  let t4672 = @term_syntax.parse_term("∃ Z : (_) -> Bool, COUNTABLE(Z) && euclid_dense(euclid_top_of_metric(((X : (_) -> Bool), (d : (_, _) -> Real))), Z)")
  thm_store.set("countable_cover", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ U : ((A) -> Bool) -> Bool, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) && SUBSET(X, UNIONS(U)) && SUBSET(U, euclid_top_of_metric((X, d))) → (∃ V : ((A) -> Bool) -> Bool, SUBSET(V, U) && SUBSET(X, UNIONS(V)) && COUNTABLE(V))"), @list.List([@tactics_ext.disch_all_tac, (x4673 : @tactics.Goal) => @tactics_ext2.type_then(t4672, @tactics_ext.subgoal_tac, x4673), t4921, @tactics_ext.disch_all_tac, t4920, (x4675 : @tactics.Goal) => @tactics_ext2.type_then(t4674, @simp.abbrev_tac, x4675), (x4677 : @tactics.Goal) => @tactics_ext2.type_then(t4676, @tactics_ext.subgoal_tac, x4677), t4919, (x4683 : @tactics.Goal) => @tactics_ext2.type_then(t4682, (x4679 : @kernel.Term) => @tactics.exists_tac(x4679), x4683), @tactics.conj_tac, t4918, t4917, (x4688 : @tactics.Goal) => @tactics_ext2.type_then(t4687, (x4684 : @kernel.Term) => @tactics.exists_tac(x4684), x4688), t4916, fn(x4689 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x4689.0, x4689.1)
  }, t4915, @tactics.gen_tac, t4914, t4913, @tactics.disch_tac, (x4691 : @tactics.Goal) => @tactics_ext2.type_then(t4690, @tactics_ext.subgoal_tac, x4691), t4912, t4911, @tactics_ext.disch_all_tac, t4910, t4909, t4908, t4907, (x4696 : @tactics.Goal) => @tactics_ext2.type_then(t4695, (x4692 : @kernel.Term) => @tactics.exists_tac(x4692), x4696), t4906, @tactics.disch_tac, t4905, t4904, t4903, t4902, @tactics.all_tac, (x4701 : @tactics.Goal) => @tactics_ext2.type_then(t4700, (x4697 : @kernel.Term) => @tactics.exists_tac(x4697), x4701), @tactics_ext2.subconj_tac, t4901, @tactics_ext2.name_conflict_tac, (x4703 : @tactics.Goal) => @tactics_ext2.type_then(t4702, @tactics.x_gen_tac, x4703), t4900, t4899, t4898, (x4710 : @tactics.Goal) => @tactics_ext2.type_then(t4709, @simp.abbrev_tac, x4710), (x4712 : @tactics.Goal) => @tactics_ext2.type_then(t4711, @simp.abbrev_tac, x4712), fn(x4713 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x4713.0, x4713.1)
  }, t4897, @tactics.disch_tac, @tactics.conj_tac, t4896, t4895, fn(x4714 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x4714.0, x4714.1)
  }, @tactics_ext.disch_all_tac, (x4720 : @tactics.Goal) => @tactics_ext2.type_then(t4719, fn(x4718 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4715 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x4715))((fn(x4716 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4717 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4716, x4717)
      }
    })(x4718))
  }, x4720), t4894, t4893, (x4722 : @tactics.Goal) => @tactics_ext2.type_then(t4721, @tactics_ext.subgoal_tac, x4722), t4892, (x4723 : @tactics.Goal) => @tactics_ext2.und(10L, x4723), (x4724 : @tactics.Goal) => @tactics_ext2.und(5L, x4724), t4891, t4890, t4889, @tactics_ext.disch_all_tac, (x4730 : @tactics.Goal) => @tactics_ext2.type_then(t4729, fn(x4728 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4725 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(11L, x4725))((fn(x4726 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4727 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4726, x4727)
      }
    })(x4728))
  }, x4730), fn(x4731 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x4731.0, x4731.1)
  }, t4888, t4887, t4886, t4885, t4884, t4883, t4882, (x4739 : @tactics.Goal) => @tactics_ext2.typel_then(t4738, fn(x4736 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x4736
    @tactics_ext2.use_(13L, @drule.match_mp(@bool.specl(t, thm_store.get("open_ball_nest"))))
  }, x4739), t4881, t4880, t4879, t4878, t4877, t4876, t4875, t4874, t4873, (x4740 : @tactics.Goal) => @tactics_ext2.und(16L, x4740), t4872, @tactics.disch_tac, (x4746 : @tactics.Goal) => @tactics_ext2.type_then(t4745, fn(x4744 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4741 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(14L, x4741))((fn(x4742 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4743 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4742, x4743)
      }
    })(x4744))
  }, x4746), @tactics.all_tac, (x4748 : @tactics.Goal) => @tactics_ext2.type_then(t4747, @tactics_ext.subgoal_tac, x4748), t4871, t4870, @tactics.disch_tac, (x4750 : @tactics.Goal) => @tactics_ext2.type_then(t4749, @tactics_ext.subgoal_tac, x4750), (x4751 : @tactics.Goal) => @tactics_ext2.und(14L, x4751), t4869, t4868, (x4752 : @tactics.Goal) => @tactics_ext2.und(16L, x4752), (x4754 : @tactics.Goal) => @tactics_ext2.type_then(t4753, @simp.abbrev_tac, x4754), t4867, t4866, t4865, t4864, t4863, @tactics.disch_tac, t4862, t4861, t4860, t4859, t4858, (x4758 : @tactics.Goal) => @tactics_ext2.type_then(t4757, @tactics_ext.subgoal_tac, x4758), (x4759 : @tactics.Goal) => @tactics_ext2.und(7L, x4759), (x4760 : @tactics.Goal) => @tactics_ext2.und(19L, x4760), t4857, @tactics.disch_tac, (x4762 : @tactics.Goal) => @tactics_ext2.type_then(t4761, @tactics_ext.subgoal_tac, x4762), t4856, @tactics.disch_tac, @tactics.all_tac, t4855, t4854, t4853, t4852, (x4767 : @tactics.Goal) => @tactics_ext2.type_then(t4766, (x4763 : @kernel.Term) => @tactics.exists_tac(x4763), x4767), (x4772 : @tactics.Goal) => @tactics_ext2.type_then(t4771, (x4768 : @kernel.Term) => @tactics.exists_tac(x4768), x4772), @tactics_ext2.gbeta_tac, t4851, t4850, t4849, (x4777 : @tactics.Goal) => @tactics_ext2.type_then(t4776, (x4773 : @kernel.Term) => @tactics.exists_tac(x4773), x4777), t4848, (x4782 : @tactics.Goal) => @tactics_ext2.type_then(t4781, (x4778 : @kernel.Term) => @tactics.exists_tac(x4778), x4782), t4847, t4846, (x4787 : @tactics.Goal) => @tactics_ext2.type_then(t4786, (x4783 : @kernel.Term) => @tactics.exists_tac(x4783), x4787), t4845, @tactics.all_tac, @tactics_ext2.subconj_tac, (x4789 : @tactics.Goal) => @tactics_ext2.type_then(t4788, @tactics_ext.subgoal_tac, x4789), t4844, t4843, t4842, (x4790 : @tactics.Goal) => @tactics_ext2.und(0L, x4790), t4841, @tactics.disch_tac, (x4796 : @tactics.Goal) => @tactics_ext2.typel_then(t4795, fn(x4792 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    let t_2 = x4792
    @tactics_ext2.use_(10L, (x4794 : @kernel.Thm) => @bool.specl(t_2, x4794))
  }, x4796), t4840, fn(x4797 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x4797.0, x4797.1)
  }, @tactics.all_tac, (x4799 : @tactics.Goal) => @tactics_ext2.type_then(t4798, @tactics_ext.subgoal_tac, x4799), t4839, t4838, (x4804 : @tactics.Goal) => @tactics_ext2.type_then(t4803, (x4800 : @kernel.Term) => @tactics.exists_tac(x4800), x4804), (x4809 : @tactics.Goal) => @tactics_ext2.type_then(t4808, (x4805 : @kernel.Term) => @tactics.exists_tac(x4805), x4809), t4837, (x4814 : @tactics.Goal) => @tactics_ext2.type_then(t4813, (x4810 : @kernel.Term) => @tactics.exists_tac(x4810), x4814), t4836, @tactics.disch_tac, t4835, t4834, (x4820 : @tactics.Goal) => @tactics_ext2.type_then(t4819, fn(x4818 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4815 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(25L, x4815))((fn(x4816 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4817 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4816, x4817)
      }
    })(x4818))
  }, x4820), (x4821 : @tactics.Goal) => @tactics_ext2.und(25L, x4821), t4833, (x4825 : @tactics.Goal) => @tactics_ext2.type_then(t4824, fn(x4822 : @kernel.Term) -> (@tactics.Tactic) raise {
    let t_3 = x4822
    @tactics_ext2.imatch_mp_tac(@bool.ispec(t_3, @misc_defs_and_lemmas.thm("COUNTABLE_IMAGE")))
  }, x4825), t4832, (x4830 : @tactics.Goal) => @tactics_ext2.type_then(t4829, (x4826 : @kernel.Term) => @tactics.exists_tac(x4826), x4830), t4831])))
}

///|
/// complete_compact
fn step_225() -> Unit raise {
  let t5047 = @meson.meson_tac(@list.List([]))
  let t5044 = @term_syntax.parse_term("(ss : (Num) -> _)((n : Num) + (j : Num))")
  let t5048 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t5049 = @simp.asm_simp_tac(@list.List([@analysis.thm("SEQ_SUBLE")]))
  let t5050 = @tactics_ext2.imatch_mp_tac(@int.arith_rule(@term_syntax.parse_term("(j : Num) <= (a : Num) && a <= (ss : (Num) -> Num)(a) → j <= ss(a)")))
  let t5051 = @simp.asm_rewrite_tac(@list.List([]))
  let t5038 = @term_syntax.parse_term("(j : _)")
  let t5052 = @simp.asm_rewrite_tac(@list.List([]))
  let t5033 = @term_syntax.parse_term("(u : _)")
  let t5053 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5054 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE")]))
  let t5055 = @simp.asm_rewrite_tac(@list.List([]))
  let t5056 = @analysis.expand_tac("B")
  let t5028 = @term_syntax.parse_term("UNIONS((B : (_, (_) -> Bool) -> Bool)((ss : (Num) -> _)((n : Num) + (j : Num))), o((a : (_) -> _), ss, n + j))")
  let t5026 = @term_syntax.parse_term("(z : _) == o((a : (_) -> _), (ss : (Num) -> _), (n : Num) + (j : Num))")
  let t5057 = @simp.asm_rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t5024 = @term_syntax.parse_term("(ss : (Num) -> _)((n : Num) + (j : Num))")
  let t5058 = @simp.asm_rewrite_tac(@list.List([]))
  let t5059 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t5060 = @simp.asm_rewrite_tac(@list.List([]))
  let t5017 = @term_syntax.parse_term("o((a : (_) -> _), (ss : (Num) -> _), (n : Num) + (j : Num))")
  let t5061 = @tactics_ext2.use_(19L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), thm_store.get("open_ball"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t5011 = @term_syntax.parse_term("(u : (_) -> _)(o((a : (_) -> _), (ss : (Num) -> _), (n : Num) + (j : Num)))")
  let t5062 = @tactics_ext2.and_(19L)
  let t5063 = @tactics_ext2.use_(13L, @simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("(n : Num) <= n + (a : Num)"))])))
  let t5009 = @term_syntax.parse_term("(n : Num) + (j : Num)")
  let t5064 = @tactics_ext2.rewr(0L)
  let t5065 = @tactics_ext2.rewr(13L)
  let t5066 = @tactics_ext2.cho(13L)
  let t5003 = @term_syntax.parse_term("(r : _)")
  let t5067 = @tactics_ext2.cho(19L)
  let t5068 = @tactics_ext2.rewr(19L)
  let t5069 = @tactics_ext2.rewr(1L)
  let t4997 = @term_syntax.parse_term("(x : _)")
  let t5070 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t5071 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_nbd")]))
  let t5072 = @meson.asm_meson_tac(@list.List([]))
  let t5073 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t4991 = @term_syntax.parse_term("euclid_top_of_metric(((X : (_) -> Bool), (d : (_, _) -> Real)), (u : (_) -> Bool))")
  let t5074 = @tactics_ext2.use_(2L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t5075 = @tactics_ext2.join(2L, 3L)
  let t5076 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(j : Num) <= j"))]))
  let t4989 = @term_syntax.parse_term("(j : _)")
  let t5077 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5078 = @analysis.expand_tac("B")
  let t5079 = @tactics_ext2.imatch_mp_tac(@misc_defs_and_lemmas.thm("sub_union"))
  let t4984 = @term_syntax.parse_term("SUBSET((u : (_) -> Bool), UNIONS((B : (_, (_) -> Bool) -> Bool)((j : _))))")
  let t5080 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(j : Num) <= j"))]))
  let t4982 = @term_syntax.parse_term("(j : _)")
  let t5081 = @simp.asm_rewrite_tac(@list.List([]))
  let t4977 = @term_syntax.parse_term("(u : _)")
  let t5082 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5083 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE")]))
  let t5084 = @analysis.expand_tac("B")
  let t4972 = @term_syntax.parse_term("UNIONS((B : (_, (_) -> Bool) -> Bool)((j : _)), (x : _))")
  let t5085 = @tactics_ext2.x_cho(0L, @term_syntax.parse_term("(j : Num)"))
  let t5086 = @tactics_ext2.rewr(0L)
  let t4970 = @term_syntax.parse_term("(u : _)")
  let t5087 = @tactics_ext2.cho(1L)
  let t5088 = @tactics_ext2.rewr(1L)
  let t4964 = @term_syntax.parse_term("(x : _)")
  let t5089 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIONS"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t5090 = @tactics_ext2.and_(13L)
  let t5091 = @tactics_ext2.cho(13L)
  let t5092 = @tactics_ext2.use_(13L, @simp.rewrite_rule(@list.List([thm_store.get("converge"), @sets.thm("IN")])))
  let t5093 = @tactics_ext2.copy(13L)
  let t5094 = @tactics_ext2.and_(13L)
  let t5095 = @tactics_ext2.cho(13L)
  let t5096 = @meson.asm_meson_tac(@list.List([]))
  let t5097 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t5098 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIV"), @sets.thm("IN_IMAGE")]))
  let t5099 = @simp.asm_rewrite_tac(@list.List([thm_store.get("sequence")]))
  let t5100 = @tactics_ext2.imatch_mp_tac(thm_store.get("convergent_subseq"))
  let t4958 = @term_syntax.parse_term("∃ ss : (Num) -> Num, subseq(ss) && euclid_converge(((X : (_) -> Bool), (d : (_, _) -> Real)), o((a : (Num) -> _), ss))")
  let t5101 = @tactics_ext2.cho(12L)
  let t5102 = @tactics_ext2.left(12L, "a")
  let t5103 = @tactics_ext2.left(12L, "a")
  let t5104 = @tactics_ext2.use_(12L, @simp.rewrite_rule(@list.List([@equal.gsym(@sets.thm("PSUBSET")), @sets.thm("PSUBSET_ALT"), @sets.thm("IN")])))
  let t5105 = @tactics_ext2.left(12L, "i")
  let t5106 = @tactics_ext2.join(12L, 13L)
  let t5107 = @tactics_ext2.copy(9L)
  let t5108 = @tactics_ext2.copy(11L)
  let t5109 = @meson.meson_tac(@list.List([]))
  let t5110 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5111 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_UNIONS"), @sets.thm("IN_IMAGE")]))
  let t5112 = @analysis.expand_tac("B")
  let t4955 = @term_syntax.parse_term("∀ i : _, SUBSET(UNIONS((B : (_, (_) -> Bool) -> Bool)(i)), (X : (_) -> Bool))")
  let t5113 = @meson.asm_meson_tac(@list.List([thm_store.get("top_of_metric_unions")]))
  let t5114 = @tactics_ext2.use_(2L, @drule.match_mp(@misc_defs_and_lemmas.thm("UNIONS_UNIONS")))
  let t5115 = @tactics_ext2.use_(2L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t5116 = @tactics_ext2.join(2L, 3L)
  let t4952 = @term_syntax.parse_term("SUBSET(UNIONS((V' : ((_) -> Bool) -> Bool)), (X : (_) -> Bool))")
  let t5117 = @tactics_ext2.left(9L, "i")
  let t5118 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t5119 = @analysis.expand_tac("B")
  let t5120 = @tactics.disch_then(fn(x4950 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x4950
    @simp.rewrite_tac(@list.List([@equal.gsym(t)]))
  })
  let t5121 = @meson.meson_tac(@list.List([]))
  let t5122 = @simp.rewrite_tac(@list.List([@sets.thm("FINITE_NUMSEG_LE"), @sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t4947 = @term_syntax.parse_term("{(u : Num) | u <= (i : Num)}")
  let t5123 = @tactics_ext2.imatch_mp_tac(@sets.thm("FINITE_SUBSET"))
  let t5124 = @tactics_ext2.imatch_mp_tac(@sets.thm("FINITE_IMAGE"))
  let t5125 = @meson.meson_tac(@list.List([]))
  let t5126 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t5127 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5128 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("SUBSET"), @sets.thm("IN")]))
  let t5129 = @analysis.expand_tac("B")
  let t4941 = @term_syntax.parse_term("(B : (_) -> _)((i : _))")
  let t5130 = @tactics_ext2.cho(9L)
  let t4936 = @term_syntax.parse_term("∃ i : _, UNIONS((B : (_, (_) -> Bool) -> Bool)(i)) == (X : (_) -> Bool)")
  let t4934 = @term_syntax.parse_term("(B : (Num, _) -> Bool) == ((i : Num) => IMAGE((f : (Num) -> _), {(u : Num) | u <= i && (V' : (_) -> Bool)(f(u))}))")
  let t5131 = @tactics_ext2.cho(0L)
  let t5132 = @tactics_ext2.use_(7L, @simp.rewrite_rule(@list.List([@sets.thm("COUNTABLE"), @sets.thm("GE_C"), @sets.thm("UNIV")])))
  let t5133 = @tactics.disch_then(@tactics.choose_then((x4930 : @kernel.Thm) => @tactics.mp_tac(x4930)))
  let t5134 = @simp.asm_rewrite_tac(@list.List([]))
  let t4928 = @term_syntax.parse_term("(d : _)")
  let t5135 = @tactics_ext2.imatch_mp_tac(thm_store.get("countable_cover"))
  let t4923 = @term_syntax.parse_term("∃ V' : ((_) -> Bool) -> Bool, SUBSET(V', (V : ((_) -> Bool) -> Bool)) && SUBSET((X : (_) -> Bool), UNIONS(V')) && COUNTABLE(V')")
  let t5136 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_REFL")]))
  let t5137 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions"))]))
  let t5138 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("compact")])), @tactics.conj_tac, (x4922 : @tactics.Goal) => @tactics_ext2.und(0L, x4922), t5137, t5136, @tactics.gen_tac, @tactics_ext.disch_all_tac, (x4924 : @tactics.Goal) => @tactics_ext2.type_then(t4923, @tactics_ext.subgoal_tac, x4924), t5135, (x4929 : @tactics.Goal) => @tactics_ext2.type_then(t4928, (x4925 : @kernel.Term) => @tactics.exists_tac(x4925), x4929), t5134, t5133, @tactics_ext.disch_all_tac, @tactics.all_tac, @tactics.all_tac, @tactics.all_tac, t5132, fn(x4933 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x4933.0, x4933.1)
  }, t5131, (x4935 : @tactics.Goal) => @tactics_ext2.type_then(t4934, @simp.abbrev_tac, x4935), (x4937 : @tactics.Goal) => @tactics_ext2.type_then(t4936, @class.asm_cases_tac, x4937), t5130, (x4942 : @tactics.Goal) => @tactics_ext2.type_then(t4941, (x4938 : @kernel.Term) => @tactics.exists_tac(x4938), x4942), t5129, @tactics.conj_tac, t5128, @tactics.gen_tac, t5127, @tactics_ext2.name_conflict_tac, (x4943 : @tactics.Goal) => @tactics_ext2.und(2L, x4943), t5126, t5125, @tactics.conj_tac, t5124, t5123, (x4948 : @tactics.Goal) => @tactics_ext2.type_then(t4947, (x4944 : @kernel.Term) => @tactics.exists_tac(x4944), x4948), t5122, t5121, (x4949 : @tactics.Goal) => @tactics_ext2.und(9L, x4949), t5120, t5119, t5118, @tactics.all_tac, t5117, (x4953 : @tactics.Goal) => @tactics_ext2.type_then(t4952, @tactics_ext.subgoal_tac, x4953), t5116, t5115, t5114, (x4954 : @tactics.Goal) => @tactics_ext2.und(2L, x4954), t5113, @tactics.disch_tac, (x4956 : @tactics.Goal) => @tactics_ext2.type_then(t4955, @tactics_ext.subgoal_tac, x4956), @tactics.gen_tac, (x4957 : @tactics.Goal) => @tactics_ext2.und(10L, x4957), t5112, t5111, t5110, t5109, @tactics.disch_tac, t5108, t5107, t5106, t5105, t5104, t5103, t5102, t5101, @tactics.all_tac, (x4959 : @tactics.Goal) => @tactics_ext2.type_then(t4958, @tactics_ext.subgoal_tac, x4959), t5100, t5099, t5098, t5097, t5096, @tactics.disch_tac, t5095, t5094, t5093, t5092, t5091, t5090, t5089, (x4965 : @tactics.Goal) => @tactics_ext2.type_then(t4964, fn(x4963 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4960 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x4960))((fn(x4961 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4962 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4961, x4962)
      }
    })(x4963))
  }, x4965), t5088, t5087, (x4971 : @tactics.Goal) => @tactics_ext2.type_then(t4970, fn(x4969 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4966 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x4966))((fn(x4967 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4968 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4967, x4968)
      }
    })(x4969))
  }, x4971), t5086, t5085, (x4973 : @tactics.Goal) => @tactics_ext2.type_then(t4972, @tactics_ext.subgoal_tac, x4973), t5084, t5083, t5082, (x4978 : @tactics.Goal) => @tactics_ext2.type_then(t4977, (x4974 : @kernel.Term) => @tactics.exists_tac(x4974), x4978), t5081, (x4983 : @tactics.Goal) => @tactics_ext2.type_then(t4982, (x4979 : @kernel.Term) => @tactics.exists_tac(x4979), x4983), t5080, @tactics.disch_tac, (x4985 : @tactics.Goal) => @tactics_ext2.type_then(t4984, @tactics_ext.subgoal_tac, x4985), t5079, t5078, t5077, (x4990 : @tactics.Goal) => @tactics_ext2.type_then(t4989, (x4986 : @kernel.Term) => @tactics.exists_tac(x4986), x4990), t5076, @tactics.disch_tac, t5075, t5074, @tactics.all_tac, (x4992 : @tactics.Goal) => @tactics_ext2.type_then(t4991, @tactics_ext.subgoal_tac, x4992), t5073, t5072, t5071, t5070, @tactics_ext.disch_all_tac, (x4998 : @tactics.Goal) => @tactics_ext2.type_then(t4997, fn(x4996 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4993 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(19L, x4993))((fn(x4994 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x4995 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x4994, x4995)
      }
    })(x4996))
  }, x4998), t5069, t5068, t5067, (x5004 : @tactics.Goal) => @tactics_ext2.type_then(t5003, fn(x5002 : @kernel.Term) -> (@tactics.Tactic) {
    ((x4999 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(13L, x4999))((fn(x5000 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5001 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5000, x5001)
      }
    })(x5002))
  }, x5004), t5066, t5065, t5064, (x5010 : @tactics.Goal) => @tactics_ext2.type_then(t5009, fn(x5008 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5005 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(13L, x5005))((fn(x5006 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5007 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5006, x5007)
      }
    })(x5008))
  }, x5010), t5063, t5062, (x5012 : @tactics.Goal) => @tactics_ext2.type_then(t5011, @tactics_ext.subgoal_tac, x5012), t5061, (x5018 : @tactics.Goal) => @tactics_ext2.type_then(t5017, fn(x5016 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5013 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(19L, x5013))((fn(x5014 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5015 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5014, x5015)
      }
    })(x5016))
  }, x5018), t5060, (x5019 : @tactics.Goal) => @tactics_ext2.und(19L, x5019), t5059, t5058, (x5025 : @tactics.Goal) => @tactics_ext2.type_then(t5024, fn(x5023 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5020 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(12L, x5020))((fn(x5021 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5022 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5021, x5022)
      }
    })(x5023))
  }, x5025), t5057, @tactics.disch_tac, (x5027 : @tactics.Goal) => @tactics_ext2.type_then(t5026, @simp.abbrev_tac, x5027), (x5029 : @tactics.Goal) => @tactics_ext2.type_then(t5028, @tactics_ext.subgoal_tac, x5029), t5056, t5055, t5054, t5053, (x5034 : @tactics.Goal) => @tactics_ext2.type_then(t5033, (x5030 : @kernel.Term) => @tactics.exists_tac(x5030), x5034), t5052, (x5039 : @tactics.Goal) => @tactics_ext2.type_then(t5038, (x5035 : @kernel.Term) => @tactics.exists_tac(x5035), x5039), t5051, t5050, t5049, @int.arith_tac, t5048, (x5045 : @tactics.Goal) => @tactics_ext2.type_then(t5044, fn(x5043 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5040 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(12L, x5040))((fn(x5041 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5042 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5041, x5042)
      }
    })(x5043))
  }, x5045), (x5046 : @tactics.Goal) => @tactics_ext2.und(12L, x5046), t5047])
  thm_store.set("complete_compact", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ d : (A, A) -> Real, euclid_metric_space((X, d)) && euclid_totally_bounded((X, d)) && euclid_complete((X, d)) → euclid_compact(euclid_top_of_metric((X, d)), X)"), t5138))
}

///|
/// uniformly_continuous
fn step_226() -> Unit raise {
  thm_store.set("uniformly_continuous", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(uniformly_continuous : ((A) -> B, ((A) -> Bool, (A, A) -> Real), ((B) -> Bool, (B, B) -> Real)) -> Bool)((f : (A) -> B), ((X : (A) -> Bool), (dX : (A, A) -> Real)), ((Y : (B) -> Bool), (dY : (B, B) -> Real))) == (∀ epsilon : Real, ∃ delta : Real, real_of_num(0) < epsilon → real_of_num(0) < delta && (∀ x : A, ∀ y : A, X(x) && X(y) && dX(x, y) < delta → dY(f(x), f(y)) < epsilon))")))
}

///|
/// compact_uniformly_continuous
fn step_227() -> Unit raise {
  let t5261 = @simp.asm_rewrite_tac(@list.List([]))
  let t5262 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t5253 = @term_syntax.parse_term("(f : (_) -> _)((y : _))")
  let t5254 = @term_syntax.parse_term("(f : (_) -> _)((x' : _))")
  let t5255 = @term_syntax.parse_term("(f : (_) -> _)((x : _))")
  let t5256 = @term_syntax.parse_term("(dY : _)")
  let t5259 = @list.List([@term_syntax.parse_term("(Y : _)"), t5256, t5255, t5254, t5253])
  let t5263 = @simp.asm_rewrite_tac(@list.List([]))
  let t5264 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t5265 = @simp.asm_rewrite_tac(@list.List([]))
  let t5266 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t5267 = @tactics.disch_then(fn(x5249 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x5249
    @simp.rewrite_tac(@list.List([t_2]))
  })
  let t5268 = @meson.meson_tac(@list.List([]))
  let t5242 = @term_syntax.parse_term("(f : (_) -> _)((x' : _))")
  let t5243 = @term_syntax.parse_term("(f : (_) -> _)((x : _))")
  let t5244 = @term_syntax.parse_term("(dY : _)")
  let t5247 = @list.List([@term_syntax.parse_term("(Y : _)"), t5244, t5243, t5242])
  let t5237 = @term_syntax.parse_term("(dY : (_, _) -> _)((f : (_) -> _)((x : _)), f((x' : _))) == dY(f(x'), f(x))")
  let t5269 = @meson.meson_tac(@list.List([]))
  let t5270 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t5271 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t5231 = @term_syntax.parse_term("(Y : (_) -> Bool)((f : (_) -> _)((x : _))) && Y(f((y : _))) && Y(f((x' : _)))")
  let t5229 = @term_syntax.parse_term("(x : _)")
  let t5223 = @term_syntax.parse_term("(y : _)")
  let t5272 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t5273 = @tactics_ext2.and_(0L)
  let t5217 = @term_syntax.parse_term("(x' : _)")
  let t5211 = @term_syntax.parse_term("(dY : (_, _) -> Real)((f : (_) -> _)((x : _)), f((x' : _))) < (u0 : Real) && dY(f(x'), f((y : _))) < u0 && dY(f(x), f(y)) <= dY(f(x), f(x')) + dY(f(x'), f(y)) → dY(f(x), f(y)) < u0 + u0")
  let t5274 = @tactics.conv_tac(@equal.rand_conv(@simp.once_rewrite_conv(@list.List([@equal.gsym(@analysis.thm("REAL_HALF_DOUBLE"))]))))
  let t5275 = @simp.asm_rewrite_tac(@list.List([]))
  let t5207 = @term_syntax.parse_term("(X : _)")
  let t5276 = @tactics_ext2.imatch_mp_tac(thm_store.get("metric_space_triangle"))
  let t5277 = @meson.meson_tac(@list.List([]))
  let t5278 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5279 = @analysis.expand_tac("ds")
  let t5280 = @tactics.disch_then(@tactics.match_mp_tac)
  let t5281 = @tactics_ext2.and_(12L)
  let t5282 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_HALF_DOUBLE")]))
  let t5283 = @tactics_ext2.imatch_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) + u <= (v : Real) + v → u <= v")))
  let t5284 = @tactics_ext2.imatch_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) <= (v : Real) → (a : Real) < u → a < v")))
  let t5285 = @simp.asm_rewrite_tac(@list.List([]))
  let t5286 = @tactics_ext2.imatch_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(dX : (_, _) -> Real)((x' : _), (x : _)) < (u : Real) && dX(x, (y : _)) < u && dX(x', y) <= dX(x', x) + dX(x, y) → dX(x', y) < u + u")))
  let t5287 = @tactics.conv_tac(@equal.rand_conv(@simp.once_rewrite_conv(@list.List([@equal.gsym(@analysis.thm("REAL_HALF_DOUBLE"))]))))
  let t5199 = @term_syntax.parse_term("(dX : (_, _) -> Real)((x' : _), (y : _)) < (delta : (_) -> Real)(x')")
  let t5288 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LT_HALF2"), @analysis.thm("REAL_LT_HALF1")]))
  let t5196 = @term_syntax.parse_term("(x' : _)")
  let t5289 = @tactics_ext2.imatch_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(u : Real) < (v : Real) → (a : Real) < u → a < v")))
  let t5189 = @term_syntax.parse_term("(dX : (_, _) -> Real)((x' : _), (x : _)) < (delta : (_) -> Real)(x')")
  let t5290 = @tactics_ext2.and_(19L)
  let t5291 = @tactics_ext2.and_(19L)
  let t5292 = @tactics_ext2.use_(19L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t5293 = @tactics_ext2.rewr(19L)
  let t5294 = @tactics_ext2.use_(20L, @simp.rewrite_rule(@list.List([thm_store.get("open_ball")])))
  let t5295 = @tactics_ext2.and_(20L)
  let t5296 = @tactics_ext2.cho(20L)
  let t5297 = @tactics_ext2.and_(19L)
  let t5298 = @tactics_ext2.cho(3L)
  let t5299 = @tactics_ext2.cho(19L)
  let t5300 = @tactics_ext.h_match_mp((x5187 : @tactics.Goal) => @tactics_ext.hyp("10", x5187))((x5188 : @tactics.Goal) => @tactics_ext.hyp("13", x5188))
  let t5301 = @tactics_ext.h_match_mp((x5185 : @tactics.Goal) => @tactics_ext.hyp("18", x5185))((x5186 : @tactics.Goal) => @tactics_ext.hyp("14", x5186))
  let t5302 = @tactics_ext2.kill(3L)
  let t5183 = @term_syntax.parse_term("(y : _)")
  let t5177 = @term_syntax.parse_term("(x : _)")
  let t5303 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t5304 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @sets.thm("UNIONS"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t5305 = @tactics_ext2.use_(3L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t5306 = @tactics_ext2.join(3L, 10L)
  let t5307 = @tactics_ext2.use_(10L, @drule.match_mp(@misc_defs_and_lemmas.thm("UNIONS_UNIONS")))
  let t5308 = @tactics_ext2.and_(10L)
  let t5309 = @tactics_ext2.and_(10L)
  let t5310 = @simp.asm_rewrite_tac(@list.List([@analysis.thm("REAL_LT_HALF1")]))
  let t5311 = @simp.asm_rewrite_tac(@list.List([]))
  let t5171 = @term_syntax.parse_term("(delta' : Real) / real_of_num(2)")
  let t5312 = @tactics_ext2.cho(12L)
  let t5313 = @tactics_ext2.use_(12L, @drule.match_mp(thm_store.get("min_finite_delta")))
  let t5314 = @simp.asm_rewrite_tac(@list.List([]))
  let t5315 = @tactics_ext2.cho(12L)
  let t5316 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5317 = @simp.asm_rewrite_tac(@list.List([]))
  let t5318 = @tactics_ext2.imatch_mp_tac(@sets.thm("FINITE_IMAGE"))
  let t5319 = @analysis.expand_tac("ds")
  let t5166 = @term_syntax.parse_term("FINITE((ds : (Real) -> Bool)) && (∀ x : Real, ds(x) → real_of_num(0) < x)")
  let t5164 = @term_syntax.parse_term("(ds : (_) -> Bool) == IMAGE((delta : (_) -> _), (S : (_) -> Bool))")
  let t5320 = @tactics_ext2.x_cho(10L, @term_syntax.parse_term("(S : (A) -> Bool)"))
  let t5321 = @tactics_ext2.use_(10L, @drule.match_mp(@sets.thm("FINITE_SUBSET_IMAGE_IMP")))
  let t5322 = @analysis.expand_tac("cov")
  let t5323 = @tactics_ext2.join(11L, 10L)
  let t5324 = @tactics_ext2.and_(3L)
  let t5325 = @tactics_ext2.and_(3L)
  let t5326 = @tactics_ext2.cho(3L)
  let t5327 = @tactics_ext2.rewr(3L)
  let t5328 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_open")]))
  let t5329 = @simp.asm_rewrite_tac(@list.List([]))
  let t5330 = @tactics_ext2.and_(10L)
  let t5331 = @tactics_ext2.cho(10L)
  let t5332 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5333 = @analysis.expand_tac("cov")
  let t5334 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t5335 = @simp.asm_rewrite_tac(@list.List([]))
  let t5336 = @tactics_ext2.imatch_mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(thm_store.get("open_ball_nonempty")))
  let t5337 = @meson.asm_meson_tac(@list.List([]))
  let t5338 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5339 = @analysis.expand_tac("cov")
  let t5161 = @term_syntax.parse_term("euclid_open_ball(((X : (_) -> Bool), (dX : (_, _) -> Real)), (x : _), (delta : (_) -> Real)(x) / real_of_num(2))")
  let t5340 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIONS"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5156 = @term_syntax.parse_term("SUBSET((X : (_) -> Bool), UNIONS((cov : ((_) -> Bool) -> Bool))) && SUBSET(cov, euclid_top_of_metric((X, (dX : (_, _) -> Real))))")
  let t5341 = @meson.asm_meson_tac(@list.List([@analysis.thm("REAL_LT_HALF1")]))
  let t5154 = @term_syntax.parse_term("∀ x : _, real_of_num(0) < (delta : (_) -> Real)(x) / real_of_num(2)")
  let t5342 = @tactics_ext2.rewr(0L)
  let t5343 = @tactics_ext2.with_(6L, @simp.once_rewrite_rule(@list.List([@equal.gsym(@analysis.thm("REAL_LT_HALF1"))])))
  let t5344 = @tactics.conv_tac(@tactics_ext2.quant_right_conv("delta"))
  let t5152 = @term_syntax.parse_term("(cov : _)")
  let t5345 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions")), @sets.thm("SUBSET_REFL")]))
  let t5346 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([thm_store.get("compact")])))
  let t5145 = @term_syntax.parse_term("(cov : ((_) -> Bool) -> Bool) == IMAGE((x : _) => euclid_open_ball(((X : (_) -> Bool), (dX : (_, _) -> Real)), x, (delta : (_) -> Real)(x) / real_of_num(2)), X)")
  let t5347 = @tactics_ext2.cho(0L)
  let t5348 = @tactics_ext2.left(0L, "delta")
  let t5143 = @term_syntax.parse_term("(epsilon : Real) / real_of_num(2)")
  let t5349 = @tactics_ext2.left(0L, "epsilon")
  let t5350 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("uniformly_continuous"), thm_store.get("metric_continuous"), thm_store.get("metric_continuous_pt")])), @tactics_ext.disch_all_tac, @tactics.gen_tac, t5349, (x5144 : @tactics.Goal) => @tactics_ext2.type_then(t5143, fn(x5142 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5139 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x5139))((fn(x5140 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5141 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5140, x5141)
      }
    })(x5142))
  }, x5144), t5348, t5347, (x5146 : @tactics.Goal) => @tactics_ext2.type_then(t5145, @simp.abbrev_tac, x5146), t5346, (x5147 : @tactics.Goal) => @tactics_ext2.und(3L, x5147), t5345, @tactics.disch_tac, (x5153 : @tactics.Goal) => @tactics_ext2.type_then(t5152, fn(x5151 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5148 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x5148))((fn(x5149 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5150 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5149, x5150)
      }
    })(x5151))
  }, x5153), t5344, @tactics.disch_tac, t5343, t5342, (x5155 : @tactics.Goal) => @tactics_ext2.type_then(t5154, @tactics_ext.subgoal_tac, x5155), t5341, @tactics.disch_tac, (x5157 : @tactics.Goal) => @tactics_ext2.type_then(t5156, @tactics_ext.subgoal_tac, x5157), @tactics_ext2.subconj_tac, t5340, @tactics_ext.disch_all_tac, (x5162 : @tactics.Goal) => @tactics_ext2.type_then(t5161, (x5158 : @kernel.Term) => @tactics.exists_tac(x5158), x5162), @tactics.conj_tac, t5339, t5338, t5337, t5336, t5335, @tactics.disch_tac, t5334, t5333, t5332, @tactics_ext2.name_conflict_tac, @tactics_ext.disch_all_tac, t5331, t5330, t5329, t5328, @tactics.disch_tac, t5327, t5326, @tactics.all_tac, t5325, t5324, t5323, (x5163 : @tactics.Goal) => @tactics_ext2.und(10L, x5163), t5322, @tactics.disch_tac, t5321, t5320, (x5165 : @tactics.Goal) => @tactics_ext2.type_then(t5164, @simp.abbrev_tac, x5165), (x5167 : @tactics.Goal) => @tactics_ext2.type_then(t5166, @tactics_ext.subgoal_tac, x5167), t5319, @tactics.conj_tac, t5318, t5317, t5316, @tactics_ext2.name_conflict_tac, @tactics_ext.disch_all_tac, t5315, t5314, @tactics.disch_tac, t5313, t5312, (x5172 : @tactics.Goal) => @tactics_ext2.type_then(t5171, (x5168 : @kernel.Term) => @tactics.exists_tac(x5168), x5172), t5311, @tactics.all_tac, t5310, @tactics_ext.disch_all_tac, t5309, t5308, t5307, t5306, t5305, t5304, t5303, (x5178 : @tactics.Goal) => @tactics_ext2.type_then(t5177, fn(x5176 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5173 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.with_(3L, x5173))((fn(x5174 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5175 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5174, x5175)
      }
    })(x5176))
  }, x5178), (x5184 : @tactics.Goal) => @tactics_ext2.type_then(t5183, fn(x5182 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5179 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.with_(3L, x5179))((fn(x5180 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5181 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5180, x5181)
      }
    })(x5182))
  }, x5184), t5302, t5301, t5300, t5299, t5298, t5297, t5296, t5295, t5294, t5293, t5292, t5291, t5290, (x5190 : @tactics.Goal) => @tactics_ext2.type_then(t5189, @tactics_ext.subgoal_tac, x5190), (x5191 : @tactics.Goal) => @tactics_ext2.und(19L, x5191), t5289, (x5197 : @tactics.Goal) => @tactics_ext2.type_then(t5196, fn(x5195 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5192 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(8L, x5192))((fn(x5193 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5194 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5193, x5194)
      }
    })(x5195))
  }, x5197), (x5198 : @tactics.Goal) => @tactics_ext2.und(8L, x5198), t5288, @tactics.disch_tac, @tactics.all_tac, (x5200 : @tactics.Goal) => @tactics_ext2.type_then(t5199, @tactics_ext.subgoal_tac, x5200), t5287, t5286, t5285, @tactics.conj_tac, (x5201 : @tactics.Goal) => @tactics_ext2.und(15L, x5201), t5284, t5283, t5282, t5281, (x5202 : @tactics.Goal) => @tactics_ext2.und(12L, x5202), t5280, t5279, t5278, (x5203 : @tactics.Goal) => @tactics_ext2.und(21L, x5203), t5277, t5276, (x5208 : @tactics.Goal) => @tactics_ext2.type_then(t5207, (x5204 : @kernel.Term) => @tactics.exists_tac(x5204), x5208), t5275, @tactics_ext.disch_all_tac, t5274, (x5212 : @tactics.Goal) => @tactics_ext2.type_then(t5211, fn(x5209 : @kernel.Term) -> (@tactics.Tactic) raise {
    let t = x5209
    @tactics_ext2.imatch_mp_tac(@calc_rat.real_arith(t))
  }, x5212), (x5218 : @tactics.Goal) => @tactics_ext2.type_then(t5217, fn(x5216 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5213 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x5213))((fn(x5214 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5215 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5214, x5215)
      }
    })(x5216))
  }, x5218), t5273, t5272, (x5224 : @tactics.Goal) => @tactics_ext2.type_then(t5223, fn(x5222 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5219 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.with_(0L, x5219))((fn(x5220 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5221 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5220, x5221)
      }
    })(x5222))
  }, x5224), (x5230 : @tactics.Goal) => @tactics_ext2.type_then(t5229, fn(x5228 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5225 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x5225))((fn(x5226 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5227 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5226, x5227)
      }
    })(x5228))
  }, x5230), @tactics.all_tac, (x5232 : @tactics.Goal) => @tactics_ext2.type_then(t5231, @tactics_ext.subgoal_tac, x5232), (x5233 : @tactics.Goal) => @tactics_ext2.und(4L, x5233), t5271, t5270, (x5234 : @tactics.Goal) => @tactics_ext2.und(13L, x5234), (x5235 : @tactics.Goal) => @tactics_ext2.und(14L, x5235), (x5236 : @tactics.Goal) => @tactics_ext2.und(22L, x5236), t5269, @tactics_ext.disch_all_tac, @tactics.conj_tac, (x5238 : @tactics.Goal) => @tactics_ext2.type_then(t5237, @tactics_ext.subgoal_tac, x5238), (x5239 : @tactics.Goal) => @tactics_ext2.und(2L, x5239), (x5240 : @tactics.Goal) => @tactics_ext2.und(28L, x5240), (x5241 : @tactics.Goal) => @tactics_ext2.und(30L, x5241), (x5248 : @tactics.Goal) => @tactics_ext2.typel_then(t5247, fn(x5245 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t_1 = x5245
    @tactics.mp_tac(@bool.ispecl(t_1, thm_store.get("metric_space_symm")))
  }, x5248), t5268, t5267, (x5251 : @tactics.Goal) => @tactics_ext2.und(0L, x5251), t5266, t5265, @tactics.conj_tac, (x5252 : @tactics.Goal) => @tactics_ext2.und(27L, x5252), t5264, t5263, (x5260 : @tactics.Goal) => @tactics_ext2.typel_then(t5259, fn(x5257 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t_3 = x5257
    @tactics.mp_tac(@bool.ispecl(t_3, thm_store.get("metric_space_triangle")))
  }, x5260), t5262, t5261])
  thm_store.set("compact_uniformly_continuous", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ X : (A) -> Bool, ∀ dX : (A, A) -> Real, ∀ Y : (B) -> Bool, ∀ dY : (B, B) -> Real, euclid_metric_continuous(f, (X, dX), (Y, dY)) && euclid_metric_space((X, dX)) && euclid_metric_space((Y, dY)) && euclid_compact(euclid_top_of_metric((X, dX)), X) && SUBSET(IMAGE(f, X), Y) → euclid_uniformly_continuous(f, (X, dX), (Y, dY))"), t5350))
}

///|
/// image_compact
fn step_228() -> Unit raise {
  let t5419 = @meson.meson_tac(@list.List([]))
  let t5420 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("preimage"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5421 = @simp.asm_rewrite_tac(@list.List([]))
  let t5416 = @term_syntax.parse_term("(u' : _)")
  let t5411 = @term_syntax.parse_term("(u' : (B) -> Bool)")
  let t5422 = @tactics_ext2.use_(14L, @simp.rewrite_rule(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t5423 = @tactics_ext2.and_(1L)
  let t5424 = @tactics_ext2.cho(1L)
  let t5425 = @tactics_ext2.rewr(1L)
  let t5408 = @term_syntax.parse_term("(x' : _)")
  let t5426 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIONS"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t5427 = @tactics_ext2.and_(1L)
  let t5428 = @tactics_ext2.and_(1L)
  let t5429 = @simp.asm_rewrite_tac(@list.List([]))
  let t5430 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x'"))
  let t5431 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x'"))
  let t5432 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @sets.thm("UNIONS"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5433 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t5434 = @simp.asm_rewrite_tac(@list.List([]))
  let t5402 = @term_syntax.parse_term("(V'' : _)")
  let t5435 = @tactics_ext2.cho(9L)
  let t5436 = @meson.asm_meson_tac(@list.List([]))
  let t5437 = @tactics_ext2.imatch_mp_tac(thm_store.get("finite_subset"))
  let t5397 = @term_syntax.parse_term("∃ V'' : ((_) -> Bool) -> Bool, SUBSET(V'', (V' : ((_) -> Bool) -> Bool)) && FINITE(V'') && (W : ((_) -> Bool) -> Bool) == IMAGE((v : (_) -> Bool) => preimage(UNIONS((U : ((_) -> Bool) -> Bool)), (f : (_) -> _), v), V'')")
  let t5438 = @tactics_ext2.cho(1L)
  let t5439 = @tactics_ext2.rewr(1L)
  let t5395 = @term_syntax.parse_term("(cov : _)")
  let t5440 = @tactics_ext2.and_(1L)
  let t5441 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([thm_store.get("compact")])))
  let t5442 = @meson.asm_meson_tac(@list.List([]))
  let t5443 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([thm_store.get("compact"), @sets.thm("SUBSET"), @sets.thm("IN")])))
  let t5444 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("preimage"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN")]))
  let t5389 = @term_syntax.parse_term("preimage(UNIONS((U : ((_) -> Bool) -> Bool)), (f : (_) -> _), (u : (_) -> Bool))")
  let t5384 = @term_syntax.parse_term("(u : _)")
  let t5445 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t5446 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t5447 = @tactics_ext2.cho(7L)
  let t5448 = @meson.asm_meson_tac(@list.List([]))
  let t5379 = @term_syntax.parse_term("∃ u : (_) -> Bool, (V' : ((_) -> Bool) -> Bool)(u) && u((f : (_) -> _)((x : _)))")
  let t5449 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN")]))
  let t5450 = @analysis.expand_tac("cov")
  let t5451 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@sets.thm("IMAGE")])))
  let t5452 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5453 = @tactics_ext2.rewr(3L)
  let t5376 = @term_syntax.parse_term("(f : (_) -> _)((x : _))")
  let t5370 = @term_syntax.parse_term("(x : _)")
  let t5454 = @tactics_ext2.left(3L, "x'")
  let t5455 = @tactics_ext2.left(3L, "x'")
  let t5456 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t5457 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t5363 = @term_syntax.parse_term("SUBSET((K : (_) -> Bool), UNIONS((cov : ((_) -> Bool) -> Bool)))")
  let t5458 = @meson.meson_tac(@list.List([]))
  let t5459 = @simp.rewrite_tac(@list.List([thm_store.get("continuous")]))
  let t5460 = @tactics_ext2.rewr(4L)
  let t5359 = @term_syntax.parse_term("(x' : _)")
  let t5461 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET")])))
  let t5462 = @simp.asm_rewrite_tac(@list.List([]))
  let t5463 = @tactics_ext2.and_(6L)
  let t5464 = @tactics_ext2.cho(6L)
  let t5465 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t5466 = @analysis.expand_tac("cov")
  let t5353 = @term_syntax.parse_term("SUBSET((cov : (_) -> Bool), (U : (_) -> Bool))")
  let t5351 = @term_syntax.parse_term("(cov : ((_) -> Bool) -> Bool) == IMAGE((v : (_) -> Bool) => preimage(UNIONS((U : ((_) -> Bool) -> Bool)), (f : (_) -> _), v), (V' : ((_) -> Bool) -> Bool))")
  let t5467 = @simp.asm_rewrite_tac(@list.List([]))
  let t5468 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("compact")])), t5467, @tactics_ext.disch_all_tac, (x5352 : @tactics.Goal) => @tactics_ext2.type_then(t5351, @simp.abbrev_tac, x5352), (x5354 : @tactics.Goal) => @tactics_ext2.type_then(t5353, @tactics_ext.subgoal_tac, x5354), t5466, t5465, @tactics_ext2.name_conflict_tac, @tactics.gen_tac, @tactics_ext.disch_all_tac, t5464, t5463, t5462, t5461, (x5360 : @tactics.Goal) => @tactics_ext2.type_then(t5359, fn(x5358 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5355 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x5355))((fn(x5356 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5357 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5356, x5357)
      }
    })(x5358))
  }, x5360), t5460, (x5361 : @tactics.Goal) => @tactics_ext2.und(4L, x5361), (x5362 : @tactics.Goal) => @tactics_ext2.und(0L, x5362), t5459, t5458, (x5364 : @tactics.Goal) => @tactics_ext2.type_then(t5363, @tactics_ext.subgoal_tac, x5364), @tactics.all_tac, (x5365 : @tactics.Goal) => @tactics_ext2.und(3L, x5365), t5457, @tactics_ext2.name_conflict_tac, t5456, @tactics_ext.disch_all_tac, t5455, @tactics_ext.disch_all_tac, t5454, (x5371 : @tactics.Goal) => @tactics_ext2.type_then(t5370, fn(x5369 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5366 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x5366))((fn(x5367 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5368 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5367, x5368)
      }
    })(x5369))
  }, x5371), (x5377 : @tactics.Goal) => @tactics_ext2.type_then(t5376, fn(x5375 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5372 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x5372))((fn(x5373 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5374 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5373, x5374)
      }
    })(x5375))
  }, x5377), t5453, (x5378 : @tactics.Goal) => @tactics_ext2.und(3L, x5378), t5452, t5451, t5450, t5449, @tactics_ext.disch_all_tac, (x5380 : @tactics.Goal) => @tactics_ext2.type_then(t5379, @tactics_ext.subgoal_tac, x5380), t5448, @tactics.disch_tac, t5447, t5446, t5445, (x5385 : @tactics.Goal) => @tactics_ext2.type_then(t5384, (x5381 : @kernel.Term) => @tactics.exists_tac(x5381), x5385), @tactics_ext2.name_conflict_tac, (x5390 : @tactics.Goal) => @tactics_ext2.type_then(t5389, (x5386 : @kernel.Term) => @tactics.exists_tac(x5386), x5390), t5444, t5443, t5442, @tactics_ext.disch_all_tac, t5441, t5440, (x5396 : @tactics.Goal) => @tactics_ext2.type_then(t5395, fn(x5394 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5391 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x5391))((fn(x5392 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5393 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5392, x5393)
      }
    })(x5394))
  }, x5396), t5439, t5438, @tactics.all_tac, (x5398 : @tactics.Goal) => @tactics_ext2.type_then(t5397, @tactics_ext.subgoal_tac, x5398), t5437, t5436, @tactics_ext.disch_all_tac, t5435, (x5403 : @tactics.Goal) => @tactics_ext2.type_then(t5402, (x5399 : @kernel.Term) => @tactics.exists_tac(x5399), x5403), t5434, t5433, t5432, @tactics_ext2.name_conflict_tac, t5431, t5430, @tactics_ext.disch_all_tac, t5429, t5428, t5427, t5426, (x5409 : @tactics.Goal) => @tactics_ext2.type_then(t5408, fn(x5407 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5404 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x5404))((fn(x5405 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5406 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5405, x5406)
      }
    })(x5407))
  }, x5409), t5425, t5424, t5423, t5422, (x5412 : @tactics.Goal) => @tactics_ext2.type_then(t5411, (x5410 : @kernel.Term) => @tactics_ext2.x_cho(14L, x5410), x5412), (x5417 : @tactics.Goal) => @tactics_ext2.type_then(t5416, (x5413 : @kernel.Term) => @tactics.exists_tac(x5413), x5417), t5421, (x5418 : @tactics.Goal) => @tactics_ext2.und(1L, x5418), t5420, t5419])
  thm_store.set("image_compact", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ V : ((B) -> Bool) -> Bool, ∀ f : (A) -> B, ∀ K : (A) -> Bool, euclid_continuous(f, U, V) && euclid_compact(U, K) && SUBSET(IMAGE(f, K), UNIONS(V)) → euclid_compact(V, IMAGE(f, K))"), t5468))
}

///|
/// metric_bounded
fn step_229() -> Unit raise {
  thm_store.set("metric_bounded", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(metric_bounded : (((A) -> Bool, (A, A) -> Real)) -> Bool)(((X : (A) -> Bool), (d : (A, A) -> Real))) == (∃ x : A, ∃ r : Real, SUBSET(X, euclid_open_ball((X, d), x, r)))")))
}

///|
/// euclid_ball_cube
fn step_230() -> Unit raise {
  let t5515 = @simp.asm_rewrite_tac(@list.List([]))
  let t5510 = @term_syntax.parse_term("euclid_euclid((n : Num))")
  let t5516 = @tactics_ext2.imatch_mp_tac(thm_store.get("metric_space_symm"))
  let t5505 = @term_syntax.parse_term("euclid_d_euclid((x' : (Num) -> Real), (x : (Num) -> Real)) == euclid_d_euclid(x, x')")
  let t5517 = @simp.asm_rewrite_tac(@list.List([]))
  let t5503 = @term_syntax.parse_term("euclid_euclid((n : Num))")
  let t5518 = @tactics_ext2.imatch_mp_tac(thm_store.get("metric_space_triangle"))
  let t5498 = @term_syntax.parse_term("euclid_d_euclid((x' : (Num) -> Real), (i : Num) => real_of_num(0)) <= euclid_d_euclid(x', (x : (Num) -> Real)) + euclid_d_euclid(x, (i : Num) => real_of_num(0))")
  let t5496 = @term_syntax.parse_term("(n : _)")
  let t5519 = @tactics.assume_tac(thm_store.get("metric_euclid"))
  let t5520 = @tactics_ext2.rewr(4L)
  let t5521 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid")]))
  let t5490 = @term_syntax.parse_term("euclid_euclid((n : Num), (i : Num) => real_of_num(0))")
  let t5522 = @tactics_ext2.use_(4L, (x5489 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.reduce_conv, x5489))
  let t5523 = @tactics_ext2.use_(4L, @equal.beta_rule)
  let t5480 = @term_syntax.parse_term("(i : _)")
  let t5481 = @term_syntax.parse_term("(i : Num) => real_of_num(0)")
  let t5482 = @term_syntax.parse_term("(x' : _)")
  let t5487 = @list.List([@term_syntax.parse_term("(n : _)"), t5482, t5481, t5480])
  let t5524 = @tactics.assume_tac(thm_store.get("proj_contraction"))
  let t5525 = @simp.asm_rewrite_tac(@list.List([]))
  let t5478 = @term_syntax.parse_term("(N : _)")
  let t5526 = @tactics_ext2.x_cho(0L, @term_syntax.parse_term("(N : Num)"))
  let t5473 = @term_syntax.parse_term("euclid_d_euclid((x : (Num) -> Real), (i : Num) => real_of_num(0)) + (r : Real)")
  let t5527 = @tactics.assume_tac(@analysis.thm("REAL_ARCH_SIMPLE"))
  let t5528 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), thm_store.get("open_ball")])), t5527, (x5474 : @tactics.Goal) => @tactics_ext2.type_then(t5473, fn(x5472 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5469 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x5469))((fn(x5470 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5471 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5470, x5471)
      }
    })(x5472))
  }, x5474), t5526, (x5479 : @tactics.Goal) => @tactics_ext2.type_then(t5478, (x5475 : @kernel.Term) => @tactics.exists_tac(x5475), x5479), @tactics_ext.disch_all_tac, t5525, @tactics.gen_tac, t5524, (x5488 : @tactics.Goal) => @tactics_ext2.typel_then(t5487, fn(x5486 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x5483 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x5483))((fn(x5484 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5485 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x5484, x5485)
      }
    })(x5486))
  }, x5488), t5523, t5522, (x5491 : @tactics.Goal) => @tactics_ext2.type_then(t5490, @tactics_ext.subgoal_tac, x5491), t5521, @tactics.disch_tac, t5520, t5519, (x5497 : @tactics.Goal) => @tactics_ext2.type_then(t5496, fn(x5495 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5492 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x5492))((fn(x5493 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5494 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5493, x5494)
      }
    })(x5495))
  }, x5497), (x5499 : @tactics.Goal) => @tactics_ext2.type_then(t5498, @tactics_ext.subgoal_tac, x5499), t5518, (x5504 : @tactics.Goal) => @tactics_ext2.type_then(t5503, (x5500 : @kernel.Term) => @tactics.exists_tac(x5500), x5504), t5517, (x5506 : @tactics.Goal) => @tactics_ext2.type_then(t5505, @tactics_ext.subgoal_tac, x5506), t5516, (x5511 : @tactics.Goal) => @tactics_ext2.type_then(t5510, (x5507 : @kernel.Term) => @tactics.exists_tac(x5507), x5511), t5515, (x5512 : @tactics.Goal) => @tactics_ext2.und(0L, x5512), (x5513 : @tactics.Goal) => @tactics_ext2.und(3L, x5513), (x5514 : @tactics.Goal) => @tactics_ext2.und(4L, x5514), @calc_rat.real_arith_tac])
  thm_store.set("euclid_ball_cube", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ x : (Num) -> Real, ∀ r : Real, ∃ N : Num, SUBSET(euclid_open_ball((euclid_euclid(n), euclid_d_euclid), x, r), {(x : (Num) -> Real) | euclid_euclid(n, x) && (∀ i : Num, abs(x(i)) <= real_of_num(N))})"), t5528))
}

///|
/// totally_bounded_euclid
fn step_231() -> Unit raise {
  let t5557 = @meson.meson_tac(@list.List([]))
  let t5558 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5559 = @simp.rewrite_tac(@list.List([thm_store.get("metric_euclid")]))
  let t5555 = @term_syntax.parse_term("euclid_euclid((n : Num))")
  let t5560 = @tactics_ext2.imatch_mp_tac(thm_store.get("metric_subspace"))
  let t5561 = @simp.asm_rewrite_tac(@list.List([thm_store.get("totally_bounded_cube")]))
  let t5550 = @term_syntax.parse_term("{(x : (Num) -> Real) | euclid_euclid((n : Num), x) && (∀ i : Num, abs(x(i)) <= real_of_num((N : Num)))}")
  let t5562 = @tactics_ext2.use_(0L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t5563 = @tactics_ext2.join(0L, 2L)
  let t5564 = @tactics_ext2.use_(0L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t5565 = @tactics_ext2.join(0L, 3L)
  let t5566 = @tactics_ext2.rewr(3L)
  let t5537 = @term_syntax.parse_term("(r : _)")
  let t5538 = @term_syntax.parse_term("(x : _)")
  let t5539 = @term_syntax.parse_term("euclid_d_euclid")
  let t5540 = @term_syntax.parse_term("(X : _)")
  let t5545 = @list.List([@term_syntax.parse_term("euclid_euclid((n : Num))"), t5540, t5539, t5538, t5537])
  let t5567 = @tactics.assume_tac(thm_store.get("open_ball_subspace"))
  let t5568 = @tactics_ext2.cho(2L)
  let t5529 = @term_syntax.parse_term("(r : _)")
  let t5530 = @term_syntax.parse_term("(x : _)")
  let t5535 = @list.List([@term_syntax.parse_term("(n : _)"), t5530, t5529])
  let t5569 = @tactics.assume_tac(thm_store.get("euclid_ball_cube"))
  let t5570 = @tactics_ext2.cho(0L)
  let t5571 = @tactics_ext2.cho(0L)
  let t5572 = @tactics_ext2.imatch_mp_tac(thm_store.get("totally_bounded_subset"))
  let t5573 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("metric_bounded")])), @tactics_ext.disch_all_tac, t5572, t5571, t5570, t5569, (x5536 : @tactics.Goal) => @tactics_ext2.typel_then(t5535, fn(x5534 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x5531 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x5531))((fn(x5532 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5533 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x5532, x5533)
      }
    })(x5534))
  }, x5536), t5568, t5567, (x5546 : @tactics.Goal) => @tactics_ext2.typel_then(t5545, fn(x5544 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x5541 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x5541))((fn(x5542 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5543 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x5542, x5543)
      }
    })(x5544))
  }, x5546), t5566, t5565, t5564, t5563, t5562, (x5551 : @tactics.Goal) => @tactics_ext2.type_then(t5550, (x5547 : @kernel.Term) => @tactics.exists_tac(x5547), x5551), t5561, t5560, (x5556 : @tactics.Goal) => @tactics_ext2.type_then(t5555, (x5552 : @kernel.Term) => @tactics.exists_tac(x5552), x5556), t5559, t5558, t5557])
  thm_store.set("totally_bounded_euclid", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : ((Num) -> Real) -> Bool, ∀ n : Num, euclid_metric_bounded((X, euclid_d_euclid)) && SUBSET(X, euclid_euclid(n)) → euclid_totally_bounded((X, euclid_d_euclid))"), t5573))
}

///|
/// induced_compact
fn step_232() -> Unit raise {
  let t5666 = @sets.set_tac(@list.List([]))
  let t5664 = @term_syntax.parse_term("(R : (_) -> Bool) == UNIONS((C : ((_) -> Bool) -> Bool))")
  let t5667 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@equal.gsym(@misc_defs_and_lemmas.thm("UNIONS_INTER"))])))
  let t5668 = @tactics_ext2.and_(2L)
  let t5669 = @tactics_ext2.rewr(2L)
  let t5670 = @simp.asm_rewrite_tac(@list.List([]))
  let t5661 = @term_syntax.parse_term("(C : _)")
  let t5671 = @tactics_ext2.cho(8L)
  let t5672 = @tactics_ext2.rewr(8L)
  let t5673 = @simp.rewrite_tac(@list.List([thm_store.get("INTER_THM")]))
  let t5674 = @analysis.expand_tac("VK")
  let t5675 = @tactics_ext2.and_(2L)
  let t5676 = @simp.asm_rewrite_tac(@list.List([]))
  let t5651 = @term_syntax.parse_term("(WK : _)")
  let t5652 = @term_syntax.parse_term("INTER((K : (_) -> Bool))")
  let t5655 = @list.List([@term_syntax.parse_term("(V : _)"), t5652, t5651])
  let t5677 = @tactics_ext2.x_cho(2L, @term_syntax.parse_term("(WK : ((A) -> Bool) -> Bool)"))
  let t5678 = @tactics_ext2.rewr(2L)
  let t5679 = @simp.asm_rewrite_tac(@list.List([]))
  let t5680 = @tactics_ext2.imatch_mp_tac(@sets.thm("IMAGE_SUBSET"))
  let t5681 = @simp.rewrite_tac(@list.List([thm_store.get("INTER_THM")]))
  let t5682 = @analysis.expand_tac("VK")
  let t5683 = @simp.rewrite_tac(@list.List([thm_store.get("induced_top")]))
  let t5684 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("SUBSET_INTER"), @sets.thm("SUBSET_REFL")]))
  let t5685 = @simp.rewrite_tac(@list.List([thm_store.get("INTER_THM"), @equal.gsym(@misc_defs_and_lemmas.thm("UNIONS_INTER"))]))
  let t5686 = @analysis.expand_tac("VK")
  let t5649 = @term_syntax.parse_term("SUBSET((K : (_) -> Bool), UNIONS((VK : ((_) -> Bool) -> Bool))) && SUBSET(VK, euclid_induced_top((U : ((_) -> Bool) -> Bool), K))")
  let t5647 = @term_syntax.parse_term("(VK : _)")
  let t5641 = @term_syntax.parse_term("(VK : ((_) -> Bool) -> Bool) == IMAGE((b : (_) -> Bool) => INTER(b, (K : (_) -> Bool)), (V : ((_) -> Bool) -> Bool))")
  let t5687 = @meson.asm_meson_tac(@list.List([]))
  let t5688 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5689 = @tactics.asm_tac(@simp.once_rewrite_tac)(@list.List([]))
  let t5690 = @simp.asm_rewrite_tac(@list.List([]))
  let t5639 = @term_syntax.parse_term("(x' : _)")
  let t5691 = @tactics_ext2.rewr(3L)
  let t5634 = @term_syntax.parse_term("(x' : _)")
  let t5692 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t5693 = @tactics_ext2.rewr(10L)
  let t5628 = @term_syntax.parse_term("(x' : _)")
  let t5694 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t5695 = @tactics_ext2.and_(5L)
  let t5696 = @tactics_ext2.and_(5L)
  let t5697 = @tactics_ext2.cho(8L)
  let t5698 = @tactics_ext2.and_(6L)
  let t5699 = @tactics_ext2.cho(6L)
  let t5700 = @tactics_ext2.rewr(6L)
  let t5622 = @term_syntax.parse_term("(x : _)")
  let t5701 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t5702 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_UNIONS"), @sets.thm("IN_IMAGE")]))
  let t5703 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("UNIONS_UNIONS"), @sets.thm("SUBSET_TRANS")]))
  let t5616 = @term_syntax.parse_term("SUBSET((K : (_) -> Bool), UNIONS(IMAGE((u : (_, _) -> Bool), (W' : (_) -> Bool))))")
  let t5704 = @simp.asm_rewrite_tac(@list.List([]))
  let t5614 = @term_syntax.parse_term("(W' : _)")
  let t5705 = @tactics_ext2.x_cho(5L, @term_syntax.parse_term("(W' : ((A) -> Bool) -> Bool)"))
  let t5706 = @tactics_ext2.use_(5L, @drule.match_mp(@sets.thm("FINITE_SUBSET_IMAGE_IMP")))
  let t5707 = @tactics_ext2.join(6L, 5L)
  let t5708 = @tactics_ext2.and_(1L)
  let t5709 = @tactics_ext2.and_(1L)
  let t5710 = @tactics_ext2.cho(1L)
  let t5711 = @tactics_ext2.rewr(1L)
  let t5712 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t5713 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t5714 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t5604 = @term_syntax.parse_term("(K : _)")
  let t5609 = @list.List([@term_syntax.parse_term("(u : (_) -> _)((v : _))"), t5604])
  let t5715 = @tactics_ext2.use_(5L, @bool.conjunct1)
  let t5716 = @tactics.assume_tac(@sets.thm("INTER_SUBSET"))
  let t5717 = @tactics_ext2.rewr(3L)
  let t5718 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t5602 = @term_syntax.parse_term("(v : _)")
  let t5719 = @simp.asm_rewrite_tac(@list.List([]))
  let t5596 = @term_syntax.parse_term("(u : (_) -> _)((v : _))")
  let t5591 = @term_syntax.parse_term("(v : _)")
  let t5720 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t5721 = @tactics.conv_tac(@tactics_ext2.quant_left_conv("x"))
  let t5722 = @tactics_ext2.x_cho(2L, @term_syntax.parse_term("(v : (A) -> Bool)"))
  let t5723 = @tactics_ext2.rewr(2L)
  let t5586 = @term_syntax.parse_term("(x : _)")
  let t5724 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t5725 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_UNIONS")])))
  let t5726 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t5727 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("SUBSET"), @sets.thm("IN_UNIONS"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5580 = @term_syntax.parse_term("SUBSET((K : (_) -> Bool), UNIONS(IMAGE((u : (_, _) -> Bool), (V : (_) -> Bool)))) && SUBSET(IMAGE(u, V), (U : ((_) -> Bool) -> Bool))")
  let t5578 = @term_syntax.parse_term("IMAGE((u : (_) -> _), (V : (_) -> Bool))")
  let t5728 = @tactics_ext2.x_cho(3L, @term_syntax.parse_term("(u : ((A) -> Bool, A) -> Bool)"))
  let t5729 = @tactics_ext2.left(3L, "x'")
  let t5730 = @tactics_ext2.left(3L, "x'")
  let t5731 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([thm_store.get("induced_top"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE")])))
  let t5732 = @simp.asm_rewrite_tac(@list.List([thm_store.get("induced_top_support"), @misc_defs_and_lemmas.thm("SUBSET_INTER"), @sets.thm("SUBSET_REFL")]))
  let t5733 = @list.List([@tactics_ext.disch_all_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("compact")])), @tactics.eq_tac, @tactics_ext.disch_all_tac, t5732, @tactics_ext.disch_all_tac, t5731, t5730, t5729, t5728, (x5579 : @tactics.Goal) => @tactics_ext2.type_then(t5578, fn(x5577 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5574 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x5574))((fn(x5575 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5576 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5575, x5576)
      }
    })(x5577))
  }, x5579), (x5581 : @tactics.Goal) => @tactics_ext2.type_then(t5580, @tactics_ext.subgoal_tac, x5581), t5727, @tactics.conj_tac, t5726, @tactics_ext.disch_all_tac, t5725, t5724, (x5587 : @tactics.Goal) => @tactics_ext2.type_then(t5586, fn(x5585 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5582 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x5582))((fn(x5583 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5584 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5583, x5584)
      }
    })(x5585))
  }, x5587), t5723, t5722, @tactics_ext2.name_conflict_tac, t5721, t5720, (x5592 : @tactics.Goal) => @tactics_ext2.type_then(t5591, (x5588 : @kernel.Term) => @tactics.exists_tac(x5588), x5592), (x5597 : @tactics.Goal) => @tactics_ext2.type_then(t5596, (x5593 : @kernel.Term) => @tactics.exists_tac(x5593), x5597), t5719, (x5603 : @tactics.Goal) => @tactics_ext2.type_then(t5602, fn(x5601 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5598 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x5598))((fn(x5599 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5600 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5599, x5600)
      }
    })(x5601))
  }, x5603), t5718, t5717, t5716, t5715, (x5610 : @tactics.Goal) => @tactics_ext2.typel_then(t5609, fn(x5608 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x5605 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(5L, x5605))((fn(x5606 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5607 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x5606, x5607)
      }
    })(x5608))
  }, x5610), t5714, @tactics_ext2.name_conflict_tac, t5713, t5712, @tactics.disch_tac, t5711, t5710, t5709, t5708, t5707, t5706, t5705, (x5615 : @tactics.Goal) => @tactics_ext2.type_then(t5614, (x5611 : @kernel.Term) => @tactics.exists_tac(x5611), x5615), t5704, (x5617 : @tactics.Goal) => @tactics_ext2.type_then(t5616, @tactics_ext.subgoal_tac, x5617), t5703, t5702, @tactics_ext2.name_conflict_tac, t5701, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, (x5623 : @tactics.Goal) => @tactics_ext2.type_then(t5622, fn(x5621 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5618 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x5618))((fn(x5619 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5620 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5619, x5620)
      }
    })(x5621))
  }, x5623), t5700, t5699, t5698, t5697, t5696, t5695, t5694, (x5629 : @tactics.Goal) => @tactics_ext2.type_then(t5628, fn(x5627 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5624 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(10L, x5624))((fn(x5625 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5626 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5625, x5626)
      }
    })(x5627))
  }, x5629), t5693, t5692, (x5635 : @tactics.Goal) => @tactics_ext2.type_then(t5634, fn(x5633 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5630 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x5630))((fn(x5631 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5632 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5631, x5632)
      }
    })(x5633))
  }, x5635), t5691, (x5640 : @tactics.Goal) => @tactics_ext2.type_then(t5639, (x5636 : @kernel.Term) => @tactics.exists_tac(x5636), x5640), t5690, t5689, t5688, t5687, @tactics.all_tac, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, (x5642 : @tactics.Goal) => @tactics_ext2.type_then(t5641, @simp.abbrev_tac, x5642), (x5648 : @tactics.Goal) => @tactics_ext2.type_then(t5647, fn(x5646 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5643 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x5643))((fn(x5644 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5645 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5644, x5645)
      }
    })(x5646))
  }, x5648), (x5650 : @tactics.Goal) => @tactics_ext2.type_then(t5649, @tactics_ext.subgoal_tac, x5650), @tactics.conj_tac, t5686, t5685, t5684, t5683, t5682, t5681, t5680, t5679, @tactics_ext.disch_all_tac, t5678, t5677, (x5656 : @tactics.Goal) => @tactics_ext2.typel_then(t5655, fn(x5653 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x5653
    @tactics.mp_tac(@bool.ispecl(t, thm_store.get("finite_subset")))
  }, x5656), t5676, t5675, (x5657 : @tactics.Goal) => @tactics_ext2.und(8L, x5657), t5674, t5673, @tactics_ext.disch_all_tac, t5672, t5671, (x5662 : @tactics.Goal) => @tactics_ext2.type_then(t5661, (x5658 : @kernel.Term) => @tactics.exists_tac(x5658), x5662), t5670, t5669, t5668, t5667, (x5663 : @tactics.Goal) => @tactics_ext2.und(2L, x5663), (x5665 : @tactics.Goal) => @tactics_ext2.type_then(t5664, @simp.abbrev_tac, x5665), t5666])
  thm_store.set("induced_compact", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ K : (A) -> Bool, SUBSET(K, UNIONS(U)) → euclid_compact(U, K) == euclid_compact(euclid_induced_top(U, K), K)"), t5733))
}

///|
/// compact_euclid
fn step_233() -> Unit raise {
  let t5747 = @simp.asm_rewrite_tac(@list.List([]))
  let t5745 = @term_syntax.parse_term("(n : _)")
  let t5748 = @tactics_ext2.imatch_mp_tac(thm_store.get("complete_closed"))
  let t5749 = @meson.asm_meson_tac(@list.List([thm_store.get("totally_bounded_euclid")]))
  let t5750 = @simp.asm_rewrite_tac(@list.List([]))
  let t5751 = @tactics_ext2.imatch_mp_tac(thm_store.get("complete_compact"))
  let t5752 = @tactics.disch_then(@tactics_ext2.rewrt_tac)
  let t5753 = @simp.asm_rewrite_tac(@list.List([]))
  let t5754 = @tactics_ext2.imatch_mp_tac(thm_store.get("top_of_metric_induced"))
  let t5740 = @term_syntax.parse_term("euclid_induced_top(euclid_top_of_metric((euclid_euclid((n : Num)), euclid_d_euclid)), (X : ((Num) -> Real) -> Bool)) == euclid_top_of_metric((X, euclid_d_euclid))")
  let t5755 = @tactics.assume_tac(thm_store.get("metric_euclid"))
  let t5756 = @simp.asm_simp_tac(@list.List([thm_store.get("induced_compact")]))
  let t5757 = @meson.asm_meson_tac(@list.List([thm_store.get("top_of_metric_unions"), thm_store.get("metric_euclid")]))
  let t5738 = @term_syntax.parse_term("SUBSET((X : ((Num) -> Real) -> Bool), UNIONS(euclid_top_of_metric((euclid_euclid((n : Num)), euclid_d_euclid))))")
  let t5758 = @meson.asm_meson_tac(@list.List([thm_store.get("induced_compact"), thm_store.get("top_of_metric_unions"), thm_store.get("metric_euclid")]))
  let t5759 = @simp.asm_rewrite_tac(@list.List([]))
  let t5760 = @tactics_ext2.imatch_mp_tac(thm_store.get("compact_totally_bounded"))
  let t5761 = @simp.asm_rewrite_tac(@list.List([]))
  let t5762 = @tactics_ext2.imatch_mp_tac(thm_store.get("totally_bounded_bounded"))
  let t5763 = @simp.rewrite_tac(@list.List([thm_store.get("metric_bounded")]))
  let t5764 = @simp.asm_rewrite_tac(@list.List([]))
  let t5765 = @simp.simp_tac(@list.List([thm_store.get("metric_euclid"), thm_store.get("metric_hausdorff"), thm_store.get("top_of_metric_top")]))
  let t5766 = @tactics_ext2.imatch_mp_tac(thm_store.get("compact_closed"))
  let t5767 = @meson.asm_meson_tac(@list.List([thm_store.get("metric_euclid"), thm_store.get("metric_subspace")]))
  let t5736 = @term_syntax.parse_term("euclid_metric_space(((X : ((Num) -> Real) -> Bool), euclid_d_euclid))")
  let t5768 = @simp.asm_rewrite_tac(@list.List([thm_store.get("metric_euclid")]))
  let t5769 = @tactics_ext2.imatch_mp_tac(@equal.gsym(thm_store.get("top_of_metric_induced")))
  let t5734 = @term_syntax.parse_term("euclid_top_of_metric(((X : ((Num) -> Real) -> Bool), euclid_d_euclid)) == euclid_induced_top(euclid_top_of_metric((euclid_euclid((n : Num)), euclid_d_euclid)), X)")
  thm_store.set("compact_euclid", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : ((Num) -> Real) -> Bool, ∀ n : Num, SUBSET(X, euclid_euclid(n)) → euclid_compact(euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid)), X) == (euclid_closed_(euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid)), X) && euclid_metric_bounded((X, euclid_d_euclid)))"), @list.List([@tactics_ext.disch_all_tac, (x5735 : @tactics.Goal) => @tactics_ext2.type_then(t5734, @tactics_ext.subgoal_tac, x5735), t5769, t5768, @tactics.disch_tac, (x5737 : @tactics.Goal) => @tactics_ext2.type_then(t5736, @tactics_ext.subgoal_tac, x5737), t5767, @tactics.disch_tac, @tactics.eq_tac, @tactics_ext.disch_all_tac, @tactics.conj_tac, t5766, t5765, t5764, t5763, t5762, t5761, t5760, t5759, t5758, @tactics_ext.disch_all_tac, (x5739 : @tactics.Goal) => @tactics_ext2.type_then(t5738, @tactics_ext.subgoal_tac, x5739), t5757, t5756, t5755, @tactics.disch_tac, (x5741 : @tactics.Goal) => @tactics_ext2.type_then(t5740, @tactics_ext.subgoal_tac, x5741), t5754, t5753, t5752, t5751, t5750, @tactics.conj_tac, t5749, t5748, (x5746 : @tactics.Goal) => @tactics_ext2.type_then(t5745, (x5742 : @kernel.Term) => @tactics.exists_tac(x5742), x5746), t5747])))
}

///|
/// neg_continuous
fn step_234() -> Unit raise {
  let t5775 = @simp.asm_rewrite_tac(@list.List([]))
  let t5776 = @simp.rewrite_tac(@list.List([@equal.gsym(@misc_defs_and_lemmas.thm("d_euclid"))]))
  let t5777 = @simp.rewrite_tac(@list.List([thm_store.get("norm_neg")]))
  let t5778 = @simp.rewrite_tac(@list.List([thm_store.get("euclid_neg_sum")]))
  let t5779 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("d_euclid")]))
  let t5780 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t5773 = @term_syntax.parse_term("(epsilon : _)")
  let t5781 = @tactics_ext2.right_tac("delta")
  let t5782 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("metric_continuous"), thm_store.get("metric_continuous_pt")])), @tactics_ext.disch_all_tac, t5781, @tactics.disch_tac, (x5774 : @tactics.Goal) => @tactics_ext2.type_then(t5773, (x5770 : @kernel.Term) => @tactics.exists_tac(x5770), x5774), t5780, @tactics_ext.disch_all_tac, t5779, t5778, t5777, t5776, t5775])
  thm_store.set("neg_continuous", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, euclid_metric_continuous(op_minus_minus, (euclid_euclid(n), euclid_d_euclid), (euclid_euclid(n), euclid_d_euclid))"), t5782))
}

///|
/// continuous_comp
fn step_235() -> Unit raise {
  let t5803 = @simp.asm_rewrite_tac(@list.List([]))
  let t5804 = @tactics.disch_then(fn(x5801 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x5801
    @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([t])))
  })
  let t5805 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t5806 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")])))
  let t5799 = @term_syntax.parse_term("(VV : (_) -> Bool) == UNIONS((V : ((_) -> Bool) -> Bool))")
  let t5797 = @term_syntax.parse_term("(UU : (_) -> Bool) == UNIONS((U : ((_) -> Bool) -> Bool))")
  let t5807 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool)) → (a && b && (c : Bool)) == (a && c)")))
  let t5808 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5809 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t5795 = @term_syntax.parse_term("(U : ((_) -> Bool) -> Bool)({(x : _) | UNIONS(U, x) && UNIONS((V : ((_) -> Bool) -> Bool), (f : (_) -> _)(x)) && (w : (_) -> Bool)((g : (_) -> _)(f(x)))}) == U({(x : _) | UNIONS(U, x) && w(g(f(x)))})")
  let t5810 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t5811 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t5812 = @tactics_ext2.rewr(0L)
  let t5793 = @term_syntax.parse_term("{(x : _) | UNIONS((V : ((_) -> Bool) -> Bool), x) && (w : (_) -> Bool)((g : (_) -> _)(x))}")
  let t5813 = @tactics_ext2.rewr(1L)
  let t5787 = @term_syntax.parse_term("(w : _)")
  let t5814 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : (C) -> Bool)"))
  let t5815 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("continuous"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("preimage")])), @tactics_ext.disch_all_tac, t5814, @tactics.disch_tac, (x5788 : @tactics.Goal) => @tactics_ext2.type_then(t5787, fn(x5786 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5783 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x5783))((fn(x5784 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5785 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5784, x5785)
      }
    })(x5786))
  }, x5788), t5813, (x5794 : @tactics.Goal) => @tactics_ext2.type_then(t5793, fn(x5792 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5789 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x5789))((fn(x5790 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5791 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5790, x5791)
      }
    })(x5792))
  }, x5794), t5812, t5811, t5810, (x5796 : @tactics.Goal) => @tactics_ext2.type_then(t5795, @tactics_ext.subgoal_tac, x5796), @tactics.ap_term_tac, t5809, @tactics_ext.disch_all_tac, t5808, t5807, (x5798 : @tactics.Goal) => @tactics_ext2.type_then(t5797, @simp.abbrev_tac, x5798), (x5800 : @tactics.Goal) => @tactics_ext2.type_then(t5799, @simp.abbrev_tac, x5800), t5806, t5805, t5804, t5803])
  thm_store.set("continuous_comp", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ g : (B) -> C, ∀ U : ((A) -> Bool) -> Bool, ∀ V : ((B) -> Bool) -> Bool, ∀ W : ((C) -> Bool) -> Bool, euclid_continuous(f, U, V) && euclid_continuous(g, V, W) && SUBSET(IMAGE(f, UNIONS(U)), UNIONS(V)) → euclid_continuous(o(g, f), U, W)"), t5815))
}

///|
/// compact_max
fn step_236() -> Unit raise {
  let t5966 = @meson.asm_meson_tac(@list.List([]))
  let t5967 = @tactics_ext2.left_tac("x'")
  let t5968 = @tactics_ext2.left_tac("x'")
  let t5969 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t5963 = @term_syntax.parse_term("(f : (_, Num) -> _)((y : _), 0)")
  let t5970 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("coord")]))
  let t5971 = @simp.asm_rewrite_tac(@list.List([]))
  let t5972 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t5973 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5974 = @simp.once_rewrite_tac(@list.List([@sets.thm("IMAGE")]))
  let t5975 = @simp.rewrite_tac(@list.List([]))
  let t5976 = @analysis.expand_tac("P")
  let t5977 = @simp.asm_rewrite_tac(@list.List([]))
  let t5956 = @term_syntax.parse_term("(x' : _)")
  let t5978 = @tactics_ext2.rewr(11L)
  let t5979 = @tactics_ext2.cho(12L)
  let t5980 = @tactics_ext2.and_(11L)
  let t5981 = @tactics_ext2.cho(11L)
  let t5982 = @simp.rewrite_tac(@list.List([@sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN")]))
  let t5983 = @simp.once_rewrite_tac(@list.List([@sets.thm("IMAGE")]))
  let t5984 = @simp.rewrite_tac(@list.List([]))
  let t5985 = @analysis.expand_tac("P")
  let t5950 = @term_syntax.parse_term("(t : Real) == sup((P : (Real) -> Bool))")
  let t5986 = @meson.asm_meson_tac(@list.List([]))
  let t5987 = @meson.asm_meson_tac(@list.List([]))
  let t5988 = @tactics_ext2.use_(17L, @simp.rewrite_rule(@list.List([thm_store.get("euclid1_dirac")])))
  let t5989 = @tactics_ext2.rewr(17L)
  let t5948 = @term_syntax.parse_term("(x : _)")
  let t5990 = @tactics_ext2.use_(17L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t5991 = @simp.asm_rewrite_tac(@list.List([]))
  let t5992 = @tactics_ext2.and_(19L)
  let t5993 = @tactics_ext2.cho(19L)
  let t5994 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @misc_defs_and_lemmas.thm("coord"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t5942 = @term_syntax.parse_term("(B : (_) -> Bool) == IMAGE((f : (_) -> _), (K : (_) -> Bool))")
  let t5995 = @analysis.expand_tac("P")
  let t5996 = @tactics_ext2.and_(10L)
  let t5997 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("(B : Bool) → !((A : Bool) && !B)")))
  let t5998 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("IN_DIFF"))]))
  let t5999 = @simp.asm_rewrite_tac(@list.List([]))
  let t6000 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LT_HALF2")]))
  let t6001 = @tactics_ext2.imatch_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(y : Real) < (x : Real) → (t : Real) - y < (u : Real) → t < u + x")))
  let t6002 = @simp.asm_rewrite_tac(@list.List([]))
  let t6003 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("ABS_BETWEEN"))]))
  let t6004 = @tactics_ext2.and_(10L)
  let t6005 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("dirac_delta"), @misc_defs_and_lemmas.thm("euclid_scale"), @misc_defs_and_lemmas.thm("euclid_minus")]))
  let t6006 = @analysis.expand_tac("z")
  let t6007 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid1_abs")]))
  let t6008 = @simp.asm_rewrite_tac(@list.List([]))
  let t6009 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (m : Num)) == !(0 == m)"))]))
  let t6010 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_scale"), @misc_defs_and_lemmas.thm("dirac_delta")]))
  let t6011 = @simp.asm_rewrite_tac(@list.List([]))
  let t6012 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(1 <= (m : Num)) == !(0 == m)"))]))
  let t6013 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_scale"), @misc_defs_and_lemmas.thm("dirac_delta")]))
  let t6014 = @analysis.expand_tac("z")
  let t6015 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t5935 = @term_syntax.parse_term("DIFF(euclid_euclid(1), IMAGE((f : (_, Num) -> Real), (K : (_) -> Bool)), euclid_euclid_scale((u : Real), dirac_delta(0)))")
  let t6016 = @tactics_ext2.rewr(7L)
  let t5933 = @term_syntax.parse_term("(u : _)")
  let t6017 = @tactics_ext2.x_cho(10L, @term_syntax.parse_term("(u : Real)"))
  let t6018 = @tactics_ext2.rewr(10L)
  let t6019 = @simp.asm_rewrite_tac(@list.List([]))
  let t6020 = @tactics_ext2.with_(9L, @simp.once_rewrite_rule(@list.List([@equal.gsym(@analysis.thm("REAL_LT_HALF1"))])))
  let t6021 = @tactics_ext2.imatch_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → (t : Real) - x < t")))
  let t5927 = @term_syntax.parse_term("(t : Real) - (r : Real) / real_of_num(2) < t")
  let t5925 = @term_syntax.parse_term("(t : Real) - (r : Real) / real_of_num(2)")
  let t6022 = @tactics.disch_then(fn(x5919 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_3 = x5919
    @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([t_3])))
  })
  let t6023 = @simp.asm_rewrite_tac(@list.List([]))
  let t6024 = @simp.rewrite_tac(@list.List([@analysis.thm("REAL_LT_HALF2")]))
  let t6025 = @simp.asm_rewrite_tac(@list.List([]))
  let t6026 = @tactics_ext2.with_(20L, @simp.rewrite_rule(@list.List([@equal.gsym(@real.thm("REAL_ABS_REFL"))])))
  let t6027 = @tactics_ext2.with_(19L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) < (x : Real) → real_of_num(0) <= x"))))
  let t6028 = @tactics_ext2.with_(9L, @simp.once_rewrite_rule(@list.List([@equal.gsym(@analysis.thm("REAL_LT_HALF1"))])))
  let t6029 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) - (t - (r : Real) / real_of_num(2)) == r / real_of_num(2)"))]))
  let t6030 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_minus"), @misc_defs_and_lemmas.thm("euclid_scale"), @misc_defs_and_lemmas.thm("dirac_delta")]))
  let t6031 = @simp.simp_tac(@list.List([thm_store.get("euclid1_abs")]))
  let t6032 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) * real_of_num(0) == real_of_num(0)"))]))
  let t6033 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (m : Num) → !(0 == m)"))]))
  let t6034 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("dirac_delta"), @misc_defs_and_lemmas.thm("euclid_scale")]))
  let t6035 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(t : Real) * real_of_num(0) == real_of_num(0)"))]))
  let t6036 = @simp.simp_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("1 <= (m : Num) → !(0 == m)"))]))
  let t6037 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("dirac_delta"), @misc_defs_and_lemmas.thm("euclid_scale")]))
  let t6038 = @analysis.expand_tac("z")
  let t5916 = @term_syntax.parse_term("euclid_euclid(1, (z : (Num) -> Real)) && euclid_euclid(1, euclid_euclid_scale((t : Real) - (r : Real) / real_of_num(2), dirac_delta(0))) && euclid_d_euclid(z, euclid_euclid_scale(t - r / real_of_num(2), dirac_delta(0))) < r")
  let t5914 = @term_syntax.parse_term("euclid_euclid_scale((t : Real) - (r : Real) / real_of_num(2), dirac_delta(0))")
  let t6039 = @tactics_ext2.copy(0L)
  let t6040 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t6041 = @tactics_ext2.and_(0L)
  let t6042 = @tactics_ext2.cho(0L)
  let t6043 = @tactics_ext2.rewr(0L)
  let t6044 = @tactics.disch_then(fn(x5908 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x5908
    @simp.once_rewrite_tac(@list.List([@equal.gsym(t_2)]))
  })
  let t6045 = @simp.rewrite_tac(@list.List([]))
  let t6046 = @tactics_ext2.kill(9L)
  let t6047 = @tactics_ext2.kill(13L)
  let t6048 = @tactics_ext2.kill(12L)
  let t5904 = @term_syntax.parse_term("(z : _)")
  let t6049 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_nbd")]))
  let t6050 = @simp.rewrite_tac(@list.List([thm_store.get("open_DEF")]))
  let t6051 = @tactics.disch_then(fn(x5896 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x5896
    @simp.once_rewrite_tac(@list.List([@equal.gsym(t_1)]))
  })
  let t6052 = @simp.rewrite_tac(@list.List([]))
  let t6053 = @simp.asm_rewrite_tac(@list.List([]))
  let t6054 = @tactics_ext2.rewr(19L)
  let t6055 = @tactics.assume_tac(@int.arith_rule(@term_syntax.parse_term("1 <= (m : Num) → !(0 == m)")))
  let t6056 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid"), @misc_defs_and_lemmas.thm("euclid_scale"), @misc_defs_and_lemmas.thm("dirac_delta")]))
  let t6057 = @analysis.expand_tac("z")
  let t6058 = @simp.asm_rewrite_tac(@list.List([]))
  let t6059 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("IN_DIFF"))]))
  let t5893 = @term_syntax.parse_term("DIFF(euclid_euclid(1), IMAGE((f : (_, Num) -> Real), (K : (_) -> Bool)), (z : (Num) -> Real))")
  let t5891 = @term_syntax.parse_term("(z : (Num) -> Real) == euclid_euclid_scale((t : Real), dirac_delta(0))")
  let t6060 = @tactics_ext2.rewr(4L)
  let t6061 = @tactics_ext2.with_(15L, @equal.gsym)
  let t6062 = @tactics_ext2.with_(14L, @drule.match_mp(thm_store.get("top_of_metric_unions")))
  let t6063 = @tactics.assume_tac(@bool.spec(@term_syntax.parse_term("1"), thm_store.get("metric_euclid")))
  let t6064 = @tactics_ext2.use_(4L, @drule.match_mp(thm_store.get("closed_open")))
  let t6065 = @simp.rewrite_tac(@list.List([thm_store.get("coord_dirac")]))
  let t6066 = @simp.asm_rewrite_tac(@list.List([]))
  let t5889 = @term_syntax.parse_term("euclid_euclid_scale((t : Real), dirac_delta(0))")
  let t6067 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN")]))
  let t6068 = @simp.once_rewrite_tac(@list.List([@sets.thm("IMAGE")]))
  let t6069 = @simp.once_rewrite_tac(@list.List([@sets.thm("IMAGE")]))
  let t6070 = @simp.once_rewrite_tac(@list.List([@sets.thm("IMAGE")]))
  let t6071 = @analysis.expand_tac("P")
  let t6072 = @tactics_ext2.rewr(13L)
  let t5883 = @term_syntax.parse_term("!IMAGE((f : (_, Num) -> Real), (K : (_) -> Bool), euclid_euclid_scale((t : Real), dirac_delta(0)))")
  let t6073 = @simp.asm_rewrite_tac(@list.List([]))
  let t5881 = @term_syntax.parse_term("(u : _)")
  let t6074 = @tactics_ext2.left_tac("x")
  let t6075 = @tactics_ext2.left_tac("x")
  let t6076 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) < x)"))]))
  let t5875 = @term_syntax.parse_term("(t : _)")
  let t6077 = @tactics_ext2.rewr(8L)
  let t6078 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) < x)"))]))
  let t5869 = @term_syntax.parse_term("(t : _)")
  let t5863 = @term_syntax.parse_term("(s : _)")
  let t6079 = @tactics_ext2.use_(10L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("!((s : Real) == (t : Real)) → s < t || t < s"))))
  let t5857 = @term_syntax.parse_term("(s : _) == (t : _)")
  let t6080 = @simp.asm_rewrite_tac(@list.List([]))
  let t6081 = @tactics_ext2.cho(8L)
  let t6082 = @simp.rewrite_tac(@list.List([@analysis.thm("sup")]))
  let t5855 = @term_syntax.parse_term("(∀ u : Real, (P : (Real) -> Bool)(u) → u <= sup(P)) && P(sup(P))")
  let t6083 = @tactics_ext2.rewr(6L)
  let t6084 = @tactics_ext2.and_(6L)
  let t6085 = @tactics_ext2.and_(6L)
  let t6086 = @meson.asm_meson_tac(@list.List([]))
  let t6087 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t6088 = @tactics_ext2.imatch_mp_tac(thm_store.get("euclid1_abs"))
  let t5852 = @term_syntax.parse_term("euclid_d_euclid((x0 : (Num) -> Real), (f : (_, Num) -> Real)((x : _))) == abs(x0(0) - f(x, 0))")
  let t6089 = @tactics_ext2.rewr(6L)
  let t5850 = @term_syntax.parse_term("(fx : _)")
  let t5844 = @term_syntax.parse_term("(x : _)")
  let t6090 = @tactics_ext2.left(6L, "x")
  let t6091 = @tactics_ext2.left(6L, "x")
  let t6092 = @tactics_ext2.x_cho(9L, @term_syntax.parse_term("(x : A)"))
  let t6093 = @tactics_ext2.kill(8L)
  let t6094 = @simp.asm_rewrite_tac(@list.List([]))
  let t6095 = @tactics_ext2.and_(8L)
  let t6096 = @tactics_ext2.x_cho(8L, @term_syntax.parse_term("(fx : (Num) -> Real)"))
  let t5838 = @term_syntax.parse_term("(x0 : (Num) -> Real)(0) + (r : Real)")
  let t6097 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @misc_defs_and_lemmas.thm("coord")]))
  let t6098 = @analysis.expand_tac("P")
  let t6099 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t6100 = @tactics_ext2.x_cho(6L, @term_syntax.parse_term("(r : Real)"))
  let t6101 = @tactics_ext2.x_cho(6L, @term_syntax.parse_term("(x0 : (Num) -> Real)"))
  let t6102 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([thm_store.get("metric_bounded"), thm_store.get("open_ball"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE")])))
  let t6103 = @meson.asm_meson_tac(@list.List([]))
  let t5833 = @term_syntax.parse_term("(u : _)")
  let t6104 = @tactics_ext2.left_tac("x'")
  let t6105 = @tactics_ext2.left_tac("x'")
  let t6106 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @misc_defs_and_lemmas.thm("coord")]))
  let t6107 = @analysis.expand_tac("P")
  let t5828 = @term_syntax.parse_term("(f : (_, Num) -> _)((u : _), 0)")
  let t6108 = @tactics_ext2.cho(3L)
  let t6109 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS"), @sets.thm("IN")])))
  let t6110 = @tactics_ext2.imatch_mp_tac(@analysis.thm("REAL_SUP_EXISTS"))
  let t5823 = @term_syntax.parse_term("∃ s : Real, ∀ y : Real, (∃ x : Real, (P : (Real) -> Bool)(x) && y < x) == (y < s)")
  let t5821 = @term_syntax.parse_term("(P : (Real) -> Bool) == IMAGE(euclid_coord(0), IMAGE((f : (_, Num) -> Real), (K : (_) -> Bool)))")
  let t6111 = @simp.asm_simp_tac(@list.List([thm_store.get("compact_euclid")]))
  let t6112 = @tactics_ext2.with_(0L, @drule.match_mp(thm_store.get("image_compact")))
  let t6113 = @tactics_ext2.join(0L, 4L)
  let t6114 = @tactics_ext2.copy(0L)
  let t6115 = @tactics_ext2.join(4L, 5L)
  let t6116 = @tactics.disch_then(fn(x5818 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x5818
    @tactics_ext2.use_(5L, @simp.once_rewrite_rule(@list.List([t])))
  })
  let t6117 = @meson.meson_tac(@list.List([thm_store.get("top_of_metric_unions"), thm_store.get("metric_euclid")]))
  let t5816 = @term_syntax.parse_term("euclid_euclid(1) == UNIONS(euclid_top_of_metric((euclid_euclid(1), euclid_d_euclid)))")
  let t6118 = @tactics_ext2.copy(1L)
  let t6119 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.copy(2L), t6118, (x5817 : @tactics.Goal) => @tactics_ext2.type_then(t5816, @tactics_ext.subgoal_tac, x5817), t6117, t6116, t6115, t6114, t6113, t6112, (x5820 : @tactics.Goal) => @tactics_ext2.und(4L, x5820), t6111, @tactics_ext.disch_all_tac, (x5822 : @tactics.Goal) => @tactics_ext2.type_then(t5821, @simp.abbrev_tac, x5822), (x5824 : @tactics.Goal) => @tactics_ext2.type_then(t5823, @tactics_ext.subgoal_tac, x5824), t6110, @tactics.conj_tac, t6109, t6108, (x5829 : @tactics.Goal) => @tactics_ext2.type_then(t5828, (x5825 : @kernel.Term) => @tactics.exists_tac(x5825), x5829), t6107, t6106, @tactics_ext2.name_conflict_tac, t6105, t6104, (x5834 : @tactics.Goal) => @tactics_ext2.type_then(t5833, (x5830 : @kernel.Term) => @tactics.exists_tac(x5830), x5834), t6103, t6102, t6101, t6100, t6099, t6098, t6097, @tactics_ext2.name_conflict_tac, (x5839 : @tactics.Goal) => @tactics_ext2.type_then(t5838, (x5835 : @kernel.Term) => @tactics.exists_tac(x5835), x5839), @tactics_ext.disch_all_tac, t6096, t6095, t6094, t6093, t6092, t6091, t6090, (x5845 : @tactics.Goal) => @tactics_ext2.type_then(t5844, fn(x5843 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5840 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x5840))((fn(x5841 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5842 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5841, x5842)
      }
    })(x5843))
  }, x5845), (x5851 : @tactics.Goal) => @tactics_ext2.type_then(t5850, fn(x5849 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5846 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x5846))((fn(x5847 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5848 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5847, x5848)
      }
    })(x5849))
  }, x5851), t6089, (x5853 : @tactics.Goal) => @tactics_ext2.type_then(t5852, @tactics_ext.subgoal_tac, x5853), t6088, t6087, t6086, t6085, t6084, @tactics.disch_tac, t6083, (x5854 : @tactics.Goal) => @tactics_ext2.und(6L, x5854), @calc_rat.real_arith_tac, @tactics.disch_tac, @tactics.all_tac, (x5856 : @tactics.Goal) => @tactics_ext2.type_then(t5855, @tactics_ext.subgoal_tac, x5856), t6082, @tactics_ext2.select_tac, t6081, t6080, @tactics.disch_tac, (x5858 : @tactics.Goal) => @tactics_ext2.type_then(t5857, @tactics_ext.subgoal_tac, x5858), @tactics_ext2.proof_by_contr_tac, t6079, (x5864 : @tactics.Goal) => @tactics_ext2.type_then(t5863, fn(x5862 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5859 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.with_(9L, x5859))((fn(x5860 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5861 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5860, x5861)
      }
    })(x5862))
  }, x5864), (x5870 : @tactics.Goal) => @tactics_ext2.type_then(t5869, fn(x5868 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5865 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.with_(9L, x5865))((fn(x5866 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5867 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5866, x5867)
      }
    })(x5868))
  }, x5870), t6078, @tactics.disch_tac, t6077, @tactics_ext2.subconj_tac, @tactics_ext.disch_all_tac, (x5876 : @tactics.Goal) => @tactics_ext2.type_then(t5875, fn(x5874 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5871 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(8L, x5871))((fn(x5872 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5873 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5872, x5873)
      }
    })(x5874))
  }, x5876), (x5877 : @tactics.Goal) => @tactics_ext2.und(8L, x5877), t6076, t6075, t6074, (x5882 : @tactics.Goal) => @tactics_ext2.type_then(t5881, (x5878 : @kernel.Term) => @tactics.exists_tac(x5878), x5882), t6073, @calc_rat.real_arith_tac, @tactics_ext.disch_all_tac, @tactics_ext2.proof_by_contr_tac, (x5884 : @tactics.Goal) => @tactics_ext2.type_then(t5883, @tactics_ext.subgoal_tac, x5884), @tactics_ext2.proof_by_contr_tac, t6072, (x5885 : @tactics.Goal) => @tactics_ext2.und(12L, x5885), t6071, t6070, t6069, t6068, t6067, (x5890 : @tactics.Goal) => @tactics_ext2.type_then(t5889, (x5886 : @kernel.Term) => @tactics.exists_tac(x5886), x5890), t6066, @tactics.all_tac, t6065, @tactics.disch_tac, t6064, t6063, t6062, t6061, t6060, (x5892 : @tactics.Goal) => @tactics_ext2.type_then(t5891, @simp.abbrev_tac, x5892), (x5894 : @tactics.Goal) => @tactics_ext2.type_then(t5893, @tactics_ext.subgoal_tac, x5894), t6059, t6058, t6057, t6056, @tactics_ext.disch_all_tac, t6055, t6054, t6053, @tactics_ext2.reduce_tac, t6052, (x5895 : @tactics.Goal) => @tactics_ext2.und(16L, x5895), t6051, (x5898 : @tactics.Goal) => @tactics_ext2.und(4L, x5898), t6050, t6049, @tactics_ext.disch_all_tac, fn(x5899 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x5899.0, x5899.1)
  }, (x5905 : @tactics.Goal) => @tactics_ext2.type_then(t5904, fn(x5903 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5900 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x5900))((fn(x5901 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5902 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5901, x5902)
      }
    })(x5903))
  }, x5905), t6048, t6047, t6046, (x5906 : @tactics.Goal) => @tactics_ext2.und(14L, x5906), (x5907 : @tactics.Goal) => @tactics_ext2.und(3L, x5907), t6045, t6044, @tactics_ext.disch_all_tac, t6043, t6042, t6041, t6040, t6039, (x5915 : @tactics.Goal) => @tactics_ext2.type_then(t5914, fn(x5913 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5910 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x5910))((fn(x5911 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5912 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5911, x5912)
      }
    })(x5913))
  }, x5915), (x5917 : @tactics.Goal) => @tactics_ext2.type_then(t5916, @tactics_ext.subgoal_tac, x5917), t6038, @tactics_ext2.subconj_tac, t6037, @tactics.gen_tac, t6036, t6035, @tactics_ext.disch_all_tac, @tactics_ext2.subconj_tac, t6034, @tactics.gen_tac, t6033, t6032, @tactics.all_tac, (x5918 : @tactics.Goal) => @tactics_ext2.und(13L, x5918), t6031, @tactics_ext.disch_all_tac, t6030, @tactics_ext2.reduce_tac, t6029, t6028, t6027, t6026, t6025, t6024, t6023, t6022, @tactics.all_tac, (x5926 : @tactics.Goal) => @tactics_ext2.type_then(t5925, fn(x5924 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5921 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(10L, x5921))((fn(x5922 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5923 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5922, x5923)
      }
    })(x5924))
  }, x5926), (x5928 : @tactics.Goal) => @tactics_ext2.type_then(t5927, @tactics_ext.subgoal_tac, x5928), t6021, t6020, t6019, @tactics.disch_tac, t6018, t6017, (x5934 : @tactics.Goal) => @tactics_ext2.type_then(t5933, fn(x5932 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5929 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(7L, x5929))((fn(x5930 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5931 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5930, x5931)
      }
    })(x5932))
  }, x5934), t6016, (x5936 : @tactics.Goal) => @tactics_ext2.type_then(t5935, @tactics_ext.subgoal_tac, x5936), (x5937 : @tactics.Goal) => @tactics_ext2.und(12L, x5937), t6015, t6014, @tactics_ext2.subconj_tac, t6013, t6012, @tactics_ext.disch_all_tac, t6011, @calc_rat.real_arith_tac, @tactics_ext.disch_all_tac, @tactics_ext2.subconj_tac, t6010, t6009, @tactics_ext.disch_all_tac, t6008, @calc_rat.real_arith_tac, @tactics_ext.disch_all_tac, t6007, t6006, t6005, @tactics_ext2.reduce_tac, t6004, t6003, t6002, @tactics.conj_tac, (x5938 : @tactics.Goal) => @tactics_ext2.und(7L, x5938), (x5939 : @tactics.Goal) => @tactics_ext2.und(9L, x5939), @calc_rat.real_arith_tac, (x5940 : @tactics.Goal) => @tactics_ext2.und(10L, x5940), t6001, t6000, t5999, t5998, t5997, t5996, (x5941 : @tactics.Goal) => @tactics_ext2.und(14L, x5941), t5995, (x5943 : @tactics.Goal) => @tactics_ext2.type_then(t5942, @simp.abbrev_tac, x5943), @tactics.all_tac, t5994, @tactics.disch_tac, t5993, t5992, t5991, t5990, (x5949 : @tactics.Goal) => @tactics_ext2.type_then(t5948, fn(x5947 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5944 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(17L, x5944))((fn(x5945 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5946 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5945, x5946)
      }
    })(x5947))
  }, x5949), t5989, t5988, t5987, t5986, (x5951 : @tactics.Goal) => @tactics_ext2.type_then(t5950, @simp.abbrev_tac, x5951), @tactics_ext.disch_all_tac, (x5952 : @tactics.Goal) => @tactics_ext2.und(11L, x5952), t5985, t5984, t5983, t5982, @tactics_ext2.name_conflict_tac, @tactics_ext.disch_all_tac, t5981, t5980, t5979, t5978, (x5957 : @tactics.Goal) => @tactics_ext2.type_then(t5956, (x5953 : @kernel.Term) => @tactics.exists_tac(x5953), x5957), t5977, @tactics_ext.disch_all_tac, (x5958 : @tactics.Goal) => @tactics_ext2.und(10L, x5958), t5976, t5975, t5974, t5973, t5972, t5971, t5970, @tactics_ext2.name_conflict_tac, @tactics_ext.disch_all_tac, (x5964 : @tactics.Goal) => @tactics_ext2.type_then(t5963, fn(x5962 : @kernel.Term) -> (@tactics.Tactic) {
    ((x5959 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(10L, x5959))((fn(x5960 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x5961 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x5960, x5961)
      }
    })(x5962))
  }, x5964), (x5965 : @tactics.Goal) => @tactics_ext2.und(10L, x5965), t5969, t5968, t5967, t5966])
  thm_store.set("compact_max", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A, Num) -> Real, ∀ U : ((A) -> Bool) -> Bool, ∀ K : (A) -> Bool, euclid_continuous(f, U, euclid_top_of_metric((euclid_euclid(1), euclid_d_euclid))) && SUBSET(IMAGE(f, K), euclid_euclid(1)) && euclid_compact(U, K) && !(K == {}) → (∃ x : A, K(x) && (∀ y : A, K(y) → f(y, 0) <= f(x, 0)))"), t6119))
}

///|
/// homeomorphism
fn step_237() -> Unit raise {
  thm_store.set("homeomorphism", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(homeomorphism : ((A) -> B, ((A) -> Bool) -> Bool, ((B) -> Bool) -> Bool) -> Bool)((f : (A) -> B), (U : ((A) -> Bool) -> Bool), (V : ((B) -> Bool) -> Bool)) == (BIJ(f, UNIONS(U), UNIONS(V)) && euclid_continuous(f, U, V) && (∀ A : (A) -> Bool, U(A) → V(IMAGE(f, A))))")))
}

///|
/// INV_homeomorphism
fn step_238() -> Unit raise {
  let t6144 = @simp.asm_rewrite_tac(@list.List([]))
  let t6145 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t6146 = @tactics.disch_then(fn(x6141 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x6141
    @simp.rewrite_tac(@list.List([t_1]))
  })
  let t6147 = @simp.asm_rewrite_tac(@list.List([]))
  let t6148 = @tactics.disch_then(fn(x6139 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x6139
    @simp.rewrite_tac(@list.List([t]))
  })
  let t6149 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("INVERSE_XY"), @sets.thm("IN")]))
  let t6150 = @meson.asm_meson_tac(@list.List([]))
  let t6151 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN")]))
  let t6137 = @term_syntax.parse_term("UNIONS((U : ((_) -> Bool) -> Bool), (x : _))")
  let t6135 = @term_syntax.parse_term("INV((f : (_) -> _), UNIONS((U : ((_) -> Bool) -> Bool)), UNIONS((V : ((_) -> Bool) -> Bool)), (t : _)) == (x : _)")
  let t6152 = @meson.asm_meson_tac(@list.List([]))
  let t6153 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6154 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t6132 = @term_syntax.parse_term("(x : _)")
  let t6155 = @tactics_ext2.and_(5L)
  let t6156 = @tactics_ext2.and_(4L)
  let t6157 = @simp.asm_rewrite_tac(@list.List([]))
  let t6158 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("BIJ"), @sets.thm("INJ")])))
  let t6159 = @tactics_ext2.cho(4L)
  let t6160 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("INVERSE_DEF"), @sets.thm("IN"), @sets.thm("BIJ")]))
  let t6161 = @simp.asm_rewrite_tac(@list.List([]))
  let t6125 = @term_syntax.parse_term("INV((f : (_) -> _), UNIONS((U : ((_) -> Bool) -> Bool)), UNIONS((V : ((_) -> Bool) -> Bool)), (t : _))")
  let t6162 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IMAGE"), @sets.thm("IN")]))
  let t6163 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : B)"))
  let t6164 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t6120 = @term_syntax.parse_term("{(x : _) | UNIONS((V : ((_) -> Bool) -> Bool), x) && (u : (_) -> Bool)(INV((f : (_) -> _), UNIONS((U : ((_) -> Bool) -> Bool)), UNIONS(V), x))} == IMAGE(f, u)")
  let t6165 = @tactics.x_gen_tac(@term_syntax.parse_term("(u : (A) -> Bool)"))
  let t6166 = @simp.rewrite_tac(@list.List([thm_store.get("homeomorphism")]))
  let t6167 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("continuous"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("preimage")])), t6166, @tactics_ext.disch_all_tac, t6165, @tactics_ext.disch_all_tac, (x6121 : @tactics.Goal) => @tactics_ext2.type_then(t6120, @tactics_ext.subgoal_tac, x6121), t6164, t6163, t6162, @tactics.eq_tac, @tactics_ext.disch_all_tac, (x6126 : @tactics.Goal) => @tactics_ext2.type_then(t6125, (x6122 : @kernel.Term) => @tactics.exists_tac(x6122), x6126), t6161, t6160, @tactics_ext.disch_all_tac, t6159, @tactics_ext2.subconj_tac, t6158, fn(x6127 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x6127.0, x6127.1)
  }, t6157, t6156, t6155, (x6133 : @tactics.Goal) => @tactics_ext2.type_then(t6132, fn(x6131 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6128 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x6128))((fn(x6129 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6130 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6129, x6130)
      }
    })(x6131))
  }, x6133), (x6134 : @tactics.Goal) => @tactics_ext2.und(6L, x6134), t6154, t6153, t6152, @tactics.disch_tac, (x6136 : @tactics.Goal) => @tactics_ext2.type_then(t6135, @tactics_ext.subgoal_tac, x6136), (x6138 : @tactics.Goal) => @tactics_ext2.type_then(t6137, @tactics_ext.subgoal_tac, x6138), t6151, t6150, t6149, t6148, t6147, t6146, (x6143 : @tactics.Goal) => @tactics_ext2.und(2L, x6143), t6145, t6144])
  thm_store.set("INV_homeomorphism", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ U : ((A) -> Bool) -> Bool, ∀ V : ((B) -> Bool) -> Bool, euclid_homeomorphism(f, U, V) → euclid_continuous(INV(f, UNIONS(U), UNIONS(V)), V, U)"), t6167))
}

///|
/// bicont_homeomorphism
fn step_239() -> Unit raise {
  let t6198 = @simp.asm_rewrite_tac(@list.List([]))
  let t6199 = @tactics.disch_then(fn(x6196 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x6196
    @simp.rewrite_tac(@list.List([@equal.gsym(t_1)]))
  })
  let t6200 = @simp.asm_rewrite_tac(@list.List([]))
  let t6201 = @tactics.disch_then(fn(x6194 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x6194
    @simp.rewrite_tac(@list.List([t]))
  })
  let t6202 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("INVERSE_XY"), @sets.thm("IN")]))
  let t6203 = @meson.asm_meson_tac(@list.List([]))
  let t6204 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN")]))
  let t6192 = @term_syntax.parse_term("UNIONS((U : ((_) -> Bool) -> Bool), (x : _))")
  let t6190 = @term_syntax.parse_term("INV((f : (_) -> _), UNIONS((U : ((_) -> Bool) -> Bool)), UNIONS((V : ((_) -> Bool) -> Bool)), (t : _)) == (x : _)")
  let t6205 = @meson.asm_meson_tac(@list.List([]))
  let t6206 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6207 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t6187 = @term_syntax.parse_term("(x : _)")
  let t6208 = @tactics_ext2.and_(5L)
  let t6209 = @tactics_ext2.and_(4L)
  let t6210 = @simp.asm_rewrite_tac(@list.List([]))
  let t6211 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("BIJ"), @sets.thm("INJ")])))
  let t6212 = @tactics_ext2.cho(4L)
  let t6213 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("INVERSE_DEF"), @sets.thm("IN"), @sets.thm("BIJ")]))
  let t6214 = @simp.asm_rewrite_tac(@list.List([]))
  let t6180 = @term_syntax.parse_term("INV((f : (_) -> _), UNIONS((U : ((_) -> Bool) -> Bool)), UNIONS((V : ((_) -> Bool) -> Bool)), (t : _))")
  let t6215 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IMAGE"), @sets.thm("IN")]))
  let t6216 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : B)"))
  let t6217 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t6175 = @term_syntax.parse_term("{(x : _) | UNIONS((V : ((_) -> Bool) -> Bool), x) && (A : (_) -> Bool)(INV((f : (_) -> _), UNIONS((U : ((_) -> Bool) -> Bool)), UNIONS(V), x))} == IMAGE(f, A)")
  let t6218 = @tactics_ext2.rewr(2L)
  let t6173 = @term_syntax.parse_term("(A : _)")
  let t6219 = @simp.rewrite_tac(@list.List([thm_store.get("continuous"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("preimage")]))
  let t6220 = @simp.asm_rewrite_tac(@list.List([]))
  let t6221 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("homeomorphism")])), @tactics_ext.disch_all_tac, t6220, @tactics_ext.disch_all_tac, (x6168 : @tactics.Goal) => @tactics_ext2.und(2L, x6168), t6219, @tactics_ext.disch_all_tac, (x6174 : @tactics.Goal) => @tactics_ext2.type_then(t6173, fn(x6172 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6169 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(2L, x6169))((fn(x6170 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6171 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6170, x6171)
      }
    })(x6172))
  }, x6174), t6218, (x6176 : @tactics.Goal) => @tactics_ext2.type_then(t6175, @tactics_ext.subgoal_tac, x6176), t6217, t6216, t6215, @tactics.eq_tac, @tactics_ext.disch_all_tac, (x6181 : @tactics.Goal) => @tactics_ext2.type_then(t6180, (x6177 : @kernel.Term) => @tactics.exists_tac(x6177), x6181), t6214, t6213, @tactics_ext.disch_all_tac, t6212, @tactics_ext2.subconj_tac, t6211, fn(x6182 : @tactics.Goal) -> @tactics.Goalstate raise {
    @tactics_ext2.in_out_tac(x6182.0, x6182.1)
  }, t6210, t6209, t6208, (x6188 : @tactics.Goal) => @tactics_ext2.type_then(t6187, fn(x6186 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6183 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x6183))((fn(x6184 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6185 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6184, x6185)
      }
    })(x6186))
  }, x6188), (x6189 : @tactics.Goal) => @tactics_ext2.und(6L, x6189), t6207, t6206, t6205, @tactics.disch_tac, (x6191 : @tactics.Goal) => @tactics_ext2.type_then(t6190, @tactics_ext.subgoal_tac, x6191), (x6193 : @tactics.Goal) => @tactics_ext2.type_then(t6192, @tactics_ext.subgoal_tac, x6193), t6204, t6203, t6202, t6201, t6200, t6199, t6198])
  thm_store.set("bicont_homeomorphism", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ U : ((A) -> Bool) -> Bool, ∀ V : ((B) -> Bool) -> Bool, BIJ(f, UNIONS(U), UNIONS(V)) && euclid_continuous(f, U, V) && euclid_continuous(INV(f, UNIONS(U), UNIONS(V)), V, U) → euclid_homeomorphism(f, U, V)"), t6221))
}

///|
/// open_and_closed
fn step_240() -> Unit raise {
  let t6244 = @meson.asm_meson_tac(@list.List([]))
  let t6245 = @meson.asm_meson_tac(@list.List([thm_store.get("DIFF_SURJ"), @misc_defs_and_lemmas.thm("sub_union"), @misc_defs_and_lemmas.thm("DIFF_DIFF2")]))
  let t6242 = @term_syntax.parse_term("DIFF(UNIONS((V : ((_) -> Bool) -> Bool)), IMAGE((f : (_) -> _), DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), (A : (_) -> Bool)))) == IMAGE(f, A)")
  let t6246 = @tactics_ext2.rewr(3L)
  let t6247 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET_DIFF")]))
  let t6248 = @simp.asm_simp_tac(@list.List([@misc_defs_and_lemmas.thm("sub_union"), @misc_defs_and_lemmas.thm("DIFF_DIFF2")]))
  let t6240 = @term_syntax.parse_term("SUBSET(DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), (A : (_) -> Bool)), UNIONS(U)) && U(DIFF(UNIONS(U), DIFF(UNIONS(U), A)))")
  let t6238 = @term_syntax.parse_term("DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), (A : (_) -> Bool))")
  let t6249 = @simp.rewrite_tac(@list.List([thm_store.get("open_DEF")]))
  let t6250 = @meson.asm_meson_tac(@list.List([]))
  let t6251 = @meson.asm_meson_tac(@list.List([thm_store.get("DIFF_SURJ")]))
  let t6232 = @term_syntax.parse_term("IMAGE((f : (_) -> _), DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), (B : (_) -> Bool))) == DIFF(UNIONS((V : ((_) -> Bool) -> Bool)), IMAGE(f, B))")
  let t6252 = @tactics_ext2.rewr(3L)
  let t6230 = @term_syntax.parse_term("DIFF(UNIONS((U : ((_) -> Bool) -> Bool)), (B : (_) -> Bool))")
  let t6253 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([thm_store.get("open_DEF")])))
  let t6254 = @simp.rewrite_tac(@list.List([thm_store.get("open_DEF")]))
  let t6255 = @meson.asm_meson_tac(@list.List([]))
  let t6224 = @term_syntax.parse_term("(y : B)")
  let t6256 = @simp.rewrite_tac(@list.List([@sets.thm("BIJ"), @sets.thm("IN"), @sets.thm("INJ"), @sets.thm("SUBSET"), @sets.thm("IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6257 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("closed")])), @tactics.eq_tac, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, @tactics_ext2.subconj_tac, (x6222 : @tactics.Goal) => @tactics_ext2.und(4L, x6222), (x6223 : @tactics.Goal) => @tactics_ext2.und(2L, x6223), t6256, @tactics_ext.disch_all_tac, @tactics_ext2.name_conflict_tac, (x6225 : @tactics.Goal) => @tactics_ext2.type_then(t6224, @tactics.x_gen_tac, x6225), t6255, @tactics_ext.disch_all_tac, t6254, t6253, (x6231 : @tactics.Goal) => @tactics_ext2.type_then(t6230, fn(x6229 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6226 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x6226))((fn(x6227 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6228 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6227, x6228)
      }
    })(x6229))
  }, x6231), t6252, (x6233 : @tactics.Goal) => @tactics_ext2.type_then(t6232, @tactics_ext.subgoal_tac, x6233), t6251, t6250, t6249, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, (x6239 : @tactics.Goal) => @tactics_ext2.type_then(t6238, fn(x6237 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6234 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x6234))((fn(x6235 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6236 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6235, x6236)
      }
    })(x6237))
  }, x6239), (x6241 : @tactics.Goal) => @tactics_ext2.type_then(t6240, @tactics_ext.subgoal_tac, x6241), t6248, t6247, @tactics.disch_tac, t6246, (x6243 : @tactics.Goal) => @tactics_ext2.type_then(t6242, @tactics_ext.subgoal_tac, x6243), t6245, t6244])
  thm_store.set("open_and_closed", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ U : ((A) -> Bool) -> Bool, ∀ V : ((B) -> Bool) -> Bool, euclid_topology_(U) && euclid_topology_(V) && BIJ(f, UNIONS(U), UNIONS(V)) → (∀ A : (A) -> Bool, U(A) → V(IMAGE(f, A))) == (∀ B : (A) -> Bool, euclid_closed_(U, B) → euclid_closed_(V, IMAGE(f, B)))"), t6257))
}

///|
/// hausdorff_homeomorphsim
fn step_241() -> Unit raise {
  let t6269 = @meson.asm_meson_tac(@list.List([]))
  let t6270 = @tactics_ext2.use_(9L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t6271 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t6272 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t6273 = @tactics_ext2.and_(10L)
  let t6274 = @tactics_ext2.and_(0L)
  let t6275 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("BIJ"), @sets.thm("INJ"), @sets.thm("IN")])))
  let t6276 = @tactics_ext2.and_(8L)
  let t6277 = @simp.asm_rewrite_tac(@list.List([]))
  let t6267 = @term_syntax.parse_term("(U : _)")
  let t6278 = @tactics_ext2.imatch_mp_tac(thm_store.get("image_compact"))
  let t6279 = @simp.asm_rewrite_tac(@list.List([]))
  let t6280 = @tactics_ext2.imatch_mp_tac(thm_store.get("compact_closed"))
  let t6281 = @tactics_ext2.rewr(7L)
  let t6282 = @tactics_ext2.with_(6L, @simp.rewrite_rule(@list.List([thm_store.get("closed")])))
  let t6283 = @tactics_ext2.rewr(7L)
  let t6258 = @term_syntax.parse_term("(B : _)")
  let t6259 = @term_syntax.parse_term("UNIONS((U : ((_) -> Bool) -> Bool))")
  let t6262 = @list.List([@term_syntax.parse_term("(U : _)"), t6259, t6258])
  let t6284 = @simp.asm_simp_tac(@list.List([thm_store.get("open_and_closed")]))
  let t6285 = @list.List([@tactics_ext.disch_all_tac, @simp.asm_rewrite_tac(@list.List([thm_store.get("homeomorphism")])), t6284, @tactics_ext.disch_all_tac, (x6263 : @tactics.Goal) => @tactics_ext2.typel_then(t6262, fn(x6260 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t = x6260
    @tactics.assume_tac(@bool.specl(t, thm_store.get("closed_compact")))
  }, x6263), t6283, t6282, t6281, t6280, t6279, t6278, (x6268 : @tactics.Goal) => @tactics_ext2.type_then(t6267, (x6264 : @kernel.Term) => @tactics.exists_tac(x6264), x6268), t6277, t6276, t6275, t6274, t6273, t6272, t6271, t6270, t6269])
  thm_store.set("hausdorff_homeomorphsim", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ U : ((A) -> Bool) -> Bool, ∀ V : ((B) -> Bool) -> Bool, BIJ(f, UNIONS(U), UNIONS(V)) && euclid_continuous(f, U, V) && euclid_compact(U, UNIONS(U)) && euclid_hausdorff(V) && euclid_topology_(U) && euclid_topology_(V) → euclid_homeomorphism(f, U, V)"), t6285))
}

///|
/// d_real
fn step_242() -> Unit raise {
  thm_store.set("d_real", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(d_real : (Real, Real) -> Real)((x : Real), (y : Real)) == abs(x - y)")))
}

///|
/// metric_real
fn step_243() -> Unit raise {
  let t6286 = @list.List([@simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("metric_space"), @sets.thm("UNIV"), thm_store.get("d_real")])), @calc_rat.real_arith_tac])
  thm_store.set("metric_real", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("euclid_metric_space((UNIV, euclid_d_real))"), t6286))
}

///|
/// continuous_euclid1
fn step_244() -> Unit raise {
  let t6303 = @meson.asm_meson_tac(@list.List([thm_store.get("proj_contraction")]))
  let t6304 = @tactics_ext2.imatch_mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (b : Real) → b < (e : Real) → a < e")))
  let t6305 = @simp.asm_rewrite_tac(@list.List([]))
  let t6300 = @term_syntax.parse_term("(epsilon : _)")
  let t6306 = @simp.rewrite_tac(@list.List([thm_store.get("d_real"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("coord")]))
  let t6307 = @tactics_ext2.right_tac("delta")
  let t6308 = @simp.rewrite_tac(@list.List([thm_store.get("metric_continuous"), thm_store.get("metric_continuous_pt")]))
  let t6309 = @simp.asm_rewrite_tac(@list.List([]))
  let t6310 = @tactics_ext2.use_(0L, (x6296 : @kernel.Thm) => @tactics_ext2.imatch_mp(thm_store.get("metric_continuous_continuous"), x6296))
  let t6289 = @term_syntax.parse_term("(n : _)")
  let t6294 = @list.List([@term_syntax.parse_term("(i : _)"), t6289])
  let t6311 = @simp.rewrite_tac(@list.List([thm_store.get("metric_euclid"), thm_store.get("metric_real"), @equal.gsym(@sets.thm("UNIV"))]))
  let t6312 = @simp.rewrite_tac(@list.List([@sets.thm("UNIV"), @sets.thm("SUBSET"), @sets.thm("IN")]))
  let t6287 = @term_syntax.parse_term("∀ i : Num, ∀ n : Num, SUBSET(IMAGE(euclid_coord(i), euclid_euclid(n)), UNIV) && euclid_metric_space((euclid_euclid(n), euclid_d_euclid)) && euclid_metric_space((UNIV, euclid_d_real))")
  thm_store.set("continuous_euclid1", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ i : Num, ∀ n : Num, euclid_continuous(euclid_coord(i), euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid)), euclid_top_of_metric((UNIV, euclid_d_real)))"), @list.List([(x6288 : @tactics.Goal) => @tactics_ext2.type_then(t6287, @tactics_ext.subgoal_tac, x6288), @tactics_ext.rep_gen_tac, t6312, t6311, @tactics.disch_tac, @tactics_ext.disch_all_tac, (x6295 : @tactics.Goal) => @tactics_ext2.typel_then(t6294, fn(x6293 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6290 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x6290))((fn(x6291 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6292 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x6291, x6292)
      }
    })(x6293))
  }, x6295), t6310, t6309, t6308, @tactics_ext.disch_all_tac, t6307, @tactics_ext.disch_all_tac, t6306, (x6301 : @tactics.Goal) => @tactics_ext2.type_then(t6300, (x6297 : @kernel.Term) => @tactics.exists_tac(x6297), x6301), t6305, @tactics.gen_tac, @tactics_ext.disch_all_tac, (x6302 : @tactics.Goal) => @tactics_ext2.und(4L, x6302), t6304, t6303])))
}

///|
/// interval_closed_ball
fn step_245() -> Unit raise {
  let t6337 = @tactics.disch_then(fn(x6335 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x6335
    @simp.rewrite_tac(@list.List([t_1]))
  })
  let t6338 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + (b : Real)) * (C : Real) + (b - a) * C == b * (real_of_num(2) * C)"))]))
  let t6339 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t6333 = @term_syntax.parse_term("((a : Real) + (b : Real)) / real_of_num(2) + (b - a) / real_of_num(2) == b")
  let t6340 = @tactics.disch_then(fn(x6331 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x6331
    @simp.rewrite_tac(@list.List([t]))
  })
  let t6341 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((a : Real) + (b : Real)) * (C : Real) - (b - a) * C == a * (real_of_num(2) * C)"))]))
  let t6342 = @simp.rewrite_tac(@list.List([@realax.thm("real_div")]))
  let t6329 = @term_syntax.parse_term("((a : Real) + (b : Real)) / real_of_num(2) - (b - a) / real_of_num(2) == a")
  let t6343 = @simp.once_rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("((x : Real) <= (u : Real) + (v : Real)) == (x - v <= u) && (x - u <= v) == (x <= v + u)"))]))
  let t6344 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (d : Bool) && (b : Bool) == (C : Bool) → (a && b) == (C && d)")))
  let t6345 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("INTERVAL_ABS"))]))
  let t6346 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("dirac_delta"), @misc_defs_and_lemmas.thm("euclid_scale")]))
  let t6327 = @term_syntax.parse_term("(t : _) == (x : (Num) -> _)(0)")
  let t6347 = @analysis.expand_tac("z")
  let t6348 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid1_abs")]))
  let t6349 = @simp.asm_rewrite_tac(@list.List([]))
  let t6350 = @meson.meson_tac(@list.List([thm_store.get("euclid_dirac")]))
  let t6351 = @analysis.expand_tac("z")
  let t6325 = @term_syntax.parse_term("euclid_euclid(1, (z : (Num) -> Real))")
  let t6323 = @term_syntax.parse_term("(z : (Num) -> Real) == euclid_euclid_scale(((a : Real) + (b : Real)) / real_of_num(2), dirac_delta(0))")
  let t6352 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("((a : Bool) → (b : Bool) == ((d : Bool) && (c : Bool))) → (a && b) == (d && a && c)")))
  let t6353 = @simp.rewrite_tac(@list.List([thm_store.get("closed_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6354 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t6321 = @term_syntax.parse_term("((b : Real) - (a : Real)) / real_of_num(2)")
  let t6316 = @term_syntax.parse_term("euclid_euclid_scale(((a : Real) + (b : Real)) / real_of_num(2), dirac_delta(0))")
  thm_store.set("interval_closed_ball", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, ∃ x : (Num) -> Real, ∃ r : Real, a <= b → {(x : (Num) -> Real) | euclid_euclid(1, x) && a <= x(0) && x(0) <= b} == euclid_closed_ball((euclid_euclid(1), euclid_d_euclid), x, r)"), @list.List([@tactics_ext.disch_all_tac, (x6317 : @tactics.Goal) => @tactics_ext2.type_then(t6316, (x6313 : @kernel.Term) => @tactics.exists_tac(x6313), x6317), (x6322 : @tactics.Goal) => @tactics_ext2.type_then(t6321, (x6318 : @kernel.Term) => @tactics.exists_tac(x6318), x6322), @tactics_ext.disch_all_tac, t6354, t6353, @tactics_ext.disch_all_tac, t6352, @tactics_ext.disch_all_tac, (x6324 : @tactics.Goal) => @tactics_ext2.type_then(t6323, @simp.abbrev_tac, x6324), (x6326 : @tactics.Goal) => @tactics_ext2.type_then(t6325, @tactics_ext.subgoal_tac, x6326), t6351, t6350, @tactics.disch_tac, t6349, t6348, t6347, (x6328 : @tactics.Goal) => @tactics_ext2.type_then(t6327, @simp.abbrev_tac, x6328), t6346, @tactics_ext2.reduce_tac, t6345, t6344, t6343, @tactics.conj_tac, (x6330 : @tactics.Goal) => @tactics_ext2.type_then(t6329, @tactics_ext.subgoal_tac, x6330), t6342, t6341, @tactics_ext2.reduce_tac, t6340, (x6334 : @tactics.Goal) => @tactics_ext2.type_then(t6333, @tactics_ext.subgoal_tac, x6334), t6339, t6338, @tactics_ext2.reduce_tac, t6337])))
}

///|
/// interval_euclid1_closed
fn step_246() -> Unit raise {
  let t6369 = @simp.rewrite_tac(@list.List([thm_store.get("metric_euclid")]))
  let t6370 = @tactics_ext2.imatch_mp_tac(thm_store.get("top_of_metric_top"))
  let t6371 = @tactics_ext2.imatch_mp_tac(thm_store.get("empty_closed"))
  let t6372 = @tactics.disch_then(fn(x6367 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x6367
    @simp.rewrite_tac(@list.List([t]))
  })
  let t6373 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("!((b : Bool) && (C : Bool)) → !((a : Bool) && b && C)")))
  let t6374 = @tactics_ext2.kill(1L)
  let t6364 = @term_syntax.parse_term("(t : _) == (x : (Num) -> _)(0)")
  let t6375 = @simp.rewrite_tac(@list.List([thm_store.get("EQ_EMPTY"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6362 = @term_syntax.parse_term("{(x : (Num) -> Real) | euclid_euclid(1, x) && (a : Real) <= x(0) && x(0) <= (b : Real)} == {}")
  let t6376 = @simp.rewrite_tac(@list.List([thm_store.get("metric_euclid")]))
  let t6377 = @tactics_ext2.imatch_mp_tac(thm_store.get("closed_ball_closed"))
  let t6378 = @simp.asm_rewrite_tac(@list.List([]))
  let t6379 = @tactics_ext2.rewr(1L)
  let t6380 = @tactics_ext2.cho(1L)
  let t6381 = @tactics_ext2.cho(1L)
  let t6355 = @term_syntax.parse_term("(b : _)")
  let t6360 = @list.List([@term_syntax.parse_term("(a : _)"), t6355])
  let t6382 = @tactics.assume_tac(thm_store.get("interval_closed_ball"))
  let t6383 = @list.List([@tactics_ext.disch_all_tac, @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) <= (b : Real)")), t6382, (x6361 : @tactics.Goal) => @tactics_ext2.typel_then(t6360, fn(x6359 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6356 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x6356))((fn(x6357 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6358 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x6357, x6358)
      }
    })(x6359))
  }, x6361), t6381, t6380, t6379, t6378, t6377, t6376, (x6363 : @tactics.Goal) => @tactics_ext2.type_then(t6362, @tactics_ext.subgoal_tac, x6363), t6375, @tactics.gen_tac, (x6365 : @tactics.Goal) => @tactics_ext2.type_then(t6364, @simp.abbrev_tac, x6365), t6374, t6373, (x6366 : @tactics.Goal) => @tactics_ext2.und(0L, x6366), @calc_rat.real_arith_tac, t6372, t6371, t6370, t6369])
  thm_store.set("interval_euclid1_closed", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, euclid_closed_(euclid_top_of_metric((euclid_euclid(1), euclid_d_euclid)), {(x : (Num) -> Real) | euclid_euclid(1, x) && a <= x(0) && x(0) <= b})"), t6383))
}

///|
/// interval_euclid1_bounded
fn step_247() -> Unit raise {
  let t6419 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY_SUBSET")]))
  let t6420 = @tactics.disch_then(fn(x6417 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x6417
    @simp.rewrite_tac(@list.List([t]))
  })
  let t6421 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("!((b : Bool) && (C : Bool)) → !((a : Bool) && b && C)")))
  let t6422 = @tactics_ext2.kill(2L)
  let t6414 = @term_syntax.parse_term("(t : _) == (x : (Num) -> _)(0)")
  let t6423 = @simp.rewrite_tac(@list.List([thm_store.get("EQ_EMPTY"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6412 = @term_syntax.parse_term("{(x : (Num) -> Real) | euclid_euclid(1, x) && (a : Real) <= x(0) && x(0) <= (b : Real)} == {}")
  let t6424 = @simp.asm_rewrite_tac(@list.List([]))
  let t6407 = @term_syntax.parse_term("real_of_num(0) <= (r : Real)")
  let t6405 = @term_syntax.parse_term("(s : _) == (x' : (Num) -> _)(0)")
  let t6403 = @term_syntax.parse_term("(t : _) == (x : (Num) -> _)(0)")
  let t6425 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid1_abs")]))
  let t6426 = @simp.asm_rewrite_tac(@list.List([]))
  let t6427 = @simp.rewrite_tac(@list.List([thm_store.get("closed_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6428 = @simp.asm_rewrite_tac(@list.List([]))
  let t6429 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6399 = @term_syntax.parse_term("(r : Real) + real_of_num(1)")
  let t6394 = @term_syntax.parse_term("(x : _)")
  let t6430 = @simp.asm_rewrite_tac(@list.List([]))
  let t6431 = @tactics_ext2.rewr(0L)
  let t6432 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) <= (b : Real)"))
  let t6433 = @tactics_ext2.cho(0L)
  let t6434 = @tactics_ext2.cho(0L)
  let t6384 = @term_syntax.parse_term("(b : _)")
  let t6389 = @list.List([@term_syntax.parse_term("(a : _)"), t6384])
  let t6435 = @tactics.assume_tac(thm_store.get("interval_closed_ball"))
  let t6436 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("metric_bounded")])), t6435, (x6390 : @tactics.Goal) => @tactics_ext2.typel_then(t6389, fn(x6388 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6385 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x6385))((fn(x6386 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6387 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x6386, x6387)
      }
    })(x6388))
  }, x6390), t6434, t6433, t6432, t6431, t6430, (x6395 : @tactics.Goal) => @tactics_ext2.type_then(t6394, (x6391 : @kernel.Term) => @tactics.exists_tac(x6391), x6395), (x6400 : @tactics.Goal) => @tactics_ext2.type_then(t6399, (x6396 : @kernel.Term) => @tactics.exists_tac(x6396), x6400), t6429, @tactics_ext.disch_all_tac, t6428, (x6401 : @tactics.Goal) => @tactics_ext2.und(2L, x6401), t6427, @tactics_ext.disch_all_tac, t6426, (x6402 : @tactics.Goal) => @tactics_ext2.und(4L, x6402), t6425, (x6404 : @tactics.Goal) => @tactics_ext2.type_then(t6403, @simp.abbrev_tac, x6404), (x6406 : @tactics.Goal) => @tactics_ext2.type_then(t6405, @simp.abbrev_tac, x6406), @tactics_ext.disch_all_tac, (x6408 : @tactics.Goal) => @tactics_ext2.type_then(t6407, @tactics_ext.subgoal_tac, x6408), (x6409 : @tactics.Goal) => @tactics_ext2.und(6L, x6409), @calc_rat.real_arith_tac, @tactics_ext.disch_all_tac, @tactics_ext2.reduce_tac, t6424, (x6410 : @tactics.Goal) => @tactics_ext2.und(6L, x6410), (x6411 : @tactics.Goal) => @tactics_ext2.und(7L, x6411), @calc_rat.real_arith_tac, (x6413 : @tactics.Goal) => @tactics_ext2.type_then(t6412, @tactics_ext.subgoal_tac, x6413), t6423, @tactics.gen_tac, (x6415 : @tactics.Goal) => @tactics_ext2.type_then(t6414, @simp.abbrev_tac, x6415), t6422, t6421, (x6416 : @tactics.Goal) => @tactics_ext2.und(1L, x6416), @calc_rat.real_arith_tac, t6420, t6419])
  thm_store.set("interval_euclid1_bounded", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, euclid_metric_bounded(({(x : (Num) -> Real) | euclid_euclid(1, x) && a <= x(0) && x(0) <= b}, euclid_d_euclid))"), t6436))
}

///|
/// interval_euclid1_compact
fn step_248() -> Unit raise {
  let t6439 = @tactics.match_accept_tac(thm_store.get("interval_euclid1_bounded"))
  let t6440 = @tactics.match_accept_tac(thm_store.get("interval_euclid1_closed"))
  let t6441 = @simp.asm_simp_tac(@list.List([thm_store.get("compact_euclid")]))
  let t6442 = @meson.meson_tac(@list.List([]))
  let t6443 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6437 = @term_syntax.parse_term("SUBSET({(x : (Num) -> Real) | euclid_euclid(1, x) && (a : Real) <= x(0) && x(0) <= (b : Real)}, euclid_euclid(1))")
  thm_store.set("interval_euclid1_compact", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, euclid_compact(euclid_top_of_metric((euclid_euclid(1), euclid_d_euclid)), {(x : (Num) -> Real) | euclid_euclid(1, x) && a <= x(0) && x(0) <= b})"), @list.List([@tactics_ext.disch_all_tac, (x6438 : @tactics.Goal) => @tactics_ext2.type_then(t6437, @tactics_ext.subgoal_tac, x6438), t6443, t6442, @tactics.disch_tac, t6441, @tactics.conj_tac, t6440, t6439])))
}

///|
/// interval_image
fn step_249() -> Unit raise {
  let t6449 = @simp.asm_rewrite_tac(@list.List([]))
  let t6450 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("coord")])))
  let t6451 = @tactics_ext2.cho(0L)
  let t6452 = @simp.asm_rewrite_tac(@list.List([]))
  let t6453 = @simp.rewrite_tac(@list.List([thm_store.get("coord_dirac"), thm_store.get("euclid_dirac"), thm_store.get("dirac_0")]))
  let t6447 = @term_syntax.parse_term("euclid_euclid_scale((x : Real), dirac_delta(0))")
  let t6454 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IMAGE")]))
  let t6455 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT")), t6454, @tactics.gen_tac, @tactics.eq_tac, @tactics_ext.disch_all_tac, (x6448 : @tactics.Goal) => @tactics_ext2.type_then(t6447, (x6444 : @kernel.Term) => @tactics.exists_tac(x6444), x6448), t6453, t6452, @tactics_ext.disch_all_tac, t6451, t6450, t6449])
  thm_store.set("interval_image", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, {(x : Real) | a <= x && x <= b} == IMAGE(euclid_coord(0), {(x : (Num) -> Real) | euclid_euclid(1, x) && a <= x(0) && x(0) <= b})"), t6455))
}

///|
/// interval_compact
fn step_250() -> Unit raise {
  let t6461 = @simp.rewrite_tac(@list.List([@sets.thm("UNIV"), @sets.thm("SUBSET"), @sets.thm("IN")]))
  let t6462 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions")), thm_store.get("metric_real")]))
  let t6463 = @simp.rewrite_tac(@list.List([thm_store.get("continuous_euclid1"), thm_store.get("interval_euclid1_compact")]))
  let t6459 = @term_syntax.parse_term("euclid_top_of_metric((euclid_euclid(1), euclid_d_euclid))")
  let t6464 = @tactics_ext2.imatch_mp_tac(thm_store.get("image_compact"))
  let t6465 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("interval_image")])), t6464, (x6460 : @tactics.Goal) => @tactics_ext2.type_then(t6459, (x6456 : @kernel.Term) => @tactics.exists_tac(x6456), x6460), t6463, t6462, t6461])
  thm_store.set("interval_compact", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, euclid_compact(euclid_top_of_metric((UNIV, euclid_d_real)), {(x : Real) | a <= x && x <= b})"), t6465))
}

///|
/// half_open
fn step_251() -> Unit raise {
  let t6480 = @simp.rewrite_tac(@list.List([thm_store.get("metric_real")]))
  let t6481 = @tactics_ext2.imatch_mp_tac(thm_store.get("open_ball_open"))
  let t6482 = @simp.rewrite_tac(@list.List([thm_store.get("metric_real"), @sets.thm("UNIV")]))
  let t6483 = @tactics_ext2.imatch_mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(thm_store.get("open_ball_nonempty")))
  let t6484 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), thm_store.get("d_real"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("UNIV"), @sets.thm("SUBSET")]))
  let t6485 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6476 = @term_syntax.parse_term("euclid_open_ball((UNIV, euclid_d_real), (x : Real), (a : Real) - x)")
  let t6486 = @simp.asm_rewrite_tac(@list.List([]))
  let t6487 = @tactics_ext2.use_(0L, @simp.simp_rule(@list.List([thm_store.get("top_of_metric_top"), thm_store.get("metric_real")])))
  let t6466 = @term_syntax.parse_term("{(x : Real) | x < (a : Real)}")
  let t6471 = @list.List([@term_syntax.parse_term("euclid_top_of_metric((UNIV, euclid_d_real))"), t6466])
  let t6488 = @list.List([@tactics.gen_tac, @tactics.assume_tac(thm_store.get("open_nbd")), (x6472 : @tactics.Goal) => @tactics_ext2.typel_then(t6471, fn(x6470 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6467 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x6467))((fn(x6468 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6469 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x6468, x6469)
      }
    })(x6470))
  }, x6472), t6487, t6486, @tactics.gen_tac, (x6477 : @tactics.Goal) => @tactics_ext2.type_then(t6476, (x6473 : @kernel.Term) => @tactics.exists_tac(x6473), x6477), t6485, @tactics_ext.disch_all_tac, @tactics.conj_tac, t6484, @tactics.gen_tac, (x6478 : @tactics.Goal) => @tactics_ext2.und(1L, x6478), @calc_rat.real_arith_tac, @tactics.conj_tac, t6483, t6482, (x6479 : @tactics.Goal) => @tactics_ext2.und(1L, x6479), @calc_rat.real_arith_tac, t6481, t6480])
  thm_store.set("half_open", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, euclid_top_of_metric((UNIV, euclid_d_real), {(x : Real) | x < a})"), t6488))
}

///|
/// half_open_above
fn step_252() -> Unit raise {
  let t6503 = @simp.rewrite_tac(@list.List([thm_store.get("metric_real")]))
  let t6504 = @tactics_ext2.imatch_mp_tac(thm_store.get("open_ball_open"))
  let t6505 = @simp.rewrite_tac(@list.List([thm_store.get("metric_real"), @sets.thm("UNIV")]))
  let t6506 = @tactics_ext2.imatch_mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(thm_store.get("open_ball_nonempty")))
  let t6507 = @simp.rewrite_tac(@list.List([thm_store.get("open_ball"), thm_store.get("d_real"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("UNIV"), @sets.thm("SUBSET")]))
  let t6508 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6499 = @term_syntax.parse_term("euclid_open_ball((UNIV, euclid_d_real), (x : Real), x - (a : Real))")
  let t6509 = @simp.asm_rewrite_tac(@list.List([]))
  let t6510 = @tactics_ext2.use_(0L, @simp.simp_rule(@list.List([thm_store.get("top_of_metric_top"), thm_store.get("metric_real")])))
  let t6489 = @term_syntax.parse_term("{(x : Real) | (a : Real) < x}")
  let t6494 = @list.List([@term_syntax.parse_term("euclid_top_of_metric((UNIV, euclid_d_real))"), t6489])
  let t6511 = @list.List([@tactics.gen_tac, @tactics.assume_tac(thm_store.get("open_nbd")), (x6495 : @tactics.Goal) => @tactics_ext2.typel_then(t6494, fn(x6493 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6490 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x6490))((fn(x6491 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6492 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x6491, x6492)
      }
    })(x6493))
  }, x6495), t6510, t6509, @tactics.gen_tac, (x6500 : @tactics.Goal) => @tactics_ext2.type_then(t6499, (x6496 : @kernel.Term) => @tactics.exists_tac(x6496), x6500), t6508, @tactics_ext.disch_all_tac, @tactics.conj_tac, t6507, @tactics.gen_tac, (x6501 : @tactics.Goal) => @tactics_ext2.und(1L, x6501), @calc_rat.real_arith_tac, @tactics.conj_tac, t6506, t6505, (x6502 : @tactics.Goal) => @tactics_ext2.und(1L, x6502), @calc_rat.real_arith_tac, t6504, t6503])
  thm_store.set("half_open_above", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, euclid_top_of_metric((UNIV, euclid_d_real), {(x : Real) | a < x})"), t6511))
}

///|
/// joinf
fn step_253() -> Unit raise {
  thm_store.set("joinf", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(joinf : ((Real) -> A, (Real) -> A, Real, Real) -> A)((f : (Real) -> A), (g : (Real) -> A), (a : Real)) == ((x : Real) => if x < a { f(x) } else { g(x) })")))
}

///|
/// joinf_cont
fn step_254() -> Unit raise {
  let t6619 = @simp.asm_rewrite_tac(@list.List([]))
  let t6620 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([thm_store.get("half_open_above")])))
  let t6621 = @tactics_ext2.rewr(5L)
  let t6622 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t6623 = @tactics_ext2.rewr(1L)
  let t6624 = @tactics_ext2.and_(0L)
  let t6625 = @tactics_ext2.and_(0L)
  let t6626 = @tactics_ext2.right(0L, "V")
  let t6627 = @tactics_ext2.right(0L, "V")
  let t6612 = @term_syntax.parse_term("preimage(UNIONS(euclid_top_of_metric((UNIV, euclid_d_real))), (g : (Real) -> _), (v : (_) -> Bool))")
  let t6617 = @list.List([@term_syntax.parse_term("{(x : Real) | (a : Real) < x}"), t6612])
  let t6628 = @tactics_ext2.kill(6L)
  let t6629 = @tactics_ext2.kill(0L)
  let t6630 = @tactics_ext2.kill(4L)
  let t6631 = @tactics_ext2.kill(5L)
  let t6632 = @tactics_ext2.kill(7L)
  let t6633 = @analysis.expand_tac("B")
  let t6610 = @term_syntax.parse_term("(v : _)")
  let t6604 = @term_syntax.parse_term("(v : _)")
  let t6634 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([thm_store.get("topology")])))
  let t6635 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([thm_store.get("metric_real")])))
  let t6593 = @term_syntax.parse_term("euclid_d_real")
  let t6598 = @list.List([@term_syntax.parse_term("(UNIV : (Real) -> Bool)"), t6593])
  let t6636 = @tactics.assume_tac(thm_store.get("top_of_metric_top"))
  let t6637 = @simp.asm_rewrite_tac(@list.List([]))
  let t6638 = @tactics_ext2.use_(6L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (x'' : Real) → !(x'' < a)"))))
  let t6639 = @simp.rewrite_tac(@list.List([thm_store.get("joinf")]))
  let t6640 = @simp.asm_rewrite_tac(@list.List([]))
  let t6641 = @simp.asm_rewrite_tac(@list.List([]))
  let t6642 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@misc_defs_and_lemmas.thm("in_preimage"))]))
  let t6643 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6644 = @analysis.expand_tac("B")
  let t6645 = @simp.asm_rewrite_tac(@list.List([]))
  let t6646 = @tactics_ext2.use_(9L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (x'' : Real) → !(x'' < a)"))))
  let t6647 = @simp.asm_rewrite_tac(@list.List([]))
  let t6648 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@misc_defs_and_lemmas.thm("in_preimage"))])))
  let t6649 = @simp.asm_rewrite_tac(@list.List([]))
  let t6650 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6651 = @analysis.expand_tac("B")
  let t6652 = @simp.asm_rewrite_tac(@list.List([]))
  let t6653 = @tactics_ext2.left_tac("x")
  let t6654 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN"), thm_store.get("joinf")]))
  let t6588 = @term_syntax.parse_term("(B : _)")
  let t6583 = @term_syntax.parse_term("(B : (Real) -> Bool) == INTER({(x : Real) | (a : Real) < x}, preimage(UNIONS(euclid_top_of_metric((UNIV, euclid_d_real))), (g : (Real) -> _), (v : (_) -> Bool)))")
  let t6655 = @simp.asm_rewrite_tac(@list.List([]))
  let t6656 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([thm_store.get("half_open")])))
  let t6657 = @tactics_ext2.rewr(5L)
  let t6658 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t6659 = @tactics_ext2.rewr(0L)
  let t6660 = @tactics_ext2.and_(1L)
  let t6661 = @tactics_ext2.and_(1L)
  let t6662 = @tactics_ext2.right(1L, "V")
  let t6663 = @tactics_ext2.right(1L, "V")
  let t6576 = @term_syntax.parse_term("preimage(UNIONS(euclid_top_of_metric((UNIV, euclid_d_real))), (f : (Real) -> _), (v : (_) -> Bool))")
  let t6581 = @list.List([@term_syntax.parse_term("{(x : Real) | x < (a : Real)}"), t6576])
  let t6664 = @tactics_ext2.kill(6L)
  let t6665 = @tactics_ext2.kill(1L)
  let t6666 = @tactics_ext2.kill(4L)
  let t6667 = @tactics_ext2.kill(5L)
  let t6668 = @tactics_ext2.kill(7L)
  let t6669 = @analysis.expand_tac("B")
  let t6574 = @term_syntax.parse_term("(v : _)")
  let t6568 = @term_syntax.parse_term("(v : _)")
  let t6670 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([thm_store.get("topology")])))
  let t6671 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([thm_store.get("metric_real")])))
  let t6557 = @term_syntax.parse_term("euclid_d_real")
  let t6562 = @list.List([@term_syntax.parse_term("(UNIV : (Real) -> Bool)"), t6557])
  let t6672 = @tactics.assume_tac(thm_store.get("top_of_metric_top"))
  let t6673 = @simp.asm_rewrite_tac(@list.List([]))
  let t6674 = @simp.rewrite_tac(@list.List([thm_store.get("joinf")]))
  let t6675 = @simp.asm_rewrite_tac(@list.List([]))
  let t6676 = @simp.asm_rewrite_tac(@list.List([]))
  let t6677 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@misc_defs_and_lemmas.thm("in_preimage"))]))
  let t6678 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6679 = @analysis.expand_tac("B")
  let t6680 = @simp.asm_rewrite_tac(@list.List([]))
  let t6681 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@misc_defs_and_lemmas.thm("in_preimage"))])))
  let t6682 = @simp.asm_rewrite_tac(@list.List([]))
  let t6683 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6684 = @analysis.expand_tac("B")
  let t6685 = @simp.asm_rewrite_tac(@list.List([]))
  let t6686 = @tactics_ext2.left_tac("x")
  let t6687 = @simp.asm_rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN"), thm_store.get("joinf")]))
  let t6552 = @term_syntax.parse_term("(B : _)")
  let t6547 = @term_syntax.parse_term("(B : (Real) -> Bool) == INTER({(x : Real) | x < (a : Real)}, preimage(UNIONS(euclid_top_of_metric((UNIV, euclid_d_real))), (f : (Real) -> _), (v : (_) -> Bool)))")
  let t6688 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t6545 = @term_syntax.parse_term("(v : _)")
  let t6539 = @term_syntax.parse_term("(v : _)")
  let t6689 = @tactics_ext2.kill(7L)
  let t6690 = @analysis.expand_tac("B")
  let t6691 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([thm_store.get("topology")])))
  let t6692 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([thm_store.get("metric_real")])))
  let t6528 = @term_syntax.parse_term("euclid_d_real")
  let t6533 = @list.List([@term_syntax.parse_term("(UNIV : (Real) -> Bool)"), t6528])
  let t6693 = @tactics.assume_tac(thm_store.get("top_of_metric_top"))
  let t6694 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((a : Real) < a)"))]))
  let t6695 = @simp.rewrite_tac(@list.List([thm_store.get("joinf")]))
  let t6696 = @simp.asm_rewrite_tac(@list.List([]))
  let t6697 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@misc_defs_and_lemmas.thm("in_preimage"))]))
  let t6698 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6699 = @analysis.expand_tac("B")
  let t6700 = @simp.asm_rewrite_tac(@list.List([]))
  let t6701 = @meson.meson_tac(@list.List([]))
  let t6702 = @meson.meson_tac(@list.List([]))
  let t6703 = @simp.rewrite_tac(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@misc_defs_and_lemmas.thm("in_preimage")), thm_store.get("joinf")]))
  let t6704 = @simp.rewrite_tac(@list.List([@sets.thm("INTER"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN")]))
  let t6705 = @analysis.expand_tac("B")
  let t6706 = @simp.asm_rewrite_tac(@list.List([]))
  let t6707 = @tactics_ext2.left_tac("x")
  let t6708 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @sets.thm("IN")]))
  let t6524 = @term_syntax.parse_term("(B : _)")
  let t6519 = @term_syntax.parse_term("(B : (Real) -> Bool) == INTER(preimage(UNIONS(euclid_top_of_metric((UNIV, euclid_d_real))), (f : (Real) -> _), (v : (_) -> Bool)), preimage(UNIONS(euclid_top_of_metric((UNIV, euclid_d_real))), (g : (Real) -> _), v))")
  let t6709 = @tactics.mp_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x : Real) == (a : Real) || x < a || a < x")))
  let t6710 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET_UNIV")]))
  let t6711 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions")), thm_store.get("metric_real")]))
  let t6712 = @tactics_ext2.right_tac("B")
  let t6713 = @simp.rewrite_tac(@list.List([thm_store.get("subset_preimage")]))
  let t6714 = @simp.asm_rewrite_tac(@list.List([]))
  let t6715 = @tactics_ext2.use_(4L, @simp.simp_rule(@list.List([thm_store.get("top_of_metric_top"), thm_store.get("metric_real")])))
  let t6512 = @term_syntax.parse_term("preimage(UNIONS(euclid_top_of_metric((UNIV, euclid_d_real))), euclid_joinf((f : (Real) -> _), (g : (Real) -> _), (a : Real)), (v : (_) -> Bool))")
  let t6517 = @list.List([@term_syntax.parse_term("euclid_top_of_metric((UNIV, euclid_d_real))"), t6512])
  let t6716 = @tactics.assume_tac(thm_store.get("open_nbd"))
  let t6717 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t6718 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("continuous")])), @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t6717, t6716, (x6518 : @tactics.Goal) => @tactics_ext2.typel_then(t6517, fn(x6516 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6513 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x6513))((fn(x6514 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6515 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x6514, x6515)
      }
    })(x6516))
  }, x6518), t6715, t6714, @tactics.gen_tac, t6713, t6712, @tactics.disch_tac, t6711, t6710, t6709, @tactics_ext2.rep_cases_tac, (x6520 : @tactics.Goal) => @tactics_ext2.type_then(t6519, @simp.abbrev_tac, x6520), (x6525 : @tactics.Goal) => @tactics_ext2.type_then(t6524, (x6521 : @kernel.Term) => @tactics.exists_tac(x6521), x6525), @tactics.conj_tac, t6708, @tactics.gen_tac, t6707, @tactics.gen_tac, @tactics_ext.disch_all_tac, t6706, (x6526 : @tactics.Goal) => @tactics_ext2.und(9L, x6526), t6705, t6704, t6703, @class.cond_cases_tac, t6702, t6701, @tactics.conj_tac, t6700, (x6527 : @tactics.Goal) => @tactics_ext2.und(5L, x6527), t6699, t6698, t6697, t6696, t6695, t6694, t6693, (x6534 : @tactics.Goal) => @tactics_ext2.typel_then(t6533, fn(x6532 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6529 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(8L, x6529))((fn(x6530 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6531 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x6530, x6531)
      }
    })(x6532))
  }, x6534), t6692, t6691, t6690, t6689, (x6540 : @tactics.Goal) => @tactics_ext2.type_then(t6539, fn(x6538 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6535 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x6535))((fn(x6536 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6537 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6536, x6537)
      }
    })(x6538))
  }, x6540), (x6546 : @tactics.Goal) => @tactics_ext2.type_then(t6545, fn(x6544 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6541 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x6541))((fn(x6542 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6543 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6542, x6543)
      }
    })(x6544))
  }, x6546), t6688, (x6548 : @tactics.Goal) => @tactics_ext2.type_then(t6547, @simp.abbrev_tac, x6548), (x6553 : @tactics.Goal) => @tactics_ext2.type_then(t6552, (x6549 : @kernel.Term) => @tactics.exists_tac(x6549), x6553), @tactics.conj_tac, t6687, @tactics.gen_tac, t6686, @tactics.gen_tac, @tactics_ext.disch_all_tac, t6685, (x6554 : @tactics.Goal) => @tactics_ext2.und(9L, x6554), t6684, t6683, @tactics_ext.disch_all_tac, t6682, t6681, t6680, @tactics.conj_tac, (x6555 : @tactics.Goal) => @tactics_ext2.und(5L, x6555), t6679, t6678, t6677, t6676, @tactics_ext.disch_all_tac, t6675, (x6556 : @tactics.Goal) => @tactics_ext2.und(8L, x6556), t6674, t6673, t6672, (x6563 : @tactics.Goal) => @tactics_ext2.typel_then(t6562, fn(x6561 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6558 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(8L, x6558))((fn(x6559 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6560 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x6559, x6560)
      }
    })(x6561))
  }, x6563), t6671, t6670, (x6569 : @tactics.Goal) => @tactics_ext2.type_then(t6568, fn(x6567 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6564 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x6564))((fn(x6565 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6566 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6565, x6566)
      }
    })(x6567))
  }, x6569), (x6575 : @tactics.Goal) => @tactics_ext2.type_then(t6574, fn(x6573 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6570 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x6570))((fn(x6571 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6572 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6571, x6572)
      }
    })(x6573))
  }, x6575), t6669, t6668, t6667, t6666, t6665, t6664, (x6582 : @tactics.Goal) => @tactics_ext2.typel_then(t6581, fn(x6580 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6577 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(8L, x6577))((fn(x6578 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6579 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x6578, x6579)
      }
    })(x6580))
  }, x6582), t6663, t6662, t6661, t6660, t6659, t6658, t6657, t6656, t6655, (x6584 : @tactics.Goal) => @tactics_ext2.type_then(t6583, @simp.abbrev_tac, x6584), (x6589 : @tactics.Goal) => @tactics_ext2.type_then(t6588, (x6585 : @kernel.Term) => @tactics.exists_tac(x6585), x6589), @tactics.conj_tac, t6654, @tactics.gen_tac, t6653, @tactics.gen_tac, @tactics_ext.disch_all_tac, t6652, (x6590 : @tactics.Goal) => @tactics_ext2.und(9L, x6590), t6651, t6650, @tactics_ext.disch_all_tac, t6649, t6648, t6647, t6646, t6645, @tactics.conj_tac, (x6591 : @tactics.Goal) => @tactics_ext2.und(5L, x6591), t6644, t6643, t6642, t6641, @tactics_ext.disch_all_tac, t6640, (x6592 : @tactics.Goal) => @tactics_ext2.und(8L, x6592), t6639, t6638, t6637, t6636, (x6599 : @tactics.Goal) => @tactics_ext2.typel_then(t6598, fn(x6597 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6594 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(8L, x6594))((fn(x6595 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6596 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x6595, x6596)
      }
    })(x6597))
  }, x6599), t6635, t6634, (x6605 : @tactics.Goal) => @tactics_ext2.type_then(t6604, fn(x6603 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6600 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x6600))((fn(x6601 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6602 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6601, x6602)
      }
    })(x6603))
  }, x6605), (x6611 : @tactics.Goal) => @tactics_ext2.type_then(t6610, fn(x6609 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6606 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x6606))((fn(x6607 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6608 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6607, x6608)
      }
    })(x6609))
  }, x6611), t6633, t6632, t6631, t6630, t6629, t6628, (x6618 : @tactics.Goal) => @tactics_ext2.typel_then(t6617, fn(x6616 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6613 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(8L, x6613))((fn(x6614 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6615 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x6614, x6615)
      }
    })(x6616))
  }, x6618), t6627, t6626, t6625, t6624, t6623, t6622, t6621, t6620, t6619])
  thm_store.set("joinf_cont", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ a : Real, ∀ f : (Real) -> A, ∀ g : (Real) -> A, euclid_continuous(f, euclid_top_of_metric((UNIV, euclid_d_real)), U) && euclid_continuous(g, euclid_top_of_metric((UNIV, euclid_d_real)), U) && f(a) == g(a) → euclid_continuous(euclid_joinf(f, g, a), euclid_top_of_metric((UNIV, euclid_d_real)), U)"), t6718))
}

///|
/// neg_cont
fn step_255() -> Unit raise {
  let t6726 = @simp.asm_rewrite_tac(@list.List([@sets.thm("UNIV"), @sets.thm("IN"), thm_store.get("d_real")]))
  let t6724 = @term_syntax.parse_term("(epsilon : _)")
  let t6727 = @simp.rewrite_tac(@list.List([thm_store.get("metric_continuous"), thm_store.get("metric_continuous_pt")]))
  let t6728 = @simp.asm_simp_tac(@list.List([thm_store.get("metric_continuous_continuous"), thm_store.get("metric_real")]))
  let t6729 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @sets.thm("UNION"), @sets.thm("UNIV")]))
  let t6719 = @term_syntax.parse_term("(SUBSET : ((Real) -> Bool, (Real) -> Bool) -> Bool)((IMAGE : ((Real) -> Real, (Real) -> Bool, Real) -> Bool)(op_minus_minus, (UNIV : (Real) -> Bool)), (UNIV : (Real) -> Bool))")
  thm_store.set("neg_cont", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("euclid_continuous(op_minus_minus, euclid_top_of_metric((UNIV, euclid_d_real)), euclid_top_of_metric((UNIV, euclid_d_real)))"), @list.List([(x6720 : @tactics.Goal) => @tactics_ext2.type_then(t6719, @tactics_ext.subgoal_tac, x6720), t6729, @tactics.disch_tac, t6728, t6727, @tactics_ext.disch_all_tac, (x6725 : @tactics.Goal) => @tactics_ext2.type_then(t6724, (x6721 : @kernel.Term) => @tactics.exists_tac(x6721), x6725), @tactics_ext.disch_all_tac, t6726, @calc_rat.real_arith_tac])))
}

///|
/// add_cont
fn step_256() -> Unit raise {
  let t6737 = @simp.asm_rewrite_tac(@list.List([@sets.thm("UNIV"), @sets.thm("IN"), thm_store.get("d_real")]))
  let t6735 = @term_syntax.parse_term("(epsilon : _)")
  let t6738 = @simp.rewrite_tac(@list.List([thm_store.get("metric_continuous"), thm_store.get("metric_continuous_pt")]))
  let t6739 = @simp.asm_simp_tac(@list.List([thm_store.get("metric_continuous_continuous"), thm_store.get("metric_real")]))
  let t6740 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @sets.thm("UNION"), @sets.thm("UNIV")]))
  let t6730 = @term_syntax.parse_term("SUBSET(IMAGE(op_plus((u : Real)), UNIV), UNIV)")
  thm_store.set("add_cont", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ u : Real, euclid_continuous(op_plus(u), euclid_top_of_metric((UNIV, euclid_d_real)), euclid_top_of_metric((UNIV, euclid_d_real)))"), @list.List([@tactics.gen_tac, (x6731 : @tactics.Goal) => @tactics_ext2.type_then(t6730, @tactics_ext.subgoal_tac, x6731), t6740, @tactics.disch_tac, t6739, t6738, @tactics_ext.disch_all_tac, (x6736 : @tactics.Goal) => @tactics_ext2.type_then(t6735, (x6732 : @kernel.Term) => @tactics.exists_tac(x6732), x6736), @tactics_ext.disch_all_tac, t6737, @calc_rat.real_arith_tac])))
}

///|
/// continuous_scale
fn step_257() -> Unit raise {
  let t6761 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("!((x : Real) <= real_of_num(1)) → real_of_num(0) < x")), @real.thm("REAL_LT_RDIV_EQ")]))
  let t6762 = @simp.asm_rewrite_tac(@list.List([]))
  let t6763 = @tactics_ext2.imatch_mp_tac(@real.thm("REAL_LT_DIV"))
  let t6758 = @term_syntax.parse_term("(epsilon : Real) / euclid_norm((x : (Num) -> Real))")
  let t6764 = @tactics_ext2.use_(5L, (x6752 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.reduce_conv, x6752))
  let t6765 = @tactics_ext2.use_(5L, @drule.match_mp(@bool.spec(@term_syntax.parse_term("(x' : Real) - (y : Real)"), @float.thm("REAL_PROP_LE_LABS"))))
  let t6766 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(x' : Real) - (y : Real)"), @real.thm("REAL_ABS_POS")))
  let t6767 = @simp.asm_rewrite_tac(@list.List([]))
  let t6750 = @term_syntax.parse_term("(epsilon : _)")
  let t6745 = @term_syntax.parse_term("euclid_norm((x : (Num) -> Real)) <= real_of_num(1)")
  let t6768 = @simp.asm_simp_tac(@list.List([thm_store.get("norm_scale"), thm_store.get("d_real")]))
  let t6769 = @meson.asm_meson_tac(@list.List([@misc_defs_and_lemmas.thm("euclidean")]))
  let t6743 = @term_syntax.parse_term("euclid_euclidean((x : (Num) -> Real))")
  let t6770 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @sets.thm("UNIV")]))
  let t6771 = @simp.rewrite_tac(@list.List([thm_store.get("metric_continuous"), thm_store.get("metric_continuous_pt")]))
  let t6772 = @simp.asm_simp_tac(@list.List([thm_store.get("metric_continuous_continuous")]))
  let t6773 = @meson.asm_meson_tac(@list.List([thm_store.get("euclid_scale_closure")]))
  let t6774 = @simp.rewrite_tac(@list.List([thm_store.get("Q_ELIM_THM''"), @sets.thm("IN"), @sets.thm("UNIV")]))
  let t6775 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6741 = @term_syntax.parse_term("SUBSET(IMAGE((t : Real) => euclid_euclid_scale(t, (x : (Num) -> Real)), UNIV), euclid_euclid((n : Num)))")
  let t6776 = @tactics.assume_tac(thm_store.get("metric_real"))
  let t6777 = @list.List([@tactics_ext.disch_all_tac, @tactics.assume_tac(thm_store.get("metric_euclid")), t6776, (x6742 : @tactics.Goal) => @tactics_ext2.type_then(t6741, @tactics_ext.subgoal_tac, x6742), t6775, t6774, t6773, t6772, @tactics.disch_tac, t6771, @tactics_ext.disch_all_tac, t6770, (x6744 : @tactics.Goal) => @tactics_ext2.type_then(t6743, @tactics_ext.subgoal_tac, x6744), t6769, t6768, @tactics.disch_tac, (x6746 : @tactics.Goal) => @tactics_ext2.type_then(t6745, @class.asm_cases_tac, x6746), (x6751 : @tactics.Goal) => @tactics_ext2.type_then(t6750, (x6747 : @kernel.Term) => @tactics.exists_tac(x6747), x6751), @tactics_ext.disch_all_tac, t6767, @tactics_ext.disch_all_tac, t6766, @tactics.disch_tac, t6765, t6764, (x6753 : @tactics.Goal) => @tactics_ext2.und(5L, x6753), (x6754 : @tactics.Goal) => @tactics_ext2.und(7L, x6754), @calc_rat.real_arith_tac, (x6759 : @tactics.Goal) => @tactics_ext2.type_then(t6758, (x6755 : @kernel.Term) => @tactics.exists_tac(x6755), x6759), @tactics_ext.disch_all_tac, @tactics.conj_tac, t6763, t6762, (x6760 : @tactics.Goal) => @tactics_ext2.und(5L, x6760), @calc_rat.real_arith_tac, @tactics_ext.disch_all_tac, t6761])
  thm_store.set("continuous_scale", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : (Num) -> Real, ∀ n : Num, euclid_euclid(n, x) → euclid_continuous((t : Real) => euclid_euclid_scale(t, x), euclid_top_of_metric((UNIV, euclid_d_real)), euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid)))"), t6777))
}

///|
/// continuous_lin_combo
fn step_258() -> Unit raise {
  let t6785 = @simp.simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions")), thm_store.get("metric_real"), @sets.thm("IN_UNIV")]))
  let t6784 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), thm_store.get("Q_ELIM_THM''")]))
  let t6783 = @simp.asm_simp_tac(@list.List([thm_store.get("add_cont"), thm_store.get("neg_cont"), thm_store.get("continuous_scale")]))
  let t6781 = @term_syntax.parse_term("euclid_top_of_metric((UNIV, euclid_d_real))")
  let comp_elim_tac : @tactics.Tactic = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics_ext2.imatch_mp_tac(thm_store.get("continuous_comp")), (x6782 : @tactics.Goal) => @tactics_ext2.type_then(t6781, (x6778 : @kernel.Term) => @tactics.exists_tac(x6778), x6782)), t6783), t6784), t6785)
  let t6790 = @tactics.repeat_tac(comp_elim_tac)
  let t6791 = @tactics.disch_then(fn(x6788 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x6788
    @simp.rewrite_tac(@list.List([t]))
  })
  let t6792 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF"), @calc_rat.real_arith(@term_syntax.parse_term("-(-(u : Real) + (v : Real)) == u - v"))]))
  let t6793 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t6786 = @term_syntax.parse_term("((t : Real) => euclid_euclid_scale(real_of_num(1) - t, (y : (Num) -> Real))) == o((t : Real) => euclid_euclid_scale(t, y), o(op_minus_minus, op_plus(-real_of_num(1))))")
  let t6794 = @simp.asm_simp_tac(@list.List([@sets.thm("IN"), thm_store.get("euclid_scale_closure"), thm_store.get("continuous_scale")]))
  let t6795 = @simp.asm_simp_tac(@list.List([thm_store.get("metric_real"), thm_store.get("metric_euclid"), thm_store.get("top_of_metric_top"), thm_store.get("continuous_scale"), @sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), thm_store.get("Q_ELIM_THM''")]))
  let t6796 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.imatch_mp_tac(thm_store.get("continuous_sum")), t6795, t6794, (x6787 : @tactics.Goal) => @tactics_ext2.type_then(t6786, @tactics_ext.subgoal_tac, x6787), t6793, t6792, t6791, t6790])
  thm_store.set("continuous_lin_combo", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : (Num) -> Real, ∀ y : (Num) -> Real, ∀ n : Num, euclid_euclid(n, x) && euclid_euclid(n, y) → euclid_continuous((t : Real) => euclid_euclid_scale(t, x) + euclid_euclid_scale(real_of_num(1) - t, y), euclid_top_of_metric((UNIV, euclid_d_real)), euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid)))"), t6796))
}

///|
/// connected
fn step_259() -> Unit raise {
  thm_store.set("connected", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(connected : (((A) -> Bool) -> Bool, (A) -> Bool) -> Bool)((U : ((A) -> Bool) -> Bool), (Z : (A) -> Bool)) == (SUBSET(Z, UNIONS(U)) && (∀ A : (A) -> Bool, ∀ B : (A) -> Bool, U(A) && U(B) && INTER(A, B) == {} && SUBSET(Z, UNION(A, B)) → SUBSET(Z, A) || SUBSET(Z, B)))")))
}

///|
/// connected_unions
fn step_260() -> Unit raise {
  let t6815 = @meson.asm_meson_tac(@list.List([]))
  let t6816 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t6817 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t6818 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([thm_store.get("EQ_EMPTY")])))
  let t6813 = @term_syntax.parse_term("!(SUBSET((Z2 : (_) -> Bool), (A : (_) -> Bool)) && SUBSET((Z1 : (_) -> Bool), (B : (_) -> Bool)))")
  let t6819 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t6820 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t6821 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([thm_store.get("EQ_EMPTY")])))
  let t6811 = @term_syntax.parse_term("!(SUBSET((Z1 : (_) -> Bool), (A : (_) -> Bool)) && SUBSET((Z2 : (_) -> Bool), (B : (_) -> Bool)))")
  let t6822 = @simp.rewrite_tac(@list.List([thm_store.get("union_subset")]))
  let t6823 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("IN"), @sets.thm("INTER"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t6824 = @tactics_ext2.cho(4L)
  let t6825 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")])))
  let t6826 = @tactics_ext2.use_(11L, @simp.rewrite_rule(@list.List([thm_store.get("union_subset")])))
  let t6827 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("(!(b : Bool) → (a : Bool)) → a || b")))
  let t6828 = @tactics_ext2.rewr(3L)
  let t6829 = @tactics_ext2.rewr(1L)
  let t6830 = @tactics_ext2.with_(9L, @simp.rewrite_rule(@list.List([thm_store.get("union_subset")])))
  let t6831 = @tactics_ext2.rewr(3L)
  let t6804 = @term_syntax.parse_term("(B : _)")
  let t6809 = @list.List([@term_syntax.parse_term("(A : _)"), t6804])
  let t6832 = @tactics_ext2.rewr(1L)
  let t6797 = @term_syntax.parse_term("(B : _)")
  let t6802 = @list.List([@term_syntax.parse_term("(A : _)"), t6797])
  let t6833 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t6834 = @simp.rewrite_tac(@list.List([@sets.thm("UNION"), @sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6835 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("connected")])), @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, @tactics_ext2.subconj_tac, t6834, t6833, @tactics.disch_tac, @tactics_ext.disch_all_tac, (x6803 : @tactics.Goal) => @tactics_ext2.typel_then(t6802, fn(x6801 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6798 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x6798))((fn(x6799 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6800 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x6799, x6800)
      }
    })(x6801))
  }, x6803), t6832, (x6810 : @tactics.Goal) => @tactics_ext2.typel_then(t6809, fn(x6808 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6805 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x6805))((fn(x6806 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6807 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x6806, x6807)
      }
    })(x6808))
  }, x6810), t6831, t6830, t6829, t6828, t6827, @tactics_ext.disch_all_tac, t6826, t6825, t6824, t6823, t6822, (x6812 : @tactics.Goal) => @tactics_ext2.type_then(t6811, @tactics_ext.subgoal_tac, x6812), @tactics_ext.disch_all_tac, t6821, t6820, t6819, (x6814 : @tactics.Goal) => @tactics_ext2.type_then(t6813, @tactics_ext.subgoal_tac, x6814), @tactics_ext.disch_all_tac, t6818, t6817, t6816, t6815])
  thm_store.set("connected_unions", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ Z1 : (A) -> Bool, ∀ Z2 : (A) -> Bool, euclid_connected(U, Z1) && euclid_connected(U, Z2) && !(INTER(Z1, Z2) == {}) → euclid_connected(U, UNION(Z1, Z2))"), t6835))
}

///|
/// component_DEF
fn step_261() -> Unit raise {
  thm_store.set("component_DEF", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(component : (((A) -> Bool) -> Bool, A, A) -> Bool)((U : ((A) -> Bool) -> Bool), (x : A), (y : A)) == (∃ Z : (A) -> Bool, euclid_connected(U, Z) && Z(x) && Z(y))")))
}

///|
/// connected_sing
fn step_262() -> Unit raise {
  let t6837 = @sets.set_tac(@list.List([]))
  let t6838 = @meson.asm_meson_tac(@list.List([@sets.thm("IN")]))
  let t6839 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_SING")]))
  let t6840 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("connected")])), @tactics_ext.disch_all_tac, @tactics.conj_tac, t6839, t6838, @tactics_ext.disch_all_tac, (x6836 : @tactics.Goal) => @tactics_ext2.und(4L, x6836), t6837])
  thm_store.set("connected_sing", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, UNIONS(U, x) → euclid_connected(U, {x})"), t6840))
}

///|
/// component_refl
fn step_263() -> Unit raise {
  let t6841 = @meson.asm_meson_tac(@list.List([@sets.thm("IN_SING"), @sets.thm("IN"), thm_store.get("connected_sing")]))
  let t6842 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("component_DEF")])), t6841])
  thm_store.set("component_refl", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, UNIONS(U, x) → euclid_component(U, x, x)"), t6842))
}

///|
/// component_symm
fn step_264() -> Unit raise {
  let t6843 = @list.List([@meson.meson_tac(@list.List([thm_store.get("component_DEF")]))])
  thm_store.set("component_symm", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, ∀ y : A, euclid_component(U, x, y) → euclid_component(U, y, x)"), t6843))
}

///|
/// component_trans
fn step_265() -> Unit raise {
  let t6856 = @simp.asm_rewrite_tac(@list.List([]))
  let t6857 = @simp.rewrite_tac(@list.List([@sets.thm("UNION"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6858 = @simp.asm_rewrite_tac(@list.List([]))
  let t6854 = @term_syntax.parse_term("UNION((Z : (_) -> Bool), (Z' : (_) -> Bool))")
  let t6859 = @simp.asm_rewrite_tac(@list.List([]))
  let t6849 = @term_syntax.parse_term("(y : _)")
  let t6860 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @sets.thm("INTER"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6861 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("EMPTY_EXISTS")]))
  let t6862 = @simp.asm_rewrite_tac(@list.List([]))
  let t6863 = @tactics_ext2.imatch_mp_tac(thm_store.get("connected_unions"))
  let t6844 = @term_syntax.parse_term("euclid_connected((U : ((_) -> Bool) -> Bool), UNION((Z : (_) -> Bool), (Z' : (_) -> Bool)))")
  let t6864 = @tactics_ext2.cho(1L)
  let t6865 = @tactics_ext2.cho(0L)
  let t6866 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("component_DEF")])), @tactics_ext.disch_all_tac, t6865, t6864, (x6845 : @tactics.Goal) => @tactics_ext2.type_then(t6844, @tactics_ext.subgoal_tac, x6845), t6863, t6862, t6861, t6860, (x6850 : @tactics.Goal) => @tactics_ext2.type_then(t6849, (x6846 : @kernel.Term) => @tactics.exists_tac(x6846), x6850), t6859, @tactics_ext.disch_all_tac, (x6855 : @tactics.Goal) => @tactics_ext2.type_then(t6854, (x6851 : @kernel.Term) => @tactics.exists_tac(x6851), x6855), t6858, t6857, t6856])
  thm_store.set("component_trans", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, euclid_component(U, x, y) && euclid_component(U, y, z) → euclid_component(U, x, z)"), t6866))
}

///|
/// connect_real
fn step_266() -> Unit raise {
  let t7001 = @meson.meson_tac(@list.List([]))
  let t7002 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7003 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6996 = @term_syntax.parse_term("SUBSET({(x : Real) | (a' : Real) <= x && x <= (b' : Real)}, {(y : Real) | abs((x : Real) - y) < (e : Real)})")
  let t7004 = @tactics_ext2.and_(9L)
  let t7005 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("(d : Bool) → (a : Bool) || (b : Bool) || (C : Bool) || d")))
  let t7006 = @simp.asm_rewrite_tac(@list.List([]))
  let t6993 = @term_syntax.parse_term("(e : _)")
  let t7007 = @tactics_ext2.use_(9L, @simp.rewrite_rule(@list.List([thm_store.get("open_ball"), thm_store.get("d_real"), @sets.thm("UNIV")])))
  let t7008 = @tactics_ext2.rewr(9L)
  let t7009 = @tactics_ext2.cho(9L)
  let t6988 = @term_syntax.parse_term("(x : _)")
  let t6982 = @term_syntax.parse_term("(B : _)")
  let t7010 = @tactics_ext2.rewr(8L)
  let t7011 = @meson.meson_tac(@list.List([]))
  let t7012 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7013 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6973 = @term_syntax.parse_term("SUBSET({(x : Real) | (a' : Real) <= x && x <= (b' : Real)}, {(y : Real) | abs((x : Real) - y) < (e : Real)})")
  let t7014 = @tactics_ext2.and_(9L)
  let t7015 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("(C : Bool) → (a : Bool) || (b : Bool) || C || (d : Bool)")))
  let t7016 = @simp.asm_rewrite_tac(@list.List([]))
  let t6970 = @term_syntax.parse_term("(e : _)")
  let t7017 = @tactics_ext2.use_(9L, @simp.rewrite_rule(@list.List([thm_store.get("open_ball"), thm_store.get("d_real"), @sets.thm("UNIV")])))
  let t7018 = @tactics_ext2.rewr(9L)
  let t7019 = @tactics_ext2.cho(9L)
  let t6965 = @term_syntax.parse_term("(x : _)")
  let t6959 = @term_syntax.parse_term("(A : _)")
  let t6953 = @term_syntax.parse_term("(A : (_) -> _)((x : _))")
  let t7020 = @tactics_ext2.use_(8L, @simp.rewrite_rule(@list.List([@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(@sets.thm("IN_UNION"))])))
  let t6948 = @term_syntax.parse_term("euclid_d_real")
  let t6951 = @list.List([@term_syntax.parse_term("(UNIV : (Real) -> Bool)"), t6948])
  let t7021 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7022 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t7023 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t6943 = @term_syntax.parse_term("UNION((A : (_) -> Bool), (B : (_) -> Bool), (x : _))")
  let t6939 = @term_syntax.parse_term("real_of_num(1)")
  let t7024 = @class.asm_cases_tac(@term_syntax.parse_term("(b : Real) < (x : Real)"))
  let t6932 = @term_syntax.parse_term("real_of_num(1)")
  let t7025 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Real) < (a : Real)"))
  let t7026 = @simp.asm_rewrite_tac(@list.List([thm_store.get("union_subset")]))
  let t7027 = @tactics.disch_then(fn(x6927 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_3 = x6927
    @simp.rewrite_tac(@list.List([@equal.gsym(t_3)]))
  })
  let t7028 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("(d : Bool) → (a : Bool) || (b : Bool) || (c : Bool) || d")))
  let t7029 = @meson.meson_tac(@list.List([]))
  let t6924 = @term_syntax.parse_term("(S : (Real) -> Bool) == {(x : Real) | (b' : Real) <= x && x <= (c : Real)}")
  let t6922 = @term_syntax.parse_term("(R : (Real) -> Bool) == {(x : Real) | (a' : Real) <= x && x <= (b' : Real)}")
  let t7030 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t7031 = @meson.meson_tac(@list.List([]))
  let t6915 = @term_syntax.parse_term("(S : (Real) -> Bool) == {(x : Real) | (b' : Real) <= x && x <= (c : Real)}")
  let t6913 = @term_syntax.parse_term("(R : (Real) -> Bool) == {(x : Real) | (a' : Real) <= x && x <= (b' : Real)}")
  let t7032 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t7033 = @simp.asm_rewrite_tac(@list.List([thm_store.get("union_subset")]))
  let t7034 = @tactics.disch_then(fn(x6906 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x6906
    @simp.rewrite_tac(@list.List([@equal.gsym(t_2)]))
  })
  let t7035 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("(c : Bool) → (a : Bool) || (b : Bool) || c || (d : Bool)")))
  let t6904 = @tactics.try_tac(@meson.gen_meson_tac(0L, 7L, 1L, @list.List([@calc_rat.real_arith(@term_syntax.parse_term("((b : Real) < (b' : Real) && b' <= (c : Real) → b < c) && ((a' : Real) <= b' && b' < (a : Real) → a' < a)"))])))
  let t6903 = @simp.asm_rewrite_tac(@list.List([]))
  let t7036 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.disch_then(@tactics.repeat_tcl(@tactics.disj_cases_then)((x6900 : @kernel.Thm) => @tactics.assume_tac(x6900)))), t6903), t6904)
  let t7037 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7038 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t7039 = @simp.rewrite_tac(@list.List([@sets.thm("UNION"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6896 = @term_syntax.parse_term("UNION({(x : Real) | (a' : Real) <= x && x <= (b' : Real)}, {(x : Real) | b' <= x && x <= (c : Real)}) == {(x : Real) | a' <= x && x <= c}")
  let t7040 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6894 = @term_syntax.parse_term("{(x : Real) | (b' : Real) <= x && x <= (c : Real)}(b')")
  let t7041 = @simp.asm_rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t6892 = @term_syntax.parse_term("{(x : Real) | (a' : Real) <= x && x <= (b' : Real)}(b')")
  let t6890 = @term_syntax.parse_term("(b' : _)")
  let t7042 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([thm_store.get("EQ_EMPTY"), @sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t7043 = @simp.rewrite_tac(@list.List([@sets.thm("EMPTY_SUBSET")]))
  let t7044 = @tactics.disch_then(fn(x6882 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x6882
    @simp.rewrite_tac(@list.List([t_1]))
  })
  let t7045 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("EMPTY")]))
  let t7046 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t6879 = @term_syntax.parse_term("{(x : Real) | (a : Real) <= x && x <= (b : Real)} == {}")
  let t7047 = @tactics_ext2.rewr(6L)
  let t7048 = @class.asm_cases_tac(@term_syntax.parse_term("(a : Real) <= (b : Real)"))
  let t7049 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([@int.arith_rule(@term_syntax.parse_term("!((a : Real) < a)"))])))
  let t6872 = @term_syntax.parse_term("(b : _)")
  let t6877 = @list.List([@term_syntax.parse_term("(a : _)"), t6872])
  let t7050 = @tactics_ext2.imatch_mp_tac(@class.taut(@term_syntax.parse_term("((b : Bool) → (c : Bool)) && (a : Bool) → (a → b) → c")))
  let t6869 = @term_syntax.parse_term("GABS((f : ((Real, Real)) -> Bool) => ∀ u : Real, ∀ v : Real, GEQ(f((u, v)), u < (a : Real) || (b : Real) < v || SUBSET({(x : Real) | u <= x && x <= v}, (A : (Real) -> Bool)) || SUBSET({(x : Real) | u <= x && x <= v}, (B : (Real) -> Bool))))")
  let t7051 = @simp.rewrite_tac(@list.List([@sets.thm("UNIV"), @sets.thm("SUBSET"), @sets.thm("IN")]))
  let t7052 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions"))]))
  let t7053 = @tactics.assume_tac(thm_store.get("metric_real"))
  let t7054 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("connected")])), t7053, t7052, @tactics_ext2.subconj_tac, t7051, @tactics.disch_tac, @tactics_ext.disch_all_tac, (x6870 : @tactics.Goal) => @tactics_ext2.type_then(t6869, fn(x6867 : @kernel.Term) -> (@tactics.Tactic) raise {
    let t = x6867
    @tactics.assume_tac(@bool.spec(t, @analysis.thm("BOLZANO_LEMMA")))
  }, x6870), (x6871 : @tactics.Goal) => @tactics_ext2.und(6L, x6871), @tactics_ext2.gbeta_tac, t7050, @tactics.conj_tac, @tactics_ext.disch_all_tac, (x6878 : @tactics.Goal) => @tactics_ext2.typel_then(t6877, fn(x6876 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x6873 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(6L, x6873))((fn(x6874 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6875 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.specl(x6874, x6875)
      }
    })(x6876))
  }, x6878), t7049, t7048, t7047, (x6880 : @tactics.Goal) => @tactics_ext2.type_then(t6879, @tactics_ext.subgoal_tac, x6880), t7046, t7045, @tactics.gen_tac, (x6881 : @tactics.Goal) => @tactics_ext2.und(7L, x6881), @calc_rat.real_arith_tac, t7044, t7043, @tactics.conj_tac, @tactics_ext.disch_all_tac, (x6884 : @tactics.Goal) => @tactics_ext2.und(8L, x6884), (x6885 : @tactics.Goal) => @tactics_ext2.und(9L, x6885), t7042, (x6891 : @tactics.Goal) => @tactics_ext2.type_then(t6890, fn(x6889 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6886 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x6886))((fn(x6887 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6888 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6887, x6888)
      }
    })(x6889))
  }, x6891), (x6893 : @tactics.Goal) => @tactics_ext2.type_then(t6892, @tactics_ext.subgoal_tac, x6893), t7041, @calc_rat.real_arith_tac, @tactics.disch_tac, (x6895 : @tactics.Goal) => @tactics_ext2.type_then(t6894, @tactics_ext.subgoal_tac, x6895), t7040, @calc_rat.real_arith_tac, @tactics.disch_tac, (x6897 : @tactics.Goal) => @tactics_ext2.type_then(t6896, @tactics_ext.subgoal_tac, x6897), t7039, t7038, @tactics.gen_tac, t7037, (x6898 : @tactics.Goal) => @tactics_ext2.und(6L, x6898), (x6899 : @tactics.Goal) => @tactics_ext2.und(7L, x6899), @calc_rat.real_arith_tac, @tactics.disch_tac, t7036, t7035, (x6905 : @tactics.Goal) => @tactics_ext2.und(10L, x6905), t7034, t7033, @tactics_ext2.proof_by_contr_tac, (x6908 : @tactics.Goal) => @tactics_ext2.und(11L, x6908), (x6909 : @tactics.Goal) => @tactics_ext2.und(12L, x6909), (x6910 : @tactics.Goal) => @tactics_ext2.und(9L, x6910), (x6911 : @tactics.Goal) => @tactics_ext2.und(8L, x6911), (x6912 : @tactics.Goal) => @tactics_ext2.und(4L, x6912), t7032, (x6914 : @tactics.Goal) => @tactics_ext2.type_then(t6913, @simp.abbrev_tac, x6914), (x6916 : @tactics.Goal) => @tactics_ext2.type_then(t6915, @simp.abbrev_tac, x6916), t7031, @tactics_ext2.proof_by_contr_tac, (x6917 : @tactics.Goal) => @tactics_ext2.und(11L, x6917), (x6918 : @tactics.Goal) => @tactics_ext2.und(12L, x6918), (x6919 : @tactics.Goal) => @tactics_ext2.und(9L, x6919), (x6920 : @tactics.Goal) => @tactics_ext2.und(8L, x6920), (x6921 : @tactics.Goal) => @tactics_ext2.und(4L, x6921), t7030, (x6923 : @tactics.Goal) => @tactics_ext2.type_then(t6922, @simp.abbrev_tac, x6923), (x6925 : @tactics.Goal) => @tactics_ext2.type_then(t6924, @simp.abbrev_tac, x6925), t7029, t7028, (x6926 : @tactics.Goal) => @tactics_ext2.und(10L, x6926), t7027, t7026, @tactics_ext.disch_all_tac, t7025, (x6933 : @tactics.Goal) => @tactics_ext2.type_then(t6932, (x6929 : @kernel.Term) => @tactics.exists_tac(x6929), x6933), @tactics_ext2.reduce_tac, @tactics_ext.disch_all_tac, @tactics.disj1_tac, (x6934 : @tactics.Goal) => @tactics_ext2.und(7L, x6934), (x6935 : @tactics.Goal) => @tactics_ext2.und(6L, x6935), @calc_rat.real_arith_tac, t7024, (x6940 : @tactics.Goal) => @tactics_ext2.type_then(t6939, (x6936 : @kernel.Term) => @tactics.exists_tac(x6936), x6940), @tactics_ext2.reduce_tac, @tactics_ext.disch_all_tac, @tactics.disj2_tac, @tactics.disj1_tac, (x6941 : @tactics.Goal) => @tactics_ext2.und(9L, x6941), (x6942 : @tactics.Goal) => @tactics_ext2.und(7L, x6942), @calc_rat.real_arith_tac, (x6944 : @tactics.Goal) => @tactics_ext2.type_then(t6943, @tactics_ext.subgoal_tac, x6944), t7023, (x6945 : @tactics.Goal) => @tactics_ext2.und(5L, x6945), t7022, t7021, (x6946 : @tactics.Goal) => @tactics_ext2.und(7L, x6946), (x6947 : @tactics.Goal) => @tactics_ext2.und(6L, x6947), @calc_rat.real_arith_tac, @tactics.disch_tac, (x6952 : @tactics.Goal) => @tactics_ext2.typel_then(t6951, fn(x6949 : @list.List[@kernel.Term]) -> (@tactics.Tactic) raise {
    let t_4 = x6949
    @tactics.assume_tac(@bool.ispecl(t_4, thm_store.get("open_ball_nbd")))
  }, x6952), t7020, (x6954 : @tactics.Goal) => @tactics_ext2.type_then(t6953, @class.asm_cases_tac, x6954), (x6960 : @tactics.Goal) => @tactics_ext2.type_then(t6959, fn(x6958 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6955 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(9L, x6955))((fn(x6956 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6957 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6956, x6957)
      }
    })(x6958))
  }, x6960), (x6966 : @tactics.Goal) => @tactics_ext2.type_then(t6965, fn(x6964 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6961 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(9L, x6961))((fn(x6962 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6963 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6962, x6963)
      }
    })(x6964))
  }, x6966), t7019, t7018, t7017, (x6971 : @tactics.Goal) => @tactics_ext2.type_then(t6970, (x6967 : @kernel.Term) => @tactics.exists_tac(x6967), x6971), t7016, @tactics_ext.disch_all_tac, t7015, t7014, (x6972 : @tactics.Goal) => @tactics_ext2.und(9L, x6972), (x6974 : @tactics.Goal) => @tactics_ext2.type_then(t6973, @tactics_ext.subgoal_tac, x6974), t7013, @tactics.gen_tac, (x6975 : @tactics.Goal) => @tactics_ext2.und(11L, x6975), (x6976 : @tactics.Goal) => @tactics_ext2.und(12L, x6976), (x6977 : @tactics.Goal) => @tactics_ext2.und(13L, x6977), @calc_rat.real_arith_tac, t7012, t7011, t7010, (x6983 : @tactics.Goal) => @tactics_ext2.type_then(t6982, fn(x6981 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6978 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(9L, x6978))((fn(x6979 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6980 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6979, x6980)
      }
    })(x6981))
  }, x6983), (x6989 : @tactics.Goal) => @tactics_ext2.type_then(t6988, fn(x6987 : @kernel.Term) -> (@tactics.Tactic) {
    ((x6984 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(9L, x6984))((fn(x6985 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x6986 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x6985, x6986)
      }
    })(x6987))
  }, x6989), t7009, t7008, t7007, (x6994 : @tactics.Goal) => @tactics_ext2.type_then(t6993, (x6990 : @kernel.Term) => @tactics.exists_tac(x6990), x6994), t7006, @tactics_ext.disch_all_tac, t7005, t7004, (x6995 : @tactics.Goal) => @tactics_ext2.und(9L, x6995), (x6997 : @tactics.Goal) => @tactics_ext2.type_then(t6996, @tactics_ext.subgoal_tac, x6997), t7003, @tactics.gen_tac, (x6998 : @tactics.Goal) => @tactics_ext2.und(11L, x6998), (x6999 : @tactics.Goal) => @tactics_ext2.und(12L, x6999), (x7000 : @tactics.Goal) => @tactics_ext2.und(13L, x7000), @calc_rat.real_arith_tac, t7002, t7001])
  thm_store.set("connect_real", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ a : Real, ∀ b : Real, euclid_connected(euclid_top_of_metric((UNIV, euclid_d_real)), {(x : Real) | a <= x && x <= b})"), t7054))
}

///|
/// connect_image
fn step_267() -> Unit raise {
  let t7081 = @meson.asm_meson_tac(@list.List([]))
  let t7082 = @tactics_ext2.use_(3L, @simp.rewrite_rule(@list.List([thm_store.get("subset_preimage")])))
  let t7083 = @simp.asm_rewrite_tac(@list.List([]))
  let t7084 = @simp.rewrite_tac(@list.List([thm_store.get("preimage_union")]))
  let t7079 = @term_syntax.parse_term("SUBSET((Z : (_) -> Bool), UNION(preimage(UNIONS((U : ((_) -> Bool) -> Bool)), (f : (_) -> _), (A : (_) -> Bool)), preimage(UNIONS(U), f, (B : (_) -> Bool))))")
  let t7085 = @tactics_ext2.use_(6L, @drule.match_mp(thm_store.get("preimage_disjoint")))
  let t7077 = @term_syntax.parse_term("preimage(UNIONS((U : ((_) -> Bool) -> Bool)), (f : (_) -> _), (B : (_) -> Bool))")
  let t7071 = @term_syntax.parse_term("preimage(UNIONS((U : ((_) -> Bool) -> Bool)), (f : (_) -> _), (A : (_) -> Bool))")
  let t7065 = @term_syntax.parse_term("(B : _)")
  let t7059 = @term_syntax.parse_term("(A : _)")
  let t7086 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("continuous"), @sets.thm("IN")])))
  let t7087 = @simp.asm_rewrite_tac(@list.List([]))
  let t7088 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("connected")])), @tactics_ext.disch_all_tac, t7087, @tactics_ext.disch_all_tac, t7086, (x7060 : @tactics.Goal) => @tactics_ext2.type_then(t7059, fn(x7058 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7055 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.with_(0L, x7055))((fn(x7056 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7057 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7056, x7057)
      }
    })(x7058))
  }, x7060), (x7066 : @tactics.Goal) => @tactics_ext2.type_then(t7065, fn(x7064 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7061 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x7061))((fn(x7062 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7063 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7062, x7063)
      }
    })(x7064))
  }, x7066), (x7072 : @tactics.Goal) => @tactics_ext2.type_then(t7071, fn(x7070 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7067 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x7067))((fn(x7068 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7069 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7068, x7069)
      }
    })(x7070))
  }, x7072), (x7078 : @tactics.Goal) => @tactics_ext2.type_then(t7077, fn(x7076 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7073 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(3L, x7073))((fn(x7074 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7075 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7074, x7075)
      }
    })(x7076))
  }, x7078), t7085, (x7080 : @tactics.Goal) => @tactics_ext2.type_then(t7079, @tactics_ext.subgoal_tac, x7080), t7084, t7083, t7082, t7081])
  thm_store.set("connect_image", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ f : (A) -> B, ∀ U : ((A) -> Bool) -> Bool, ∀ V : ((B) -> Bool) -> Bool, ∀ Z : (A) -> Bool, euclid_continuous(f, U, V) && SUBSET(IMAGE(f, Z), UNIONS(V)) && euclid_connected(U, Z) → euclid_connected(V, IMAGE(f, Z))"), t7088))
}

///|
/// path
fn step_268() -> Unit raise {
  thm_store.set("path", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(path : (((A) -> Bool) -> Bool, A, A) -> Bool)((U : ((A) -> Bool) -> Bool), (x : A), (y : A)) == (∃ f : (Real) -> A, ∃ a : Real, ∃ b : Real, euclid_continuous(f, euclid_top_of_metric((UNIV, euclid_d_real)), U) && f(a) == x && f(b) == y)")))
}

///|
/// const_continuous
fn step_269() -> Unit raise {
  let t7097 = @simp.asm_rewrite_tac(@list.List([]))
  let t7098 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN"), @sets.thm("IN_ELIM_THM")]))
  let t7099 = @tactics.subgoal_then(@term_syntax.parse_term("{(x : A) | false} == ((x : A) => false)"), (x7094 : @kernel.Thm) => @tactics.subst1_tac(x7094))
  let t7100 = @simp.asm_rewrite_tac(@list.List([]))
  let t7101 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("open_DEF"), @sets.thm("EMPTY")])))
  let t7102 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("open_EMPTY")))
  let t7103 = @simp.rewrite_tac(@list.List([@sets.thm("EXTENSION"), @sets.thm("IN_ELIM_THM"), @sets.thm("IN")]))
  let t7104 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("(a : Bool) == (b : Bool) → a → b")))
  let t7091 = @term_syntax.parse_term("(t : (_) -> Bool) == UNIONS((U : ((_) -> Bool) -> Bool))")
  let t7105 = @tactics_ext2.use_(0L, @drule.match_mp(thm_store.get("top_univ")))
  let t7106 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN_ELIM_THM")]))
  let t7089 = @term_syntax.parse_term("(v : (_) -> _)((y : _))")
  let t7107 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("preimage"), @sets.thm("IN")]))
  let t7108 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t7109 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("continuous")])), @tactics_ext.disch_all_tac, t7108, @tactics_ext.disch_all_tac, t7107, (x7090 : @tactics.Goal) => @tactics_ext2.type_then(t7089, @class.asm_cases_tac, x7090), t7106, t7105, (x7092 : @tactics.Goal) => @tactics_ext2.type_then(t7091, @simp.abbrev_tac, x7092), (x7093 : @tactics.Goal) => @tactics_ext2.und(0L, x7093), t7104, @tactics.ap_term_tac, t7103, t7102, t7101, t7100, t7099, t7098, t7097])
  thm_store.set("const_continuous", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ V : ((B) -> Bool) -> Bool, ∀ y : B, euclid_topology_(U) → euclid_continuous((x : A) => y, U, V)"), t7109))
}

///|
/// path_component
fn step_270() -> Unit raise {
  thm_store.set("path_component", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(path_component : (((A) -> Bool) -> Bool, A, A) -> Bool)((U : ((A) -> Bool) -> Bool), (x : A), (y : A)) == (∃ f : (Real) -> A, ∃ a : Real, ∃ b : Real, euclid_continuous(f, euclid_top_of_metric((UNIV, euclid_d_real)), U) && a < b && f(a) == x && f(b) == y && SUBSET(IMAGE(f, {(t : Real) | a <= t && t <= b}), UNIONS(U)))")))
}

///|
/// path_refl
fn step_271() -> Unit raise {
  let t7132 = @meson.asm_meson_tac(@list.List([]))
  let t7133 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7130 = @term_syntax.parse_term("real_of_num(1)")
  let t7125 = @term_syntax.parse_term("real_of_num(0)")
  let t7134 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN")]))
  let t7120 = @term_syntax.parse_term("(t : Real) => (x : _)")
  let t7135 = @simp.rewrite_tac(@list.List([thm_store.get("path_component")]))
  let t7136 = @tactics_ext2.use_(1L, @drule.match_mp(thm_store.get("const_continuous")))
  let t7137 = @tactics_ext2.use_(1L, @simp.rewrite_rule(@list.List([thm_store.get("metric_real")])))
  let t7110 = @term_syntax.parse_term("euclid_d_real")
  let t7115 = @list.List([@term_syntax.parse_term("(UNIV : (Real) -> Bool)"), t7110])
  let t7138 = @list.List([@tactics_ext.disch_all_tac, @tactics.assume_tac(thm_store.get("top_of_metric_top")), (x7116 : @tactics.Goal) => @tactics_ext2.typel_then(t7115, fn(x7114 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x7111 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(1L, x7111))((fn(x7112 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7113 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x7112, x7113)
      }
    })(x7114))
  }, x7116), t7137, t7136, t7135, (x7121 : @tactics.Goal) => @tactics_ext2.type_then(t7120, (x7117 : @kernel.Term) => @tactics.exists_tac(x7117), x7121), t7134, (x7126 : @tactics.Goal) => @tactics_ext2.type_then(t7125, (x7122 : @kernel.Term) => @tactics.exists_tac(x7122), x7126), (x7131 : @tactics.Goal) => @tactics_ext2.type_then(t7130, (x7127 : @kernel.Term) => @tactics.exists_tac(x7127), x7131), @tactics.conj_tac, @calc_rat.real_arith_tac, t7133, t7132])
  thm_store.set("path_refl", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, UNIONS(U, x) → euclid_path_component(U, x, x)"), t7138))
}

///|
/// path_symm
fn step_272() -> Unit raise {
  let t7175 = @simp.asm_rewrite_tac(@list.List([]))
  let t7172 = @term_syntax.parse_term("-(x'' : Real)")
  let t7176 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t7166 = @term_syntax.parse_term("(x' : _)")
  let t7177 = @tactics_ext2.use_(4L, (x7161 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.name_conflict_conv, x7161))
  let t7178 = @tactics_ext2.cho(5L)
  let t7179 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @sets.thm("SUBSET"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7180 = @simp.asm_rewrite_tac(@list.List([]))
  let t7181 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t7182 = @tactics_ext2.and_(0L)
  let t7183 = @tactics_ext2.and_(0L)
  let t7184 = @simp.rewrite_tac(@list.List([@sets.thm("UNIV"), @sets.thm("IN"), @sets.thm("SUBSET")]))
  let t7185 = @simp.asm_rewrite_tac(@list.List([]))
  let t7186 = @simp.simp_tac(@list.List([thm_store.get("top_of_metric_top"), thm_store.get("metric_real"), thm_store.get("metric_euclidean"), thm_store.get("metric_euclid"), thm_store.get("metric_hausdorff"), @equal.gsym(thm_store.get("top_of_metric_unions")), thm_store.get("open_ball_open")]))
  let t7187 = @simp.rewrite_tac(@list.List([thm_store.get("neg_cont")]))
  let t7157 = @term_syntax.parse_term("euclid_top_of_metric((UNIV, euclid_d_real))")
  let t7188 = @tactics_ext2.imatch_mp_tac(thm_store.get("continuous_comp"))
  let t7152 = @term_syntax.parse_term("-(a : Real)")
  let t7147 = @term_syntax.parse_term("-(b : Real)")
  let t7142 = @term_syntax.parse_term("o((f : (Real) -> _), op_minus_minus)")
  let t7189 = @tactics_ext2.cho(0L)
  let t7190 = @tactics_ext2.cho(0L)
  let t7191 = @tactics_ext2.cho(0L)
  let t7192 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("path_component")])), @tactics_ext.disch_all_tac, t7191, t7190, t7189, (x7143 : @tactics.Goal) => @tactics_ext2.type_then(t7142, (x7139 : @kernel.Term) => @tactics.exists_tac(x7139), x7143), (x7148 : @tactics.Goal) => @tactics_ext2.type_then(t7147, (x7144 : @kernel.Term) => @tactics.exists_tac(x7144), x7148), (x7153 : @tactics.Goal) => @tactics_ext2.type_then(t7152, (x7149 : @kernel.Term) => @tactics.exists_tac(x7149), x7153), @tactics.conj_tac, t7188, (x7158 : @tactics.Goal) => @tactics_ext2.type_then(t7157, (x7154 : @kernel.Term) => @tactics.exists_tac(x7154), x7158), t7187, t7186, t7185, t7184, @tactics.conj_tac, t7183, t7182, (x7159 : @tactics.Goal) => @tactics_ext2.und(2L, x7159), @calc_rat.real_arith_tac, t7181, @tactics_ext2.reduce_tac, t7180, (x7160 : @tactics.Goal) => @tactics_ext2.und(0L, x7160), t7179, @tactics_ext.disch_all_tac, @tactics_ext.disch_all_tac, t7178, t7177, (x7167 : @tactics.Goal) => @tactics_ext2.type_then(t7166, fn(x7165 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7162 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x7162))((fn(x7163 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7164 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7163, x7164)
      }
    })(x7165))
  }, x7167), (x7168 : @tactics.Goal) => @tactics_ext2.und(4L, x7168), t7176, @tactics_ext2.name_conflict_tac, (x7173 : @tactics.Goal) => @tactics_ext2.type_then(t7172, (x7169 : @kernel.Term) => @tactics.exists_tac(x7169), x7173), t7175, (x7174 : @tactics.Goal) => @tactics_ext2.und(5L, x7174), @calc_rat.real_arith_tac])
  thm_store.set("path_symm", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, ∀ y : A, euclid_path_component(U, x, y) → euclid_path_component(U, y, x)"), t7192))
}

///|
/// path_symm_eq
fn step_273() -> Unit raise {
  let t7193 = @list.List([@meson.meson_tac(@list.List([thm_store.get("path_symm")]))])
  thm_store.set("path_symm_eq", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, ∀ y : A, euclid_path_component(U, x, y) == euclid_path_component(U, y, x)"), t7193))
}

///|
/// path_trans
fn step_274() -> Unit raise {
  let t7278 = @simp.asm_rewrite_tac(@list.List([]))
  let t7279 = @tactics.disch_then(fn(x7276 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_5 = x7276
    @simp.rewrite_tac(@list.List([t_5]))
  })
  let t7280 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t7281 = @tactics.disch_then(fn(x7274 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_4 = x7274
    @simp.rewrite_tac(@list.List([t_4]))
  })
  let t7271 = @term_syntax.parse_term("!((x' : Real) + ((b : Real) - (a' : Real)) < b)")
  let t7282 = @simp.asm_rewrite_tac(@list.List([]))
  let t7267 = @term_syntax.parse_term("(x' : Real) + ((b : Real) - (a' : Real))")
  let t7283 = @tactics_ext2.cho(2L)
  let t7284 = @simp.asm_rewrite_tac(@list.List([]))
  let t7261 = @term_syntax.parse_term("(a' : Real) < (b' : Real) && (a : Real) < (b : Real) && b <= (x' : Real) && x' <= b' + (b - a')")
  let t7285 = @simp.asm_rewrite_tac(@list.List([]))
  let t7259 = @term_syntax.parse_term("(a' : Real) - (b : Real) + (x' : Real)")
  let t7286 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@trivia.thm("o_DEF")])))
  let t7287 = @tactics_ext2.rewr(4L)
  let t7253 = @term_syntax.parse_term("!((x' : Real) < (b : Real))")
  let t7288 = @tactics_ext2.cho(2L)
  let t7289 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : A)"))
  let t7290 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7291 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t7292 = @simp.rewrite_tac(@list.List([thm_store.get("joinf"), @sets.thm("IMAGE"), @sets.thm("IN_IMAGE")]))
  let t7250 = @term_syntax.parse_term("IMAGE(euclid_joinf((f : (Real) -> _), o((f' : (Real) -> _), op_plus((a' : Real) - (b : Real))), b), {(t : Real) | b <= t && t <= (b' : Real) + (b - a')}) == IMAGE(f', {(t : Real) | a' <= t && t <= b'})")
  let t7293 = @simp.asm_rewrite_tac(@list.List([]))
  let t7294 = @tactics_ext2.use_(0L, @drule.match_mp(@sets.thm("SUBSET_TRANS")))
  let t7295 = @tactics_ext2.join(0L, 5L)
  let t7296 = @tactics_ext2.kill(1L)
  let t7297 = @meson.meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (b : Real) → a <= b"))]))
  let t7298 = @tactics.disch_then(@tactics.choose_then((x7246 : @kernel.Thm) => @tactics.mp_tac(x7246)))
  let t7299 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7244 = @term_syntax.parse_term("SUBSET(IMAGE((f : (Real) -> _), {(t : Real) | (a : Real) <= t && t < (b : Real)}), IMAGE(f, {(t : Real) | a <= t && t <= b}))")
  let t7300 = @tactics.disch_then(fn(x7242 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_3 = x7242
    @simp.rewrite_tac(@list.List([t_3]))
  })
  let t7301 = @simp.asm_rewrite_tac(@list.List([]))
  let t7240 = @term_syntax.parse_term("(x' : _)")
  let t7302 = @tactics_ext2.cho(2L)
  let t7303 = @meson.asm_meson_tac(@list.List([]))
  let t7304 = @tactics_ext2.rewr(4L)
  let t7305 = @tactics_ext2.cho(2L)
  let t7306 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7307 = @tactics.x_gen_tac(@term_syntax.parse_term("(t : A)"))
  let t7308 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t7309 = @simp.rewrite_tac(@list.List([thm_store.get("joinf"), @sets.thm("IMAGE"), @sets.thm("IN_IMAGE")]))
  let t7233 = @term_syntax.parse_term("IMAGE(euclid_joinf((f : (Real) -> _), o((f' : (Real) -> _), op_plus((a' : Real) - (b : Real))), b), {(t : Real) | (a : Real) <= t && t < b}) == IMAGE(f, {(t : Real) | a <= t && t < b})")
  let t7310 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE_UNION"), thm_store.get("union_subset")]))
  let t7311 = @tactics.disch_then(fn(x7231 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_2 = x7231
    @simp.rewrite_tac(@list.List([@equal.gsym(t_2)]))
  })
  let t7312 = @tactics_ext2.use_(2L, @drule.match_mp(thm_store.get("union_closed_interval")))
  let t7313 = @simp.asm_rewrite_tac(@list.List([]))
  let t7228 = @term_syntax.parse_term("(a' : Real) < (b' : Real) && (a : Real) < (b : Real)")
  let t7226 = @term_syntax.parse_term("(a : Real) <= (b : Real) && b <= (b' : Real) + (b - (a' : Real))")
  let t7314 = @simp.asm_rewrite_tac(@list.List([]))
  let t7315 = @tactics.disch_then(fn(x7224 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x7224
    @simp.rewrite_tac(@list.List([t_1]))
  })
  let t7222 = @term_syntax.parse_term("(a' : Real) - (b : Real) + ((b' : Real) + (b - a')) == b'")
  let t7316 = @tactics.disch_then(fn(x7220 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x7220
    @simp.rewrite_tac(@list.List([t]))
  })
  let t7317 = @simp.asm_rewrite_tac(@list.List([]))
  let t7218 = @term_syntax.parse_term("(a' : Real) < (b' : Real) && (a : Real) < (b : Real)")
  let t7216 = @term_syntax.parse_term("!((b' : Real) + ((b : Real) - (a' : Real)) < b)")
  let t7318 = @simp.rewrite_tac(@list.List([thm_store.get("joinf"), @trivia.thm("o_DEF")]))
  let t7319 = @simp.asm_rewrite_tac(@list.List([]))
  let t7320 = @simp.rewrite_tac(@list.List([thm_store.get("joinf"), @trivia.thm("o_DEF")]))
  let t7321 = @tactics_ext2.and_(0L)
  let t7322 = @tactics_ext2.and_(0L)
  let t7323 = @tactics_ext2.and_(1L)
  let t7324 = @tactics_ext2.and_(1L)
  let t7325 = @simp.asm_rewrite_tac(@list.List([]))
  let t7326 = @simp.rewrite_tac(@list.List([@trivia.thm("o_DEF")]))
  let t7327 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("UNIV"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7328 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_top"), thm_store.get("metric_real"), thm_store.get("metric_euclidean"), thm_store.get("metric_euclid"), thm_store.get("metric_hausdorff"), @equal.gsym(thm_store.get("top_of_metric_unions")), thm_store.get("open_ball_open")]))
  let t7329 = @simp.rewrite_tac(@list.List([thm_store.get("add_cont")]))
  let t7330 = @simp.asm_rewrite_tac(@list.List([thm_store.get("top_of_metric_top"), thm_store.get("metric_real"), thm_store.get("metric_euclidean"), thm_store.get("metric_euclid"), thm_store.get("metric_hausdorff"), @equal.gsym(thm_store.get("top_of_metric_unions")), thm_store.get("open_ball_open")]))
  let t7212 = @term_syntax.parse_term("euclid_top_of_metric((UNIV, euclid_d_real))")
  let t7331 = @tactics_ext2.imatch_mp_tac(thm_store.get("continuous_comp"))
  let t7332 = @simp.asm_rewrite_tac(@list.List([]))
  let t7333 = @tactics_ext2.imatch_mp_tac(thm_store.get("joinf_cont"))
  let t7207 = @term_syntax.parse_term("(b' : Real) + ((b : Real) - (a' : Real))")
  let t7202 = @term_syntax.parse_term("(a : _)")
  let t7197 = @term_syntax.parse_term("euclid_joinf((f : (Real) -> _), o((f' : (Real) -> _), op_plus((a' : Real) - (b : Real))), b)")
  let t7334 = @tactics_ext2.cho(1L)
  let t7335 = @tactics_ext2.cho(1L)
  let t7336 = @tactics_ext2.cho(1L)
  let t7337 = @tactics_ext2.cho(0L)
  let t7338 = @tactics_ext2.cho(0L)
  let t7339 = @tactics_ext2.cho(0L)
  let t7340 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("path_component")])), @tactics_ext.disch_all_tac, t7339, t7338, t7337, t7336, t7335, t7334, (x7198 : @tactics.Goal) => @tactics_ext2.type_then(t7197, (x7194 : @kernel.Term) => @tactics.exists_tac(x7194), x7198), (x7203 : @tactics.Goal) => @tactics_ext2.type_then(t7202, (x7199 : @kernel.Term) => @tactics.exists_tac(x7199), x7203), (x7208 : @tactics.Goal) => @tactics_ext2.type_then(t7207, (x7204 : @kernel.Term) => @tactics.exists_tac(x7204), x7208), @tactics.conj_tac, t7333, t7332, @tactics.conj_tac, t7331, (x7213 : @tactics.Goal) => @tactics_ext2.type_then(t7212, (x7209 : @kernel.Term) => @tactics.exists_tac(x7209), x7213), t7330, t7329, t7328, t7327, t7326, @tactics_ext2.reduce_tac, t7325, @tactics.conj_tac, t7324, t7323, t7322, t7321, (x7214 : @tactics.Goal) => @tactics_ext2.und(5L, x7214), (x7215 : @tactics.Goal) => @tactics_ext2.und(3L, x7215), @calc_rat.real_arith_tac, @tactics.conj_tac, t7320, t7319, @tactics.conj_tac, t7318, (x7217 : @tactics.Goal) => @tactics_ext2.type_then(t7216, @tactics_ext.subgoal_tac, x7217), (x7219 : @tactics.Goal) => @tactics_ext2.type_then(t7218, @tactics_ext.subgoal_tac, x7219), t7317, @calc_rat.real_arith_tac, t7316, (x7223 : @tactics.Goal) => @tactics_ext2.type_then(t7222, @tactics_ext.subgoal_tac, x7223), @calc_rat.real_arith_tac, t7315, t7314, (x7227 : @tactics.Goal) => @tactics_ext2.type_then(t7226, @tactics_ext.subgoal_tac, x7227), (x7229 : @tactics.Goal) => @tactics_ext2.type_then(t7228, @tactics_ext.subgoal_tac, x7229), t7313, @calc_rat.real_arith_tac, @tactics.disch_tac, t7312, (x7230 : @tactics.Goal) => @tactics_ext2.und(2L, x7230), t7311, t7310, @tactics.conj_tac, (x7234 : @tactics.Goal) => @tactics_ext2.type_then(t7233, @tactics_ext.subgoal_tac, x7234), t7309, t7308, t7307, t7306, @tactics.eq_tac, @tactics_ext.disch_all_tac, t7305, (x7235 : @tactics.Goal) => @tactics_ext2.und(2L, x7235), @tactics_ext.disch_all_tac, t7304, t7303, @tactics_ext.disch_all_tac, t7302, (x7236 : @tactics.Goal) => @tactics_ext2.und(2L, x7236), @tactics_ext.disch_all_tac, (x7241 : @tactics.Goal) => @tactics_ext2.type_then(t7240, (x7237 : @kernel.Term) => @tactics.exists_tac(x7237), x7241), t7301, t7300, (x7245 : @tactics.Goal) => @tactics_ext2.type_then(t7244, @tactics_ext.subgoal_tac, x7245), t7299, @tactics.gen_tac, t7298, t7297, t7296, (x7249 : @tactics.Goal) => @tactics_ext2.und(0L, x7249), @tactics_ext.disch_all_tac, t7295, t7294, t7293, (x7251 : @tactics.Goal) => @tactics_ext2.type_then(t7250, @tactics_ext.subgoal_tac, x7251), t7292, t7291, t7290, @tactics_ext2.name_conflict_tac, t7289, @tactics.eq_tac, @tactics_ext.disch_all_tac, t7288, (x7252 : @tactics.Goal) => @tactics_ext2.und(2L, x7252), @tactics_ext.disch_all_tac, (x7254 : @tactics.Goal) => @tactics_ext2.type_then(t7253, @tactics_ext.subgoal_tac, x7254), (x7255 : @tactics.Goal) => @tactics_ext2.und(2L, x7255), @calc_rat.real_arith_tac, @tactics.disch_tac, t7287, t7286, (x7260 : @tactics.Goal) => @tactics_ext2.type_then(t7259, (x7256 : @kernel.Term) => @tactics.exists_tac(x7256), x7260), t7285, (x7262 : @tactics.Goal) => @tactics_ext2.type_then(t7261, @tactics_ext.subgoal_tac, x7262), t7284, @calc_rat.real_arith_tac, @tactics_ext.disch_all_tac, t7283, (x7263 : @tactics.Goal) => @tactics_ext2.und(2L, x7263), @tactics_ext.disch_all_tac, (x7268 : @tactics.Goal) => @tactics_ext2.type_then(t7267, (x7264 : @kernel.Term) => @tactics.exists_tac(x7264), x7268), t7282, @tactics_ext2.subconj_tac, (x7269 : @tactics.Goal) => @tactics_ext2.und(2L, x7269), (x7270 : @tactics.Goal) => @tactics_ext2.und(3L, x7270), @calc_rat.real_arith_tac, @tactics_ext.disch_all_tac, (x7272 : @tactics.Goal) => @tactics_ext2.type_then(t7271, @tactics_ext.subgoal_tac, x7272), (x7273 : @tactics.Goal) => @tactics_ext2.und(5L, x7273), @calc_rat.real_arith_tac, t7281, t7280, @tactics.ap_term_tac, @calc_rat.real_arith_tac, t7279, t7278])
  thm_store.set("path_trans", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, ∀ y : A, ∀ z : A, euclid_path_component(U, x, y) && euclid_path_component(U, y, z) → euclid_path_component(U, x, z)"), t7340))
}

///|
/// loc_path_conn
fn step_275() -> Unit raise {
  thm_store.set("loc_path_conn", @misc_defs_and_lemmas.euclid_def(@term_syntax.parse_term("(loc_path_conn : (((A) -> Bool) -> Bool) -> Bool)((U : ((A) -> Bool) -> Bool)) == (∀ A : (A) -> Bool, ∀ x : A, U(A) && A(x) → U(euclid_path_component(euclid_induced_top(U, A), x)))")))
}

///|
/// path_eq_conn
fn step_276() -> Unit raise {
  let t7449 = @meson.asm_meson_tac(@list.List([]))
  let t7450 = @meson.asm_meson_tac(@list.List([]))
  let t7451 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t7452 = @tactics_ext2.imatch_mp_tac(thm_store.get("path_refl"))
  let t7453 = @analysis.expand_tac("A")
  let t7447 = @term_syntax.parse_term("(A : (_) -> _)((x : _))")
  let t7454 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t7455 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t7445 = @term_syntax.parse_term("(x : _)")
  let t7456 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([thm_store.get("EQ_EMPTY")])))
  let t7457 = @tactics.then_tac((x7440 : @tactics.Goal) => @tactics_ext2.und(8L, x7440), @tactics_ext.disch_all_tac)
  let t7458 = @meson.asm_meson_tac(@list.List([]))
  let t7459 = @tactics_ext2.use_(5L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t7460 = @tactics.disch_then(@tactics.disj_cases_tac)
  let t7461 = @tactics_ext2.rewr(5L)
  let t7462 = @meson.asm_meson_tac(@list.List([]))
  let t7463 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t7464 = @tactics_ext2.imatch_mp_tac(thm_store.get("path_refl"))
  let t7465 = @simp.asm_rewrite_tac(@list.List([@sets.thm("DIFF"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7437 = @term_syntax.parse_term("euclid_path_component((U : ((_) -> Bool) -> Bool), (x' : _))")
  let t7432 = @term_syntax.parse_term("(x' : _)")
  let t7466 = @tactics_ext2.left_tac("x")
  let t7467 = @tactics_ext2.left_tac("x")
  let t7468 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t7469 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7470 = @analysis.expand_tac("B")
  let t7471 = @simp.asm_rewrite_tac(@list.List([]))
  let t7427 = @term_syntax.parse_term("(A : (_) -> _)((x' : _))")
  let t7472 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), @sets.thm("UNION"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7473 = @meson.meson_tac(@list.List([]))
  let t7474 = @simp.rewrite_tac(@list.List([@sets.thm("DIFF"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7475 = @tactics_ext2.rewr(10L)
  let t7476 = @tactics_ext2.use_(10L, @drule.match_mp(thm_store.get("path_trans")))
  let t7477 = @tactics_ext2.join(11L, 10L)
  let t7478 = @tactics_ext2.use_(10L, @simp.once_rewrite_rule(@list.List([thm_store.get("path_symm_eq")])))
  let t7479 = @analysis.expand_tac("A")
  let t7480 = @tactics_ext2.rewr(10L)
  let t7481 = @tactics_ext2.and_(12L)
  let t7482 = @tactics_ext2.cho(12L)
  let t7483 = @tactics_ext2.and_(10L)
  let t7484 = @tactics_ext2.left_tac("u")
  let t7485 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t7486 = @simp.rewrite_tac(@list.List([@sets.thm("UNIONS"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7487 = @analysis.expand_tac("B")
  let t7488 = @tactics_ext2.and_(10L)
  let t7489 = @tactics_ext2.use_(10L, @simp.rewrite_rule(@list.List([@sets.thm("INTER"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t7490 = @simp.rewrite_tac(@list.List([thm_store.get("EQ_EMPTY")]))
  let t7491 = @meson.asm_meson_tac(@list.List([]))
  let t7492 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([@sets.thm("DIFF"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t7493 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t7494 = @tactics_ext2.and_(12L)
  let t7495 = @simp.asm_simp_tac(@list.List([thm_store.get("top_univ")]))
  let t7496 = @tactics.disch_then(@tactics.match_mp_tac)
  let t7497 = @simp.asm_simp_tac(@list.List([thm_store.get("induced_top_unions")]))
  let t7420 = @term_syntax.parse_term("(x'' : _)")
  let t7498 = @tactics_ext2.use_(0L, (x7415 : @kernel.Thm) => @equal.conv_rule(@tactics_ext2.name_conflict_conv, x7415))
  let t7413 = @term_syntax.parse_term("UNIONS((U : ((_) -> Bool) -> Bool))")
  let t7499 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("loc_path_conn")])))
  let t7500 = @simp.asm_rewrite_tac(@list.List([]))
  let t7501 = @tactics_ext2.cho(12L)
  let t7502 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t7503 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE")]))
  let t7504 = @tactics.then_tac((x7408 : @tactics.Goal) => @tactics_ext2.und(12L, x7408), @tactics.disch_then(@tactics_ext2.imatch_mp_tac))
  let t7505 = @tactics.then_tac((x7407 : @tactics.Goal) => @tactics_ext2.und(10L, x7407), @tactics_ext.disch_all_tac)
  let t7399 = @term_syntax.parse_term("IMAGE((z : _) => euclid_path_component((U : ((_) -> Bool) -> Bool), z), DIFF((Z : (_) -> Bool), (A : (_) -> Bool)))")
  let t7400 = @term_syntax.parse_term("({} : (A) -> Bool)")
  let t7405 = @list.List([@term_syntax.parse_term("({} : (A) -> Bool)"), t7400, t7399])
  let t7506 = @tactics_ext2.with_(1L, @simp.rewrite_rule(@list.List([thm_store.get("topology")])))
  let t7507 = @analysis.expand_tac("B")
  let t7508 = @simp.asm_rewrite_tac(@list.List([]))
  let t7509 = @tactics_ext2.rewr(8L)
  let t7510 = @meson.asm_meson_tac(@list.List([]))
  let t7511 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t7397 = @term_syntax.parse_term("UNIONS((U : ((_) -> Bool) -> Bool), (x : _))")
  let t7512 = @simp.asm_simp_tac(@list.List([thm_store.get("top_univ")]))
  let t7513 = @simp.asm_simp_tac(@list.List([thm_store.get("induced_top_unions")]))
  let t7394 = @term_syntax.parse_term("(x : _)")
  let t7388 = @term_syntax.parse_term("UNIONS((U : ((_) -> Bool) -> Bool))")
  let t7514 = @tactics_ext2.with_(0L, @simp.rewrite_rule(@list.List([thm_store.get("loc_path_conn")])))
  let t7382 = @term_syntax.parse_term("(U : ((_) -> Bool) -> Bool)((A : (_) -> Bool)) && U((B : (_) -> Bool)) && INTER(A, B) == {} && SUBSET((Z : (_) -> Bool), UNION(A, B))")
  let t7380 = @term_syntax.parse_term("(B : _)")
  let t7374 = @term_syntax.parse_term("(B : (_) -> Bool) == UNIONS(IMAGE((z : _) => euclid_path_component((U : ((_) -> Bool) -> Bool), z), DIFF((Z : (_) -> Bool), (A : (_) -> Bool))))")
  let t7372 = @term_syntax.parse_term("(A : (_) -> Bool) == euclid_path_component((U : ((_) -> Bool) -> Bool), (x : _))")
  let t7370 = @term_syntax.parse_term("euclid_path_component((U : ((_) -> Bool) -> Bool), (x : _))")
  let t7515 = @tactics.then_tac((x7365 : @tactics.Goal) => @tactics_ext2.und(2L, x7365), @tactics_ext.disch_all_tac)
  let t7516 = @tactics_ext2.use_(2L, @simp.rewrite_rule(@list.List([thm_store.get("connected")])))
  let t7517 = @tactics.then_tac((x7364 : @tactics.Goal) => @tactics_ext2.und(2L, x7364), @tactics_ext.disch_all_tac)
  let t7518 = @tactics_ext2.cho(2L)
  let t7519 = @simp.rewrite_tac(@list.List([thm_store.get("component_DEF")]))
  let t7520 = @simp.asm_rewrite_tac(@list.List([]))
  let t7361 = @term_syntax.parse_term("(b : _)")
  let t7521 = @simp.asm_rewrite_tac(@list.List([]))
  let t7355 = @term_syntax.parse_term("(a : _)")
  let t7522 = @simp.rewrite_tac(@list.List([@sets.thm("IMAGE"), @sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7523 = @simp.asm_rewrite_tac(@list.List([thm_store.get("connect_real")]))
  let t7350 = @term_syntax.parse_term("euclid_top_of_metric((UNIV, euclid_d_real))")
  let t7524 = @tactics_ext2.imatch_mp_tac(thm_store.get("connect_image"))
  let t7345 = @term_syntax.parse_term("IMAGE((f : (Real) -> _), {(t : Real) | (a : Real) <= t && t <= (b : Real)})")
  let t7525 = @simp.rewrite_tac(@list.List([thm_store.get("component_DEF")]))
  let t7526 = @tactics.then_tac((x7341 : @tactics.Goal) => @tactics_ext2.und(2L, x7341), @tactics_ext.disch_all_tac)
  let t7527 = @tactics_ext2.cho(2L)
  let t7528 = @tactics_ext2.cho(2L)
  let t7529 = @tactics_ext2.cho(2L)
  let t7530 = @simp.rewrite_tac(@list.List([thm_store.get("path_component")]))
  let t7531 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : A)"))
  let t7532 = @list.List([@tactics_ext.disch_all_tac, @tactics.match_mp_tac(@class.thm("EQ_EXT")), t7531, @tactics.eq_tac, t7530, @tactics_ext.disch_all_tac, t7529, t7528, t7527, t7526, t7525, (x7346 : @tactics.Goal) => @tactics_ext2.type_then(t7345, (x7342 : @kernel.Term) => @tactics.exists_tac(x7342), x7346), @tactics.conj_tac, t7524, @tactics_ext2.name_conflict_tac, (x7351 : @tactics.Goal) => @tactics_ext2.type_then(t7350, (x7347 : @kernel.Term) => @tactics.exists_tac(x7347), x7351), t7523, t7522, @tactics.conj_tac, (x7356 : @tactics.Goal) => @tactics_ext2.type_then(t7355, (x7352 : @kernel.Term) => @tactics.exists_tac(x7352), x7356), t7521, (x7357 : @tactics.Goal) => @tactics_ext2.und(3L, x7357), @calc_rat.real_arith_tac, (x7362 : @tactics.Goal) => @tactics_ext2.type_then(t7361, (x7358 : @kernel.Term) => @tactics.exists_tac(x7358), x7362), t7520, (x7363 : @tactics.Goal) => @tactics_ext2.und(3L, x7363), @calc_rat.real_arith_tac, t7519, @tactics_ext.disch_all_tac, t7518, t7517, t7516, t7515, (x7371 : @tactics.Goal) => @tactics_ext2.type_then(t7370, fn(x7369 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7366 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(5L, x7366))((fn(x7367 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7368 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7367, x7368)
      }
    })(x7369))
  }, x7371), (x7373 : @tactics.Goal) => @tactics_ext2.type_then(t7372, @simp.abbrev_tac, x7373), (x7375 : @tactics.Goal) => @tactics_ext2.type_then(t7374, @simp.abbrev_tac, x7375), (x7381 : @tactics.Goal) => @tactics_ext2.type_then(t7380, fn(x7379 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7376 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(5L, x7376))((fn(x7377 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7378 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7377, x7378)
      }
    })(x7379))
  }, x7381), (x7383 : @tactics.Goal) => @tactics_ext2.type_then(t7382, @tactics_ext.subgoal_tac, x7383), t7514, (x7389 : @tactics.Goal) => @tactics_ext2.type_then(t7388, fn(x7387 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7384 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(8L, x7384))((fn(x7385 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7386 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7385, x7386)
      }
    })(x7387))
  }, x7389), (x7395 : @tactics.Goal) => @tactics_ext2.type_then(t7394, fn(x7393 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7390 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(8L, x7390))((fn(x7391 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7392 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7391, x7392)
      }
    })(x7393))
  }, x7395), (x7396 : @tactics.Goal) => @tactics_ext2.und(8L, x7396), t7513, t7512, (x7398 : @tactics.Goal) => @tactics_ext2.type_then(t7397, @tactics_ext.subgoal_tac, x7398), t7511, t7510, @tactics_ext.disch_all_tac, t7509, t7508, @tactics.conj_tac, t7507, t7506, (x7406 : @tactics.Goal) => @tactics_ext2.typel_then(t7405, fn(x7404 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x7401 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(10L, x7401))((fn(x7402 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7403 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x7402, x7403)
      }
    })(x7404))
  }, x7406), t7505, t7504, t7503, t7502, @tactics_ext2.name_conflict_tac, @tactics_ext.disch_all_tac, t7501, t7500, t7499, (x7414 : @tactics.Goal) => @tactics_ext2.type_then(t7413, fn(x7412 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7409 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x7409))((fn(x7410 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7411 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7410, x7411)
      }
    })(x7412))
  }, x7414), t7498, (x7421 : @tactics.Goal) => @tactics_ext2.type_then(t7420, fn(x7419 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7416 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(0L, x7416))((fn(x7417 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7418 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7417, x7418)
      }
    })(x7419))
  }, x7421), (x7422 : @tactics.Goal) => @tactics_ext2.und(0L, x7422), t7497, t7496, t7495, t7494, t7493, t7492, t7491, @tactics.conj_tac, t7490, @tactics_ext.disch_all_tac, t7489, t7488, (x7423 : @tactics.Goal) => @tactics_ext2.und(10L, x7423), t7487, t7486, t7485, t7484, @tactics_ext.disch_all_tac, t7483, t7482, t7481, t7480, (x7424 : @tactics.Goal) => @tactics_ext2.und(11L, x7424), t7479, t7478, @tactics.disch_tac, t7477, t7476, t7475, (x7425 : @tactics.Goal) => @tactics_ext2.und(10L, x7425), (x7426 : @tactics.Goal) => @tactics_ext2.und(12L, x7426), t7474, t7473, t7472, @tactics_ext.disch_all_tac, (x7428 : @tactics.Goal) => @tactics_ext2.type_then(t7427, @class.asm_cases_tac, x7428), t7471, @tactics.disj2_tac, t7470, t7469, t7468, t7467, t7466, (x7433 : @tactics.Goal) => @tactics_ext2.type_then(t7432, (x7429 : @kernel.Term) => @tactics.exists_tac(x7429), x7433), (x7438 : @tactics.Goal) => @tactics_ext2.type_then(t7437, (x7434 : @kernel.Term) => @tactics.exists_tac(x7434), x7438), t7465, t7464, t7463, t7462, @tactics.disch_tac, t7461, (x7439 : @tactics.Goal) => @tactics_ext2.und(5L, x7439), t7460, t7459, t7458, t7457, t7456, (x7446 : @tactics.Goal) => @tactics_ext2.type_then(t7445, fn(x7444 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7441 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(10L, x7441))((fn(x7442 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7443 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7442, x7443)
      }
    })(x7444))
  }, x7446), t7455, t7454, (x7448 : @tactics.Goal) => @tactics_ext2.type_then(t7447, @tactics_ext.subgoal_tac, x7448), t7453, t7452, t7451, t7450, t7449])
  thm_store.set("path_eq_conn", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, euclid_loc_path_conn(U) && euclid_topology_(U) → euclid_path_component(U, x) == euclid_component(U, x)"), t7532))
}

///|
/// open_ball_star
fn step_277() -> Unit raise {
  let t7549 = @equal.gsym(@realax.thm("REAL_MUL_LID"))
  let t7550 = @calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= (a : Real) → a < (C : Real) → b < C"))
  let t7551 = @meson.asm_meson_tac(@list.List([thm_store.get("norm_scale_vec"), @calc_rat.real_arith(@term_syntax.parse_term("real_of_num(0) <= (t : Real) && t <= real_of_num(1) → abs(real_of_num(1) - t) <= real_of_num(1)")), t7550, t7549, @real.thm("REAL_LE_RMUL"), thm_store.get("d_euclid_pos")]))
  let t7552 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_scale_closure")]))
  let t7540 = @term_syntax.parse_term("euclid_euclid_scale((t : Real), (x : (Num) -> Real))")
  let t7541 = @term_syntax.parse_term("euclid_euclid_scale(real_of_num(1) - (t : Real), (y : (Num) -> Real))")
  let t7546 = @list.List([@term_syntax.parse_term("euclid_euclid_scale(real_of_num(1) - (t : Real), (x : (Num) -> Real))"), t7541, t7540])
  let t7553 = @tactics.assume_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("metric_translate_LEFT")))
  let t7554 = @simp.gen_rewrite_tac(fn(x7539 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x7533 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s7534 = @equal.land_conv(x7533)
      fn(x7535 : @kernel.Term) -> @kernel.Thm raise {
        s7534(x7535)
      }
    })((fn(x7536 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s7537 = @equal.land_conv(x7536)
      fn(x7538 : @kernel.Term) -> @kernel.Thm raise {
        s7537(x7538)
      }
    })(x7539))
  }, @list.List([@equal.gsym(thm_store.get("trivial_lin_combo"))]))
  let t7555 = @simp.asm_simp_tac(@list.List([thm_store.get("euclid_scale_closure"), thm_store.get("euclid_add_closure")]))
  let t7556 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])), @tactics_ext.disch_all_tac, t7555, t7554, t7553, (x7547 : @tactics.Goal) => @tactics_ext2.typel_then(t7546, fn(x7545 : @list.List[@kernel.Term]) -> (@tactics.Tactic) {
    ((x7542 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(5L, x7542))((fn(x7543 : @list.List[@kernel.Term]) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7544 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.ispecl(x7543, x7544)
      }
    })(x7545))
  }, x7547), (x7548 : @tactics.Goal) => @tactics_ext2.und(5L, x7548), t7552, t7551])
  thm_store.set("open_ball_star", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : (Num) -> Real, ∀ r : Real, ∀ y : (Num) -> Real, ∀ t : Real, ∀ n : Num, euclid_open_ball((euclid_euclid(n), euclid_d_euclid), x, r, y) && real_of_num(0) <= t && t <= real_of_num(1) → euclid_open_ball((euclid_euclid(n), euclid_d_euclid), x, r, euclid_euclid_scale(t, x) + euclid_euclid_scale(real_of_num(1) - t, y))"), t7556))
}

///|
/// open_ball_path
fn step_278() -> Unit raise {
  let t7570 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_star")]))
  let t7571 = @tactics.disch_then(fn(x7568 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x7568
    @simp.rewrite_tac(@list.List([t]))
  })
  let t7572 = @meson.asm_meson_tac(@list.List([thm_store.get("metric_euclid"), thm_store.get("open_ball_subset")]))
  let t7573 = @tactics_ext2.imatch_mp_tac(thm_store.get("metric_subspace"))
  let t7574 = @tactics_ext2.imatch_mp_tac(@equal.gsym(thm_store.get("top_of_metric_unions")))
  let t7566 = @term_syntax.parse_term("UNIONS(euclid_top_of_metric((euclid_open_ball((euclid_euclid((n : Num)), euclid_d_euclid), (x : (Num) -> Real), (r : Real)), euclid_d_euclid))) == euclid_open_ball((euclid_euclid(n), euclid_d_euclid), x, r)")
  let t7575 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7576 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), thm_store.get("Q_ELIM_THM''")]))
  let t7577 = @tactics.then_tac(@tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT")), @tactics.beta_tac)
  let t7578 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @misc_defs_and_lemmas.thm("euclid_scale")]))
  let t7579 = @tactics.then_tac(@tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT")), @tactics.beta_tac)
  let t7580 = @simp.rewrite_tac(@list.List([@misc_defs_and_lemmas.thm("euclid_plus"), @misc_defs_and_lemmas.thm("euclid_scale")]))
  let t7581 = @simp.asm_rewrite_tac(@list.List([]))
  let t7582 = @tactics_ext2.imatch_mp_tac(thm_store.get("continuous_lin_combo"))
  let t7583 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_top"), thm_store.get("metric_euclid"), thm_store.get("open_ball_open")]))
  let t7584 = @tactics_ext2.imatch_mp_tac(thm_store.get("continuous_induced"))
  let t7585 = @simp.asm_rewrite_tac(@list.List([]))
  let t7586 = @simp.asm_rewrite_tac(@list.List([]))
  let t7587 = @tactics_ext2.use_(0L, @simp.rewrite_rule(@list.List([thm_store.get("open_ball"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t7564 = @term_syntax.parse_term("euclid_euclid((n : Num), (x : (Num) -> Real)) && euclid_euclid(n, (y : (Num) -> Real))")
  let t7588 = @meson.asm_meson_tac(@list.List([thm_store.get("open_ball_subset"), thm_store.get("metric_euclid"), thm_store.get("top_of_metric_induced")]))
  let t7562 = @term_syntax.parse_term("euclid_top_of_metric((euclid_open_ball((euclid_euclid((n : Num)), euclid_d_euclid), (x : (Num) -> Real), (r : Real)), euclid_d_euclid)) == euclid_induced_top(euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid)), euclid_open_ball((euclid_euclid(n), euclid_d_euclid), x, r))")
  let t7589 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(1)"))
  let t7590 = @tactics.exists_tac(@term_syntax.parse_term("real_of_num(0)"))
  let t7560 = @term_syntax.parse_term("(t : Real) => euclid_euclid_scale(t, (x : (Num) -> Real)) + euclid_euclid_scale(real_of_num(1) - t, (y : (Num) -> Real))")
  let t7591 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("path_component")])), @tactics_ext.disch_all_tac, (x7561 : @tactics.Goal) => @tactics_ext2.type_then(t7560, (x7557 : @kernel.Term) => @tactics.exists_tac(x7557), x7561), t7590, t7589, @tactics_ext2.reduce_tac, (x7563 : @tactics.Goal) => @tactics_ext2.type_then(t7562, @tactics_ext.subgoal_tac, x7563), t7588, @tactics.disch_tac, (x7565 : @tactics.Goal) => @tactics_ext2.type_then(t7564, @tactics_ext.subgoal_tac, x7565), t7587, t7586, @tactics_ext.disch_all_tac, @tactics.conj_tac, t7585, t7584, t7583, t7582, t7581, @tactics.conj_tac, t7580, t7579, @tactics_ext2.reduce_tac, @tactics.conj_tac, t7578, t7577, @tactics_ext2.reduce_tac, t7576, t7575, (x7567 : @tactics.Goal) => @tactics_ext2.type_then(t7566, @tactics_ext.subgoal_tac, x7567), t7574, t7573, t7572, t7571, t7570])
  thm_store.set("open_ball_path", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : (Num) -> Real, ∀ r : Real, ∀ y : (Num) -> Real, ∀ n : Num, euclid_open_ball((euclid_euclid(n), euclid_d_euclid), x, r, y) → euclid_path_component(euclid_top_of_metric((euclid_open_ball((euclid_euclid(n), euclid_d_euclid), x, r), euclid_d_euclid)), y, x)"), t7591))
}

///|
/// path_domain
fn step_279() -> Unit raise {
  let t7643 = @meson.asm_meson_tac(@list.List([]))
  let t7644 = @simp.rewrite_tac(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")]))
  let t7645 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t7646 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), thm_store.get("Q_ELIM_THM''")]))
  let t7647 = @simp.asm_rewrite_tac(@list.List([]))
  let t7640 = @term_syntax.parse_term("(b : _)")
  let t7635 = @term_syntax.parse_term("(a : _)")
  let t7630 = @term_syntax.parse_term("(f : _)")
  let t7648 = @tactics_ext2.cho(0L)
  let t7649 = @tactics_ext2.cho(0L)
  let t7650 = @tactics_ext2.cho(0L)
  let t7651 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= b && ((a : Real) < b → a <= b)"))]))
  let t7652 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t7653 = @tactics_ext2.use_(8L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= (x' : Real) → !(x' < b)"))))
  let t7654 = @simp.asm_rewrite_tac(@list.List([]))
  let t7655 = @tactics_ext2.use_(7L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (x' : Real) → !(x' < a)"))))
  let t7656 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(x' : Real) < (b : Real) → x' <= b"))]))
  let t7657 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t7658 = @tactics_ext2.use_(7L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= (x' : Real) → !(x' < a)"))))
  let t7659 = @tactics_ext2.rewr(4L)
  let t7660 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x' : Real) < (b : Real) || b <= x'")))
  let t7661 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) <= a && (a < (b : Real) → a <= b)"))]))
  let t7662 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t7663 = @tactics.disj_cases_tac(@calc_rat.real_arith(@term_syntax.parse_term("(x' : Real) < (a : Real) || a <= x'")))
  let t7625 = @term_syntax.parse_term("(x' : _)")
  let t7619 = @term_syntax.parse_term("(b : _)")
  let t7613 = @term_syntax.parse_term("(a : _)")
  let t7664 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("IN"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'")])))
  let t7665 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), thm_store.get("Q_ELIM_THM''")])))
  let t7666 = @simp.rewrite_tac(@list.List([@sets.thm("IN_UNIV")]))
  let t7667 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), thm_store.get("Q_ELIM_THM''"), thm_store.get("joinf")]))
  let t7668 = @simp.asm_rewrite_tac(@list.List([thm_store.get("joinf"), @calc_rat.real_arith(@term_syntax.parse_term("!((b : Real) < b)"))]))
  let t7669 = @tactics_ext2.use_(1L, @drule.match_mp(@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (b : Real) → !(b < a)"))))
  let t7670 = @simp.asm_rewrite_tac(@list.List([thm_store.get("joinf"), @calc_rat.real_arith(@term_syntax.parse_term("!((a : Real) < a)"))]))
  let t7671 = @simp.asm_rewrite_tac(@list.List([]))
  let t7672 = @simp.rewrite_tac(@list.List([thm_store.get("joinf")]))
  let t7673 = @simp.asm_simp_tac(@list.List([thm_store.get("const_continuous"), thm_store.get("top_of_metric_top"), thm_store.get("metric_real")]))
  let t7674 = @simp.asm_rewrite_tac(@list.List([]))
  let t7675 = @tactics_ext2.imatch_mp_tac(thm_store.get("joinf_cont"))
  let t7676 = @simp.asm_simp_tac(@list.List([thm_store.get("const_continuous"), thm_store.get("top_of_metric_top"), thm_store.get("metric_real")]))
  let t7677 = @tactics_ext2.imatch_mp_tac(thm_store.get("joinf_cont"))
  let t7678 = @simp.asm_rewrite_tac(@list.List([]))
  let t7605 = @term_syntax.parse_term("(b : _)")
  let t7600 = @term_syntax.parse_term("(a : _)")
  let t7595 = @term_syntax.parse_term("euclid_joinf((t : Real) => (f : (Real) -> _)((a : Real)), euclid_joinf(f, (t : Real) => f((b : Real)), b), a)")
  let t7679 = @tactics_ext2.cho(0L)
  let t7680 = @tactics_ext2.cho(0L)
  let t7681 = @tactics_ext2.cho(0L)
  let t7682 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("path_component")])), @tactics_ext.disch_all_tac, @tactics.eq_tac, @tactics.disch_tac, t7681, t7680, t7679, (x7596 : @tactics.Goal) => @tactics_ext2.type_then(t7595, (x7592 : @kernel.Term) => @tactics.exists_tac(x7592), x7596), (x7601 : @tactics.Goal) => @tactics_ext2.type_then(t7600, (x7597 : @kernel.Term) => @tactics.exists_tac(x7597), x7601), (x7606 : @tactics.Goal) => @tactics_ext2.type_then(t7605, (x7602 : @kernel.Term) => @tactics.exists_tac(x7602), x7606), t7678, @tactics.conj_tac, t7677, t7676, @tactics.conj_tac, t7675, t7674, t7673, t7672, t7671, @tactics.conj_tac, t7670, @tactics.conj_tac, (x7607 : @tactics.Goal) => @tactics_ext2.und(0L, x7607), @tactics_ext.disch_all_tac, t7669, t7668, t7667, t7666, @tactics.gen_tac, (x7608 : @tactics.Goal) => @tactics_ext2.und(0L, x7608), @tactics_ext.disch_all_tac, t7665, t7664, (x7614 : @tactics.Goal) => @tactics_ext2.type_then(t7613, fn(x7612 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7609 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.with_(4L, x7609))((fn(x7610 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7611 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7610, x7611)
      }
    })(x7612))
  }, x7614), (x7620 : @tactics.Goal) => @tactics_ext2.type_then(t7619, fn(x7618 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7615 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.with_(4L, x7615))((fn(x7616 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7617 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7616, x7617)
      }
    })(x7618))
  }, x7620), (x7626 : @tactics.Goal) => @tactics_ext2.type_then(t7625, fn(x7624 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7621 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x7621))((fn(x7622 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7623 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7622, x7623)
      }
    })(x7624))
  }, x7626), t7663, t7662, t7661, t7660, t7659, t7658, t7657, t7656, t7655, t7654, t7653, t7652, t7651, @tactics.disch_tac, t7650, t7649, t7648, (x7631 : @tactics.Goal) => @tactics_ext2.type_then(t7630, (x7627 : @kernel.Term) => @tactics.exists_tac(x7627), x7631), (x7636 : @tactics.Goal) => @tactics_ext2.type_then(t7635, (x7632 : @kernel.Term) => @tactics.exists_tac(x7632), x7636), (x7641 : @tactics.Goal) => @tactics_ext2.type_then(t7640, (x7637 : @kernel.Term) => @tactics.exists_tac(x7637), x7641), t7647, (x7642 : @tactics.Goal) => @tactics_ext2.und(0L, x7642), t7646, t7645, t7644, t7643])
  thm_store.set("path_domain", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ U : ((A) -> Bool) -> Bool, ∀ x : A, ∀ y : A, euclid_path_component(U, x, y) == (∃ f : (Real) -> A, ∃ a : Real, ∃ b : Real, euclid_continuous(f, euclid_top_of_metric((UNIV, euclid_d_real)), U) && a < b && f(a) == x && f(b) == y && SUBSET(IMAGE(f, UNIV), UNIONS(U)))"), t7682))
}

///|
/// path_component_subspace
fn step_280() -> Unit raise {
  let t7704 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t7705 = @simp.rewrite_tac(@list.List([thm_store.get("metric_continuous"), thm_store.get("metric_continuous_pt")]))
  let t7706 = @simp.asm_simp_tac(@list.List([thm_store.get("metric_continuous_continuous"), thm_store.get("metric_real")]))
  let t7707 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t7702 = @term_syntax.parse_term("SUBSET(IMAGE((f : (_) -> _), UNIV), (X : (_) -> Bool)) && SUBSET(IMAGE(f, UNIV), (Y : (_) -> Bool))")
  let t7708 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions"))]))
  let t7709 = @meson.asm_meson_tac(@list.List([thm_store.get("metric_subspace")]))
  let t7698 = @term_syntax.parse_term("euclid_metric_space(((Y : (_) -> Bool), (d : (_, _) -> Real)))")
  let t7710 = @simp.asm_rewrite_tac(@list.List([]))
  let t7696 = @term_syntax.parse_term("(b : _)")
  let t7691 = @term_syntax.parse_term("(a : _)")
  let t7686 = @term_syntax.parse_term("(f : _)")
  let t7711 = @tactics_ext2.cho(3L)
  let t7712 = @tactics_ext2.cho(3L)
  let t7713 = @tactics_ext2.cho(3L)
  let t7714 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN"), thm_store.get("path_domain")])), @tactics_ext.disch_all_tac, t7713, t7712, t7711, (x7687 : @tactics.Goal) => @tactics_ext2.type_then(t7686, (x7683 : @kernel.Term) => @tactics.exists_tac(x7683), x7687), (x7692 : @tactics.Goal) => @tactics_ext2.type_then(t7691, (x7688 : @kernel.Term) => @tactics.exists_tac(x7688), x7692), (x7697 : @tactics.Goal) => @tactics_ext2.type_then(t7696, (x7693 : @kernel.Term) => @tactics.exists_tac(x7693), x7697), t7710, (x7699 : @tactics.Goal) => @tactics_ext2.type_then(t7698, @tactics_ext.subgoal_tac, x7699), t7709, @tactics.disch_tac, (x7700 : @tactics.Goal) => @tactics_ext2.und(3L, x7700), t7708, @tactics_ext.disch_all_tac, @tactics.conj_tac, (x7701 : @tactics.Goal) => @tactics_ext2.und(3L, x7701), (x7703 : @tactics.Goal) => @tactics_ext2.type_then(t7702, @tactics_ext.subgoal_tac, x7703), t7707, @tactics.disch_tac, t7706, t7705, t7704])
  thm_store.set("path_component_subspace", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ X : (A) -> Bool, ∀ Y : (A) -> Bool, ∀ d : (A, A) -> Real, ∀ y : A, SUBSET(Y, X) && euclid_metric_space((X, d)) && Y(y) → SUBSET(euclid_path_component(euclid_top_of_metric((Y, d)), y), euclid_path_component(euclid_top_of_metric((X, d)), y))"), t7714))
}

///|
/// path_component_in
fn step_281() -> Unit raise {
  let t7722 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(a : Real) < (b : Real) → a <= b && b <= b"))]))
  let t7720 = @term_syntax.parse_term("(b : _)")
  let t7723 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@misc_defs_and_lemmas.thm("IN_ELIM_THM'"), @sets.thm("IN")])))
  let t7724 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), thm_store.get("Q_ELIM_THM''")])))
  let t7725 = @tactics_ext2.cho(0L)
  let t7726 = @tactics_ext2.cho(0L)
  let t7727 = @tactics_ext2.cho(0L)
  let t7728 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("path_component")])), @tactics_ext.disch_all_tac, t7727, t7726, t7725, (x7715 : @tactics.Goal) => @tactics_ext2.und(0L, x7715), @tactics_ext.disch_all_tac, t7724, t7723, (x7721 : @tactics.Goal) => @tactics_ext2.type_then(t7720, fn(x7719 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7716 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(4L, x7716))((fn(x7717 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7718 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7717, x7718)
      }
    })(x7719))
  }, x7721), t7722])
  thm_store.set("path_component_in", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ x : A, ∀ y : A, ∀ U : ((A) -> Bool) -> Bool, euclid_path_component(U, x, y) → UNIONS(U, y)"), t7728))
}

///|
/// loc_path_conn_euclid
fn step_282() -> Unit raise {
  let t7790 = @meson.meson_tac(@list.List([thm_store.get("path_trans")]))
  let t7791 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t7788 = @list.List([@meson.meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))])
  let t7792 = @tactics_ext2.imatch_mp_tac(@tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ B : (A) -> Bool, ∀ C : (A) -> Bool, SUBSET(B, C) → SUBSET(A, B) → SUBSET(A, C)"), t7788))
  let t7793 = @simp.asm_simp_tac(@list.List([thm_store.get("open_ball_subspace")]))
  let t7787 = @list.List([@meson.meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))])
  let t7794 = @tactics_ext2.imatch_mp_tac(@tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ B : (A) -> Bool, ∀ C : (A) -> Bool, SUBSET(A, B) → SUBSET(B, C) → SUBSET(A, C)"), t7787))
  let t7795 = @meson.asm_meson_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t7796 = @simp.asm_simp_tac(@list.List([thm_store.get("metric_euclid")]))
  let t7797 = @tactics_ext2.imatch_mp_tac(@simp.rewrite_rule(@list.List([@sets.thm("IN")]))(thm_store.get("open_ball_nonempty")))
  let t7798 = @simp.asm_rewrite_tac(@list.List([]))
  let t7799 = @tactics_ext2.imatch_mp_tac(thm_store.get("path_component_subspace"))
  let t7786 = @list.List([@meson.meson_tac(@list.List([@sets.thm("SUBSET_TRANS")]))])
  let t7800 = @tactics_ext2.imatch_mp_tac(@tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ A : (A) -> Bool, ∀ B : (A) -> Bool, ∀ C : (A) -> Bool, SUBSET(B, C) → SUBSET(A, B) → SUBSET(A, C)"), t7786))
  let t7801 = @meson.meson_tac(@list.List([thm_store.get("open_ball_path"), @sets.thm("SUBSET"), @sets.thm("IN"), thm_store.get("path_symm")]))
  let t7802 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t7784 = @term_syntax.parse_term("SUBSET(euclid_open_ball((euclid_euclid((n : Num)), euclid_d_euclid), (a : (Num) -> Real), (r : Real)), euclid_path_component(euclid_top_of_metric((euclid_open_ball((euclid_euclid(n), euclid_d_euclid), a, r), euclid_d_euclid)), a))")
  let t7782 = @term_syntax.parse_term("SUBSET(euclid_open_ball((euclid_euclid((n : Num)), euclid_d_euclid), (a : (Num) -> Real), (r : Real)), euclid_path_component(euclid_top_of_metric(((A' : ((Num) -> Real) -> Bool), euclid_d_euclid)), a))")
  let t7780 = @term_syntax.parse_term("SUBSET(euclid_open_ball(((A : ((Num) -> Real) -> Bool), euclid_d_euclid), (a : (Num) -> Real), (r : Real)), euclid_path_component(euclid_top_of_metric(((A' : ((Num) -> Real) -> Bool), euclid_d_euclid)), a))")
  let t7803 = @simp.asm_rewrite_tac(@list.List([]))
  let t7778 = @term_syntax.parse_term("(r : _)")
  let t7804 = @tactics_ext2.cho(13L)
  let t7805 = @tactics_ext2.rewr(13L)
  let t7806 = @tactics_ext2.use_(13L, @simp.rewrite_rule(@list.List([@sets.thm("IN")])))
  let t7773 = @term_syntax.parse_term("(a : _)")
  let t7807 = @simp.simp_tac(@list.List([thm_store.get("top_of_metric_nbd"), thm_store.get("metric_euclid")]))
  let t7808 = @tactics_ext2.copy(11L)
  let t7809 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_top"), thm_store.get("metric_euclid"), thm_store.get("top_of_metric_induced")]))
  let t7810 = @simp.asm_rewrite_tac(@list.List([]))
  let t7766 = @term_syntax.parse_term("(A : _)")
  let t7811 = @tactics_ext2.imatch_mp_tac(thm_store.get("induced_trans"))
  let t7761 = @term_syntax.parse_term("euclid_top_of_metric((euclid_euclid((n : Num)), euclid_d_euclid), (A' : ((Num) -> Real) -> Bool))")
  let t7812 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions")), thm_store.get("metric_euclid")]))
  let t7813 = @tactics_ext2.use_(0L, @drule.match_mp(@misc_defs_and_lemmas.thm("sub_union")))
  let t7758 = @term_syntax.parse_term("SUBSET((A : ((Num) -> Real) -> Bool), euclid_euclid((n : Num)))")
  let t7814 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions"))]))
  let t7755 = @term_syntax.parse_term("(A' : (_) -> _)((a : _))")
  let t7815 = @tactics_ext2.with_(7L, @drule.match_mp(thm_store.get("path_component_in")))
  let t7816 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t7817 = @meson.asm_meson_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(b : Real) <= b && ((a : Real) < b → a <= b)"))]))
  let t7818 = @simp.asm_rewrite_tac(@list.List([@sets.thm("IN")]))
  let t7819 = @tactics.disch_then(fn(x7753 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t_1 = x7753
    @simp.once_rewrite_tac(@list.List([@equal.gsym(t_1)]))
  })
  let t7820 = @tactics_ext2.use_(5L, @drule.match_mp(thm_store.get("top_of_metric_unions")))
  let t7821 = @tactics.disch_then(@tactics_ext2.imatch_mp_tac)
  let t7822 = @tactics_ext2.use_(4L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")])))
  let t7748 = @term_syntax.parse_term("(b : _)")
  let t7823 = @tactics_ext2.use_(6L, @simp.rewrite_rule(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_IMAGE"), @misc_defs_and_lemmas.thm("IN_ELIM_THM'"), thm_store.get("Q_ELIM_THM''")])))
  let t7824 = @tactics_ext2.cho(6L)
  let t7825 = @tactics_ext2.cho(6L)
  let t7826 = @tactics_ext2.cho(6L)
  let t7827 = @simp.rewrite_tac(@list.List([thm_store.get("path_component")]))
  let t7828 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN")]))
  let t7829 = @meson.asm_meson_tac(@list.List([thm_store.get("metric_subspace")]))
  let t7741 = @term_syntax.parse_term("euclid_metric_space(((A' : ((Num) -> Real) -> Bool), euclid_d_euclid))")
  let t7830 = @simp.asm_simp_tac(@list.List([thm_store.get("top_of_metric_induced")]))
  let t7831 = @meson.asm_meson_tac(@list.List([thm_store.get("top_of_metric_unions")]))
  let t7832 = @tactics_ext2.use_(1L, @drule.match_mp(@misc_defs_and_lemmas.thm("sub_union")))
  let t7739 = @term_syntax.parse_term("SUBSET((A' : (_) -> Bool), (A : (_) -> Bool))")
  let t7833 = @tactics.disch_then(fn(x7737 : @kernel.Thm) -> (@tactics.Tactic) raise {
    let t = x7737
    @simp.rewrite_tac(@list.List([t]))
  })
  let t7834 = @tactics_ext2.with_(3L, @drule.match_mp(thm_store.get("top_of_metric_nbd")))
  let t7835 = @meson.asm_meson_tac(@list.List([thm_store.get("top_of_metric_unions"), thm_store.get("metric_euclid")]))
  let t7836 = @tactics_ext2.use_(0L, @drule.match_mp(@misc_defs_and_lemmas.thm("sub_union")))
  let t7837 = @simp.rewrite_tac(@list.List([thm_store.get("metric_euclid")]))
  let t7734 = @term_syntax.parse_term("euclid_euclid((n : Num))")
  let t7838 = @tactics_ext2.imatch_mp_tac(thm_store.get("metric_subspace"))
  let t7729 = @term_syntax.parse_term("euclid_metric_space(((A : ((Num) -> Real) -> Bool), euclid_d_euclid))")
  let t7839 = @list.List([@tactics_ext.disch_all_tac, @simp.rewrite_tac(@list.List([thm_store.get("loc_path_conn")])), @tactics_ext.disch_all_tac, (x7730 : @tactics.Goal) => @tactics_ext2.type_then(t7729, @tactics_ext.subgoal_tac, x7730), t7838, (x7735 : @tactics.Goal) => @tactics_ext2.type_then(t7734, (x7731 : @kernel.Term) => @tactics.exists_tac(x7731), x7735), t7837, t7836, t7835, @tactics_ext.disch_all_tac, t7834, (x7736 : @tactics.Goal) => @tactics_ext2.und(4L, x7736), t7833, (x7740 : @tactics.Goal) => @tactics_ext2.type_then(t7739, @tactics_ext.subgoal_tac, x7740), t7832, t7831, @tactics.disch_tac, t7830, (x7742 : @tactics.Goal) => @tactics_ext2.type_then(t7741, @tactics_ext.subgoal_tac, x7742), t7829, @tactics.disch_tac, @tactics_ext2.subconj_tac, t7828, t7827, @tactics_ext.disch_all_tac, t7826, t7825, t7824, t7823, (x7743 : @tactics.Goal) => @tactics_ext2.und(6L, x7743), @tactics_ext.disch_all_tac, (x7749 : @tactics.Goal) => @tactics_ext2.type_then(t7748, fn(x7747 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7744 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(10L, x7744))((fn(x7745 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7746 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7745, x7746)
      }
    })(x7747))
  }, x7749), t7822, (x7750 : @tactics.Goal) => @tactics_ext2.und(4L, x7750), t7821, t7820, (x7751 : @tactics.Goal) => @tactics_ext2.und(10L, x7751), (x7752 : @tactics.Goal) => @tactics_ext2.und(4L, x7752), t7819, t7818, t7817, @tactics.disch_tac, t7816, @tactics_ext.disch_all_tac, t7815, (x7756 : @tactics.Goal) => @tactics_ext2.type_then(t7755, @tactics_ext.subgoal_tac, x7756), (x7757 : @tactics.Goal) => @tactics_ext2.und(8L, x7757), t7814, @tactics.disch_tac, (x7759 : @tactics.Goal) => @tactics_ext2.type_then(t7758, @tactics_ext.subgoal_tac, x7759), t7813, (x7760 : @tactics.Goal) => @tactics_ext2.und(0L, x7760), t7812, @tactics.disch_tac, (x7762 : @tactics.Goal) => @tactics_ext2.type_then(t7761, @tactics_ext.subgoal_tac, x7762), t7811, (x7767 : @tactics.Goal) => @tactics_ext2.type_then(t7766, (x7763 : @kernel.Term) => @tactics.exists_tac(x7763), x7767), t7810, t7809, @tactics.disch_tac, t7808, (x7768 : @tactics.Goal) => @tactics_ext2.und(12L, x7768), t7807, @tactics_ext.disch_all_tac, (x7774 : @tactics.Goal) => @tactics_ext2.type_then(t7773, fn(x7772 : @kernel.Term) -> (@tactics.Tactic) {
    ((x7769 : (@kernel.Thm) -> @kernel.Thm raise) => @tactics_ext2.use_(13L, x7769))((fn(x7770 : @kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) {
      fn(x7771 : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(x7770, x7771)
      }
    })(x7772))
  }, x7774), t7806, t7805, t7804, (x7779 : @tactics.Goal) => @tactics_ext2.type_then(t7778, (x7775 : @kernel.Term) => @tactics.exists_tac(x7775), x7779), t7803, (x7781 : @tactics.Goal) => @tactics_ext2.type_then(t7780, @tactics_ext.subgoal_tac, x7781), (x7783 : @tactics.Goal) => @tactics_ext2.type_then(t7782, @tactics_ext.subgoal_tac, x7783), (x7785 : @tactics.Goal) => @tactics_ext2.type_then(t7784, @tactics_ext.subgoal_tac, x7785), t7802, t7801, t7800, t7799, t7798, t7797, t7796, t7795, t7794, t7793, t7792, t7791, @tactics.gen_tac, (x7789 : @tactics.Goal) => @tactics_ext2.und(7L, x7789), t7790])
  thm_store.set("loc_path_conn_euclid", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ A : ((Num) -> Real) -> Bool, euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid), A) → euclid_loc_path_conn(euclid_top_of_metric((A, euclid_d_euclid)))"), t7839))
}

///|
/// loc_path_euclid_cor
fn step_283() -> Unit raise {
  let t7841 = @meson.asm_meson_tac(@list.List([thm_store.get("metric_subspace"), thm_store.get("metric_euclid")]))
  let t7842 = @simp.asm_simp_tac(@list.List([@equal.gsym(thm_store.get("top_of_metric_unions")), thm_store.get("metric_euclid")]))
  let t7843 = @tactics_ext2.use_(0L, @drule.match_mp(@misc_defs_and_lemmas.thm("sub_union")))
  let t7844 = @tactics_ext2.imatch_mp_tac(thm_store.get("top_of_metric_top"))
  let t7845 = @simp.asm_rewrite_tac(@list.List([]))
  let t7846 = @tactics_ext2.imatch_mp_tac(thm_store.get("path_eq_conn"))
  let t7847 = @tactics_ext2.imatch_mp_tac(@class.thm("EQ_EXT"))
  let t7848 = @list.List([@tactics_ext.disch_all_tac, @tactics_ext2.with_(0L, @drule.match_mp(thm_store.get("loc_path_conn_euclid"))), t7847, @tactics.gen_tac, t7846, t7845, t7844, t7843, (x7840 : @tactics.Goal) => @tactics_ext2.und(0L, x7840), t7842, t7841])
  thm_store.set("loc_path_euclid_cor", @tactics_refine.prove_by_refinement(@term_syntax.parse_term("∀ n : Num, ∀ A : ((Num) -> Real) -> Bool, euclid_top_of_metric((euclid_euclid(n), euclid_d_euclid), A) → euclid_path_component(euclid_top_of_metric((A, euclid_d_euclid))) == euclid_component(euclid_top_of_metric((A, euclid_d_euclid)))"), t7848))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
  step_15()
  step_16()
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
  step_22()
  step_23()
  step_24()
  step_25()
  step_26()
  step_27()
  step_28()
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
  step_126()
  step_127()
  step_128()
  step_129()
  step_130()
  step_131()
  step_132()
  step_133()
  step_134()
  step_135()
  step_136()
  step_137()
  step_138()
  step_139()
  step_140()
  step_141()
  step_142()
  step_143()
  step_144()
  step_145()
  step_146()
  step_147()
  step_148()
  step_149()
  step_150()
  step_151()
  step_152()
  step_153()
  step_154()
  step_155()
  step_156()
  step_157()
  step_158()
  step_159()
  step_160()
  step_161()
  step_162()
  step_163()
  step_164()
  step_165()
  step_166()
  step_167()
  step_168()
  step_169()
  step_170()
  step_171()
  step_172()
  step_173()
  step_174()
  step_175()
  step_176()
  step_177()
  step_178()
  step_179()
  step_180()
  step_181()
  step_182()
  step_183()
  step_184()
  step_185()
  step_186()
  step_187()
  step_188()
  step_189()
  step_190()
  step_191()
  step_192()
  step_193()
  step_194()
  step_195()
  step_196()
  step_197()
  step_198()
  step_199()
  step_200()
  step_201()
  step_202()
  step_203()
  step_204()
  step_205()
  step_206()
  step_207()
  step_208()
  step_209()
  step_210()
  step_211()
  step_212()
  step_213()
  step_214()
  step_215()
  step_216()
  step_217()
  step_218()
  step_219()
  step_220()
  step_221()
  step_222()
  step_223()
  step_224()
  step_225()
  step_226()
  step_227()
  step_228()
  step_229()
  step_230()
  step_231()
  step_232()
  step_233()
  step_234()
  step_235()
  step_236()
  step_237()
  step_238()
  step_239()
  step_240()
  step_241()
  step_242()
  step_243()
  step_244()
  step_245()
  step_246()
  step_247()
  step_248()
  step_249()
  step_250()
  step_251()
  step_252()
  step_253()
  step_254()
  step_255()
  step_256()
  step_257()
  step_258()
  step_259()
  step_260()
  step_261()
  step_262()
  step_263()
  step_264()
  step_265()
  step_266()
  step_267()
  step_268()
  step_269()
  step_270()
  step_271()
  step_272()
  step_273()
  step_274()
  step_275()
  step_276()
  step_277()
  step_278()
  step_279()
  step_280()
  step_281()
  step_282()
  step_283()
}
