(* lists.sml *)

(* Lists and the functions on lists from the SML slides *)

(* The comment under each line is the answer that SML gives on the slides *)

(* Lists in SML *)
(* All the objects of a list are of the same type *)
[1,2,3];
(* val it = [1,2,3] : int list *)
[true,false, true];
(* val it = [true,false,true] : bool list *)
[[1,2,3],[4,5],[6]];
(* val it = [[1,2,3],[4,5],[6]] : int list list *)

(* [1,[2]] gives an error. It is in errors_test.sml *)

(* The empty list *)
[];
(* val it = [] : 'a list *)
nil;
(* val it = [] : 'a list *)

(* Operations on Lists *)
(* hd returns the first element of the list *)
hd[1,2,3];
(* val it = 1 : int *)
hd[[1,2],[3]];
(* val it = [1,2] : int list *)

(* tl removes the first element of the list *)
tl[1,2,3];
(* val it = [2,3] : int list *)
tl[[1,2],[3]];
(* val it = [[3]] : int list list *)

(* Applying hd or tl to the empty list results in an exception (Empty). *)
(* It is tested in lists_test.sml *)

(* The types of the two functions *)
hd;
(* val it = fn : 'a list -> 'a *)
tl;
(* val it = fn : 'a list -> 'a list *)

(* More List Operations *)
(* :: (cons) adds its first argument to the front of the second argument *)
5::[];
(* val it = [5] : int list *)
1::[2,3];
(* val it = [1,2,3] : int list *)
[1,2]::[[3],[4,5,6,7]];
(* val it = [[1,2],[3],[4,5,6,7]] : int list list *)

(* [1]::[2,3] gives an error. It is in errors_test.sml *)

(* Lists can also be compared for equality *)
[1,2,3]=[1,2,3];
(* val it = true : bool *)
[1,2]=[2,1];
(* val it = false : bool *)
tl[1] = [];
(* val it = true : bool *)

(* Defining List Functions *)
(* A list is either the empty list [] or of the form x::y *)
[1,2,3]=1::[2,3];
(* val it = true : bool *)

(* Concatenation of Lists *)
(* What is the SML type of concat? ''a list * ''a list -> ''a list *)
(* The two quotes are there because x is compared with = in the function. *)
fun concat(x,y) = if x=[] then y
	else hd(x)::concat(tl(x),y);
(* val concat = fn : ''a list * ''a list -> ''a list *)
concat([1,2],[3,4,5]);
(* val it = [1,2,3,4,5] : int list *)
concat([],[1,2]);
(* val it = [1,2] : int list *)
concat([1,2],[]);
(* val it = [1,2] : int list *)
concat([1,2],[3]);
(* val it = [1,2,3] : int list *)

(* concat([],[]) gives a warning. It is in errors_test.sml *)

(* Concatenation is actually a built-in operator in SML, it is @ *)
[1,2] @ [3,4,5];
(* val it = [1,2,3,4,5] : int list *)

(* More List Processing Functions *)
(* The length of a list. It replaces the length that is predefined in SML. *)
fun length(L) =
	if (L=nil) then 0
	else 1+length(tl(L));
(* val length = fn : ''a list -> int *)
length[1,2,3];
(* val it = 3 : int *)
length[[5],[4],[3],[2,1]];
(* val it = 4 : int *)
length[];
(* val it = 0 : int *)

(* Doubles all the elements of a list of integers *)
(* doubleall is of type int list -> int list. Why? *)
(* Because of 2*hd(L): 2 is an int so the elements of L have to be ints. *)
fun doubleall(L) =
	if L=[] then []
	else (2*hd(L))::doubleall(tl(L));
(* val doubleall = fn : int list -> int list *)
doubleall[1,3,5,7];
(* val it = [2,6,10,14] : int list *)

(* The Reverse of a List *)
fun reverse(L) =
	if L = nil then nil
	else reverse(tl(L)) @ [hd(L)];
(* val reverse = fn : ''a list -> ''a list *)
reverse [1,2,3];
(* val it = [3,2,1] : int list *)

(* reverse nil gives a warning. It is in errors_test.sml *)

(* Equality Operators *)
(1,2) = (2,3);
(* val it = false : bool *)
[1,2] = [1,2,3];
(* val it = false : bool *)
[1,2] <> [1,2,3];
(* val it = true : bool *)

(* 1.2 = 1.2 gives an error because real is not an equality type. *)
(* It is in errors_test.sml *)
