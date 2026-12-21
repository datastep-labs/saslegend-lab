/* Q1057   7 kyu   A workshop outlier
   Mean and median by class

   A mechanic spent a whole shift chasing a rattle. The owner wonders how much that one repair
   changes the time he should quote tomorrow.

   Use PROC MEANS to compare the mean and median repair times in work.sl_repairs for each shop. Both
   measures use minutes.
   Return shop, average and middle. With an even number of times, take the mean of the central pair
   for middle.

   Output work.sl_result   shop (text), average (number), middle (number) */

/* Read first   Andrew H. Karp (2007)
   Getting the Most from PROC MEANS
   PDF page 2   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/236-2007.pdf#page=2
   Check the output names against the statistic actually requested. Names alone do not guarantee
   that the right statistic was calculated.
   Which result would be more sensitive to an unusually long repair? */

/* Prepared inputs */
DATA work.sl_repairs;
  INPUT shop :$1. mins;
  DATALINES;
A 4
B 8
A 6
A 20
B 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   shop | average | middle
   A | 10 | 6
   B | 5 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the middle time for shop A?
   Run the program and open WORK.SL_RESULT in Libraries. Make sure the two-row shop uses
   both times to define the center.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (shop CHAR(1), average num, middle num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'A' AND average = 10 AND middle = 6) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'B' AND average = 5 AND middle = 5) */
