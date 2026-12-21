/* Q1048   7 kyu   Three counts, one sensor
   Group size, N and NMISS

   The batteries in a remote sensor may be failing. A quiet device and a busy device with many
   missed replies call for different repairs.

   Use PROC SUMMARY on work.sl_poll to count polls for each device. A dot means the device did not
   return a reading.
   Return device, polls, replies and missed. Count zero as a reply and include devices that never
   replied.

   Output work.sl_result   device (text), polls (number), replies (number), missed (number) */

/* Read first   Christianna S. Williams (2015)
   PROC SQL for PROC SUMMARY Stalwarts
   PDF page 4   https://support.sas.com/resources/papers/proceedings15/3154-2015.pdf#page=4
   Compare a count of rows with the number of usable values of a variable. Track what happens to a
   missing value in each count.
   How should polls relate to replies and missed for each device? */

/* Prepared inputs */
DATA work.sl_poll;
  INPUT device :$1. reading;
  DATALINES;
A 0
A .
B .
C 9
A 4
B .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   device | polls | replies | missed
   A | 3 | 2 | 1
   B | 2 | 0 | 2
   C | 1 | 1 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many replies did A send?
   Run the program and open WORK.SL_RESULT in Libraries. For every device, replies plus
   missed must equal its total polls.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (device CHAR(1), polls num, replies num, missed num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=device = 'A' AND polls = 3 AND replies = 2 AND missed = 1) */
/* @assert row_count(work.sl_result, equals=1, where=device = 'B' AND polls = 2 AND replies = 0 AND missed = 2) */
/* @assert row_count(work.sl_result, equals=1, where=device = 'C' AND polls = 1 AND replies = 1 AND missed = 0) */
