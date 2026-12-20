/* Q565   4 kyu   Empty berths · Winner and reserve
   Winner and reserve in empty berths

   Count vacant bays. A dot denotes vacancy and zero denotes a parked vehicle. Call this result value. For
   each crew return the IDs of the two largest values as winner and reserve. Break ties with lower id
   first. The reserve must be a different record, even when the values tie.

   Write work.sl_result with crew, winner, reserve.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 7   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=7
   Order by both score and identifier before selecting positions. A distinct-value rank could erase an
   eligible runner-up.
   If two records tie for first, which one becomes reserve? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. bay1 bay2 bay3 bay4;
  DATALINES;
1 A 0 . 2 .
2 A 1 2 0 .
3 A . . . .
4 A . . . .
5 B . 0 . .
6 B 2 3 . .
7 B 1 2 0 3
8 B . . . 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 3 | 4
   B | 5 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bay1=.,
   bay2=0, bay3=.. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), winner num, reserve num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND winner = 3 AND reserve = 4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 5 AND reserve = 8) */
