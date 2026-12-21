/* Q1171   7 kyu   Two racers share a place
   PROC RANK with mean ties

   Two racers crossed the finish line together. The league splits the value of the places they
   occupy, even if the answer falls between two whole numbers.

   Use PROC RANK on work.sl_sprint to rank the lowest known time first. Give tied runners the
   average of the positions they occupy.
   Return bib and place. Keep a runner with a missing time and leave that place missing. Missing
   times occupy no position.

   Output work.sl_result   bib (number), place (number) */

/* Read first   Jonas V. Bilenas (2009)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 3   https://saslexicon.org/NESUG/2009/AP01.pdf#page=3
   Compare the positions given to equal scores by the mean, low, high and dense rules. Follow the
   first distinct score after a tie.
   Which two positions are shared by equal times after the fastest runner? */

/* Prepared inputs */
DATA work.sl_sprint;
  INPUT bib seconds;
  DATALINES;
5 12
8 10
3 12
1 .
7 16
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   bib | place
   5 | 2.5
   8 | 1
   3 | 2.5
   1 | .
   7 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What position belongs to bib 3?
   Run the program and open WORK.SL_RESULT in Libraries. Verify that the missing time
   gets no rank and the slowest known time gets place 4.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (bib num, place num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=bib = 5 AND place = 2.5) */
/* @assert row_count(work.sl_result, equals=1, where=bib = 8 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=bib = 3 AND place = 2.5) */
/* @assert row_count(work.sl_result, equals=1, where=bib = 1 AND place = .) */
/* @assert row_count(work.sl_result, equals=1, where=bib = 7 AND place = 4) */
