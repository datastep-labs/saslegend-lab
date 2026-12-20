/* Q654   4 kyu   Printed serials · Against the crowd
   Against the crowd in printed serials

   Count only decimal digits in each serial. Include leading zeroes in the count. Call this result value. For
   each record sum the other values in its crew as others. Set ahead to 1 if this value strictly exceeds
   the mean of the other three, otherwise 0. Return id, others and ahead.

   Write work.sl_result with id, others, ahead.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   Retain the individual row alongside its group total. Remove the current observation once when forming a
   peer comparison.
   Should another record with the same value still contribute? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. serial :$32.;
  DATALINES;
1 A ZX
2 A z9
3 A 1234-5678
4 A ABC001234Z
5 B A1234B
6 B 00000000
7 B 0000
8 B A000123
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | others | ahead
   1 | 15 | 0
   2 | 14 | 0
   3 | 7 | 1
   4 | 9 | 1
   5 | 18 | 0
   6 | 14 | 1
   7 | 18 | 0
   8 | 16 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   serial=A1234B. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND others = 15 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND others = 14 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND others = 7 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND others = 9 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND others = 18 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND others = 14 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND others = 18 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND others = 16 AND ahead = 1) */
