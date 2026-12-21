/* Q654   4 kyu   One label eats the space
   Comparing a row with its peers · printed serials

   A designer suspects one serial needs more numeric space than its three neighbors usually do.
   Compare each label with its neighbors.

   Set value to the number of decimal digits in serial. Include leading zeros and ignore all
   nondigits.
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
