(* expressions_test.sml *)

(* Tests for expressions.sml *)

use "testing.sml";
use "expressions.sml";

(* First SML example *)
val _ = test("3 is 3", 3 = 3);

(* Arithmetic operators *)
val _ = test("3+2 = 5", 3+2 = 5);
val _ = test("7-10 = ~3", 7-10 = ~3);
val _ = test("6*7 = 42", 6*7 = 42);
val _ = test("7 div 2 = 3", 7 div 2 = 3);
val _ = test("7 mod 2 = 1", 7 mod 2 = 1);
val _ = test("7.0/2.0 = 3.5", close(7.0/2.0, 3.5));
val _ = test("2+3*4 = 14 (* is done before +)", 2+3*4 = 14);
val _ = test("(2+3)*4 = 20", (2+3)*4 = 20);
val _ = test("1 div 0 raises the exception Div", (1 div 0; false) handle Div => true);
val _ = test("Math.sqrt(2.0) = 1.41421356237309", close(Math.sqrt(2.0), 1.41421356237309));
val _ = test("Math.sqrt(16.0) = 4.0", close(Math.sqrt(16.0), 4.0));
val _ = test("Math.sqrt(0.0) = 0.0", close(Math.sqrt(0.0), 0.0));

(* Boolean values and logical operators *)
val _ = test("not(true) = false", not(true) = false);
val _ = test("not(false) = true", not(false) = true);
val _ = test("true andalso false = false", (true andalso false) = false);
val _ = test("true andalso true = true", (true andalso true) = true);
val _ = test("false andalso true = false", (false andalso true) = false);
val _ = test("false andalso false = false", (false andalso false) = false);
val _ = test("true orelse false = true", (true orelse false) = true);
val _ = test("false orelse true = true", (false orelse true) = true);
val _ = test("true orelse true = true", (true orelse true) = true);
val _ = test("false orelse false = false", (false orelse false) = false);
val _ = test("not(true andalso false) = true", not(true andalso false) = true);

(* Types in SML *)
(* real *)
val _ = test("~1.2 is a negative real", ~1.2 < 0.0);
val _ = test("~1.2 + 1.2 = 0.0", close(~1.2 + 1.2, 0.0));
val _ = test("1.5e12 = 1500000000000.0", Real.==(1.5e12, 1500000000000.0));
(* int *)
val _ = test("~12 is a negative int", ~12 < 0);
val _ = test("~12 + 12 = 0", ~12 + 12 = 0);
val _ = test("14 = 14", 14 = 14);
val _ = test("3+5 = 8", 3+5 = 8);
(* bool *)
val _ = test("true = true", true = true);
val _ = test("true <> false", true <> false);
(* string *)
val _ = test("\"nine\" = \"nine\"", "nine" = "nine");
val _ = test("\"nine\" has 4 characters", size("nine") = 4);
val _ = test("\"\" has 0 characters", size("") = 0);
val _ = test("\"nine\" <> \"\"", "nine" <> "");
val _ = test("\"ni\" ^ \"ne\" = \"nine\"", "ni" ^ "ne" = "nine");

(* Binding Names to Values *)
val _ = test("three = 3", three = 3);
val _ = test("five = 5", five = 5);
val _ = test("three + five = 8", three + five = 8);
val _ = test("three * five = 15", three * five = 15);
val _ = test("five - three = 2", five - three = 2);

val _ = summary("expressions_test");
