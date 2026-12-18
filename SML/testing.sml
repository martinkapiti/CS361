(* testing.sml *)

(* Helper functions used by all the test files *)

(* A ref is a value that can change. It is only used here to count the tests. *)
val counter = ref 1;	(* number of the next test *)
val failed = ref 0;		(* number of tests that failed *)

(* Prints the result of one test this way: *)
(* Test 1 - PASS - name of the test *)
(* result is true when the function gave the expected answer *)
fun test(name, result) =
	(print("Test " ^ Int.toString(!counter) ^ " - "
		^ (if result then "PASS" else "FAIL") ^ " - " ^ name ^ "\n");
	counter := !counter + 1;
	if result then () else failed := !failed + 1);

(* Prints the number of tests and the number of failed tests of a file *)
fun summary(file) =
	print(file ^ ": " ^ Int.toString(!counter - 1) ^ " tests, "
		^ Int.toString(!failed) ^ " failed\n");

(* Reals can not be compared with = so close checks that 2 reals are *)
(* almost the same *)
fun close(x:real,y:real) = abs(x-y) < 0.000001;

(* Same as close for 2 lists of reals *)
fun closelist(nil,nil) = true
|	closelist(x::xs,y::ys) = close(x,y) andalso closelist(xs,ys)
|	closelist(_,_) = false;

(* Builds the list [m, m+1, ..., n]. It is used to test with long lists. *)
fun upto(m,n) = if m>n then [] else m::upto(m+1,n);
