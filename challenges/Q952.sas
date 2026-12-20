/* Q952   3 kyu   Member milestones · Silent crews
   Silent crews in member milestones

   Count completed full years as of today_iso. Both dates are ISO strings. Call this result value. For every
   crew in work.sl_rules count records reaching its target as hits. Return crew and hits, including zero
   for a crew with no qualifying records.

   Write work.sl_result with crew, hits.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Kirk Paul Lafler, Richann Jean Watson and Joshua M. Horstman (2023)
   The Battle of the Titans: DATA Step versus PROC SQL
   PDF page 17   https://www.wuss.org/proceedings/2023/WUSS-2023-Paper-155.pdf#page=17
   A condition on the optional table belongs in the join when the full roster must survive. Counting a
   matched identifier gives zero on an unmatched row.
   How many rows should the output contain when one crew has no data? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2017-05-04 2023-05-04
2 A 2016-12-12 2024-12-12
3 A 2015-03-10 2024-03-09
4 A 2023-12-31 2024-01-01
5 B 2024-01-01 2025-01-01
6 B 2018-06-04 2024-06-04
7 B 2020-03-01 2024-03-15
8 B 2019-08-01 2023-08-01
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 6
B 7
C 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | hits
   A | 3
   B | 0
   C | 0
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
    CREATE TABLE work.sl_result (crew CHAR(16), hits num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND hits = 3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND hits = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND hits = 0) */
