/* Q755   3 kyu   The two latest first flowers
   Stable tie-breaking and selection · year tracker

   An editor wants two photographs per garden of first blooms that took the longest to appear after
   New Year. Select a cover shot and its backup.

   Set value to the one-based day number of the year for the ISO date stamp. January 1 is day 1.
   Include leap days.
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
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2024-02-29
2 A 2023-01-01
3 A 2024-01-01
4 A 2023-03-01
5 B 2024-01-02
6 B 2023-01-04
7 B 2024-03-01
8 B 2023-02-28
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 1 | 4
   B | 7 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2024-01-02. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND winner = 1 AND reserve = 4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 7 AND reserve = 8) */
