(* datatypes_test.sml *)

(* Tests for datatypes.sml *)

use "testing.sml";
use "datatypes.sml";

(* Names for the first Nats to make the tests easier to read *)
val one = Suc(Zero);
val two = Suc(Suc(Zero));
val three = Suc(Suc(Suc(Zero)));

(* Checks check(a,b) for all the a and b from 0 to max *)
fun allpairs(check,a,b,max) =
	if a>max then true
	else if b>max then allpairs(check,a+1,0,max)
	else check(a,b) andalso allpairs(check,a,b+1,max);

(* natint *)
val _ = test("natint Zero = 0", natint Zero = 0);
val _ = test("natint(Suc(Zero)) = 1", natint(Suc(Zero)) = 1);
val _ = test("natint(Suc(Suc(Suc(Zero)))) = 3", natint(Suc(Suc(Suc(Zero)))) = 3);

(* intnat *)
val _ = test("intnat 0 = Zero", intnat 0 = Zero);
val _ = test("intnat 1 = Suc(Zero)", intnat 1 = Suc(Zero));
val _ = test("intnat(3) = Suc(Suc(Suc(Zero)))", intnat(3) = Suc(Suc(Suc(Zero))));

(* going from an int to a Nat and back gives the same int *)
fun sameint(n,max) = if n>max then true
	else natint(intnat(n)) = n andalso sameint(n+1,max);
val _ = test("natint(intnat(n)) = n for all the n from 0 to 100", sameint(0,100));
val _ = test("intnat(natint(three)) = three", intnat(natint(three)) = three);

(* plus *)
val _ = test("plus (Suc(Zero)) (Suc(Zero)) = Suc(Suc(Zero))", plus (Suc(Zero)) (Suc(Zero)) = Suc(Suc(Zero)));
val _ = test("plus Zero Zero = Zero", plus Zero Zero = Zero);
val _ = test("plus three Zero = three", plus three Zero = three);
val _ = test("plus Zero three = three", plus Zero three = three);
val _ = test("plus one two = three", plus one two = three);
val _ = test("plus two one = three", plus two one = three);
val _ = test("natint(plus two three) = 5", natint(plus two three) = 5);
val _ = test("plus one (plus one one) = plus (plus one one) one", plus one (plus one one) = plus (plus one one) one);
(* plus gives the same answer as + on the ints *)
fun plusok(a,b) = natint(plus (intnat a) (intnat b)) = a+b;
val _ = test("plus is the same as + for all the a and b from 0 to 12", allpairs(plusok,0,0,12));
fun pluscommut(a,b) = plus (intnat a) (intnat b) = plus (intnat b) (intnat a);
val _ = test("plus a b = plus b a for all the a and b from 0 to 12", allpairs(pluscommut,0,0,12));

(* times *)
val _ = test("times (Suc(Zero)) (Suc(Zero)) = Suc(Zero)", times (Suc(Zero)) (Suc(Zero)) = Suc(Zero));
val _ = test("times Zero Zero = Zero", times Zero Zero = Zero);
val _ = test("times three Zero = Zero", times three Zero = Zero);
val _ = test("times Zero three = Zero", times Zero three = Zero);
val _ = test("times three one = three", times three one = three);
val _ = test("times one three = three", times one three = three);
val _ = test("natint(times two three) = 6", natint(times two three) = 6);
val _ = test("natint(times three three) = 9", natint(times three three) = 9);
val _ = test("times two two = plus two two", times two two = plus two two);
(* times gives the same answer as * on the ints *)
fun timesok(a,b) = natint(times (intnat a) (intnat b)) = a*b;
val _ = test("times is the same as * for all the a and b from 0 to 12", allpairs(timesok,0,0,12));
fun timescommut(a,b) = times (intnat a) (intnat b) = times (intnat b) (intnat a);
val _ = test("times a b = times b a for all the a and b from 0 to 12", allpairs(timescommut,0,0,12));

(* plus and times together *)
val _ = test("times two (plus one two) = plus (times two one) (times two two)", times two (plus one two) = plus (times two one) (times two two));

(* plus and times are curried so they can be partially instantiated *)
val addtwo = plus two;
val _ = test("(plus two) one = three", addtwo one = three);

val _ = summary("datatypes_test");
