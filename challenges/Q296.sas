/* Q296   6 kyu   Both ends of the tide table
   Row calculation · port windows

   A dry dock rents space by the day. A ship that checks in and out on the same date owes a day’s
   rent, but a cancelled slot owes nothing.

   Set value to the number of operating days from lo through hi, including both endpoints. A
   reversed interval covers zero days.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Noory Kim (2019)
   Making the Days Count: Counting Distinct Days in Overlapping or Disjoint Date Intervals
   PDF page 4   https://pharmasug.org/proceedings/2019/BP/PharmaSUG-2019-BP-219.pdf#page=4
   Draw the intervals on a number line before counting. Mark the shared endpoints and decide whether
   adjacent ranges leave an uncovered day.
   If an interval begins and ends on the same day, how many days does it cover? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. lo hi;
  DATALINES;
1 A 1 6
2 A 3 8
3 A 6 9
4 A 1 8
5 B 8 2
6 B 6 6
7 B 7 10
8 B 2 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 6
   3 | 4
   4 | 8
   5 | 0
   6 | 1
   7 | 4
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch lo=1, hi=6.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
