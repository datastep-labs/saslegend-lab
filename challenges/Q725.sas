/* Q725   3 kyu   Who carries the pennant?
   Stable tie-breaking and selection · member milestones

   The longest-serving member at each club will lead the parade. Name the next in line too, in case
   the flag bearer is away.

   Set value to the number of whole membership years completed between the ISO dates joined and
   today_iso. Count an anniversary on the day it occurs.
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
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2023-12-31 2024-01-01
2 A 2016-12-12 2024-12-12
3 A 2015-03-10 2024-03-09
4 A 2024-01-01 2025-01-01
5 B 2019-08-01 2023-08-01
6 B 2017-05-04 2023-05-04
7 B 2018-06-04 2024-06-04
8 B 2020-03-01 2024-03-15
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 2 | 3
   B | 6 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2019-08-01, today_iso=2023-08-01. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND winner = 2 AND reserve = 3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 6 AND reserve = 7) */
