/* Q1056   8 kyu   The waiting room clock
   Saving a mean and a nonmissing count

   The bank promises a short wait. One teller says customers served immediately disappeared from the
   dashboard when the clock stopped recording.

   Use PROC MEANS to summarize queue times in work.sl_bank. Zero means immediate service and a dot
   means there was no timing.
   Return one row with timed, the number of known times, and average, their mean in minutes.

   Output work.sl_result   timed (number), average (number) */

/* Read first   Andrew H. Karp (2004)
   Steps to Success with PROC MEANS
   PDF page 7   https://support.sas.com/resources/papers/proceedings/proceedings/sugi29/240-29.pdf#page=7
   Compare the number of input rows, the count used in a statistic and the missing count. Find the
   denominator used for an average.
   Which records should contribute to the denominator? */

/* Prepared inputs */
DATA work.sl_bank;
  INPUT ticket mins;
  DATALINES;
1 4
2 0
3 .
4 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   timed | average
   3 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What number divides the total minutes?
   Run the program and open WORK.SL_RESULT in Libraries. Multiplying the mean by the
   count of timed tickets should recover the total minutes.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (timed num, average num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=timed = 3 AND average = 4) */
