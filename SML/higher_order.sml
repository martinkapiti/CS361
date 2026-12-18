(* higher_order.sml *)

(* Higher-order and curried functions from the SML slides *)

(* The comment under each line is the answer that SML gives on the slides *)

(* Higher-Order Functions *)
(* apply applies its first argument (a function) to all the elements of *)
(* its second argument (a list) *)
fun apply(f,L) =
	if (L=[]) then []
	else f(hd(L))::(apply(f,tl(L)));
(* val apply = fn : (''a -> 'b) * ''a list -> 'b list *)

(* We may apply apply with any function as argument *)
fun square(x) = (x:int)*x;
(* val square = fn : int -> int *)
apply(square,[2,3,4]);
(* val it = [4,9,16] : int list *)

(* doubleall is a special case of apply with double as first argument *)
(* double is the function of functions.sml *)
fun double(x) = 2*x;
apply(double,[1,3,5,7]);
(* val it = [2,6,10,14] : int list *)

(* Look at the predefined SML map function *)
map;
(* val it = fn : ('a -> 'b) -> 'a list -> 'b list *)
map double [1,3,5,7];
(* val it = [2,6,10,14] : int list *)

(* Curried Functions *)
(* exp computes x to the power of y *)
fun exp(x,0) = 1
|	exp(x,y) = x * exp(x,y-1);
(* val exp = fn : int * int -> int *)

(* exp1 is the curried form of exp *)
(* On the slide the second line is x * exp1 x y-1. SML reads it as *)
(* (exp1 x y) - 1 so the function never ends. Changed to exp1 x (y-1). *)
fun exp1 x 0 = 1
|	exp1 x y = x * exp1 x (y-1);
(* val exp1 = fn : int -> int -> int *)

(* Partially Instantiated Functions *)
(* exp1 3 is a function of type int -> int that computes the powers of 3 *)
exp1 3;
(* val it = fn : int -> int *)
val powerof3 = exp1 3;

(* exp1 10 is a function of type int -> int that computes the powers of 10 *)
exp1 10;
(* val it = fn : int -> int *)
val powerof10 = exp1 10;
