(* errors_test.sml *)

(* The lines of the slides that give an error or a warning *)

(* The exceptions (hd of the empty list, label of the empty tree...) are *)
(* not here. They are tested with handle in the other test files. *)

(* A file stops being loaded at its first error, so the lines can not just *)
(* be written here like in the other files. try runs one line of SML that *)
(* is given as a string, the same way as if it was typed after the - of SML. *)
(* When the line has an error, SML prints the error and raises an exception. *)
(* The exception is caught here so that the next lines can still run. *)
fun try(code) =
	(print("\n- " ^ code ^ "\n");
	Backend.Interact.useStream(TextIO.openString(code))
		handle _ => ());

(* The comment above each test is what SML should answer. *)

(* Defining Functions in SML *)
(* Error: operator and operand don't agree [tycon mismatch] *)
(* double is of type int -> int and 2.0 is a real *)
val _ = try "fun double(x) = 2*x;";
val _ = try "double(2.0);";

(* Tuples in SML *)
(* Error: operator and operand don't agree *)
(* t3 only has 3 components *)
val _ = try "val t3 = (7,8.0,\"nine\");";
val _ = try "#4(t3);";

(* Lists in SML *)
(* Error: operator and operand don't agree *)
(* All the objects of a list must be of the same type *)
val _ = try "[1,[2]];";

(* More List Operations *)
(* Error: operator and operand don't agree *)
(* [1] is a list, so the second argument would have to be a list of lists *)
val _ = try "[1]::[2,3];";

(* Concatenation of Lists *)
(* Warning: type vars not generalized because of value restriction are *)
(* instantiated to dummy types (X1,X2,...) *)
(* val it = [] : ?.X1 list *)
val _ = try "fun concat(x,y) = if x=[] then y else hd(x)::concat(tl(x),y);";
val _ = try "concat([],[]);";

(* The Reverse of a List *)
(* Warning: type vars not generalized because of value restriction are *)
(* instantiated to dummy types (X1,X2,...) *)
(* val it = [] : ?.X1 list *)
val _ = try "fun reverse(L) = if L = nil then nil else reverse(tl(L)) @ [hd(L)];";
val _ = try "reverse nil;";

(* Equality Operators *)
(* Error: operator and operand don't agree [equality type required] *)
(* real is not an equality type *)
val _ = try "1.2 = 1.2;";

(* Pattern Matching and Equality Operators *)
(* Can we use the function reverse to reverse a list of reals? No. *)
(* Error: operator and operand don't agree [equality type required] *)
val _ = try "reverse [1.0,2.0,3.0];";

(* reverse1 the way it is written on the slide, with reverse(L) in the *)
(* second line. Its type is ''a list -> ''a list and not 'a list -> 'a list *)
(* so it can not reverse a list of reals either. That is why reverse(L) *)
(* was changed to reverse1(L) in patterns.sml *)
val _ = try "fun reverse1slide(nil) = nil | reverse1slide(x::L) = reverse(L) @ [x];";
val _ = try "reverse1slide [1.0,2.0,3.0];";

(* Other errors that are not on the slides *)

(* A function with 3 parameters can not be called with 2 *)
(* Error: operator and operand don't agree [tycon mismatch] *)
val _ = try "fun max(x:int,y:int,z:int) = if ((x>y) andalso (x>z)) then x else (if (y>z) then y else z);";
val _ = try "max(3,2);";

(* An int and a real can not be added *)
(* Error: operator and operand don't agree *)
val _ = try "3 + 2.0;";

(* The 2 branches of an if must have the same type *)
(* Error: types of if branches do not agree *)
val _ = try "if true then 1 else \"one\";";

(* A name that was never bound to a value *)
(* Error: unbound variable or constructor: four *)
val _ = try "four;";

(* The slides use sqrt(2.0). In this version of SML/NJ sqrt alone is not *)
(* known, it has to be written Math.sqrt like in expressions.sml *)
(* Error: unbound variable or constructor: sqrt *)
val _ = try "sqrt(2.0);";

val _ = print "\nerrors_test: done\n";
