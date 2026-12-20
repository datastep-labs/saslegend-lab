/* Q510   2 kyu   Night ferry · Longest stretch
   Longest stretch in night ferry

   Compute elapsed whole hours between the two clock times. A smaller arrival time means the following day.
   Identical times mean zero. Call this result value. For each crew find its longest consecutive run of
   rows with value at least 6. Return crew, first_id and span. Keep the earliest run in a tie. With no run
   use missing first_id and zero span. Use increasing id order within each crew.

   Write work.sl_result with crew, first_id, span.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Karuna Samudral and Gregory M. Giddings (2006)
   By's Notsorted Option
   PDF page 2   https://saslexicon.org/NESUG/2006/po14.pdf#page=2
   Consecutive runs depend on the input order. Track the active run separately from the best run. A strict
   improvement keeps the earliest tied winner.
   Which later observation would end the current streak? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. depart :$32. dock :$32.;
  DATALINES;
1 A 01:30 01:30
2 A 00:10 04:10
3 A 23:00 00:00
4 A 23:45 07:45
5 B 17:00 23:00
6 B 05:15 13:15
7 B 22:00 04:00
8 B 09:30 14:15
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | span
   A | 4 | 1
   B | 5 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   depart=17:00, dock=23:00. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), first_id num, span num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 4 AND span = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 5 AND span = 3) */
