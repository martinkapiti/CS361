(* functions.sml *)

(* Explicit and recursive functions from the SML slides *)

(* The comment under each line is the answer that SML gives on the slides *)

(* A comparison of function implementations in several FP languages *)
(* f(x,y) = x^2 + y + 1.5 *)
fun f(x,y) = x*x+y+1.5;
(* val f = fn : real * real -> real *)

(* Defining Functions in SML *)
fun double(x) = 2*x;
(* val double = fn : int -> int *)
double(222);
(* val it = 444 : int *)

(* double(2.0) gives an error because 2.0 is a real. It is in errors_test.sml *)

(* The user may also explicitly specify types *)
fun max(x:int,y:int,z:int) =
	if ((x>y) andalso (x>z)) then x
	else (if (y>z) then y else z);
(* val max = fn : int * int * int -> int *)
max(3,2,2);
(* val it = 3 : int *)

(* Recursive Definitions *)
(* Only for x >= 0. With a negative number the recursion never reaches 0. *)
fun factorial(x) = if x=0 then 1
	else x*factorial(x-1);
(* val factorial = fn : int -> int *)
factorial(5);
(* val it = 120 : int *)
factorial(10);
(* val it = 3628800 : int *)

(* Greatest Common Divisor *)
(* 1. gcd(n,n) = n *)
(* 2. gcd(m,n) = gcd(n,m) *)
(* 3. gcd(m,n) = gcd(m-n,n), if m > n *)
(* Only for positive integers, like it is said on the slides. *)
fun gcd(m,n):int = if m=n then n
	else if m>n then gcd(m-n,n)
	else gcd(m,n-m);
(* val gcd = fn : int * int -> int *)
gcd(12,30);
(* val it = 6 : int *)
gcd(1,20);
(* val it = 1 : int *)
gcd(126,2357);
(* val it = 1 : int *)
gcd(125,56345);
(* val it = 5 : int *)
