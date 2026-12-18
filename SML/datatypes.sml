(* datatypes.sml *)

(* The Nat datatype and its functions from the SML slides *)

(* The comment under each line is the answer that SML gives on the slides *)

(* Constructors in Datatype Definitions and Functions *)
(* The constructors are Zero and Suc. Suc takes one parameter. *)
(* This datatype is recursive: Nat is used in its own definition. *)
datatype Nat = Zero | Suc of Nat;

(* Addition of 2 Nats *)
fun plus n Zero = n
|	plus n (Suc(p)) = Suc(plus n p);
(* val plus = fn : Nat -> Nat -> Nat *)
plus (Suc(Zero)) (Suc(Zero));
(* val it = Suc (Suc Zero) : Nat *)

(* Multiplication of 2 Nats *)
fun times n Zero = Zero
|	times n (Suc(p)) = plus (times n p) n ;
(* val times = fn : Nat -> Nat -> Nat *)
times (Suc(Zero)) (Suc(Zero));
(* val it = Suc Zero : Nat *)

(* Conversion from a Nat to an int *)
fun natint Zero = 0
|	natint (Suc(n)) = natint(n) + 1;
(* val natint = fn : Nat -> int *)
natint(Suc(Suc(Suc(Zero))));
(* val it = 3 : int *)

(* Conversion from an int to a Nat *)
(* Only for n >= 0 because there is no negative Nat. *)
fun intnat 0 = Zero
|	intnat n = Suc(intnat(n-1));
(* val intnat = fn : int -> Nat *)
intnat(3);
(* val it = Suc (Suc (Suc Zero)) : Nat *)
