/* Q37   6 kyu   Rotate the timetable
   PROC TRANSPOSE

   Passengers ask for morning and afternoon availability at a glance. The timetable feed gives the
   clerk a separate line for every service that runs.

   Reshape the timetable to one row per route. Put the seat count for each slot in the corresponding
   am or pm column.
   Leave the other column missing if that trip is absent.

   Output work.sl_result   route (text), am (number), pm (number) */

/* Read first   Joshua M. Horstman (2017)
   Five Ways to Flip-Flop Your Data
   PDF page 2   https://www.wuss.org/proceedings/2017/wuss2017.091.dm.pdf#page=2
   Identify the source variable that supplies column names and the source variable that fills the
   new cells. A missing combination leaves a gap.
   Which values should become column names? */

/* Prepared inputs */
DATA work.sl_trips;
  INPUT route :$3. slot :$3. seats;
  DATALINES;
A pm 8
A am 4
B am 7
C pm 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   route | am | pm
   A | 4 | 8
   B | 7 | .
   C | . | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_trips?
   If you use a DATA step, stop just after reading the first observation. Watch route,
   slot, seats as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (route CHAR(64), am num, pm num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'A' AND am = 4 AND pm = 8) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'B' AND am = 7 AND MISSING(pm)) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'C' AND MISSING(am) AND pm = 2) */
