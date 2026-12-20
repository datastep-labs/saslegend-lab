/* Q580   3 kyu   Backup bids · Winner and reserve
   Winner and reserve in backup bids

   Find the second largest bid. Equal bids take separate positions. Ignore missing bids. Call this result
   value. For each crew return the IDs of the two largest values as winner and reserve. Break ties with
   lower id first. The reserve must be a different record, even when the values tie.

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
  INPUT id crew :$2. bid1 bid2 bid3 bid4;
  DATALINES;
1 A 9 6 4 .
2 A 0 1 9 0
3 A 9 . . 6
4 A 4 1 5 2
5 B 8 9 7 5
6 B 1 . 0 0
7 B 4 5 3 2
8 B 8 8 3 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 1 | 3
   B | 5 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bid1=8,
   bid2=9, bid3=7. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND winner = 1 AND reserve = 3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 5 AND reserve = 8) */
