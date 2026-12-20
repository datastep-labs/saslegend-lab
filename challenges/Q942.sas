/* Q942   4 kyu   Calendar nights · Silent crews
   Silent crews in calendar nights

   Calculate nights between arrival and departure using ISO dates. A same-day stay has zero nights. Call this
   result value. For every crew in work.sl_rules count records reaching its target as hits. Return crew
   and hits, including zero for a crew with no qualifying records.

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
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-04-04 2024-04-10
2 A 2024-01-30 2024-02-07
3 A 2024-02-26 2024-03-03
4 A 2024-02-29 2024-02-29
5 B 2024-01-31 2024-02-01
6 B 2024-06-11 2024-06-15
7 B 2024-12-29 2025-01-02
8 B 2025-02-21 2025-03-01
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 4
B 5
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
   B | 1
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   arrive=2024-01-31, leave=2024-02-01. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND hits = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND hits = 0) */
