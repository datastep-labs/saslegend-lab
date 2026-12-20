/* Q495   2 kyu   Member milestones · Longest stretch
   Longest stretch in member milestones

   Count completed full years as of today_iso. Both dates are ISO strings. Call this result value. For each
   crew find its longest consecutive run of rows with value at least 4. Return crew, first_id and span.
   Keep the earliest run in a tie. With no run use missing first_id and zero span. Use increasing id order
   within each crew.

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
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2018-06-04 2024-06-04
2 A 2019-08-01 2023-08-01
3 A 2017-05-04 2023-05-04
4 A 2016-12-12 2024-12-12
5 B 2024-01-01 2025-01-01
6 B 2023-12-31 2024-01-01
7 B 2020-03-01 2024-03-15
8 B 2015-03-10 2024-03-09
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | span
   A | 1 | 4
   B | 7 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2024-01-01, today_iso=2025-01-01. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 1 AND span = 4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 7 AND span = 2) */
