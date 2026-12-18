(* tuples_test.sml *)

(* Tests for tuples.sml *)

use "testing.sml";
use "tuples.sml";

(* t1 = (1,2,3) *)
val _ = test("#1(t1) = 1", #1(t1) = 1);
val _ = test("#2(t1) = 2", #2(t1) = 2);
val _ = test("#3(t1) = 3", #3(t1) = 3);
val _ = test("t1 = (1,2,3)", t1 = (1,2,3));
val _ = test("t1 <> (3,2,1) because the order counts", t1 <> (3,2,1));

(* t2 = (4,(5.0,6)), a tuple that has a tuple inside *)
val _ = test("#1(t2) = 4", #1(t2) = 4);
val _ = test("#1(#2(t2)) = 5.0", close(#1(#2(t2)), 5.0));
val _ = test("#2(#2(t2)) = 6", #2(#2(t2)) = 6);

(* t3 = (7,8.0,"nine"), a tuple with 3 different types *)
val _ = test("#1(t3) = 7", #1(t3) = 7);
val _ = test("#2(t3) = 8.0", close(#2(t3), 8.0));
val _ = test("#3(t3) = \"nine\"", #3(t3) = "nine");

(* Components can be used in expressions *)
val _ = test("#1(t1) + #2(t1) + #3(t1) = 6", #1(t1) + #2(t1) + #3(t1) = 6);
val _ = test("#1(t2) + #2(#2(t2)) = 10", #1(t2) + #2(#2(t2)) = 10);
val _ = test("#1(t3) + #1(t1) = 8", #1(t3) + #1(t1) = 8);

(* Equality of tuples *)
val _ = test("(1,2) = (1,2)", (1,2) = (1,2));
val _ = test("(1,2) <> (2,1)", (1,2) <> (2,1));
val _ = test("(1,(2,3)) = (1,(2,3))", (1,(2,3)) = (1,(2,3)));
val _ = test("(1,\"a\",true) = (1,\"a\",true)", (1,"a",true) = (1,"a",true));
val _ = test("(1,\"a\",true) <> (1,\"a\",false)", (1,"a",true) <> (1,"a",false));

(* A tuple can be matched with a pattern to get all its components *)
val (a,b,c) = t1;
val _ = test("val (a,b,c) = t1 gives a = 1, b = 2, c = 3", a = 1 andalso b = 2 andalso c = 3);

val _ = summary("tuples_test");
