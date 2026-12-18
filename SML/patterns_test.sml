(* patterns_test.sml *)

(* Tests for patterns.sml *)

use "testing.sml";
use "patterns.sml";

(* reverse defined by patterns *)
val _ = test("reverse[1,2,3] = [3,2,1]", reverse[1,2,3] = [3,2,1]);
val _ = test("reverse nil = nil", reverse(nil:int list) = nil);
val _ = test("reverse[1] = [1]", reverse[1] = [1]);
val _ = test("reverse[1,2] = [2,1]", reverse[1,2] = [2,1]);
val _ = test("reverse[\"a\",\"b\",\"c\"] = [\"c\",\"b\",\"a\"]", reverse["a","b","c"] = ["c","b","a"]);
val _ = test("reverse[[1,2],[3]] = [[3],[1,2]]", reverse[[1,2],[3]] = [[3],[1,2]]);
val _ = test("reverse(reverse[1,2,3,4]) = [1,2,3,4]", reverse(reverse[1,2,3,4]) = [1,2,3,4]);
val _ = test("reverse gives the same answer as the predefined rev", reverse[4,5,6,7] = rev[4,5,6,7]);
val _ = test("hd(reverse(upto(1,200))) = 200", hd(reverse(upto(1,200))) = 200);
(* Its type is 'a list -> 'a list so it can reverse a list of reals *)
val _ = test("reverse[1.0,2.0,3.0] = [3.0,2.0,1.0]", closelist(reverse[1.0,2.0,3.0], [3.0,2.0,1.0]));

(* fact *)
val _ = test("fact(0) = 1", fact(0) = 1);
val _ = test("fact(1) = 1", fact(1) = 1);
val _ = test("fact(2) = 2", fact(2) = 2);
val _ = test("fact(3) = 6", fact(3) = 6);
val _ = test("fact(4) = 24", fact(4) = 24);
val _ = test("fact(5) = 120", fact(5) = 120);
val _ = test("fact(10) = 3628800", fact(10) = 3628800);
val _ = test("fact(12) = 479001600", fact(12) = 479001600);
val _ = test("fact(7) = 7*fact(6)", fact(7) = 7*fact(6));

(* reverse1 *)
val _ = test("reverse1[1.0,2.0,3.0] = [3.0,2.0,1.0]", closelist(reverse1[1.0,2.0,3.0], [3.0,2.0,1.0]));
val _ = test("reverse1[1.5] = [1.5]", closelist(reverse1[1.5], [1.5]));
val _ = test("reverse1 nil = nil for a list of reals", closelist(reverse1(nil:real list), nil));
val _ = test("reverse1[2.5,~2.5] = [~2.5,2.5]", closelist(reverse1[2.5,~2.5], [~2.5,2.5]));
val _ = test("reverse1(reverse1[1.1,2.2,3.3]) = [1.1,2.2,3.3]", closelist(reverse1(reverse1[1.1,2.2,3.3]), [1.1,2.2,3.3]));
(* reverse1 still works with the other types *)
val _ = test("reverse1[1,2,3] = [3,2,1]", reverse1[1,2,3] = [3,2,1]);
val _ = test("reverse1 nil = nil", reverse1(nil:int list) = nil);
val _ = test("reverse1[\"a\",\"b\"] = [\"b\",\"a\"]", reverse1["a","b"] = ["b","a"]);
val _ = test("reverse1[true,false] = [false,true]", reverse1[true,false] = [false,true]);
val _ = test("reverse1 gives the same answer as reverse", reverse1[4,5,6,7] = reverse[4,5,6,7]);
val _ = test("hd(reverse1(upto(1,200))) = 200", hd(reverse1(upto(1,200))) = 200);

val _ = summary("patterns_test");
