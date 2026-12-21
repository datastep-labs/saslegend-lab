/* Q1183   6 kyu   A custom pair of cutoffs
   PCTLPTS and PCTLPRE for nonstandard percentiles

   A courier service is setting aside both unusually early and unusually late deliveries for review.
   The analyst needs two boundaries from the same sample.

   Use PROC UNIVARIATE on work.sl_delays to request the 20th and 80th percentiles of delay. Use
   definition 5 and the output prefix cut.
   Return one row with cut20 and cut80. For ten known observations the cutoffs average sorted
   positions 2 and 3, then positions 8 and 9.

   Output work.sl_result   cut20 (number), cut80 (number) */

/* Read first   Arun Akkinapalli (2014)
   Different Ways of Calculating Percentiles Using SAS
   PDF page 1   https://www.wuss.org/proceedings/2014/wuss2014.114.bb.pdf#page=1
   Find the OUTPUT statement that names specific percentiles. Trace how the requested percentages
   become columns in the result.
   How can the requested percentages become part of the output variable names? */

/* Prepared inputs */
DATA work.sl_delays;
  INPUT delay;
  DATALINES;
50
10
30
100
60
40
20
70
90
80
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   cut20 | cut80
   25 | 85
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which pair determines cut80?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the first cutoff is
   above 20 and the second is below 90.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (cut20 num, cut80 num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=cut20 = 25 AND cut80 = 85) */
