/* Q39   6 kyu   Five fastest times
   Ordering and ranking

   Only five names will fit on the race board. A dead heat and a runner with no official time leave
   the announcer waiting for the final list.

   Rank runners by the lowest recorded time in seconds. Exclude missing times and break equal times
   by smaller runner number.
   Return the first five runners, with place numbered 1 through 5.

   Output work.sl_result   place (number), runner (number), seconds (number) */

/* Related reading   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 8   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=8
   Follow one group through the sort. Try reversing the order of the final key and see which
   observation would come first.
   Which secondary key gives you a deterministic final place? */

/* Prepared inputs */
DATA work.sl_race;
  INPUT runner seconds;
  DATALINES;
8 61
1 60
2 .
6 58
3 61
5 59
4 57
7 70
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   place | runner | seconds
   1 | 4 | 57
   2 | 6 | 58
   3 | 5 | 59
   4 | 1 | 60
   5 | 3 | 61
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_race?
   If you use a DATA step, stop just after reading the first observation. Watch runner,
   seconds as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Order the eligible times, then create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (place num, runner num, seconds num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=place = 1 AND runner = 4 AND seconds = 57) */
/* @assert row_count(work.sl_result, equals=1, where=place = 2 AND runner = 6 AND seconds = 58) */
/* @assert row_count(work.sl_result, equals=1, where=place = 3 AND runner = 5 AND seconds = 59) */
/* @assert row_count(work.sl_result, equals=1, where=place = 4 AND runner = 1 AND seconds = 60) */
/* @assert row_count(work.sl_result, equals=1, where=place = 5 AND runner = 3 AND seconds = 61) */
