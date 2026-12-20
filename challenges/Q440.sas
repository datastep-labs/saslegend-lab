/* Q440   3 kyu   Filename tails · Longest stretch
   Longest stretch in filename tails

   Find the length of the last nonempty slash-delimited component. A path with no component has length zero.
   Call this result value. For each crew find its longest consecutive run of rows with value at least 6.
   Return crew, first_id and span. Keep the earliest run in a tie. With no run use missing first_id and
   zero span. Use increasing id order within each crew.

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
  INPUT id crew :$2. path :$32.;
  DATALINES;
1 A aa/bb/12345678
2 A moon
3 A /abcdefgh
4 A abc/planet
5 B /z/
6 B a/sunset
7 B q//wind/
8 B ///
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | span
   A | 3 | 2
   B | 6 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch path=/z/.
   Step through the calculation and compare with the expected output. For a procedure,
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 3 AND span = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 6 AND span = 1) */
