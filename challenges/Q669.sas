/* Q669   4 kyu   Filename tails · Against the crowd
   Against the crowd in filename tails

   Find the length of the last nonempty slash-delimited component. A path with no component has length zero.
   Call this result value. For each record sum the other values in its crew as others. Set ahead to 1 if
   this value strictly exceeds the mean of the other three, otherwise 0. Return id, others and ahead.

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
  INPUT id crew :$2. path :$32.;
  DATALINES;
1 A ///
2 A q//wind/
3 A /z/
4 A moon
5 B a/sunset
6 B /abcdefgh
7 B aa/bb/12345678
8 B abc/planet
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | others | ahead
   1 | 9 | 0
   2 | 5 | 1
   3 | 8 | 0
   4 | 5 | 1
   5 | 22 | 0
   6 | 20 | 1
   7 | 20 | 1
   8 | 22 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   path=a/sunset. Step through the calculation and compare with the expected output. For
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND others = 9 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND others = 5 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND others = 8 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND others = 5 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND others = 22 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND others = 20 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND others = 20 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND others = 22 AND ahead = 0) */
