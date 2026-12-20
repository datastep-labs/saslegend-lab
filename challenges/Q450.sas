/* Q450   2 kyu   Abandoned bins · Longest stretch
   Longest stretch in abandoned bins

   Count comma-separated positions, including empty positions at either end and between adjacent commas. No
   quotes occur. Call this result value. For each crew find its longest consecutive run of rows with value
   at least 2. Return crew, first_id and span. Keep the earliest run in a tie. With no run use missing
   first_id and zero span. Use increasing id order within each crew.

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
  INPUT id crew :$2. bins :$32.;
  DATALINES;
1 A X
2 A D,
3 A ,,,
4 A ,,Z
5 B Q
6 B ,B,C,
7 B ,P
8 B A,,B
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
   If you use a DATA step, pause after SET with the condition id = 5. Watch bins=Q. Step
   through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
