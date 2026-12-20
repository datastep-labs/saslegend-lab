/* Q520   3 kyu   Harvest seasons · Longest stretch
   Longest stretch in harvest seasons

   Return the calendar quarter numbered 1 through 4 for each ISO harvest date. Call this result value. For
   each crew find its longest consecutive run of rows with value at least 2. Return crew, first_id and
   span. Keep the earliest run in a tie. With no run use missing first_id and zero span. Use increasing id
   order within each crew.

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
  INPUT id crew :$2. harvest :$32.;
  DATALINES;
1 A 2024-01-01
2 A 2024-09-30
3 A 2024-04-01
4 A 2023-12-31
5 B 2024-03-31
6 B 2025-10-01
7 B 2024-06-30
8 B 2024-07-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | span
   A | 2 | 3
   B | 6 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   harvest=2024-03-31. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 2 AND span = 3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 6 AND span = 3) */
