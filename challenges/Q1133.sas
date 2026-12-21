/* Q1133   5 kyu   Sensor corrections
   Resetting temporary storage at a BY boundary

   A technician can correct a sensor reading or withdraw it entirely. The inspector wants the final
   state of each machine when the workbench closes.

   The observations in work.sl_cal are grouped by machine and ordered by arrival. Sensor numbers are
   1 to 3. Use a temporary array to keep each sensor’s latest value within that machine. A missing
   revision withdraws the earlier value.
   Return machine, active (the number of remaining known readings) and total (their sum, or zero
   when none remain). Include every machine.

   Output work.sl_result   machine (text), active (number), total (number) */

/* Read first   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 7   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=7
   Watch when the temporary elements are cleared and when they are read back to produce group
   statistics.
   How do withdrawn readings differ from sensors that were never seen in this group? */

/* Prepared inputs */
DATA work.sl_cal;
  INPUT machine :$1. sensor val;
  DATALINES;
A 1 5
A 2 9
A 1 8
A 3 2
A 2 .
B 3 4
B 1 0
C 2 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   machine | active | total
   A | 2 | 10
   B | 2 | 4
   C | 0 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which two sensors contribute to machine A at the end?
   Pause after a read. Check that machine B counts zero as active and C inherits no
   readings.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (machine CHAR(1), active num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=machine = 'A' AND active = 2 AND total = 10) */
/* @assert row_count(work.sl_result, equals=1, where=machine = 'B' AND active = 2 AND total = 4) */
/* @assert row_count(work.sl_result, equals=1, where=machine = 'C' AND active = 0 AND total = 0) */
