/* Q191   7 kyu   Zeros on the warranty card
   Row calculation · printed serials

   A repair shop orders one scratch panel per printed digit. A zero at the front still needs a
   panel, even if the scanner drops it.

   Set value to the number of decimal digits in serial. Include leading zeros and ignore all
   nondigits.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 6   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=6
   Follow the two stages in the weight example. First extract the digits, then decide whether the
   result should become a number.
   How can you keep the digit characters without converting the result to a number? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. serial :$32.;
  DATALINES;
1 A ABC001234Z
2 A A1234B
3 A 00000000
4 A 0000
5 B A000123
6 B 1234-5678
7 B ZX
8 B z9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 4
   3 | 8
   4 | 4
   5 | 6
   6 | 8
   7 | 0
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   serial=ABC001234Z. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 1) */
