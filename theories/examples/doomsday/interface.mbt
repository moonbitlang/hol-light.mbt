// Checked-in human-readable theory interface for Examples/doomsday.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/doomsday`.

///|
pub let theory_interface : String =
  #|theory "Examples/doomsday"
  #|
  #|type day/0
  #|
  #|const leap_year : num -> bool
  #|const days_in_month : num -> num -> num
  #|const days_in_year : num -> num
  #|const valid_date : prod(num, prod(num, num)) -> bool
  #|const cumdays_before : num -> num -> num
  #|const day_of_year : num -> num -> num -> num
  #|const cumulative_days : num -> num
  #|const day_number : num -> num -> num -> num
  #|const day_of_week : num -> num -> num -> num
  #|const doomsday_date : num -> num -> num
  #|const century_anchor : num -> num
  #|const doomsday : num -> num
  #|const year_doomsday : num -> num
  #|const doomsday_algorithm : num -> num -> num -> num
  #|const _mk_day : recspace(bool) -> day
  #|const _dest_day : day -> recspace(bool)
  #|const _g_Examples_doomsday_1 : day
  #|const _g_Examples_doomsday_2 : day
  #|const _g_Examples_doomsday_3 : day
  #|const _g_Examples_doomsday_4 : day
  #|const _g_Examples_doomsday_5 : day
  #|const _g_Examples_doomsday_6 : day
  #|const _g_Examples_doomsday_7 : day
  #|const Sunday : day
  #|const Monday : day
  #|const Tuesday : day
  #|const Wednesday : day
  #|const Thursday : day
  #|const Friday : day
  #|const Saturday : day
  #|const dayname : num -> day
  #|const doomsday_day : num -> num -> num -> day
  #|
  #|def leap_year = (λ _v1 : num, num_divides 4 _v1 ∧ ¬num_divides 100 _v1 ∨ num_divides 400 _v1)
  #|def days_in_month = (λ _v1 _v2 : num, COND (_v2 = 1) 31 (COND (_v2 = 2) (COND (leap_year _v1) 29 28) (COND (_v2 = 3) 31 (COND (_v2 = 4) 30 (COND (_v2 = 5) 31 (COND (_v2 = 6) 30 (COND (_v2 = 7) 31 (COND (_v2 = 8) 31 (COND (_v2 = 9) 30 (COND (_v2 = 10) 31 (COND (_v2 = 11) 30 (COND (_v2 = 12) 31 0))))))))))))
  #|def days_in_year = (λ _v1 : num, COND (leap_year _v1) 366 365)
  #|def valid_date = (λ _v1 : prod(num, prod(num, num)), 1 <= FST (SND _v1) ∧ FST (SND _v1) <= 12 ∧ 1 <= SND (SND _v1) ∧ SND (SND _v1) <= days_in_month (FST _v1) (FST (SND _v1)))
  #|def cumdays_before = (λ _v1 _v2 : num, COND (_v2 <= 1) 0 (COND (_v2 = 2) 31 (COND (_v2 = 3) (COND (leap_year _v1) 60 59) (COND (_v2 = 4) (COND (leap_year _v1) 91 90) (COND (_v2 = 5) (COND (leap_year _v1) 121 120) (COND (_v2 = 6) (COND (leap_year _v1) 152 151) (COND (_v2 = 7) (COND (leap_year _v1) 182 181) (COND (_v2 = 8) (COND (leap_year _v1) 213 212) (COND (_v2 = 9) (COND (leap_year _v1) 244 243) (COND (_v2 = 10) (COND (leap_year _v1) 274 273) (COND (_v2 = 11) (COND (leap_year _v1) 305 304) (COND (_v2 = 12) (COND (leap_year _v1) 335 334) (COND (leap_year _v1) 366 365)))))))))))))
  #|def day_of_year = (λ _v1 _v2 _v3 : num, cumdays_before _v1 _v2 + _v3)
  #|def cumulative_days = `@` (λ cumulative_days : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))), cumulative_days _v1 0 = 0 ∧ (∀ y : num, cumulative_days _v1 (SUC y) = cumulative_days _v1 y + days_in_year y)) (99, 117, 109, 117, 108, 97, 116, 105, 118, 101, 95, 100, 97, 121, 115)
  #|def day_number = (λ _v1 _v2 _v3 : num, cumulative_days _v1 + day_of_year _v1 _v2 _v3)
  #|def day_of_week = (λ _v1 _v2 _v3 : num, MOD (day_number _v1 _v2 _v3 + 5) 7)
  #|def doomsday_date = (λ _v1 _v2 : num, COND (_v2 = 1) (COND (leap_year _v1) 4 3) (COND (_v2 = 2) (COND (leap_year _v1) 29 28) (COND (_v2 = 3) 7 (COND (_v2 = 4) 4 (COND (_v2 = 5) 9 (COND (_v2 = 6) 6 (COND (_v2 = 7) 11 (COND (_v2 = 8) 8 (COND (_v2 = 9) 5 (COND (_v2 = 10) 10 (COND (_v2 = 11) 7 12)))))))))))
  #|def century_anchor = (λ _v1 : num, MOD (5 * MOD _v1 4 + 2) 7)
  #|def doomsday = (λ _v1 : num, MOD (century_anchor (DIV _v1 100) + (MOD _v1 100 + DIV (MOD _v1 100) 4)) 7)
  #|def year_doomsday = (λ _v1 : num, MOD (cumulative_days _v1 + COND (leap_year _v1) 2 1) 7)
  #|def doomsday_algorithm = (λ _v1 _v2 _v3 : num, MOD (doomsday _v1 + (_v3 + (35 - doomsday_date _v1 _v2))) 7)
  #|def _g_Examples_doomsday_1 = _mk_day (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_doomsday_2 = _mk_day (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_doomsday_3 = _mk_day (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_doomsday_4 = _mk_day (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_doomsday_5 = _mk_day (CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_doomsday_6 = _mk_day (CONSTR (SUC (SUC (SUC (SUC (SUC 0))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_doomsday_7 = _mk_day (CONSTR (SUC (SUC (SUC (SUC (SUC (SUC 0)))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def Sunday = _g_Examples_doomsday_1
  #|def Monday = _g_Examples_doomsday_2
  #|def Tuesday = _g_Examples_doomsday_3
  #|def Wednesday = _g_Examples_doomsday_4
  #|def Thursday = _g_Examples_doomsday_5
  #|def Friday = _g_Examples_doomsday_6
  #|def Saturday = _g_Examples_doomsday_7
  #|def dayname = (λ _v1 : num, COND (_v1 = 0) Sunday (COND (_v1 = 1) Monday (COND (_v1 = 2) Tuesday (COND (_v1 = 3) Wednesday (COND (_v1 = 4) Thursday (COND (_v1 = 5) Friday Saturday))))))
  #|def doomsday_day = (λ _v1 _v2 _v3 : num, dayname (doomsday_algorithm _v1 _v2 _v3))
  #|
  #|thm leap_year = |- ∀ y : num, leap_year y <=> num_divides 4 y ∧ ¬num_divides 100 y ∨ num_divides 400 y
  #|thm LEAP_YEAR_MOD = |- ∀ y : num, leap_year y <=> MOD y 4 = 0 ∧ ¬(MOD y 100 = 0) ∨ MOD y 400 = 0
  #|thm days_in_month = |- ∀ y m : num, days_in_month y m = COND (m = 1) 31 (COND (m = 2) (COND (leap_year y) 29 28) (COND (m = 3) 31 (COND (m = 4) 30 (COND (m = 5) 31 (COND (m = 6) 30 (COND (m = 7) 31 (COND (m = 8) 31 (COND (m = 9) 30 (COND (m = 10) 31 (COND (m = 11) 30 (COND (m = 12) 31 0)))))))))))
  #|thm days_in_year = |- ∀ y : num, days_in_year y = COND (leap_year y) 366 365
  #|thm valid_date = |- ∀ d y m : num, valid_date (y, m, d) <=> 1 <= m ∧ m <= 12 ∧ 1 <= d ∧ d <= days_in_month y m
  #|thm LEAP_YEAR_2000 = |- leap_year 2000
  #|thm NOT_LEAP_YEAR_1900 = |- ¬leap_year 1900
  #|thm LEAP_YEAR_2024 = |- leap_year 2024
  #|thm NOT_LEAP_YEAR_2023 = |- ¬leap_year 2023
  #|thm NOT_LEAP_YEAR_2100 = |- ¬leap_year 2100
  #|thm LEAP_YEAR_2400 = |- leap_year 2400
  #|thm DAYS_IN_MONTH_POS = |- ∀ y m : num, 1 <= m ∧ m <= 12 ==> 1 <= days_in_month y m
  #|thm DAYS_IN_MONTH_UPPER = |- ∀ y m : num, days_in_month y m <= 31
  #|thm cumdays_before = |- ∀ m y : num, cumdays_before y m = COND (m <= 1) 0 (COND (m = 2) 31 (COND (m = 3) (COND (leap_year y) 60 59) (COND (m = 4) (COND (leap_year y) 91 90) (COND (m = 5) (COND (leap_year y) 121 120) (COND (m = 6) (COND (leap_year y) 152 151) (COND (m = 7) (COND (leap_year y) 182 181) (COND (m = 8) (COND (leap_year y) 213 212) (COND (m = 9) (COND (leap_year y) 244 243) (COND (m = 10) (COND (leap_year y) 274 273) (COND (m = 11) (COND (leap_year y) 305 304) (COND (m = 12) (COND (leap_year y) 335 334) (COND (leap_year y) 366 365))))))))))))
  #|thm day_of_year = |- ∀ y m d : num, day_of_year y m d = cumdays_before y m + d
  #|thm CUMDAYS_BEFORE_STEP = |- ∀ y m : num, 1 <= m ∧ m <= 12 ==> cumdays_before y (m + 1) = cumdays_before y m + days_in_month y m
  #|thm DAYS_IN_YEAR_SUM = |- ∀ y : num, days_in_year y = cumdays_before y 13
  #|thm cumulative_days = [y : num] |- cumulative_days 0 = 0 ∧ cumulative_days (SUC y) = cumulative_days y + days_in_year y
  #|thm day_number = |- ∀ y m d : num, day_number y m d = cumulative_days y + day_of_year y m d
  #|thm day_of_week = |- ∀ y m d : num, day_of_week y m d = MOD (day_number y m d + 5) 7
  #|thm doomsday_date = |- ∀ y m : num, doomsday_date y m = COND (m = 1) (COND (leap_year y) 4 3) (COND (m = 2) (COND (leap_year y) 29 28) (COND (m = 3) 7 (COND (m = 4) 4 (COND (m = 5) 9 (COND (m = 6) 6 (COND (m = 7) 11 (COND (m = 8) 8 (COND (m = 9) 5 (COND (m = 10) 10 (COND (m = 11) 7 12))))))))))
  #|thm century_anchor = |- ∀ c : num, century_anchor c = MOD (5 * MOD c 4 + 2) 7
  #|thm doomsday = |- ∀ y : num, doomsday y = MOD (century_anchor (DIV y 100) + (MOD y 100 + DIV (MOD y 100) 4)) 7
  #|thm VALID_DOOMSDAY = |- ∀ y m : num, 1 <= m ∧ m <= 12 ==> valid_date (y, m, doomsday_date y m)
  #|thm MOD_ADD_EQ_COMPAT = |- ∀ a b c n : num, MOD a n = MOD b n ==> MOD (c + a) n = MOD (c + b) n
  #|thm year_doomsday = |- ∀ y : num, year_doomsday y = MOD (cumulative_days y + COND (leap_year y) 2 1) 7
  #|thm YEAR_DOOMSDAY_EQ_DOW = |- ∀ y m : num, 1 <= m ∧ m <= 12 ==> day_of_week y m (doomsday_date y m) = year_doomsday y
  #|thm DOOMSDAY_SAME_WEEKDAY = |- ∀ y m1 m2 : num, 1 <= m1 ∧ m1 <= 12 ∧ 1 <= m2 ∧ m2 <= 12 ==> day_of_week y m1 (doomsday_date y m1) = day_of_week y m2 (doomsday_date y m2)
  #|thm CUMULATIVE_DAYS_SUC = |- ∀ y : num, cumulative_days (SUC y) = cumulative_days y + days_in_year y
  #|thm LEAP_YEAR_IN_CENTURY = |- ∀ c t : num, 0 < t ∧ t < 100 ==> (leap_year (100 * c + t) <=> MOD t 4 = 0)
  #|thm YEAR_DOOMSDAY_STEP = |- ∀ y : num, year_doomsday (SUC y) = MOD (year_doomsday y + COND (leap_year (SUC y)) 2 1) 7
  #|thm DOOMSDAY_STEP = |- ∀ c t : num, t < 99 ==> doomsday (100 * c + SUC t) = MOD (doomsday (100 * c + t) + COND (MOD (SUC t) 4 = 0) 2 1) 7
  #|thm WITHIN_CENTURY = |- ∀ c : num, year_doomsday (100 * c) = doomsday (100 * c) ==> (∀ t : num, t < 100 ==> year_doomsday (100 * c + t) = doomsday (100 * c + t))
  #|thm YEAR_DOOMSDAY_0 = |- year_doomsday 0 = 2
  #|thm DOOMSDAY_0 = |- doomsday 0 = 2
  #|thm YEAR_DOOMSDAY_100 = |- year_doomsday 100 = 0
  #|thm YEAR_DOOMSDAY_200 = |- year_doomsday 200 = 5
  #|thm YEAR_DOOMSDAY_300 = |- year_doomsday 300 = 3
  #|thm YEAR_DOOMSDAY_400 = |- year_doomsday 400 = 2
  #|thm DOOMSDAY_100 = |- doomsday 100 = 0
  #|thm DOOMSDAY_200 = |- doomsday 200 = 5
  #|thm DOOMSDAY_300 = |- doomsday 300 = 3
  #|thm LEAP_YEAR_400_PERIOD = |- ∀ y : num, leap_year (y + 400) <=> leap_year y
  #|thm DOOMSDAY_400_PERIOD = |- ∀ y : num, doomsday (y + 400) = doomsday y
  #|thm YEAR_DOOMSDAY_400_PERIOD = |- ∀ y : num, year_doomsday (y + 400) = year_doomsday y
  #|thm CENTURY_BASE_ALL = |- ∀ c : num, year_doomsday (100 * c) = doomsday (100 * c)
  #|thm YEAR_DOOMSDAY_EQ_DOOMSDAY = |- ∀ y : num, year_doomsday y = doomsday y
  #|thm DOOMSDAY_CORRECT = |- ∀ y m : num, 1 <= m ∧ m <= 12 ==> day_of_week y m (doomsday_date y m) = doomsday y
  #|thm DOW_SHIFT = |- ∀ y m d1 d2 : num, day_of_week y m (d1 + d2) = MOD (day_of_week y m d1 + d2) 7
  #|thm DOW_FROM_DOOMSDAY = |- ∀ y m d : num, 1 <= m ∧ m <= 12 ∧ doomsday_date y m <= d ==> day_of_week y m d = MOD (doomsday y + (d - doomsday_date y m)) 7
  #|thm CUMDAYS_400 = |- cumulative_days 400 = 146097
  #|thm CUMULATIVE_DAYS_400_MOD7 = |- ∀ y : num, MOD (cumulative_days (y + 400)) 7 = MOD (cumulative_days y) 7
  #|thm DAY_OF_WEEK_400_PERIOD = |- ∀ y m d : num, day_of_week (y + 400) m d = day_of_week y m d
  #|thm DOW_PERIOD = |- ∀ y m d k : num, day_of_week y m (d + 7 * k) = day_of_week y m d
  #|thm DOOMSDAY_DATE_BOUND = |- ∀ y m : num, 1 <= m ∧ m <= 12 ==> 1 <= doomsday_date y m ∧ doomsday_date y m <= 29
  #|thm doomsday_algorithm = |- ∀ d y m : num, doomsday_algorithm y m d = MOD (doomsday y + (d + (35 - doomsday_date y m))) 7
  #|thm DOOMSDAY_ALGORITHM_CORRECT = |- ∀ y m d : num, valid_date (y, m, d) ==> doomsday_algorithm y m d = day_of_week y m d
  #|thm day_INDUCT = |- ∀ P : day -> bool, P Sunday ∧ P Monday ∧ P Tuesday ∧ P Wednesday ∧ P Thursday ∧ P Friday ∧ P Saturday ==> (∀ x : day, P x)
  #|thm day_RECURSION = |- ∀ f0 f1 f2 f3 f4 f5 f6 : 'Z, ∃ fn_ : day -> 'Z, fn_ Sunday = f0 ∧ fn_ Monday = f1 ∧ fn_ Tuesday = f2 ∧ fn_ Wednesday = f3 ∧ fn_ Thursday = f4 ∧ fn_ Friday = f5 ∧ fn_ Saturday = f6
  #|thm dayname = |- ∀ n : num, dayname n = COND (n = 0) Sunday (COND (n = 1) Monday (COND (n = 2) Tuesday (COND (n = 3) Wednesday (COND (n = 4) Thursday (COND (n = 5) Friday Saturday)))))
  #|thm doomsday_day = |- ∀ y m d : num, doomsday_day y m d = dayname (doomsday_algorithm y m d)
  #|thm DOOMSDAY_DAY_CORRECT = |- ∀ y m d : num, valid_date (y, m, d) ==> doomsday_day y m d = dayname (day_of_week y m d)
  #|thm DAY_1776_7_4 = |- doomsday_day 1776 7 4 = Thursday
  #|thm DAY_1969_7_20 = |- doomsday_day 1969 7 20 = Sunday
  #|thm DAY_1989_11_9 = |- doomsday_day 1989 11 9 = Thursday
  #|thm DAY_2000_1_1 = |- doomsday_day 2000 1 1 = Saturday
  #|thm DAY_2026_3_26 = |- doomsday_day 2026 3 26 = Thursday
  #|thm DAY_1966_12_14 = |- doomsday_day 1966 12 14 = Wednesday
  #|thm DAY_2005_03_25 = |- doomsday_day 2005 3 25 = Friday
  #|
  #|state pair_def leap_year
  #|state pair_def days_in_month
  #|state pair_def days_in_year
  #|state pair_def valid_date
  #|state pair_def cumdays_before
  #|state pair_def day_of_year
  #|state pair_def (|- cumulative_days = `@` (λ cumulative_days : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))), cumulative_days _v1 0 = 0 ∧ (∀ y : num, cumulative_days _v1 (SUC y) = cumulative_days _v1 y + days_in_year y)) (99, 117, 109, 117, 108, 97, 116, 105, 118, 101, 95, 100, 97, 121, 115))
  #|state pair_def cumulative_days
  #|state pair_def day_number
  #|state pair_def day_of_week
  #|state pair_def doomsday_date
  #|state pair_def century_anchor
  #|state pair_def doomsday
  #|state pair_def year_doomsday
  #|state pair_def doomsday_algorithm
  #|state pair_def (|- _g_Examples_doomsday_1 = _mk_day (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_doomsday_2 = _mk_day (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_doomsday_3 = _mk_day (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_doomsday_4 = _mk_day (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_doomsday_5 = _mk_day (CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_doomsday_6 = _mk_day (CONSTR (SUC (SUC (SUC (SUC (SUC 0))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_doomsday_7 = _mk_day (CONSTR (SUC (SUC (SUC (SUC (SUC (SUC 0)))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- Sunday = _g_Examples_doomsday_1)
  #|state pair_def (|- Monday = _g_Examples_doomsday_2)
  #|state pair_def (|- Tuesday = _g_Examples_doomsday_3)
  #|state pair_def (|- Wednesday = _g_Examples_doomsday_4)
  #|state pair_def (|- Thursday = _g_Examples_doomsday_5)
  #|state pair_def (|- Friday = _g_Examples_doomsday_6)
  #|state pair_def (|- Saturday = _g_Examples_doomsday_7)
  #|state pair_def dayname
  #|state pair_def doomsday_day
  #|state spec ["cumulative_days"] (|- ∃ cumulative_days : num -> num, cumulative_days 0 = 0 ∧ (∀ y : num, cumulative_days (SUC y) = cumulative_days y + days_in_year y)) => (|- cumulative_days 0 = 0 ∧ (∀ y : num, cumulative_days (SUC y) = cumulative_days y + days_in_year y))
  #|state ind_store ("day", 7) day_INDUCT day_RECURSION
  #|state ind_type "enum Day { Sunday; Monday; Tuesday; Wednesday; Thursday; Friday; Saturday }" day_INDUCT day_RECURSION
  #|state distinct "day" (|- ¬(Sunday = Monday) ∧ ¬(Sunday = Tuesday) ∧ ¬(Sunday = Wednesday) ∧ ¬(Sunday = Thursday) ∧ ¬(Sunday = Friday) ∧ ¬(Sunday = Saturday) ∧ ¬(Monday = Tuesday) ∧ ¬(Monday = Wednesday) ∧ ¬(Monday = Thursday) ∧ ¬(Monday = Friday) ∧ ¬(Monday = Saturday) ∧ ¬(Tuesday = Wednesday) ∧ ¬(Tuesday = Thursday) ∧ ¬(Tuesday = Friday) ∧ ¬(Tuesday = Saturday) ∧ ¬(Wednesday = Thursday) ∧ ¬(Wednesday = Friday) ∧ ¬(Wednesday = Saturday) ∧ ¬(Thursday = Friday) ∧ ¬(Thursday = Saturday) ∧ ¬(Friday = Saturday))

///|
fn init {
  @theory.register_interface("Examples/doomsday", theory_interface)
}
