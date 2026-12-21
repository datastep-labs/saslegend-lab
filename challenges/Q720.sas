/* Q720   3 kyu   The two thickest case files
   Stable tie-breaking and selection · billing boundaries

   The legal desk has time to inspect two contracts from each branch. Start with the most renewal
   entries and name a second file to bring along.

   Set value to the number of first-of-month boundaries crossed between the ISO dates opened and
   closed. A full month need not have elapsed.
   Select two different records per crew. Order by decreasing value, then smaller id first on ties.
   Return crew, the first id as winner and the second id as reserve. Tied values can take both
   places.

   Output work.sl_result   crew (text), winner (number), reserve (number) */

/* Related reading   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 8   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=8
   Follow one group through the sort. Try reversing the order of the final key and see which
   observation would come first.
   Which sort key decides the order of tied observations? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. opened :$32. closed :$32.;
  DATALINES;
1 A 2024-02-28 2024-03-01
2 A 2024-01-11 2024-09-30
3 A 2023-10-25 2024-04-01
4 A 2024-01-31 2024-09-01
5 B 2024-12-31 2025-04-01
6 B 2024-03-02 2024-07-14
7 B 2024-01-07 2024-01-31
8 B 2024-02-29 2024-08-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 2 | 4
   B | 8 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   opened=2024-12-31, closed=2025-04-01. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND winner = 2 AND reserve = 4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 8 AND reserve = 5) */
