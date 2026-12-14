(* double an integer *)
fun double x = x + x;

(* returns the max of three integers  *)
fun max(x:int, y:int, z:int) =
  if x > y andalso x > z then x
  else if y > z then y
  else z;

(* calculate factorial *)
fun fact 0 = 1
  | fact x = x * fact(x - 1);

(* calculate greatest common denominator  *)
fun gcd(m, n) =
  if m = n then n
  else if m > n then gcd(m - n, n)
  else gcd(m, n - m)

(* concatenate two lists of generic type *)
fun concat (nil, b) = b
  | concat(a, b) = hd(a)::concat(tl a, b);


(* length of a list *)
fun len [] = 0
  | len l = 1 + len(tl l);

(* double all items in a list *)
fun double_all [] = []
  | double_all(h::t) = double(h)::double_all(t);

(* reverse a list *)
fun reverse [] = []
  | reverse (h::t) = reverse(t) @ [h]

(* sum of a list of integers  *)
fun sum [] = 0
  | sum(h::t) = h + sum(t);

(* apply a function to a list if items *)
fun apply (f, []) = []
  | apply(f, h::t) = f(h)::apply(f, t);

(* square all items in a list *)
fun square_all l = apply(fn x => x * x, l);

(* filter items in a list *)
fun filter (f, []) = []
  | filter(f, h::t) = if f(h)
                      then h::filter(f, t)
                      else filter(f, t);

(* remove odd numbers from a list *)
fun filter_even l = filter(fn x => x mod 2 = 0, l)

(*
==================================================================================
   TESTS
==================================================================================
*)

(* double *)
val test_double_pos = (double 5 = 10)
val test_double_zero = (double 0 = 0)
val test_double_neg = (double ~4 = ~8)

(* max *)
val test_max_first = (max(10, 4, 2) = 10)
val test_max_second = (max(10, 44, 2) = 44)
val test_max_eq = (max(10, 10, 10) = 10)

(* fact *)
val test_fact_base = (fact 0 = 1)
val test_fact_one = (fact 1 = 1)
val test_fact = (fact 5 = 120)

(* gcd *)
val test_gcd_diff = (gcd(1045872, 1692279) = 7263)
val test_gcd_id = (gcd(14, 14) = 14)

(* concat *)
val test_concat_ints = (concat([1, 2], [3, 4]) = [1, 2, 3, 4])
val test_concat_str = (concat(["a", "b", "c"], ["x", "y", "z"]) = ["a", "b", "c", "x", "y", "z"])

(* len *)
val test_len_empty = (len [] = 0);
val test_len = (len [1, 2, 3, 4, 5] = 5)

(* double_all *)
val test_double_all_empty = (double_all [] = []);
val test_double_all = (double_all [1, 2, 3, 4, ~5] = [2, 4, 6, 8, ~10])

(* sum *)
val test_sum_empty = (sum [] = 0)
val test_sum = (sum [1, 2, 3, 10, 11, 12] = 39);
val test_sum_neg = (sum [1, 2, 3, ~10, ~11, ~12] = ~27)

(* reverse *)
val test_reverse_empty = (reverse [] = [])
val test_reverse = (reverse [9, 8, 7, ~6, ~5, ~4] = [~4, ~5, ~6, 7, 8, 9])

(* square all *)
val test_square_empty = (square_all [] = [])
val test_square_all = (square_all [1, 2, 3, 4, ~5] = [1, 4, 9, 16, 25])

(* filter even *)
val test_filter_empty = (filter_even [] = [])
val test_filter_even = (filter_even [9, 10, 1, 2, 11, 13, 19, 12] = [10, 2, 12])