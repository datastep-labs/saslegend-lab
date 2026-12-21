/* Q67   6 kyu   A year or a day
   Continuous versus discrete intervals

   A member joined the club on New Year’s Eve. On January 1 the loyalty desk congratulated her on a
   full year of membership.

   Read joined and asof as ISO dates. Count the January 1 boundaries crossed as boundaries.
   Count completed membership anniversaries as years. A partial year does not count as a full year.

   Output work.sl_result   id (number), boundaries (number), years (number) */

/* Read first   Derek Morgan (2015)
   Demystifying Date and Time Intervals
   PDF page 3   https://support.sas.com/resources/papers/proceedings15/2460-2015.pdf#page=3
   A boundary count and a count of completed anniversaries answer different questions about the same
   dates.
   Which interval method measures an anniversary from the original start date? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id joined :$10. asof :$10.;
  DATALINES;
1 2023-12-31 2024-01-01
2 2021-06-03 2024-06-02
3 2021-06-03 2024-06-03
4 2022-01-01 2022-12-31
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | boundaries | years
   1 | 1 | 0
   2 | 3 | 2
   3 | 3 | 3
   4 | 0 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   joined, asof as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, boundaries num, years num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND boundaries = 1 AND years = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND boundaries = 3 AND years = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND boundaries = 3 AND years = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND boundaries = 0 AND years = 0) */
