/* Q1102   7 kyu   Every turn of the gate
   UNION ALL and column position

   The stadium changed gate software at midday. The new export reverses two fields, and two people
   can push through neighboring turnstiles in the same second.

   Use PROC SQL to stack the gate events from work.sl_early and work.sl_late. Both tables describe
   the same fields, but the columns are stored in a different order.
   Return gate and tick for every event. Keep identical events as separate rows.

   Output work.sl_result   gate (text), tick (number) */

/* Read first   Howard Schreier (2006)
   SQL Set Operators: So Handy Venn You Need Them
   PDF page 7   https://support.sas.com/resources/papers/proceedings/proceedings/sugi31/242-31.pdf#page=7
   Look for ALL in the examples. Count the occurrences that survive when both inputs supply the same
   row.
   Which two output positions must mean the same thing on each side? */

/* Prepared inputs */
DATA work.sl_early;
  INPUT gate :$1. tick;
  DATALINES;
N 1
W 3
N 1
;
RUN;

DATA work.sl_late;
  INPUT tick gate :$1.;
  DATALINES;
1 N
5 W
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   gate | tick
   N | 1
   W | 3
   N | 1
   N | 1
   W | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many copies of N at tick 1 must survive?
   Run the program and open WORK.SL_RESULT in Libraries. Count the full input length
   across both tables, including repeated events.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (gate CHAR(1), tick num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=3, where=gate = 'N' AND tick = 1) */
/* @assert row_count(work.sl_result, equals=1, where=gate = 'W' AND tick = 3) */
/* @assert row_count(work.sl_result, equals=1, where=gate = 'W' AND tick = 5) */
