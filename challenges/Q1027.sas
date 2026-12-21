/* Q1027   7 kyu   Podium tickets
   Mixed ascending and descending keys

   There are three tickets to the regional final. Two runners have identical scores, and the
   announcer has already switched on the microphone.

   Use PROC SORT to order work.sl_final by points from high to low. Break a tie with the smaller bib
   number.
   Keep the first three competitors. Return bib and place, numbered from 1. Ties take separate
   places.

   Output work.sl_result   bib (number), place (number) */

/* Read first   Steven J. First (2010)
   A Different View of PROC SORT
   PDF page 17   https://saslexicon.org/MWSUG/2010/MWSUG-2010-158.pdf#page=17
   Trace the two BY keys in the sales example. Decide which key orders the groups and which one
   orders the observations inside them.
   Which direction applies to the second key? */

/* Prepared inputs */
DATA work.sl_final;
  INPUT bib points;
  DATALINES;
16 22
12 28
21 19
11 22
18 22
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   bib | place
   12 | 1
   11 | 2
   16 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Who takes the final podium ticket?
   Run the program and open WORK.SL_RESULT in Libraries. Count out exactly three places
   even when the last score occurs several times.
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
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=bib = 12 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=bib = 11 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=bib = 16 AND place = 3) */
