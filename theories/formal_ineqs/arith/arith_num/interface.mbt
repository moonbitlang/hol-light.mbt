// Checked-in human-readable theory interface for Formal_ineqs/arith/arith_num.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/arith/arith_num`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/arith/arith_num"
  #|
  #|const NUM200 : num -> num
  #|const D0 : num -> num
  #|const D1 : num -> num
  #|const D2 : num -> num
  #|const D3 : num -> num
  #|const D4 : num -> num
  #|const D5 : num -> num
  #|const D6 : num -> num
  #|const D7 : num -> num
  #|const D8 : num -> num
  #|const D9 : num -> num
  #|const D10 : num -> num
  #|const D11 : num -> num
  #|const D12 : num -> num
  #|const D13 : num -> num
  #|const D14 : num -> num
  #|const D15 : num -> num
  #|const D16 : num -> num
  #|const D17 : num -> num
  #|const D18 : num -> num
  #|const D19 : num -> num
  #|const D20 : num -> num
  #|const D21 : num -> num
  #|const D22 : num -> num
  #|const D23 : num -> num
  #|const D24 : num -> num
  #|const D25 : num -> num
  #|const D26 : num -> num
  #|const D27 : num -> num
  #|const D28 : num -> num
  #|const D29 : num -> num
  #|const D30 : num -> num
  #|const D31 : num -> num
  #|const D32 : num -> num
  #|const D33 : num -> num
  #|const D34 : num -> num
  #|const D35 : num -> num
  #|const D36 : num -> num
  #|const D37 : num -> num
  #|const D38 : num -> num
  #|const D39 : num -> num
  #|const D40 : num -> num
  #|const D41 : num -> num
  #|const D42 : num -> num
  #|const D43 : num -> num
  #|const D44 : num -> num
  #|const D45 : num -> num
  #|const D46 : num -> num
  #|const D47 : num -> num
  #|const D48 : num -> num
  #|const D49 : num -> num
  #|const D50 : num -> num
  #|const D51 : num -> num
  #|const D52 : num -> num
  #|const D53 : num -> num
  #|const D54 : num -> num
  #|const D55 : num -> num
  #|const D56 : num -> num
  #|const D57 : num -> num
  #|const D58 : num -> num
  #|const D59 : num -> num
  #|const D60 : num -> num
  #|const D61 : num -> num
  #|const D62 : num -> num
  #|const D63 : num -> num
  #|const D64 : num -> num
  #|const D65 : num -> num
  #|const D66 : num -> num
  #|const D67 : num -> num
  #|const D68 : num -> num
  #|const D69 : num -> num
  #|const D70 : num -> num
  #|const D71 : num -> num
  #|const D72 : num -> num
  #|const D73 : num -> num
  #|const D74 : num -> num
  #|const D75 : num -> num
  #|const D76 : num -> num
  #|const D77 : num -> num
  #|const D78 : num -> num
  #|const D79 : num -> num
  #|const D80 : num -> num
  #|const D81 : num -> num
  #|const D82 : num -> num
  #|const D83 : num -> num
  #|const D84 : num -> num
  #|const D85 : num -> num
  #|const D86 : num -> num
  #|const D87 : num -> num
  #|const D88 : num -> num
  #|const D89 : num -> num
  #|const D90 : num -> num
  #|const D91 : num -> num
  #|const D92 : num -> num
  #|const D93 : num -> num
  #|const D94 : num -> num
  #|const D95 : num -> num
  #|const D96 : num -> num
  #|const D97 : num -> num
  #|const D98 : num -> num
  #|const D99 : num -> num
  #|const D100 : num -> num
  #|const D101 : num -> num
  #|const D102 : num -> num
  #|const D103 : num -> num
  #|const D104 : num -> num
  #|const D105 : num -> num
  #|const D106 : num -> num
  #|const D107 : num -> num
  #|const D108 : num -> num
  #|const D109 : num -> num
  #|const D110 : num -> num
  #|const D111 : num -> num
  #|const D112 : num -> num
  #|const D113 : num -> num
  #|const D114 : num -> num
  #|const D115 : num -> num
  #|const D116 : num -> num
  #|const D117 : num -> num
  #|const D118 : num -> num
  #|const D119 : num -> num
  #|const D120 : num -> num
  #|const D121 : num -> num
  #|const D122 : num -> num
  #|const D123 : num -> num
  #|const D124 : num -> num
  #|const D125 : num -> num
  #|const D126 : num -> num
  #|const D127 : num -> num
  #|const D128 : num -> num
  #|const D129 : num -> num
  #|const D130 : num -> num
  #|const D131 : num -> num
  #|const D132 : num -> num
  #|const D133 : num -> num
  #|const D134 : num -> num
  #|const D135 : num -> num
  #|const D136 : num -> num
  #|const D137 : num -> num
  #|const D138 : num -> num
  #|const D139 : num -> num
  #|const D140 : num -> num
  #|const D141 : num -> num
  #|const D142 : num -> num
  #|const D143 : num -> num
  #|const D144 : num -> num
  #|const D145 : num -> num
  #|const D146 : num -> num
  #|const D147 : num -> num
  #|const D148 : num -> num
  #|const D149 : num -> num
  #|const D150 : num -> num
  #|const D151 : num -> num
  #|const D152 : num -> num
  #|const D153 : num -> num
  #|const D154 : num -> num
  #|const D155 : num -> num
  #|const D156 : num -> num
  #|const D157 : num -> num
  #|const D158 : num -> num
  #|const D159 : num -> num
  #|const D160 : num -> num
  #|const D161 : num -> num
  #|const D162 : num -> num
  #|const D163 : num -> num
  #|const D164 : num -> num
  #|const D165 : num -> num
  #|const D166 : num -> num
  #|const D167 : num -> num
  #|const D168 : num -> num
  #|const D169 : num -> num
  #|const D170 : num -> num
  #|const D171 : num -> num
  #|const D172 : num -> num
  #|const D173 : num -> num
  #|const D174 : num -> num
  #|const D175 : num -> num
  #|const D176 : num -> num
  #|const D177 : num -> num
  #|const D178 : num -> num
  #|const D179 : num -> num
  #|const D180 : num -> num
  #|const D181 : num -> num
  #|const D182 : num -> num
  #|const D183 : num -> num
  #|const D184 : num -> num
  #|const D185 : num -> num
  #|const D186 : num -> num
  #|const D187 : num -> num
  #|const D188 : num -> num
  #|const D189 : num -> num
  #|const D190 : num -> num
  #|const D191 : num -> num
  #|const D192 : num -> num
  #|const D193 : num -> num
  #|const D194 : num -> num
  #|const D195 : num -> num
  #|const D196 : num -> num
  #|const D197 : num -> num
  #|const D198 : num -> num
  #|const D199 : num -> num
  #|
  #|def NUM200 = NUMERAL
  #|def D0 = (λ n : num, 200 * n + 0)
  #|def D1 = (λ n : num, 200 * n + 1)
  #|def D2 = (λ n : num, 200 * n + 2)
  #|def D3 = (λ n : num, 200 * n + 3)
  #|def D4 = (λ n : num, 200 * n + 4)
  #|def D5 = (λ n : num, 200 * n + 5)
  #|def D6 = (λ n : num, 200 * n + 6)
  #|def D7 = (λ n : num, 200 * n + 7)
  #|def D8 = (λ n : num, 200 * n + 8)
  #|def D9 = (λ n : num, 200 * n + 9)
  #|def D10 = (λ n : num, 200 * n + 10)
  #|def D11 = (λ n : num, 200 * n + 11)
  #|def D12 = (λ n : num, 200 * n + 12)
  #|def D13 = (λ n : num, 200 * n + 13)
  #|def D14 = (λ n : num, 200 * n + 14)
  #|def D15 = (λ n : num, 200 * n + 15)
  #|def D16 = (λ n : num, 200 * n + 16)
  #|def D17 = (λ n : num, 200 * n + 17)
  #|def D18 = (λ n : num, 200 * n + 18)
  #|def D19 = (λ n : num, 200 * n + 19)
  #|def D20 = (λ n : num, 200 * n + 20)
  #|def D21 = (λ n : num, 200 * n + 21)
  #|def D22 = (λ n : num, 200 * n + 22)
  #|def D23 = (λ n : num, 200 * n + 23)
  #|def D24 = (λ n : num, 200 * n + 24)
  #|def D25 = (λ n : num, 200 * n + 25)
  #|def D26 = (λ n : num, 200 * n + 26)
  #|def D27 = (λ n : num, 200 * n + 27)
  #|def D28 = (λ n : num, 200 * n + 28)
  #|def D29 = (λ n : num, 200 * n + 29)
  #|def D30 = (λ n : num, 200 * n + 30)
  #|def D31 = (λ n : num, 200 * n + 31)
  #|def D32 = (λ n : num, 200 * n + 32)
  #|def D33 = (λ n : num, 200 * n + 33)
  #|def D34 = (λ n : num, 200 * n + 34)
  #|def D35 = (λ n : num, 200 * n + 35)
  #|def D36 = (λ n : num, 200 * n + 36)
  #|def D37 = (λ n : num, 200 * n + 37)
  #|def D38 = (λ n : num, 200 * n + 38)
  #|def D39 = (λ n : num, 200 * n + 39)
  #|def D40 = (λ n : num, 200 * n + 40)
  #|def D41 = (λ n : num, 200 * n + 41)
  #|def D42 = (λ n : num, 200 * n + 42)
  #|def D43 = (λ n : num, 200 * n + 43)
  #|def D44 = (λ n : num, 200 * n + 44)
  #|def D45 = (λ n : num, 200 * n + 45)
  #|def D46 = (λ n : num, 200 * n + 46)
  #|def D47 = (λ n : num, 200 * n + 47)
  #|def D48 = (λ n : num, 200 * n + 48)
  #|def D49 = (λ n : num, 200 * n + 49)
  #|def D50 = (λ n : num, 200 * n + 50)
  #|def D51 = (λ n : num, 200 * n + 51)
  #|def D52 = (λ n : num, 200 * n + 52)
  #|def D53 = (λ n : num, 200 * n + 53)
  #|def D54 = (λ n : num, 200 * n + 54)
  #|def D55 = (λ n : num, 200 * n + 55)
  #|def D56 = (λ n : num, 200 * n + 56)
  #|def D57 = (λ n : num, 200 * n + 57)
  #|def D58 = (λ n : num, 200 * n + 58)
  #|def D59 = (λ n : num, 200 * n + 59)
  #|def D60 = (λ n : num, 200 * n + 60)
  #|def D61 = (λ n : num, 200 * n + 61)
  #|def D62 = (λ n : num, 200 * n + 62)
  #|def D63 = (λ n : num, 200 * n + 63)
  #|def D64 = (λ n : num, 200 * n + 64)
  #|def D65 = (λ n : num, 200 * n + 65)
  #|def D66 = (λ n : num, 200 * n + 66)
  #|def D67 = (λ n : num, 200 * n + 67)
  #|def D68 = (λ n : num, 200 * n + 68)
  #|def D69 = (λ n : num, 200 * n + 69)
  #|def D70 = (λ n : num, 200 * n + 70)
  #|def D71 = (λ n : num, 200 * n + 71)
  #|def D72 = (λ n : num, 200 * n + 72)
  #|def D73 = (λ n : num, 200 * n + 73)
  #|def D74 = (λ n : num, 200 * n + 74)
  #|def D75 = (λ n : num, 200 * n + 75)
  #|def D76 = (λ n : num, 200 * n + 76)
  #|def D77 = (λ n : num, 200 * n + 77)
  #|def D78 = (λ n : num, 200 * n + 78)
  #|def D79 = (λ n : num, 200 * n + 79)
  #|def D80 = (λ n : num, 200 * n + 80)
  #|def D81 = (λ n : num, 200 * n + 81)
  #|def D82 = (λ n : num, 200 * n + 82)
  #|def D83 = (λ n : num, 200 * n + 83)
  #|def D84 = (λ n : num, 200 * n + 84)
  #|def D85 = (λ n : num, 200 * n + 85)
  #|def D86 = (λ n : num, 200 * n + 86)
  #|def D87 = (λ n : num, 200 * n + 87)
  #|def D88 = (λ n : num, 200 * n + 88)
  #|def D89 = (λ n : num, 200 * n + 89)
  #|def D90 = (λ n : num, 200 * n + 90)
  #|def D91 = (λ n : num, 200 * n + 91)
  #|def D92 = (λ n : num, 200 * n + 92)
  #|def D93 = (λ n : num, 200 * n + 93)
  #|def D94 = (λ n : num, 200 * n + 94)
  #|def D95 = (λ n : num, 200 * n + 95)
  #|def D96 = (λ n : num, 200 * n + 96)
  #|def D97 = (λ n : num, 200 * n + 97)
  #|def D98 = (λ n : num, 200 * n + 98)
  #|def D99 = (λ n : num, 200 * n + 99)
  #|def D100 = (λ n : num, 200 * n + 100)
  #|def D101 = (λ n : num, 200 * n + 101)
  #|def D102 = (λ n : num, 200 * n + 102)
  #|def D103 = (λ n : num, 200 * n + 103)
  #|def D104 = (λ n : num, 200 * n + 104)
  #|def D105 = (λ n : num, 200 * n + 105)
  #|def D106 = (λ n : num, 200 * n + 106)
  #|def D107 = (λ n : num, 200 * n + 107)
  #|def D108 = (λ n : num, 200 * n + 108)
  #|def D109 = (λ n : num, 200 * n + 109)
  #|def D110 = (λ n : num, 200 * n + 110)
  #|def D111 = (λ n : num, 200 * n + 111)
  #|def D112 = (λ n : num, 200 * n + 112)
  #|def D113 = (λ n : num, 200 * n + 113)
  #|def D114 = (λ n : num, 200 * n + 114)
  #|def D115 = (λ n : num, 200 * n + 115)
  #|def D116 = (λ n : num, 200 * n + 116)
  #|def D117 = (λ n : num, 200 * n + 117)
  #|def D118 = (λ n : num, 200 * n + 118)
  #|def D119 = (λ n : num, 200 * n + 119)
  #|def D120 = (λ n : num, 200 * n + 120)
  #|def D121 = (λ n : num, 200 * n + 121)
  #|def D122 = (λ n : num, 200 * n + 122)
  #|def D123 = (λ n : num, 200 * n + 123)
  #|def D124 = (λ n : num, 200 * n + 124)
  #|def D125 = (λ n : num, 200 * n + 125)
  #|def D126 = (λ n : num, 200 * n + 126)
  #|def D127 = (λ n : num, 200 * n + 127)
  #|def D128 = (λ n : num, 200 * n + 128)
  #|def D129 = (λ n : num, 200 * n + 129)
  #|def D130 = (λ n : num, 200 * n + 130)
  #|def D131 = (λ n : num, 200 * n + 131)
  #|def D132 = (λ n : num, 200 * n + 132)
  #|def D133 = (λ n : num, 200 * n + 133)
  #|def D134 = (λ n : num, 200 * n + 134)
  #|def D135 = (λ n : num, 200 * n + 135)
  #|def D136 = (λ n : num, 200 * n + 136)
  #|def D137 = (λ n : num, 200 * n + 137)
  #|def D138 = (λ n : num, 200 * n + 138)
  #|def D139 = (λ n : num, 200 * n + 139)
  #|def D140 = (λ n : num, 200 * n + 140)
  #|def D141 = (λ n : num, 200 * n + 141)
  #|def D142 = (λ n : num, 200 * n + 142)
  #|def D143 = (λ n : num, 200 * n + 143)
  #|def D144 = (λ n : num, 200 * n + 144)
  #|def D145 = (λ n : num, 200 * n + 145)
  #|def D146 = (λ n : num, 200 * n + 146)
  #|def D147 = (λ n : num, 200 * n + 147)
  #|def D148 = (λ n : num, 200 * n + 148)
  #|def D149 = (λ n : num, 200 * n + 149)
  #|def D150 = (λ n : num, 200 * n + 150)
  #|def D151 = (λ n : num, 200 * n + 151)
  #|def D152 = (λ n : num, 200 * n + 152)
  #|def D153 = (λ n : num, 200 * n + 153)
  #|def D154 = (λ n : num, 200 * n + 154)
  #|def D155 = (λ n : num, 200 * n + 155)
  #|def D156 = (λ n : num, 200 * n + 156)
  #|def D157 = (λ n : num, 200 * n + 157)
  #|def D158 = (λ n : num, 200 * n + 158)
  #|def D159 = (λ n : num, 200 * n + 159)
  #|def D160 = (λ n : num, 200 * n + 160)
  #|def D161 = (λ n : num, 200 * n + 161)
  #|def D162 = (λ n : num, 200 * n + 162)
  #|def D163 = (λ n : num, 200 * n + 163)
  #|def D164 = (λ n : num, 200 * n + 164)
  #|def D165 = (λ n : num, 200 * n + 165)
  #|def D166 = (λ n : num, 200 * n + 166)
  #|def D167 = (λ n : num, 200 * n + 167)
  #|def D168 = (λ n : num, 200 * n + 168)
  #|def D169 = (λ n : num, 200 * n + 169)
  #|def D170 = (λ n : num, 200 * n + 170)
  #|def D171 = (λ n : num, 200 * n + 171)
  #|def D172 = (λ n : num, 200 * n + 172)
  #|def D173 = (λ n : num, 200 * n + 173)
  #|def D174 = (λ n : num, 200 * n + 174)
  #|def D175 = (λ n : num, 200 * n + 175)
  #|def D176 = (λ n : num, 200 * n + 176)
  #|def D177 = (λ n : num, 200 * n + 177)
  #|def D178 = (λ n : num, 200 * n + 178)
  #|def D179 = (λ n : num, 200 * n + 179)
  #|def D180 = (λ n : num, 200 * n + 180)
  #|def D181 = (λ n : num, 200 * n + 181)
  #|def D182 = (λ n : num, 200 * n + 182)
  #|def D183 = (λ n : num, 200 * n + 183)
  #|def D184 = (λ n : num, 200 * n + 184)
  #|def D185 = (λ n : num, 200 * n + 185)
  #|def D186 = (λ n : num, 200 * n + 186)
  #|def D187 = (λ n : num, 200 * n + 187)
  #|def D188 = (λ n : num, 200 * n + 188)
  #|def D189 = (λ n : num, 200 * n + 189)
  #|def D190 = (λ n : num, 200 * n + 190)
  #|def D191 = (λ n : num, 200 * n + 191)
  #|def D192 = (λ n : num, 200 * n + 192)
  #|def D193 = (λ n : num, 200 * n + 193)
  #|def D194 = (λ n : num, 200 * n + 194)
  #|def D195 = (λ n : num, 200 * n + 195)
  #|def D196 = (λ n : num, 200 * n + 196)
  #|def D197 = (λ n : num, 200 * n + 197)
  #|def D198 = (λ n : num, 200 * n + 198)
  #|def D199 = (λ n : num, 200 * n + 199)
  #|
  #|thm num_def = |- NUM200 = NUMERAL
  #|thm num_def_sym = |- NUMERAL = NUM200
  #|thm NUM_THM = [n : num] |- NUM200 n = n
  #|thm b0_def = [n : num] |- D0 n = 200 * n + 0
  #|thm ADD_0_n = [n : num] |- _0 + n = n
  #|thm ADD_n_0 = [n : num] |- n + _0 = n
  #|thm MUL_n_0 = [n : num] |- n * _0 = 0
  #|thm B0_0 = |- D0 _0 = _0
  #|thm B0_EXPLICIT = [n : num] |- D0 n = 200 * n
  #|thm DIV_BASE = [m : num, q : num, r : num] DIV m 200 = q, MOD m 200 = r |- m = 200 * q + r
  #|thm ZERO_EQ_ZERO = |- 0 = _0
  #|thm SYM_ZERO_EQ_ZERO = |- _0 = 0
  #|thm SYM_NUM_THM = [n : num] |- n = NUM200 n
  #|thm SUC_NUM = [n : num] |- SUC (NUM200 n) = NUM200 (SUC n)
  #|thm SUC_0 = |- SUC _0 = D1 _0
  #|thm SUC_MAX = [n : num] |- SUC (D199 n) = D0 (SUC n)
  #|thm EQ_0_NUM = [n : num] |- NUM200 n = _0 <=> n = _0
  #|thm EQ_B0_0 = [n : num] |- D0 n = _0 <=> n = _0
  #|thm EQ_0_0 = |- _0 = _0 <=> T
  #|thm eq_0_lemma = [a : num, b : num] |- a + b = _0 <=> a = _0 ∧ b = _0
  #|thm PRE_NUM = [n : num] |- PRE (NUM200 n) = NUM200 (PRE n)
  #|thm PRE_0 = |- PRE _0 = _0
  #|thm PRE_B1_0 = |- PRE (D1 _0) = _0
  #|thm PRE_B0_n0 = [n : num] n = _0 <=> T |- PRE (D0 n) = _0
  #|thm PRE_B0_n1 = [n : num] n = _0 <=> F |- PRE (D0 n) = D199 (PRE n)
  #|thm PRE_lemma = [n : num, m : num] n = _0 <=> F |- SUC m = n <=> PRE n = m
  #|thm b1_pre_thm = [n : num] |- PRE (D1 n) = D0 n
  #|thm GT0_NUM = [n : num] |- NUM200 _0 < NUM200 n <=> _0 < n
  #|thm gt0_0 = |- _0 < _0 <=> F
  #|thm gt0_b0 = [n : num] |- _0 < D0 n <=> _0 < n
  #|thm EQ_NUM = [m : num, n : num] |- NUM200 m = NUM200 n <=> m = n
  #|thm eq_0_sym = [n : num] |- _0 = n <=> n = _0
  #|thm LT_NUM = [m : num, n : num] |- NUM200 m < NUM200 n <=> m < n
  #|thm LE_NUM = [m : num, n : num] |- NUM200 m <= NUM200 n <=> m <= n
  #|thm LT_n_0 = [n : num] |- n < _0 <=> F
  #|thm LE_0_n = [n : num] |- _0 <= n <=> T
  #|thm SUC_LT_THM = [m : num, n : num] |- SUC m < SUC n <=> m < n
  #|thm SUC_LE_THM = [m : num, n : num] |- SUC m <= SUC n <=> m <= n
  #|thm ADD_NUM = [m : num, n : num] |- NUM200 m + NUM200 n = NUM200 (m + n)
  #|thm CADD_0_n = [n : num] |- SUC (_0 + n) = SUC n
  #|thm CADD_n_0 = [n : num] |- SUC (n + _0) = SUC n
  #|thm B0_SUC = [n : num] |- D0 (SUC n) = 200 + D0 n
  #|thm B0_ADD = [m : num, n : num] |- D0 m + D0 n = D0 (m + n)
  #|thm SUC_ADD_RIGHT = [m : num, n : num] |- SUC (m + n) = m + SUC n
  #|thm SUB_NUM = [m : num, n : num] |- NUM200 m - NUM200 n = NUM200 (m - n)
  #|thm SUB_lemma1 = [n : num, t : num, m : num] n + t = m |- m - n = t
  #|thm SUB_lemma2 = [m : num, t : num, n : num] m + t = n |- m - n = _0
  #|thm LE_lemma = [n : num, t : num, m : num] n + t = m |- n <= m
  #|thm MUL_NUM = [m : num, n : num] |- NUM200 m * NUM200 n = NUM200 (m * n)
  #|thm MUL_0_n = [n : num] |- _0 * n = _0
  #|thm `MUL_n_0#v1` = [n : num] |- n * _0 = _0
  #|thm MUL_1_n = [n : num] |- D1 _0 * n = n
  #|thm MUL_n_1 = [n : num] |- n * D1 _0 = n
  #|thm MUL_B0_t = [n : num, t : num] |- D0 n * t = D0 (n * t)
  #|thm MUL_t_B0 = [t : num, n : num] |- t * D0 n = D0 (t * n)
  #|thm MUL_SUC_RIGHT = [n : num, m : num] |- m * SUC n = m * n + m
  #|thm prod_lemma = [m : num, r : num, n : num, t : num] |- (t + D0 m) * (r + D0 n) = t * r + D0 (D0 (m * n) + (m * r + n * t))
  #|thm ADD_ASSOC' = [m : num, n : num, p : num] |- m + (n + p) = m + n + p
  #|thm MULT_AC' = [n : num, m : num] |- m * n = n * m
  #|thm DIV_NUM = [m : num, n : num] |- DIV (NUM200 m) (NUM200 n) = NUM200 (DIV m n)
  #|thm DIV_UNIQ' = [r : num, n : num, q : num, m : num] r < n <=> T, q * n + r = m |- DIV m n = q
  #|thm EVEN_NUM = [n : num] |- EVEN (NUM200 n) <=> EVEN n
  #|thm ODD_NUM = [n : num] |- ODD (NUM200 n) <=> ODD n
  #|thm EVEN_ZERO = |- EVEN _0 <=> T
  #|thm ODD_ZERO = |- ODD _0 <=> F
  #|thm EVEN_B0 = [n : num] |- EVEN (D0 n) <=> T
  #|thm ODD_B0 = [n : num] |- ODD (D0 n) <=> F
  #|thm EVEN_SUC_T = [n : num] |- (EVEN (SUC n) <=> T) <=> EVEN n <=> F
  #|thm EVEN_SUC_F = [n : num] |- (EVEN (SUC n) <=> F) <=> EVEN n <=> T
  #|thm ODD_SUC_T = [n : num] |- (ODD (SUC n) <=> T) <=> ODD n <=> F
  #|thm ODD_SUC_F = [n : num] |- (ODD (SUC n) <=> F) <=> ODD n <=> T

///|
fn init {
  @theory.register_interface("Formal_ineqs/arith/arith_num", theory_interface)
}
