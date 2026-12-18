(* higher_order_test.sml *)

(* Tests for higher_order.sml *)

use "testing.sml";
use "higher_order.sml";

(* apply *)
val _ = test("apply(square,[2,3,4]) = [4,9,16]", apply(square,[2,3,4]) = [4,9,16]);
val _ = test("apply(double,[1,3,5,7]) = [2,6,10,14]", apply(double,[1,3,5,7]) = [2,6,10,14]);
val _ = test("apply(square,[]) = []", apply(square,[]) = []);
val _ = test("apply(square,[5]) = [25]", apply(square,[5]) = [25]);
val _ = test("apply(square,[~3,0,3]) = [9,0,9]", apply(square,[~3,0,3]) = [9,0,9]);
val _ = test("apply(double,[0,~1]) = [0,~2]", apply(double,[0,~1]) = [0,~2]);
(* apply with predefined functions and with other types *)
val _ = test("apply(not,[true,false]) = [false,true]", apply(not,[true,false]) = [false,true]);
val _ = test("apply(size,[\"a\",\"bb\",\"\"]) = [1,2,0]", apply(size,["a","bb",""]) = [1,2,0]);
val _ = test("apply(hd,[[1,2],[3]]) = [1,3]", apply(hd,[[1,2],[3]]) = [1,3]);
val _ = test("apply(tl,[[1,2],[3]]) = [[2],[]]", apply(tl,[[1,2],[3]]) = [[2],[]]);
(* apply two times *)
val _ = test("apply(double,apply(square,[1,2,3])) = [2,8,18]", apply(double,apply(square,[1,2,3])) = [2,8,18]);
val _ = test("apply(square,apply(double,[1,2,3])) = [4,16,36]", apply(square,apply(double,[1,2,3])) = [4,16,36]);
val _ = test("hd(apply(square,upto(1,100))) = 1", hd(apply(square,upto(1,100))) = 1);
val _ = test("apply keeps the length of the list", List.length(apply(square,upto(1,100))) = 100);

(* map is the curried version of apply *)
val _ = test("map double [1,3,5,7] = [2,6,10,14]", map double [1,3,5,7] = [2,6,10,14]);
val _ = test("map square [2,3,4] = [4,9,16]", map square [2,3,4] = [4,9,16]);
val _ = test("map square [] = []", map square [] = []);
val _ = test("apply(square,[1,2,3,4,5]) = map square [1,2,3,4,5]", apply(square,[1,2,3,4,5]) = map square [1,2,3,4,5]);
val _ = test("apply(double,upto(1,50)) = map double (upto(1,50))", apply(double,upto(1,50)) = map double (upto(1,50)));

(* exp *)
val _ = test("exp(2,0) = 1", exp(2,0) = 1);
val _ = test("exp(2,1) = 2", exp(2,1) = 2);
val _ = test("exp(2,10) = 1024", exp(2,10) = 1024);
val _ = test("exp(3,4) = 81", exp(3,4) = 81);
val _ = test("exp(10,3) = 1000", exp(10,3) = 1000);
val _ = test("exp(5,1) = 5", exp(5,1) = 5);
val _ = test("exp(1,100) = 1", exp(1,100) = 1);
val _ = test("exp(0,5) = 0", exp(0,5) = 0);
val _ = test("exp(0,0) = 1", exp(0,0) = 1);
val _ = test("exp(~2,3) = ~8", exp(~2,3) = ~8);
val _ = test("exp(~2,4) = 16", exp(~2,4) = 16);
val _ = test("exp(2,5) = 2*exp(2,4)", exp(2,5) = 2*exp(2,4));

(* exp1 *)
val _ = test("exp1 2 0 = 1", exp1 2 0 = 1);
val _ = test("exp1 2 1 = 2", exp1 2 1 = 2);
val _ = test("exp1 2 10 = 1024", exp1 2 10 = 1024);
val _ = test("exp1 3 4 = 81", exp1 3 4 = 81);
val _ = test("exp1 10 3 = 1000", exp1 10 3 = 1000);
val _ = test("exp1 1 100 = 1", exp1 1 100 = 1);
val _ = test("exp1 0 5 = 0", exp1 0 5 = 0);
val _ = test("exp1 0 0 = 1", exp1 0 0 = 1);
val _ = test("exp1 ~2 3 = ~8", exp1 ~2 3 = ~8);
(* exp1 gives the same answer as exp *)
val _ = test("exp1 7 5 = exp(7,5)", exp1 7 5 = exp(7,5));
val _ = test("exp1 2 20 = exp(2,20)", exp1 2 20 = exp(2,20));

(* Partially instantiated functions *)
val _ = test("powerof3 0 = 1", powerof3 0 = 1);
val _ = test("powerof3 1 = 3", powerof3 1 = 3);
val _ = test("powerof3 2 = 9", powerof3 2 = 9);
val _ = test("powerof3 4 = 81", powerof3 4 = 81);
val _ = test("powerof3 10 = 59049", powerof3 10 = 59049);
val _ = test("powerof10 0 = 1", powerof10 0 = 1);
val _ = test("powerof10 1 = 10", powerof10 1 = 10);
val _ = test("powerof10 3 = 1000", powerof10 3 = 1000);
val _ = test("powerof10 6 = 1000000", powerof10 6 = 1000000);
val _ = test("(exp1 2) 8 = 256", (exp1 2) 8 = 256);
(* A partially instantiated function can be given to map and to apply *)
val _ = test("map powerof3 [0,1,2,3] = [1,3,9,27]", map powerof3 [0,1,2,3] = [1,3,9,27]);
val _ = test("map (exp1 2) [0,1,2,3,4] = [1,2,4,8,16]", map (exp1 2) [0,1,2,3,4] = [1,2,4,8,16]);
val _ = test("apply(powerof10,[0,1,2]) = [1,10,100]", apply(powerof10,[0,1,2]) = [1,10,100]);

val _ = summary("higher_order_test");
