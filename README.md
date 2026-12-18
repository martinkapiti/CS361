# CS 361

Everything for CS 361 is in here. There are 3 folders:

- [Scanner Parser](Scanner%20Parser) - the scanner and parser for KAY, in Java
- [SML](SML) - all the SML code from the slides, plus tests
- [PROLOG](PROLOG) - all the Prolog code from the slides, plus tests

## Scanner Parser

Same files as the Team 1 repo: https://github.com/martinkapiti/Team-1-Scanner-Parser

```
javac *.java
java ScannerDemo prog1.jay
java ParserDemo prog2.jay
```

ScannerDemo also takes any of the `scan_..._test.jay` files.

## SML

The code is split up by topic, in the same order as the slides. Under each
line from the slides there's a comment with the answer the slide shows, so it's
easy to compare with what SML prints.

| File | What's in it | Tests |
| --- | --- | --- |
| `expressions.sml` | operators, simple types, bindings | 43 |
| `functions.sml` | f, double, max, factorial, gcd | 62 |
| `tuples.sml` | t1, t2, t3 and #i | 20 |
| `lists.sml` | hd, tl, ::, concat, length, doubleall, reverse | 69 |
| `patterns.sml` | reverse and fact with patterns, reverse1 | 30 |
| `higher_order.sml` | apply, square, map, exp, exp1 | 55 |
| `datatypes.sml` | Nat, plus, times, natint, intnat | 31 |
| `binary_trees.sml` | BinaryTree, lookup, the 3 traversals, the sample trees | 99 |

Every file has a `_test.sml` file that goes with it. `errors_test.sml` is for
the slide lines that are supposed to NOT work, like `double(2.0)` and
`1.2 = 1.2`.

A few things are different from the slides (there's a comment in the code for
each one):

- `sqrt(2.0)` is `Math.sqrt(2.0)`, plain `sqrt` doesn't exist in this version
- `reverse1` calls itself instead of `reverse`. Otherwise it can't reverse a
  list of reals, which is the whole point of that slide
- `exp1 x y-1` is `exp1 x (y-1)`. Without the parentheses it never stops
- `evaluate` in `binary_trees.sml` is extra, it's not on the slides. The slides
  just say it would be easy to add

The Haskell, C, Scheme, etc. code on the slides isn't here since it's not SML.

### Running it

You need SML/NJ (I used 110.99.8).

```
sml functions_test.sml
```

Ctrl+Z then Enter gets you out of SML. Or just double click `run_tests.bat` to
run everything. The output gets saved in [SML/test_output](SML/test_output).

### Testing

Every test prints a line like this:

```
Test 1 - PASS - gcd(12,30) = 6
```

There are 409 tests and they all pass. For each function they cover the
examples from the slides, the small cases (0, the empty list, the empty tree),
negative numbers, other types than int, big lists and the exceptions. A bunch
of them also check 2 functions that should give the same answer against each
other, like `concat` and `@` or `apply` and `map`.

`errors_test.sml` shows the 12 errors and 4 warnings that SML gives for the
lines that shouldn't work.

A few answers print a little differently than on the slides because of the
SML/NJ version: 5.0 shows up as 5, sqrt has fewer digits, the trees print more
levels, and there's a `calling polyEqual` warning on the functions that use `=`
on a list. The values and the types are the same.

## PROLOG

The programs that are written with arrows on the slides are written in real
Prolog here.

| File | What's in it | Tests |
| --- | --- | --- |
| `socrates.pl` | man and mortal | 8 |
| `propositional.pl` | e, f, b, c, a | 11 |
| `royal_family.pl` | p and g (parent and grandparent) | 30 |
| `likes.pl` | the 3 likes facts | 21 |
| `functions.pl` | f, g, factorial, fib | 57 |
| `talkswith.pl` | speaks and talkswith | 29 |
| `list_functions.pl` | member and append1 | 34 |
| `cut.pl` | f with a cut, bubble sort | 36 |

Every file has a `_test.pl` file that goes with it. There are also
`unification_test.pl` (27 tests) and `builtins_test.pl` (110 tests) for the
slides that don't have a program, like `is`, the comparisons and the built-in
list functions.

Different from the slides:

- the slide names the first line `append` and the second one `append1`. They
  have to be the same so both are `append1`
- `f(X,5) :-.` doesn't work in Prolog, it's `f(_,5).`
- the 2 versions of f (with and without the cut) have the same name, so they
  are in 2 files, `functions.pl` and `cut.pl`

### Running it

You need SWI-Prolog (I used 11.0.3).

```
swipl -g halt likes_test.pl
```

Use `swipl likes.pl` to type the goals yourself. Or double click
`run_tests.bat` to run everything. The output gets saved in
[PROLOG/test_output](PROLOG/test_output).

If `swipl` isn't found, use the full path:
`"C:\Program Files\swipl\bin\swipl.exe"`

### Testing

There are 363 tests and they all pass. They cover the goals from the slides,
goals that should be false, goals with variables (`findall` checks all the
answers, not just the first one), the small cases, big values and goals that
should give an error.

The test files also run the same traces as the pictures on the slides
(`factorial(4,X)`, `talkswith`, append and `bsort([5,2,3,1],Ans)`). They're at
the bottom of the output files.

Some stuff the tests showed:

- f with the cut is NOT exactly the same as f without it, even if the slide
  says so. `f(-2,Y)` gives 5 with the cut and nothing without it, and `f(0,5)`
  is true with the cut when it should be false
- `bsort` only works on numbers and keeps the duplicates. The built-in `sort`
  removes them
