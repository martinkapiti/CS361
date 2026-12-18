(* binary_trees_test.sml *)

(* Tests for binary_trees.sml *)

use "testing.sml";
use "binary_trees.sml";

(* Functions that are only used by the tests *)

(* Is a list of ints sorted? *)
fun sorted(nil) = true
|	sorted(x::nil) = true
|	sorted(x::y::L) = x<=y andalso sorted(y::L);

(* Does lookup find all the values of the list in the tree? *)
fun lookupall(tree,nil) = true
|	lookupall(tree,x::L) = lookup(tree,x) andalso lookupall(tree,L);

(* Inserts x in a binary search tree. Like lookup it goes left when x <= root. *)
fun insert(btempty,x) = bt(x,btempty,btempty)
|	insert(bt(root:int,left,right),x:int) =
		if (x <= root) then bt(root,insert(left,x),right)
		else bt(root,left,insert(right,x));

(* Inserts all the values of a list in a binary search tree *)
fun insertall(tree,nil) = tree
|	insertall(tree,x::L) = insertall(insert(tree,x),L);

(* left_subtree and right_subtree *)
val _ = test("left_subtree btempty = btempty", left_subtree(btempty:int BinaryTree) = btempty);
val _ = test("right_subtree btempty = btempty", right_subtree(btempty:int BinaryTree) = btempty);
val _ = test("left_subtree(Tree1) = btempty", left_subtree(Tree1) = btempty);
val _ = test("right_subtree(Tree1) = btempty", right_subtree(Tree1) = btempty);
val _ = test("left_subtree(Tree2) = bt(1,btempty,btempty)", left_subtree(Tree2) = bt(1,btempty,btempty));
val _ = test("right_subtree(Tree2) = btempty", right_subtree(Tree2) = btempty);
val _ = test("left_subtree(Tree3) = bt(4,btempty,btempty)", left_subtree(Tree3) = bt(4,btempty,btempty));
val _ = test("right_subtree(Tree3) = bt(12,btempty,btempty)", right_subtree(Tree3) = bt(12,btempty,btempty));
val _ = test("left_subtree(Tree) = btempty", left_subtree(Tree) = btempty);
val _ = test("right_subtree(right_subtree(right_subtree(Tree))) = bt(8,btempty,btempty)", right_subtree(right_subtree(right_subtree(Tree))) = bt(8,btempty,btempty));

(* label *)
val _ = test("label(Tree) = 2", label(Tree) = 2);
val _ = test("label(Tree1) = 3", label(Tree1) = 3);
val _ = test("label(Tree2) = 5", label(Tree2) = 5);
val _ = test("label(Tree3) = 7", label(Tree3) = 7);
val _ = test("label(Tree4) = \"*\"", label(Tree4) = "*");
val _ = test("label(Expression) = \"+\"", label(Expression) = "+");
val _ = test("label(left_subtree(Tree3)) = 4", label(left_subtree(Tree3)) = 4);
val _ = test("label(right_subtree(Tree3)) = 12", label(right_subtree(Tree3)) = 12);
val _ = test("label(right_subtree(Tree)) = 3", label(right_subtree(Tree)) = 3);
val _ = test("label(right_subtree(Tree4)) = \"exp\"", label(right_subtree(Tree4)) = "exp");
val _ = test("label btempty raises the exception label_has_nil_argument", (label(btempty:int BinaryTree); false) handle label_has_nil_argument => true);
val _ = test("label(left_subtree(Tree1)) raises the exception label_has_nil_argument", (label(left_subtree(Tree1)); false) handle label_has_nil_argument => true);

(* lookup *)
val _ = test("lookup(Tree,6) = true", lookup(Tree,6) = true);
val _ = test("lookup(Tree,1) = false", lookup(Tree,1) = false);
val _ = test("lookup(Tree,8) = true", lookup(Tree,8) = true);
val _ = test("lookup(Tree,9) = false", lookup(Tree,9) = false);
val _ = test("lookup(btempty,6) = false", lookup(btempty,6) = false);
(* all the values of Tree: 2 3 5 6 7 8 *)
val _ = test("lookup(Tree,2) = true (the root)", lookup(Tree,2) = true);
val _ = test("lookup(Tree,3) = true", lookup(Tree,3) = true);
val _ = test("lookup(Tree,5) = true (the deepest value)", lookup(Tree,5) = true);
val _ = test("lookup(Tree,7) = true", lookup(Tree,7) = true);
(* values that are not in Tree *)
val _ = test("lookup(Tree,4) = false (between 2 values of the tree)", lookup(Tree,4) = false);
val _ = test("lookup(Tree,0) = false", lookup(Tree,0) = false);
val _ = test("lookup(Tree,~6) = false", lookup(Tree,~6) = false);
val _ = test("lookup(Tree,100) = false", lookup(Tree,100) = false);
(* the other trees *)
val _ = test("lookup(Tree1,3) = true", lookup(Tree1,3) = true);
val _ = test("lookup(Tree1,2) = false", lookup(Tree1,2) = false);
val _ = test("lookup(Tree1,4) = false", lookup(Tree1,4) = false);
val _ = test("lookup(Tree2,1) = true", lookup(Tree2,1) = true);
val _ = test("lookup(Tree2,5) = true", lookup(Tree2,5) = true);
val _ = test("lookup(Tree2,6) = false", lookup(Tree2,6) = false);
val _ = test("lookup(Tree3,4) = true", lookup(Tree3,4) = true);
val _ = test("lookup(Tree3,12) = true", lookup(Tree3,12) = true);
val _ = test("lookup(Tree3,7) = true", lookup(Tree3,7) = true);
val _ = test("lookup(Tree3,8) = false", lookup(Tree3,8) = false);
val _ = test("lookup finds all the values of inorder(Tree)", lookupall(Tree,inorder(Tree)));
val _ = test("lookup finds all the values of inorder(Tree3)", lookupall(Tree3,inorder(Tree3)));

(* inorder *)
val _ = test("inorder(btempty) = []", inorder(btempty:int BinaryTree) = []);
val _ = test("inorder(Tree) = [2,3,5,6,7,8]", inorder(Tree) = [2,3,5,6,7,8]);
val _ = test("inorder(Tree1) = [3]", inorder(Tree1) = [3]);
val _ = test("inorder(Tree2) = [1,5]", inorder(Tree2) = [1,5]);
val _ = test("inorder(Tree3) = [4,7,12]", inorder(Tree3) = [4,7,12]);
val _ = test("inorder(Tree4) = [\"7\",\"-\",\"a\",\"/\",\"5\",\"*\",\"a\",\"+\",\"b\",\"exp\",\"3\"]", inorder(Tree4) = ["7","-","a","/","5","*","a","+","b","exp","3"]);
val _ = test("inorder(Expression) = [\"2\",\"+\",\"5\",\"*\",\"3\",\"*\",\"4\",\"+\",\"1\",\"*\",\"6\"]", inorder(Expression) = ["2","+","5","*","3","*","4","+","1","*","6"]);
val _ = test("inorder of a binary search tree is sorted (Tree)", sorted(inorder(Tree)));
val _ = test("inorder of a binary search tree is sorted (Tree3)", sorted(inorder(Tree3)));

(* preorder *)
val _ = test("preorder(btempty) = []", preorder(btempty:int BinaryTree) = []);
val _ = test("preorder(Tree) = [2,3,7,6,5,8]", preorder(Tree) = [2,3,7,6,5,8]);
val _ = test("preorder(Tree1) = [3]", preorder(Tree1) = [3]);
val _ = test("preorder(Tree2) = [5,1]", preorder(Tree2) = [5,1]);
val _ = test("preorder(Tree3) = [7,4,12]", preorder(Tree3) = [7,4,12]);
val _ = test("preorder(Tree4) = [\"*\",\"/\",\"-\",\"7\",\"a\",\"5\",\"exp\",\"+\",\"a\",\"b\",\"3\"]", preorder(Tree4) = ["*","/","-","7","a","5","exp","+","a","b","3"]);
val _ = test("preorder(Expression) = [\"+\",\"*\",\"+\",\"2\",\"5\",\"*\",\"3\",\"4\",\"*\",\"1\",\"6\"]", preorder(Expression) = ["+","*","+","2","5","*","3","4","*","1","6"]);
val _ = test("the first value of preorder is the root", hd(preorder(Tree)) = label(Tree));

(* postorder *)
val _ = test("postorder(btempty) = []", postorder(btempty:int BinaryTree) = []);
val _ = test("postorder(Tree) = [5,6,8,7,3,2]", postorder(Tree) = [5,6,8,7,3,2]);
val _ = test("postorder(Tree1) = [3]", postorder(Tree1) = [3]);
val _ = test("postorder(Tree2) = [1,5]", postorder(Tree2) = [1,5]);
val _ = test("postorder(Tree3) = [4,12,7]", postorder(Tree3) = [4,12,7]);
val _ = test("postorder(Tree4) = [\"7\",\"a\",\"-\",\"5\",\"/\",\"a\",\"b\",\"+\",\"3\",\"exp\",\"*\"]", postorder(Tree4) = ["7","a","-","5","/","a","b","+","3","exp","*"]);
val _ = test("postorder(Expression) = [\"2\",\"5\",\"+\",\"3\",\"4\",\"*\",\"*\",\"1\",\"6\",\"*\",\"+\"]", postorder(Expression) = ["2","5","+","3","4","*","*","1","6","*","+"]);
val _ = test("the last value of postorder is the root", hd(rev(postorder(Tree))) = label(Tree));

(* the 3 traversals give the same number of values *)
val _ = test("the 3 traversals of Tree have 6 values", length(inorder(Tree)) = 6 andalso length(preorder(Tree)) = 6 andalso length(postorder(Tree)) = 6);
val _ = test("the 3 traversals of Expression have 11 values", length(inorder(Expression)) = 11 andalso length(preorder(Expression)) = 11 andalso length(postorder(Expression)) = 11);

(* a bigger binary search tree that is built by the tests *)
val Big = insertall(btempty,[50,30,70,20,40,60,80,35,45,65,10,90,55,75,85]);
val _ = test("inorder(Big) has the 15 values that were inserted", length(inorder(Big)) = 15);
val _ = test("inorder(Big) is sorted", sorted(inorder(Big)));
val _ = test("inorder(Big) = [10,20,30,35,40,45,50,55,60,65,70,75,80,85,90]", inorder(Big) = [10,20,30,35,40,45,50,55,60,65,70,75,80,85,90]);
val _ = test("lookup finds the 15 values of Big", lookupall(Big,[50,30,70,20,40,60,80,35,45,65,10,90,55,75,85]));
val _ = test("lookup(Big,50) = true (the root)", lookup(Big,50) = true);
val _ = test("lookup(Big,10) = true (the smallest)", lookup(Big,10) = true);
val _ = test("lookup(Big,90) = true (the biggest)", lookup(Big,90) = true);
val _ = test("lookup(Big,5) = false (smaller than all the values)", lookup(Big,5) = false);
val _ = test("lookup(Big,95) = false (bigger than all the values)", lookup(Big,95) = false);
val _ = test("lookup(Big,42) = false", lookup(Big,42) = false);
val _ = test("lookup(Big,51) = false", lookup(Big,51) = false);
val _ = test("preorder(Big) starts with 50", hd(preorder(Big)) = 50);
val _ = test("postorder(Big) ends with 50", hd(rev(postorder(Big))) = 50);

(* a tree where all the values go to the right, like a list *)
val Right = insertall(btempty,upto(1,100));
val _ = test("inorder of the tree with 1 to 100 = upto(1,100)", inorder(Right) = upto(1,100));
val _ = test("preorder of the tree with 1 to 100 = upto(1,100)", preorder(Right) = upto(1,100));
val _ = test("postorder of the tree with 1 to 100 = rev(upto(1,100))", postorder(Right) = rev(upto(1,100)));
val _ = test("lookup finds 1 to 100 in the tree", lookupall(Right,upto(1,100)));
val _ = test("lookup does not find 101 in the tree", lookup(Right,101) = false);

(* evaluate (it is not on the slides) *)
val _ = test("evaluate(Expression) = 90", evaluate(Expression) = 90);
val _ = test("evaluate(Expression) = (2+5)*(3*4) + 1*6", evaluate(Expression) = (2+5)*(3*4) + 1*6);
val _ = test("evaluate(btempty) = 0", evaluate(btempty) = 0);
val _ = test("evaluate of the leaf 7 = 7", evaluate(bt("7",btempty,btempty)) = 7);
val _ = test("evaluate of 8 - 3 = 5", evaluate(bt("-",bt("8",btempty,btempty),bt("3",btempty,btempty))) = 5);
val _ = test("evaluate of 8 / 2 = 4", evaluate(bt("/",bt("8",btempty,btempty),bt("2",btempty,btempty))) = 4);
val _ = test("evaluate of 2 exp 3 raises the exception unknown_operator", (evaluate(bt("exp",bt("2",btempty,btempty),bt("3",btempty,btempty))); false) handle unknown_operator => true);

val _ = summary("binary_trees_test");
