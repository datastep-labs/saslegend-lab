/* Q1028   7 kyu   The print spool
   Stable ties with EQUALS

   The head librarian sent a rush job to the printer. The students will let it jump the queue if
   nobody else loses their place.

   Jobs in work.sl_jobs arrived in the order shown. Use PROC SORT to put lower priority numbers
   first.
   When priorities tie, keep arrival order even if job IDs disagree. Return job and slot, counting
   from 1.

   Output work.sl_result   job (text), slot (number) */

/* Read first   Steven J. First (2010)
   A Different View of PROC SORT
   PDF page 24   https://saslexicon.org/MWSUG/2010/MWSUG-2010-158.pdf#page=24
   Find EQUALS in the list of options. It controls the relative order of records whose entire sort
   key ties.
   What information about the original input must survive a tie? */

/* Prepared inputs */
DATA work.sl_jobs;
  INPUT job :$3. priority;
  DATALINES;
K7 2
R4 1
A2 1
G8 3
B3 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   job | slot
   R4 | 1
   A2 | 2
   K7 | 3
   B3 | 4
   G8 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which priority 2 job prints first?
   Run the program and open WORK.SL_RESULT in Libraries. Check both pairs of ties. Job
   labels should have no effect on their order.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (job CHAR(3), slot num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=job = 'R4' AND slot = 1) */
/* @assert row_count(work.sl_result, equals=1, where=job = 'A2' AND slot = 2) */
/* @assert row_count(work.sl_result, equals=1, where=job = 'K7' AND slot = 3) */
/* @assert row_count(work.sl_result, equals=1, where=job = 'B3' AND slot = 4) */
/* @assert row_count(work.sl_result, equals=1, where=job = 'G8' AND slot = 5) */
