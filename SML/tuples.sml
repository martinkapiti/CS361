(* tuples.sml *)

(* Tuples from the SML slides *)

(* The comment under each line is the answer that SML gives on the slides *)

(* Tuples in SML *)
(* The components of a tuple do not need to be of the same type *)
val t1 = (1,2,3);
(* val t1 = (1,2,3) : int * int * int *)
val t2 = (4,(5.0,6));
(* val t2 = (4,(5.0,6)) : int * (real * int) *)
val t3 = (7,8.0,"nine");
(* val t3 = (7,8.0,"nine") : int * real * string *)

(* Our SML/NJ prints the reals 5.0 and 8.0 as 5 and 8, for example *)
(* val t2 = (4,(5,6)) : int * (real * int). The type is still real. *)

(* The components of a tuple can be accessed with #i *)
#1(t1);
(* val it = 1 : int *)
#1(t2);
(* val it = 4 : int *)
#2(t2);
(* val it = (5.0,6) : real * int *)
#2(#2(t2));
(* val it = 6 : int *)
#3(t3);
(* val it = "nine" : string *)

(* #4(t3) gives an error because t3 only has 3 components. *)
(* It is in errors_test.sml *)
