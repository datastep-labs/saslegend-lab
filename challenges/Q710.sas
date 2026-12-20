/* Q710   4 kyu   Token stacks · Winner and reserve
   Winner and reserve in token stacks

   Repeat the token the indicated number of times with no separators, then measure its length. Zero copies
   produce zero. Call this result value. For each crew return the IDs of the two largest values as winner
   and reserve. Break ties with lower id first. The reserve must be a different record, even when the
   values tie.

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
  INPUT id crew :$2. token :$32. copies;
  DATALINES;
1 A AB 4
2 A ABCD 2
3 A w 1
4 A z 0
5 B flux 1
6 B abc 2
7 B xy 3
8 B OK 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 1 | 2
   B | 6 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch token=flux,
   copies=1. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND winner = 1 AND reserve = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 6 AND reserve = 7) */
