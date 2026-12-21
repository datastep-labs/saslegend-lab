/* Q464   4 kyu   Three parties by the cloakroom
   Three-row moving windows · mixed counters

   A cloakroom rail holds coats for the last three groups to enter. The attendant wants to know how
   many hangers would have been in use.

   Extract every digit from label in its original order, then read the result as one integer named
   value. Every label contains a digit.
   Read each crew in increasing id order. Return id and rolling, the sum of the current value and up
   to two previous values in that crew.
   Use the available rows at the start. Never borrow a row from the previous crew.

   Output work.sl_result   id (number), rolling (number) */

/* Related reading   Mark Keintz (2013)
   Arrays Plus Data Step Plus Cramer's Rule = Fast Rolling Regressions
   PDF page 5   https://saslexicon.org/NESUG/2013/117_Final_Paper.pdf#page=5
   Look at the state carried between rolling calculations. Use a short window here so you can mark
   exactly which row leaves as a new one enters.
   Watch what enters and leaves the paper’s moving window. What would change with only three
   positions? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. label :$32.;
  DATALINES;
1 A A0-6
2 A G4J
3 A ZZ0
4 A 0b08
5 B R06
6 B Z-08
7 B 04-K
8 B 1A
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 6
   2 | 10
   3 | 10
   4 | 12
   5 | 6
   6 | 14
   7 | 18
   8 | 13
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch label=R06.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, rolling num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 13) */
