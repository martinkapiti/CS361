(* lists_test.sml *)

(* Tests for lists.sml *)

use "testing.sml";
use "lists.sml";

(* hd and tl *)
val _ = test("hd[1,2,3] = 1", hd[1,2,3] = 1);
val _ = test("hd[[1,2],[3]] = [1,2]", hd[[1,2],[3]] = [1,2]);
val _ = test("hd[7] = 7", hd[7] = 7);
val _ = test("tl[1,2,3] = [2,3]", tl[1,2,3] = [2,3]);
val _ = test("tl[[1,2],[3]] = [[3]]", tl[[1,2],[3]] = [[3]]);
val _ = test("tl[1] = []", tl[1] = []);
val _ = test("hd(tl[1,2,3]) = 2", hd(tl[1,2,3]) = 2);
val _ = test("hd(x)::tl(x) = x for x = [1,2,3]", hd[1,2,3]::tl[1,2,3] = [1,2,3]);
(* Applying hd or tl to the empty list results in an exception *)
val _ = test("hd[] raises the exception Empty", (hd([]:int list); false) handle Empty => true);
val _ = test("tl[] raises the exception Empty", (tl([]:int list); false) handle Empty => true);

(* :: (cons) *)
val _ = test("5::[] = [5]", 5::[] = [5]);
val _ = test("1::[2,3] = [1,2,3]", 1::[2,3] = [1,2,3]);
val _ = test("[1,2]::[[3],[4,5,6,7]] = [[1,2],[3],[4,5,6,7]]", [1,2]::[[3],[4,5,6,7]] = [[1,2],[3],[4,5,6,7]]);
val _ = test("1::2::3::[] = [1,2,3]", 1::2::3::[] = [1,2,3]);
val _ = test("\"a\"::[\"b\"] = [\"a\",\"b\"]", "a"::["b"] = ["a","b"]);

(* Equality of lists *)
val _ = test("[1,2,3] = [1,2,3]", [1,2,3] = [1,2,3]);
val _ = test("[1,2] = [2,1] is false", ([1,2] = [2,1]) = false);
val _ = test("[1,2,3] = 1::[2,3]", [1,2,3] = 1::[2,3]);
val _ = test("nil = []", nil = ([]:int list));
val _ = test("(1,2) = (2,3) is false", ((1,2) = (2,3)) = false);
val _ = test("[1,2] = [1,2,3] is false", ([1,2] = [1,2,3]) = false);
val _ = test("[1,2] <> [1,2,3]", [1,2] <> [1,2,3]);

(* concat *)
val _ = test("concat([1,2],[3]) = [1,2,3]", concat([1,2],[3]) = [1,2,3]);
val _ = test("concat([1,2],[3,4,5]) = [1,2,3,4,5]", concat([1,2],[3,4,5]) = [1,2,3,4,5]);
val _ = test("concat([],[1,2]) = [1,2]", concat([],[1,2]) = [1,2]);
val _ = test("concat([1,2],[]) = [1,2]", concat([1,2],[]) = [1,2]);
val _ = test("concat([],[]) = []", concat([],[]) = ([]:int list));
val _ = test("concat([1],[2]) = [1,2]", concat([1],[2]) = [1,2]);
val _ = test("concat([1,2],[1,2]) = [1,2,1,2]", concat([1,2],[1,2]) = [1,2,1,2]);
(* concat with other types than int *)
val _ = test("concat([\"a\",\"b\"],[\"c\"]) = [\"a\",\"b\",\"c\"]", concat(["a","b"],["c"]) = ["a","b","c"]);
val _ = test("concat([true],[false]) = [true,false]", concat([true],[false]) = [true,false]);
val _ = test("concat([[1,2]],[[3],[4]]) = [[1,2],[3],[4]]", concat([[1,2]],[[3],[4]]) = [[1,2],[3],[4]]);
val _ = test("concat([(1,2)],[(3,4)]) = [(1,2),(3,4)]", concat([(1,2)],[(3,4)]) = [(1,2),(3,4)]);
(* concat gives the same answer as the built-in @ *)
val _ = test("concat([1,2],[3,4,5]) = [1,2] @ [3,4,5]", concat([1,2],[3,4,5]) = [1,2] @ [3,4,5]);
val _ = test("concat(upto(1,50),upto(51,100)) = upto(1,100)", concat(upto(1,50),upto(51,100)) = upto(1,100));
val _ = test("concat(concat([1],[2]),[3]) = concat([1],concat([2],[3]))", concat(concat([1],[2]),[3]) = concat([1],concat([2],[3])));

(* length *)
val _ = test("length[1,2,3] = 3", length[1,2,3] = 3);
val _ = test("length[[5],[4],[3],[2,1]] = 4", length[[5],[4],[3],[2,1]] = 4);
val _ = test("length[] = 0", length([]:int list) = 0);
val _ = test("length[7] = 1", length[7] = 1);
val _ = test("length[\"a\",\"b\"] = 2", length["a","b"] = 2);
val _ = test("length[[]] = 1 (a list that has 1 empty list)", length[[]:int list] = 1);
val _ = test("length(upto(1,100)) = 100", length(upto(1,100)) = 100);
val _ = test("length(upto(1,1000)) = 1000", length(upto(1,1000)) = 1000);
val _ = test("length gives the same answer as the predefined List.length", length[4,5,6,7] = List.length[4,5,6,7]);
val _ = test("length(concat([1,2],[3,4,5])) = length[1,2] + length[3,4,5]", length(concat([1,2],[3,4,5])) = length[1,2] + length[3,4,5]);

(* doubleall *)
val _ = test("doubleall[1,3,5,7] = [2,6,10,14]", doubleall[1,3,5,7] = [2,6,10,14]);
val _ = test("doubleall[] = []", doubleall[] = []);
val _ = test("doubleall[0] = [0]", doubleall[0] = [0]);
val _ = test("doubleall[5] = [10]", doubleall[5] = [10]);
val _ = test("doubleall[~1,~2] = [~2,~4]", doubleall[~1,~2] = [~2,~4]);
val _ = test("doubleall[2,2,2] = [4,4,4]", doubleall[2,2,2] = [4,4,4]);
val _ = test("doubleall(doubleall[1,2]) = [4,8]", doubleall(doubleall[1,2]) = [4,8]);
val _ = test("length(doubleall(upto(1,100))) = 100", length(doubleall(upto(1,100))) = 100);
val _ = test("hd(doubleall(upto(1,100))) = 2", hd(doubleall(upto(1,100))) = 2);

(* reverse *)
val _ = test("reverse[1,2,3] = [3,2,1]", reverse[1,2,3] = [3,2,1]);
val _ = test("reverse nil = nil", reverse(nil:int list) = nil);
val _ = test("reverse[1] = [1]", reverse[1] = [1]);
val _ = test("reverse[1,2] = [2,1]", reverse[1,2] = [2,1]);
val _ = test("reverse[1,2,1] = [1,2,1]", reverse[1,2,1] = [1,2,1]);
val _ = test("reverse[5,5,5] = [5,5,5]", reverse[5,5,5] = [5,5,5]);
val _ = test("reverse[\"a\",\"b\",\"c\"] = [\"c\",\"b\",\"a\"]", reverse["a","b","c"] = ["c","b","a"]);
val _ = test("reverse[true,false] = [false,true]", reverse[true,false] = [false,true]);
val _ = test("reverse[[1,2],[3]] = [[3],[1,2]]", reverse[[1,2],[3]] = [[3],[1,2]]);
val _ = test("reverse(reverse[1,2,3,4]) = [1,2,3,4]", reverse(reverse[1,2,3,4]) = [1,2,3,4]);
val _ = test("reverse gives the same answer as the predefined rev", reverse[4,5,6,7] = rev[4,5,6,7]);
val _ = test("hd(reverse(upto(1,200))) = 200", hd(reverse(upto(1,200))) = 200);
val _ = test("length(reverse(upto(1,200))) = 200", length(reverse(upto(1,200))) = 200);
val _ = test("reverse(concat([1,2],[3,4])) = concat(reverse[3,4],reverse[1,2])", reverse(concat([1,2],[3,4])) = concat(reverse[3,4],reverse[1,2]));

val _ = summary("lists_test");
