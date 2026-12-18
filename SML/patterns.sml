(* patterns.sml *)

(* Functions defined by patterns from the SML slides *)

(* The comment under each line is the answer that SML gives on the slides *)

(* Function Definition by Patterns *)
(* The patterns are inspected in order and the first match is used *)
fun reverse(nil) = nil
|	reverse(x::xs) = reverse(xs) @ [x];
(* val reverse = fn : 'a list -> 'a list *)

(* For factorial *)
fun fact(0) = 1
|	fact(n) = n*fact(n-1);
(* val fact = fn : int -> int *)

(* Pattern Matching and Equality Operators *)
(* The reverse that is written with if L = nil (it is in lists.sml) is of *)
(* type ''a list -> ''a list so it can not reverse a list of reals. *)
(* reverse1 can be used thanks to pattern matching. *)

(* On the slide the second line calls reverse(L) and not reverse1(L). *)
(* With reverse(L) the type is not 'a list -> 'a list like the slide says, *)
(* because it would use the reverse with the =. Changed to reverse1(L). *)
fun reverse1(nil) = nil
|	reverse1(x::L) = reverse1(L) @ [x];
(* val reverse1 = fn : 'a list -> 'a list *)
