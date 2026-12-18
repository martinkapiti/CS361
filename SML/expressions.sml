(* expressions.sml *)

(* Expressions, values, simple types and bindings from the SML slides *)

(* The comment under each line is the answer that SML gives on the slides *)

(* First SML example *)
3;
(* val it = 3 : int *)

(* Interacting with SML *)
(* The standard arithmetic operators *)
3+2;
(* val it = 5 : int *)

(* The slides use sqrt(2.0) but in the version of SML/NJ that we use *)
(* sqrt is in the Math structure. *)
Math.sqrt(2.0);
(* val it = 1.41421356237309 : real *)
(* Our SML/NJ prints less digits: val it = 1.41421356237 : real *)

(* The Boolean values and the logical operators *)
not(true);
(* val it = false : bool *)
true andalso false;
(* val it = false : bool *)
true orelse false;
(* val it = true : bool *)

(* Types in SML *)
(* real *)
~1.2;
1.5e12;
(* int *)
~12;
14;
3+5;
(* bool *)
true;
not(true);
(* string *)
"nine";
"";

(* Binding Names to Values *)
val three = 3;
(* val three = 3 : int *)
three;
(* val it = 3 : int *)

(* More complex expressions can also be used to bind values to names *)
val five = 3+2;
(* val five = 5 : int *)

(* Names can then be used in other expressions *)
three + five;
(* val it = 8 : int *)
