/* Q694   4 kyu   A surprise coach party
   Comparing a row with its peers · mixed counters

   A manager suspects a coach pulled up during one of four entrance slots. Which counts exceed the
   average for the other three?

   Extract every digit from label in its original order, then read the result as one integer named
   value. Every label contains a digit.
   For each id, sum the other three values in its crew as others. Set ahead to 1 if this value is
   strictly above the mean of those three, otherwise 0.
   Return id, others and ahead. Exclude only the current row, even if another row has the same
   value.

   Output work.sl_result   id (number), others (number), ahead (number) */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   Watch a group summary appear beside the detail observations. Decide which part of the total
   belongs to the current observation.
   How can a query keep a row’s own value available beside its group summary? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. label :$32.;
  DATALINES;
1 A ZZ0
2 A A0-6
3 A 1A
4 A R06
5 B Z-08
6 B G4J
7 B 04-K
8 B 0b08
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | others | ahead
   1 | 13 | 0
   2 | 7 | 1
   3 | 12 | 0
   4 | 7 | 1
   5 | 16 | 1
   6 | 20 | 0
   7 | 20 | 0
   8 | 16 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch label=Z-08.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, others num, ahead num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND others = 13 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND others = 7 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND others = 12 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND others = 7 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND others = 16 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND others = 20 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND others = 20 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND others = 16 AND ahead = 1) */
