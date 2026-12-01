// Translated from upstream recursion.ml; edit this file directly.

///|
/// prove_recursive_functions_exist
fn step_1() -> Unit raise {
  let prove_raw_recursive_functions_exist : (@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise = fn(
    x1 : @kernel.Thm,
  ) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let ax = x1
    fn(x2 : @kernel.Term) -> @kernel.Thm raise {
      let tm = x2
      let rawcls = @basics.conjuncts(tm)
      let spcls = @lib.map(
        fn(x5 : @kernel.Term) -> @kernel.Term raise {
          (fn(
            x3 : (@list.List[@kernel.Term], @kernel.Term),
          ) -> @kernel.Term raise {
            x3.1
          })(
            (fn(
              x4 : @kernel.Term,
            ) -> (@list.List[@kernel.Term], @kernel.Term) raise {
              @basics.strip_forall(x4)
            })(x5),
          )
        },
        rawcls,
      )
      let lpats = @lib.map(
        fn(
          x7 : @kernel.Term,
        ) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
          (fn(
            x6 : @kernel.Term,
          ) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
            @basics.strip_comb(x6)
          })(@equal.lhand(x7))
        },
        spcls,
      )
      let ufns = @lib.itlist(
        fn(
          x11 : (@kernel.Term, @list.List[@kernel.Term]),
          x12 : @list.List[@kernel.Term],
        ) -> @list.List[@kernel.Term] raise {
          (fn(
            x8 : @kernel.Term,
          ) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
            fn(
              x9 : @list.List[@kernel.Term],
            ) -> @list.List[@kernel.Term] raise {
              @lib.insert(x8, x9)
            }
          })(
            (fn(
              x10 : (@kernel.Term, @list.List[@kernel.Term]),
            ) -> @kernel.Term raise {
              x10.0
            })(x11),
          )(x12)
        },
        lpats,
        @list.List([]),
      )
      let axth = @bool.spec_all(ax)
      let (exvs, axbody) = @basics.strip_exists(@kernel.concl(axth))
      let axcls = @basics.conjuncts(axbody)
      let f : (@kernel.Term) -> String raise = fn(
        x22 : @kernel.Term,
      ) -> String raise {
        (fn(x20 : (@list.List[@kernel.Term], @kernel.Term)) -> String raise {
          (fn(x18 : @kernel.Term) -> String raise {
            (fn(x17 : @kernel.Term) -> String raise {
              (fn(x16 : @kernel.Term) -> String raise {
                (fn(x14 : @kernel.Term) -> String raise {
                  (fn(x13 : (String, @kernel.HolType)) -> String raise { x13.0 })(
                    @kernel.dest_const(x14),
                  )
                })(
                  ((x15 : @kernel.Term) => @lib.repeat(@kernel.rator, x15))(x16),
                )
              })(@kernel.rand(x17))
            })(@equal.lhand(x18))
          })(
            (fn(
              x19 : (@list.List[@kernel.Term], @kernel.Term),
            ) -> @kernel.Term raise {
              x19.1
            })(x20),
          )
        })(
          (fn(
            x21 : @kernel.Term,
          ) -> (@list.List[@kernel.Term], @kernel.Term) raise {
            @basics.strip_forall(x21)
          })(x22),
        )
      }
      let t26 = @lib.map(
        fn(x25 : @kernel.Term) -> (String, @kernel.Term) raise {
          let t = x25
          (f(t), t)
        },
        axcls,
      )
      let findax : (String) -> @kernel.Term raise = fn(
        x27 : String,
      ) -> @kernel.Term raise {
        (fn(
          x23 : String,
        ) -> ((@list.List[(String, @kernel.Term)]) -> @kernel.Term raise) raise {
          fn(x24 : @list.List[(String, @kernel.Term)]) -> @kernel.Term raise {
            @lib.assoc(x23, x24)
          }
        })(x27)(t26)
      }
      let raxs = @lib.map(
        fn(
          x35 : (@kernel.Term, @list.List[@kernel.Term]),
        ) -> @kernel.Term raise {
          (fn(x33 : @list.List[@kernel.Term]) -> @kernel.Term raise {
            (fn(x32 : @kernel.Term) -> @kernel.Term raise {
              (fn(x30 : @kernel.Term) -> @kernel.Term raise {
                (fn(x29 : (String, @kernel.HolType)) -> @kernel.Term raise {
                  findax(
                    (fn(x28 : (String, @kernel.HolType)) -> String raise {
                      x28.0
                    })(x29),
                  )
                })(@kernel.dest_const(x30))
              })(((x31 : @kernel.Term) => @lib.repeat(@kernel.rator, x31))(x32))
            })(@lib.hd(x33))
          })(
            (fn(
              x34 : (@kernel.Term, @list.List[@kernel.Term]),
            ) -> @list.List[@kernel.Term] raise {
              x34.1
            })(x35),
          )
        },
        lpats,
      )
      let axfns = @lib.map(
        fn(x41 : @kernel.Term) -> @kernel.Term raise {
          (fn(
            x39 : (@list.List[@kernel.Term], @kernel.Term),
          ) -> @kernel.Term raise {
            (fn(x37 : @kernel.Term) -> @kernel.Term raise {
              ((x36 : @kernel.Term) => @lib.repeat(@kernel.rator, x36))(
                @equal.lhand(x37),
              )
            })(
              (fn(
                x38 : (@list.List[@kernel.Term], @kernel.Term),
              ) -> @kernel.Term raise {
                x38.1
              })(x39),
            )
          })(
            (fn(
              x40 : @kernel.Term,
            ) -> (@list.List[@kernel.Term], @kernel.Term) raise {
              @basics.strip_forall(x40)
            })(x41),
          )
        },
        raxs,
      )
      let urfns = @lib.map(
        fn(x42 : @kernel.Term) -> @kernel.Term raise {
          let v = x42
          @lib.assocd(
            v,
            @lib.setify(
              @lib.zip(
                axfns,
                @lib.map(
                  fn(
                    x43 : (@kernel.Term, @list.List[@kernel.Term]),
                  ) -> @kernel.Term raise {
                    x43.0
                  },
                  lpats,
                ),
              ),
            ),
            v,
          )
        },
        exvs,
      )
      let axtm = @bool.list_mk_exists(exvs, @bool.list_mk_conj(raxs))
      let urtm = @bool.list_mk_exists(urfns, tm)
      let insts = @drule.term_match(@list.List([]), axtm, urtm)
      let ixth = @drule.instantiate_rule(insts, axth)
      let (ixvs, ixbody) = @basics.strip_exists(@kernel.concl(ixth))
      let ixtm = @basics.subst(@lib.zip(urfns, ixvs), ixbody)
      let ixths = @bool.conjuncts_rule(@kernel.assume_rule(ixtm))
      let rixths = @lib.map(
        fn(x44 : @kernel.Term) -> @kernel.Thm raise {
          let t_1 = x44
          @lib.find(
            fn(x48 : @kernel.Thm) -> Bool raise {
              (fn(x46 : @kernel.Term) -> Bool raise {
                ((x45 : @kernel.Term) => @basics.aconv(t_1, x45))(x46)
              })(
                (fn(x47 : @kernel.Thm) -> @kernel.Term raise {
                  @kernel.concl(x47)
                })(x48),
              )
            },
            ixths,
          )
        },
        rawcls,
      )
      let rixth = @lib.itlist(
        @bool.simple_exists,
        ufns,
        @lib.end_itlist(@bool.conj, rixths),
      )
      @bool.prove_hyp(ixth, @lib.itlist(@bool.simple_choose, urfns, rixth))
    }
  }
  let canonize : (@kernel.Term) -> @kernel.Thm raise = fn(
    x49 : @kernel.Term,
  ) -> @kernel.Thm raise {
    let t_2 = x49
    let (avs, bod) = @basics.strip_forall(t_2)
    let (l, r) = @kernel.dest_eq(bod)
    let (fn_, args) = @basics.strip_comb(l)
    let rarg = @lib.hd(args)
    let vargs = @lib.tl(args)
    let l_p = @kernel.mk_comb(fn_, rarg)
    let r_p = @basics.list_mk_abs(vargs, r)
    let fvs = @kernel.frees(rarg)
    let def = @kernel.assume_rule(
      @bool.list_mk_forall(fvs, @basics.mk_eq(l_p, r_p)),
    )
    let t50 = @bool.specl(fvs, def)
    @bool.genl(avs, @ind_defs.right_betas(vargs)(t50))
  }
  let prove_canon_recursive_functions_exist : (@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise = fn(
    x51 : @kernel.Thm,
  ) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let ax_1 = x51
    fn(x52 : @kernel.Term) -> @kernel.Thm raise {
      let tm_1 = x52
      let ths = @lib.map(canonize, @basics.conjuncts(tm_1))
      let atm = @bool.list_mk_conj(
        @lib.map(
          fn(x54 : @kernel.Thm) -> @kernel.Term raise {
            @lib.hd(
              (fn(x53 : @kernel.Thm) -> @list.List[@kernel.Term] raise {
                @kernel.hyp(x53)
              })(x54),
            )
          },
          ths,
        ),
      )
      let aths = @bool.conjuncts_rule(@kernel.assume_rule(atm))
      let rth = @lib.end_itlist(
        @bool.conj,
        @lib.map2(@bool.prove_hyp, aths, ths),
      )
      let eth = prove_raw_recursive_functions_exist(ax_1)(atm)
      let evs = @basics.strip_exists(@kernel.concl(eth)).0
      @bool.prove_hyp(
        eth,
        @lib.itlist(
          @bool.simple_choose,
          evs,
          @lib.itlist(@bool.simple_exists, evs, rth),
        ),
      )
    }
  }
  let reshuffle : (@kernel.Term) -> ((@list.List[@kernel.Term]) -> ((
    @list.List[@kernel.Thm],
  ) -> @list.List[@kernel.Thm] raise) raise) raise = fn(
    x55 : @kernel.Term,
  ) -> ((@list.List[@kernel.Term]) -> ((@list.List[@kernel.Thm]) -> @list.List[
    @kernel.Thm,
  ] raise) raise) raise {
    let fn__1 = x55
    fn(
      x56 : @list.List[@kernel.Term],
    ) -> ((@list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise) raise {
      let args_1 = x56
      fn(x57 : @list.List[@kernel.Thm]) -> @list.List[@kernel.Thm] raise {
        let acc = x57
        let args_p = @lib.uncurry(
          fn(
            x60 : @list.List[@kernel.Term],
            x61 : @list.List[@kernel.Term],
          ) -> @list.List[@kernel.Term] raise {
            (fn(
              x58 : @list.List[@kernel.Term],
            ) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
              fn(
                x59 : @list.List[@kernel.Term],
              ) -> @list.List[@kernel.Term] raise {
                x58.concat(x59)
              }
            })(x61)(x60)
          },
          @lib.partition(
            fn(x62 : @kernel.Term) -> Bool raise { @kernel.is_var(x62) },
            args_1,
          ),
        )
        if args_1 == args_p {
          acc
        } else {
          let gvs = @lib.map(
            fn(x65 : @kernel.Term) -> @kernel.Term raise {
              (fn(x63 : @kernel.HolType) -> @kernel.Term raise {
                @basics.genvar(x63)
              })(
                (fn(x64 : @kernel.Term) -> @kernel.HolType raise {
                  @kernel.type_of(x64)
                })(x65),
              )
            },
            args_1,
          )
          let t68 = @lib.zip(args_1, gvs)
          let gvs_p = @lib.map(
            fn(x69 : @kernel.Term) -> @kernel.Term raise {
              (fn(
                x66 : @kernel.Term,
              ) -> ((@list.List[(@kernel.Term, @kernel.Term)]) -> @kernel.Term raise) raise {
                fn(
                  x67 : @list.List[(@kernel.Term, @kernel.Term)],
                ) -> @kernel.Term raise {
                  @lib.assoc(x66, x67)
                }
              })(x69)(t68)
            },
            args_p,
          )
          let t79 = @kernel.type_of(fn__1)
          let lty = @lib.itlist(
            fn(
              x73 : @kernel.Term,
              x74 : @kernel.HolType,
            ) -> @kernel.HolType raise {
              (fn(
                x70 : @kernel.HolType,
              ) -> ((@kernel.HolType) -> @kernel.HolType raise) raise {
                fn(x71 : @kernel.HolType) -> @kernel.HolType raise {
                  @basics.mk_fun_ty(x70, x71)
                }
              })(
                (fn(x72 : @kernel.Term) -> @kernel.HolType raise {
                  @kernel.type_of(x72)
                })(x73),
              )(x74)
            },
            gvs_p,
            @lib.funpow(
              @lib.length(gvs),
              fn(x78 : @kernel.HolType) -> @kernel.HolType raise {
                (fn(
                  x77 : (String, @list.List[@kernel.HolType]),
                ) -> @kernel.HolType raise {
                  (fn(
                    x75 : @list.List[@kernel.HolType],
                  ) -> @kernel.HolType raise {
                    @lib.hd(@lib.tl(x75))
                  })(
                    (fn(
                      x76 : (String, @list.List[@kernel.HolType]),
                    ) -> @list.List[@kernel.HolType] raise {
                      x76.1
                    })(x77),
                  )
                })(@kernel.dest_type(x78))
              },
              t79,
            ),
          )
          let fn_p = @basics.genvar(lty)
          let def_1 = @basics.mk_eq(
            fn__1,
            @basics.list_mk_abs(gvs, @basics.list_mk_comb(fn_p, gvs_p)),
          )
          acc.prepend(@kernel.assume_rule(def_1))
        }
      }
    }
  }
  let scrub_def : (@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
    x80 : @kernel.Term,
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let t_3 = x80
    fn(x81 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x81
      let (l_1, r_1) = @kernel.dest_eq(t_3)
      let t82 = @kernel.refl(r_1)
      @bool.mp(
        @kernel.inst_rule(@list.List([(r_1, l_1)]), @bool.disch(t_3, th)),
        t82,
      )
    }
  }
  prove_recursive_functions_exist_c.set(fn(
    x83 : @kernel.Thm,
  ) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let ax_2 = x83
    fn(x84 : @kernel.Term) -> @kernel.Thm raise {
      let tm_2 = x84
      let rawcls_1 = @basics.conjuncts(tm_2)
      let spcls_1 = @lib.map(
        fn(x87 : @kernel.Term) -> @kernel.Term raise {
          (fn(
            x85 : (@list.List[@kernel.Term], @kernel.Term),
          ) -> @kernel.Term raise {
            x85.1
          })(
            (fn(
              x86 : @kernel.Term,
            ) -> (@list.List[@kernel.Term], @kernel.Term) raise {
              @basics.strip_forall(x86)
            })(x87),
          )
        },
        rawcls_1,
      )
      let lpats_1 = @lib.map(
        fn(
          x89 : @kernel.Term,
        ) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
          (fn(
            x88 : @kernel.Term,
          ) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
            @basics.strip_comb(x88)
          })(@equal.lhand(x89))
        },
        spcls_1,
      )
      let ufns_1 = @lib.itlist(
        fn(
          x93 : (@kernel.Term, @list.List[@kernel.Term]),
          x94 : @list.List[@kernel.Term],
        ) -> @list.List[@kernel.Term] raise {
          (fn(
            x90 : @kernel.Term,
          ) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
            fn(
              x91 : @list.List[@kernel.Term],
            ) -> @list.List[@kernel.Term] raise {
              @lib.insert(x90, x91)
            }
          })(
            (fn(
              x92 : (@kernel.Term, @list.List[@kernel.Term]),
            ) -> @kernel.Term raise {
              x92.0
            })(x93),
          )(x94)
        },
        lpats_1,
        @list.List([]),
      )
      let uxargs = @lib.map(
        fn(x97 : @kernel.Term) -> @list.List[@kernel.Term] raise {
          (fn(
            x95 : @kernel.Term,
          ) -> ((@list.List[(@kernel.Term, @list.List[@kernel.Term])]) -> @list.List[
            @kernel.Term,
          ] raise) raise {
            fn(
              x96 : @list.List[(@kernel.Term, @list.List[@kernel.Term])],
            ) -> @list.List[@kernel.Term] raise {
              @lib.assoc(x95, x96)
            }
          })(x97)(lpats_1)
        },
        ufns_1,
      )
      let trths = @lib.itlist2(
        fn(
          x98 : @kernel.Term,
          x99 : @list.List[@kernel.Term],
          x100 : @list.List[@kernel.Thm],
        ) -> @list.List[@kernel.Thm] raise {
          let s101 = reshuffle(x98)
          let s102 = s101(x99)
          s102(x100)
        },
        ufns_1,
        uxargs,
        @list.List([]),
      )
      let tth = @simp.gen_rewrite_conv(
        fn(
          x103 : (@kernel.Term) -> @kernel.Thm raise,
        ) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
          let s104 = @equal.redepth_conv(x103)
          fn(x105 : @kernel.Term) -> @kernel.Thm raise { s104(x105) }
        },
        trths.prepend(@theorems.beta_thm()),
      )(tm_2)
      let t106 = @kernel.rand(@kernel.concl(tth))
      let eth_1 = prove_canon_recursive_functions_exist(ax_2)(t106)
      let (evs_1, ebod) = @basics.strip_exists(@kernel.concl(eth_1))
      let t107 = @kernel.assume_rule(ebod)
      let fth = @lib.itlist(
        @bool.simple_exists,
        ufns_1,
        @kernel.eq_mp(@equal.sym(tth), t107),
      )
      let gth = @lib.itlist(
        fn(x108 : @kernel.Term, x109 : @kernel.Thm) -> @kernel.Thm raise {
          let s110 = scrub_def(x108)
          s110(x109)
        },
        @lib.map(
          fn(x111 : @kernel.Thm) -> @kernel.Term raise { @kernel.concl(x111) },
          trths,
        ),
        fth,
      )
      @bool.prove_hyp(eth_1, @lib.itlist(@bool.simple_choose, evs_1, gth))
    }
  })
}

///|
let prove_recursive_functions_exist_c : @lib.Cell[
  (@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise,
] = @lib.Cell::new("prove_recursive_functions_exist")

///|
/// `prove_recursive_functions_exist`
pub fn prove_recursive_functions_exist(
  x : @kernel.Thm,
) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  prove_recursive_functions_exist_c.get()(x)
}

///|
/// new_recursive_definition
fn step_2() -> Unit raise {
  let the_recursive_definitions = Ref::{ val: @list.List([]), }
  let find_redefinition : (@kernel.Term) -> ((@kernel.Thm) -> @kernel.Thm raise) raise = fn(
    x112 : @kernel.Term,
  ) -> ((@kernel.Thm) -> @kernel.Thm raise) raise {
    let tm = x112
    fn(x113 : @kernel.Thm) -> @kernel.Thm raise {
      let th = x113
      let th_p = @drule.part_match(
        fn(x114 : @kernel.Term) -> @kernel.Term raise { x114 },
        th,
      )(tm)
      let t116 = @kernel.concl(th)
      ignore(
        @drule.part_match(
          fn(x115 : @kernel.Term) -> @kernel.Term raise { x115 },
          th_p,
        )(t116),
      )
      th_p
    }
  }
  new_recursive_definition_c.set(fn(
    x117 : @kernel.Thm,
  ) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let ax = x117
    fn(x118 : @kernel.Term) -> @kernel.Thm raise {
      let tm_1 = x118
      try {
        let t119 = the_recursive_definitions.val
        let th_1 = @lib.tryfind(find_redefinition(tm_1), t119)
        @lib.warn(true, "Benign redefinition of recursive function")
        th_1
      } catch {
        Failure(_) => {
          let rawcls = @basics.conjuncts(tm_1)
          let spcls = @lib.map(
            fn(x122 : @kernel.Term) -> @kernel.Term raise {
              (fn(
                x120 : (@list.List[@kernel.Term], @kernel.Term),
              ) -> @kernel.Term raise {
                x120.1
              })(
                (fn(
                  x121 : @kernel.Term,
                ) -> (@list.List[@kernel.Term], @kernel.Term) raise {
                  @basics.strip_forall(x121)
                })(x122),
              )
            },
            rawcls,
          )
          let lpats = @lib.map(
            fn(
              x124 : @kernel.Term,
            ) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
              (fn(
                x123 : @kernel.Term,
              ) -> (@kernel.Term, @list.List[@kernel.Term]) raise {
                @basics.strip_comb(x123)
              })(@equal.lhand(x124))
            },
            spcls,
          )
          let ufns = @lib.itlist(
            fn(
              x128 : (@kernel.Term, @list.List[@kernel.Term]),
              x129 : @list.List[@kernel.Term],
            ) -> @list.List[@kernel.Term] raise {
              (fn(
                x125 : @kernel.Term,
              ) -> ((@list.List[@kernel.Term]) -> @list.List[@kernel.Term] raise) raise {
                fn(
                  x126 : @list.List[@kernel.Term],
                ) -> @list.List[@kernel.Term] raise {
                  @lib.insert(x125, x126)
                }
              })(
                (fn(
                  x127 : (@kernel.Term, @list.List[@kernel.Term]),
                ) -> @kernel.Term raise {
                  x127.0
                })(x128),
              )(x129)
            },
            lpats,
            @list.List([]),
          )
          let fvs = @lib.map(
            fn(x130 : @kernel.Term) -> @list.List[@kernel.Term] raise {
              let t = x130
              @lib.subtract(@kernel.frees(t), ufns)
            },
            rawcls,
          )
          let gcls = @lib.map2(
            (x132 : @list.List[@kernel.Term], x133 : @kernel.Term) => {
              @lib.curry(
                fn(
                  x131 : (@list.List[@kernel.Term], @kernel.Term),
                ) -> @kernel.Term raise {
                  @bool.list_mk_forall(x131.0, x131.1)
                },
                x132,
                x133,
              )
            },
            fvs,
            rawcls,
          )
          let t134 = @bool.list_mk_conj(gcls)
          let eth = prove_recursive_functions_exist(ax)(t134)
          let (evs, _) = @basics.strip_exists(@kernel.concl(eth))
          let dth = @nums.new_specification(
            @lib.map(
              fn(x136 : @kernel.Term) -> String raise {
                (fn(x135 : (String, @kernel.HolType)) -> String raise { x135.0 })(
                  @kernel.dest_var(x136),
                )
              },
              evs,
            ),
          )(eth)
          let dths = @lib.map2(@bool.specl, fvs, @bool.conjuncts_rule(dth))
          let th_2 = @lib.end_itlist(@bool.conj, dths)
          {
            the_recursive_definitions.val = the_recursive_definitions.val.prepend(
              th_2,
            )
            ()
          }
          th_2
        }
        e => raise e
      }
    }
  })
}

///|
let new_recursive_definition_c : @lib.Cell[
  (@kernel.Thm) -> ((@kernel.Term) -> @kernel.Thm raise) raise,
] = @lib.Cell::new("new_recursive_definition")

///|
/// `new_recursive_definition`
pub fn new_recursive_definition(
  x : @kernel.Thm,
) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
  new_recursive_definition_c.get()(x)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}
