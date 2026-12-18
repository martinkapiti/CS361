(* binary_trees.sml *)

(* Binary tree processing *)

(* The binary trees from the SML slides. It is the code of the slide *)
(* "SML code" with lookup and the 3 traversals that are on the slides before. *)

(* The comment under each line is the answer that SML gives on the slides *)

(* A BinaryTree is empty (btempty) or it is a node (bt) with a value, *)
(* a left subtree and a right subtree *)
datatype 'a BinaryTree = btempty |
	bt of 'a * 'a BinaryTree * 'a BinaryTree ;

fun left_subtree btempty = btempty
|	left_subtree(bt(_,left,_)) = left;

fun right_subtree btempty = btempty
|	right_subtree(bt(_,_,right)) = right;

exception label_has_nil_argument;

(* label of the empty tree raises the exception. *)
(* It is tested in binary_trees_test.sml *)
fun label btempty = raise label_has_nil_argument
|	label(bt(value,_,_)) = value;

(* The Lookup Function *)
(* Looks for x in a binary search tree. The search ends in failure *)
(* whenever the subtree is btempty. *)
fun lookup (btempty,_) = false
|	lookup(bt(root:int,left,right),x:int) =
		if (x = root) then true
		else (if (x <= root) then lookup(left,x)
			else lookup(right,x) );
(* val lookup = fn : int BinaryTree * int -> bool *)

(* Tree Traversal in ML *)
(* Only the order of the recursive calls changes in the three traversals *)
fun inorder (btempty) = []
|	inorder(bt(root:'a,left,right)) =
		inorder(left) @ (root :: inorder(right));

fun preorder (btempty) = []
|	preorder(bt(root:'a,left,right)) =
		root :: (preorder(left) @ preorder(right));

fun postorder (btempty) = []
|	postorder(bt(root:'a,left,right)) =
		(postorder(left) @ postorder(right)) @ (root :: []);

(* Sample binary trees *)

val Tree = bt(2,btempty,
			bt(3,btempty,
				bt(7,bt(6,bt(5,btempty,btempty),
						btempty),
					bt(8,btempty,btempty))
			)
		);
(* val Tree = bt (2,btempty,bt (3,btempty,bt #)) : int BinaryTree *)
(* Our SML/NJ prints more levels of the tree before it puts a # *)

val Tree1 = bt(3,btempty,btempty);

val Tree2 = bt(5,bt(1,btempty,btempty),btempty);

val Tree3 = bt(7,bt(4,btempty,btempty),
			bt(12,btempty,btempty));

val Tree4 = bt("*",
			bt("/",
				bt("-",bt("7",btempty,btempty),
					bt("a",btempty,btempty) ),
				bt("5",btempty,btempty) ),
			bt("exp",
				bt("+",bt("a",btempty,btempty),
					bt("b",btempty,btempty) ),
				bt("3",btempty,btempty) ));

(* The tree of the expression (2+5)*(3*4) + 1*6 *)
val Expression = bt("+",
			bt("*",
				bt("+",
					bt("2",btempty,btempty),
					bt("5",btempty,btempty) ),
				bt("*",
					bt("3",btempty,btempty),
					bt("4",btempty,btempty) ) ),
			bt("*",
				bt("1",btempty,btempty),
				bt("6",btempty,btempty) ) );
(* val Expression = bt ("+",bt ("*",bt #,bt #),bt ("*",bt #,bt #)) : string BinaryTree *)

lookup(Tree,6);
(* val it = true : bool *)
lookup(Tree,1);
(* val it = false : bool *)
lookup(Tree,8);
(* val it = true : bool *)
lookup(Tree,9);
(* val it = false : bool *)
lookup(btempty,6);
(* val it = false : bool *)
inorder(Tree);
preorder(Tree);
postorder(Tree);
inorder(Expression);
(* val it = ["2","+","5","*","3","*","4","+","1","*","6"] : string list *)
preorder(Expression);
(* val it = ["+","*","+","2","5","*","3","4","*","1","6"] : string list *)
postorder(Expression);
(* val it = ["2","5","+","3","4","*","*","1","6","*","+"] : string list *)

(* The slides say that the traversal functions could be easily modified to *)
(* compute the value of the arithmetic expression instead of just returning *)
(* the formula. This function is NOT on the slides, it was added to do that. *)
(* It only works when the leaves are numbers and the operators are + - * / *)
exception unknown_operator;

fun evaluate (btempty) = 0
|	evaluate(bt(root,btempty,btempty)) = valOf(Int.fromString(root))
|	evaluate(bt("+",left,right)) = evaluate(left) + evaluate(right)
|	evaluate(bt("-",left,right)) = evaluate(left) - evaluate(right)
|	evaluate(bt("*",left,right)) = evaluate(left) * evaluate(right)
|	evaluate(bt("/",left,right)) = evaluate(left) div evaluate(right)
|	evaluate(bt(_,_,_)) = raise unknown_operator;

evaluate(Expression);
(* (2+5)*(3*4) + 1*6 = 90 *)
