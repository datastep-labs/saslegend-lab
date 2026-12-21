/* Q301   5 kyu   One day together
   Row calculation · courier overlap

   A departing courier must hand a route to a new driver. If one leaves on the day the other starts,
   they still have a day to ride together.

   Set value to the number of whole days shared by intervals a1 through a2 and b1 through b2. Both
   endpoints count. Disjoint intervals share zero days.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Noory Kim (2019)
   Making the Days Count: Counting Distinct Days in Overlapping or Disjoint Date Intervals
   PDF page 4   https://pharmasug.org/proceedings/2019/BP/PharmaSUG-2019-BP-219.pdf#page=4
   Draw the intervals on a number line before counting. Mark the shared endpoints and decide whether
   adjacent ranges leave an uncovered day.
   Draw two of the intervals. Where do they begin to overlap and when does the overlap end? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. a1 a2 b1 b2;
  DATALINES;
1 A 2 4 4 6
2 A 1 8 3 9
3 A 1 3 4 8
4 A 3 6 1 7
5 B 2 10 5 8
6 B 1 9 2 9
7 B 4 11 2 9
8 B 1 6 1 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 1
   2 | 6
   3 | 0
   4 | 4
   5 | 4
   6 | 8
   7 | 6
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch a1=2, a2=4,
   b1=4. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
