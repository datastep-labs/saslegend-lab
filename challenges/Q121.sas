/* Q121   6 kyu   A standby driver’s promise
   Row calculation · dispatch delays

   Dispatch promises a standby time as well as a fastest time. Two drivers who can arrive together
   still count as two separate options.

   Set value to the second smallest recorded delay. Skip missing delays and count repeated delays
   separately.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 14   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=14
   Focus on the examples that summarize several fields in a single observation. Check which values
   participate in each calculation.
   Which positional statistic allows multiple entries at the same value? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. a b c d;
  DATALINES;
1 A 0 1 9 8
2 A 9 6 4 .
3 A 0 . 0 7
4 A 8 8 9 .
5 B 4 1 5 6
6 B 9 . 4 6
7 B 4 5 3 6
8 B 8 9 7 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 1
   2 | 6
   3 | 0
   4 | 8
   5 | 4
   6 | 6
   7 | 4
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 2 in your program?
   If you use a DATA step, pause after SET with the condition id = 2. Watch a=9, b=6,
   c=4. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
