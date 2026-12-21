/* Q1123   7 kyu   Platform zero
   Custom array bounds and invalid subscripts

   The railway added a platform before platform 1 and called it platform 0. Travelers keep seeing
   the wait for the wrong train.

   In work.sl_board the columns p0, p1 and p2 give the wait in minutes on platforms 0, 1 and 2. Use
   an array indexed from 0 to 2 to read the requested platform for each traveler.
   Return traveler and wait. If platform is missing or outside 0 through 2, return a missing wait.
   All known platform values are integers.

   Output work.sl_result   traveler (number), wait (number) */

/* Read first   Steve First and Teresa Schudrowitz (2005)
   Arrays Made Easy: An Introduction to Arrays and Array Processing
   PDF page 4   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/242-30.pdf#page=4
   Compare the default index range with an array that has a different lower bound. Count the
   elements in each range.
   What are the smallest and largest valid subscripts for three positions starting at zero? */

/* Prepared inputs */
DATA work.sl_board;
  INPUT traveler platform p0 p1 p2;
  DATALINES;
1 0 7 9 2
2 2 3 8 0
3 3 9 2 5
4 . 4 5 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   traveler | wait
   1 | 7
   2 | 0
   3 | .
   4 | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which wait does traveler 2 see on platform 2?
   Pause after a read. Check both limits before reading an element, especially for
   traveler 3.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (traveler num, wait num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=traveler = 1 AND wait = 7) */
/* @assert row_count(work.sl_result, equals=1, where=traveler = 2 AND wait = 0) */
/* @assert row_count(work.sl_result, equals=1, where=traveler = 3 AND wait = .) */
/* @assert row_count(work.sl_result, equals=1, where=traveler = 4 AND wait = .) */
