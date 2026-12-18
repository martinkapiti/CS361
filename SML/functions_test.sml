(* functions_test.sml *)

(* Tests for functions.sml *)

use "testing.sml";
use "functions.sml";

(* f(x,y) = x*x+y+1.5 *)
val _ = test("f(2.0,3.0) = 8.5", close(f(2.0,3.0), 8.5));
val _ = test("f(0.0,0.0) = 1.5", close(f(0.0,0.0), 1.5));
val _ = test("f(1.0,1.0) = 3.5", close(f(1.0,1.0), 3.5));
val _ = test("f(1.5,0.0) = 3.75", close(f(1.5,0.0), 3.75));
val _ = test("f(~1.0,2.5) = 5.0", close(f(~1.0,2.5), 5.0));
val _ = test("f(~2.0,~5.5) = 0.0", close(f(~2.0,~5.5), 0.0));
val _ = test("f(10.0,0.5) = 102.0", close(f(10.0,0.5), 102.0));
val _ = test("f(3.0,1.0) = f(~3.0,1.0) because x is squared", close(f(3.0,1.0), f(~3.0,1.0)));

(* double *)
val _ = test("double(222) = 444", double(222) = 444);
val _ = test("double(0) = 0", double(0) = 0);
val _ = test("double(1) = 2", double(1) = 2);
val _ = test("double(~5) = ~10", double(~5) = ~10);
val _ = test("double(1000000) = 2000000", double(1000000) = 2000000);
val _ = test("double(double(3)) = 12", double(double(3)) = 12);
val _ = test("double(7) = 7+7", double(7) = 7+7);

(* max of 3 integers *)
val _ = test("max(3,2,2) = 3", max(3,2,2) = 3);
(* the max in each of the 3 positions *)
val _ = test("max(3,1,2) = 3", max(3,1,2) = 3);
val _ = test("max(1,3,2) = 3", max(1,3,2) = 3);
val _ = test("max(1,2,3) = 3", max(1,2,3) = 3);
val _ = test("max(3,2,1) = 3", max(3,2,1) = 3);
val _ = test("max(2,3,1) = 3", max(2,3,1) = 3);
val _ = test("max(2,1,3) = 3", max(2,1,3) = 3);
(* the max is there 2 or 3 times *)
val _ = test("max(3,3,1) = 3", max(3,3,1) = 3);
val _ = test("max(3,1,3) = 3", max(3,1,3) = 3);
val _ = test("max(1,3,3) = 3", max(1,3,3) = 3);
val _ = test("max(2,2,2) = 2", max(2,2,2) = 2);
(* 0 and negative numbers *)
val _ = test("max(0,0,0) = 0", max(0,0,0) = 0);
val _ = test("max(~1,~2,~3) = ~1", max(~1,~2,~3) = ~1);
val _ = test("max(~3,~2,~1) = ~1", max(~3,~2,~1) = ~1);
val _ = test("max(~5,0,~1) = 0", max(~5,0,~1) = 0);
val _ = test("max(~7,~7,~7) = ~7", max(~7,~7,~7) = ~7);
val _ = test("max(100,~100,50) = 100", max(100,~100,50) = 100);

(* factorial *)
val _ = test("factorial(5) = 120", factorial(5) = 120);
val _ = test("factorial(10) = 3628800", factorial(10) = 3628800);
val _ = test("factorial(0) = 1", factorial(0) = 1);
val _ = test("factorial(1) = 1", factorial(1) = 1);
val _ = test("factorial(2) = 2", factorial(2) = 2);
val _ = test("factorial(3) = 6", factorial(3) = 6);
val _ = test("factorial(4) = 24", factorial(4) = 24);
val _ = test("factorial(6) = 720", factorial(6) = 720);
val _ = test("factorial(12) = 479001600", factorial(12) = 479001600);
val _ = test("factorial(7) = 7*factorial(6)", factorial(7) = 7*factorial(6));
(* The int of the SML/NJ that we use has 31 bits, the biggest int is 1073741823. *)
(* factorial(12) is the last one that fits, factorial(13) raises an exception. *)
val _ = test("factorial(12) is smaller than the biggest int", factorial(12) < valOf(Int.maxInt));
val _ = test("factorial(13) raises the exception Overflow", (factorial(13); false) handle Overflow => true);

(* gcd *)
val _ = test("gcd(12,30) = 6", gcd(12,30) = 6);
val _ = test("gcd(1,20) = 1", gcd(1,20) = 1);
val _ = test("gcd(126,2357) = 1", gcd(126,2357) = 1);
val _ = test("gcd(125,56345) = 5", gcd(125,56345) = 5);
(* 1. gcd(n,n) = n *)
val _ = test("gcd(7,7) = 7", gcd(7,7) = 7);
val _ = test("gcd(1,1) = 1", gcd(1,1) = 1);
(* 2. gcd(m,n) = gcd(n,m) *)
val _ = test("gcd(30,12) = 6", gcd(30,12) = 6);
val _ = test("gcd(20,1) = 1", gcd(20,1) = 1);
val _ = test("gcd(56345,125) = gcd(125,56345)", gcd(56345,125) = gcd(125,56345));
(* 3. gcd(m,n) = gcd(m-n,n), if m > n *)
val _ = test("gcd(30,12) = gcd(18,12)", gcd(30,12) = gcd(18,12));
(* one number is a multiple of the other one *)
val _ = test("gcd(100,10) = 10", gcd(100,10) = 10);
val _ = test("gcd(10,100) = 10", gcd(10,100) = 10);
(* 2 prime numbers *)
val _ = test("gcd(17,5) = 1", gcd(17,5) = 1);
val _ = test("gcd(13,13) = 13", gcd(13,13) = 13);
(* other numbers *)
val _ = test("gcd(48,36) = 12", gcd(48,36) = 12);
val _ = test("gcd(270,192) = 6", gcd(270,192) = 6);
val _ = test("gcd(1071,462) = 21", gcd(1071,462) = 21);
val _ = test("gcd(1024,768) = 256", gcd(1024,768) = 256);

val _ = summary("functions_test");
