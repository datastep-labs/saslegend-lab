/* Q792   4 kyu   Empty berths · Silent crews
   Silent crews in empty berths

   Count vacant bays. A dot denotes vacancy and zero denotes a parked vehicle. Call this result value. For
   every crew in work.sl_rules count records reaching its target as hits. Return crew and hits, including
   zero for a crew with no qualifying records.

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
  INPUT id crew :$2. bay1 bay2 bay3 bay4;
  DATALINES;
1 A . . . .
2 A 2 3 . .
3 A . 0 . .
4 A 1 2 0 3
5 B 0 . 2 .
6 B 1 2 0 .
7 B . . . 6
8 B . . . .
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 3
B 4
C 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | hits
   A | 2
   B | 1
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bay1=0,
   bay2=., bay3=2. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND hits = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND hits = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND hits = 0) */
