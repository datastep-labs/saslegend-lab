/* Q1184   5 kyu   Two distributions per depot
   BY processing and parallel OUTPUT names

   A box can be light but awkward to fit through the door. Each depot needs typical figures for both
   weight and space when ordering new carts.

   Use a single PROC UNIVARIATE call on work.sl_boxes, already sorted by depot. Find the median
   weight, median volume and number of known observations for each measurement separately in every
   depot.
   Return depot, med_weight, med_volume, n_weight and n_volume. A missing weight does not disqualify
   an observed volume, and vice versa.

   Output work.sl_result   depot (text), med_weight (number), med_volume (number), n_weight
   (number), n_volume (number) */

/* Read first   Nestor Rohowsky (1997)
   Summarize Your Data With SAS: PROC MEANS and PROC UNIVARIATE
   PDF page 2   https://saslexicon.org/MWSUG/1997/MWSUG97045.pdf#page=2
   Compare summary output from the two procedures. Look at how a saved result can become the input
   to a later calculation.
   How do the names supplied for two medians line up with the variables being analyzed? */

/* Prepared inputs */
DATA work.sl_boxes;
  INPUT depot :$1. weight volume;
  DATALINES;
A 4 20
A 6 .
A . 12
B 8 40
B 5 .
B 1 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   depot | med_weight | med_volume | n_weight | n_volume
   A | 5 | 16 | 2 | 2
   B | 5 | 40 | 3 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which volume median belongs to B?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the last depot
   reports two different observation counts in the same row.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (depot CHAR(1), med_weight num, med_volume num, n_weight num, n_volume num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=depot = 'A' AND med_weight = 5 AND med_volume = 16 AND n_weight = 2 AND n_volume = 2) */
/* @assert row_count(work.sl_result, equals=1, where=depot = 'B' AND med_weight = 5 AND med_volume = 40 AND n_weight = 3 AND n_volume = 1) */
