/* Q211   7 kyu   Two letters from the lighthouse
   Row calculation · radio bursts

   A lighthouse repeats a two-letter call between bursts of static. An old receiver mixes upper and
   lower case, but the call is the same.

   Set value to the number of nonoverlapping AB pairs in pulse, ignoring case. Count only adjacent A
   and B characters in that order.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 11   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=11
   Notice how separators, blanks and repeated characters affect the result. Draw the exact string
   you expect before choosing a function.
   How does counting a substring differ from counting characters in a set? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. pulse :$32.;
  DATALINES;
1 A ABABABAB
2 A abXXab
3 A AbB
4 A zABaBab
5 B ABab
6 B abAbABAb
7 B aBABab
8 B AA
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 2
   3 | 1
   4 | 3
   5 | 2
   6 | 4
   7 | 3
   8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   pulse=ABABABAB. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 0) */
