/* Q74   4 kyu   A sale in two seasons
   Overlapping reporting periods

   A shop ran two promotions that shared a launch day. Both campaign managers can claim that day,
   but the finance team must count the sale only once overall.

   Report three inclusive revenue totals. Early covers days 1 through 3, Late covers 3 through 5,
   and All covers 1 through 5.
   Count each sale once in every period it belongs to.

   Output work.sl_result   period (text), total (number) */

/* Read first   John Schmitz (2018)
   Using Multilabel Formats with PROC SUMMARY to Generate Report Data with Overlapping Time Segments
   PDF page 3   https://saslexicon.org/MWSUG/2018/MWSUG-2018-SP-48.pdf#page=3
   One transaction can belong to multiple reporting periods. The totals answer separate questions
   and cannot simply be added.
   Which periods should receive the sale on day 3? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT day revenue;
  DATALINES;
1 4
2 6
3 9
4 1
5 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   period | total
   All | 22
   Early | 19
   Late | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_feed in Libraries and compare the rows with the
   expected table. Inspect the SAS log for warnings. A PROC statement cannot be stepped
   through with the DATA step debugger.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (period CHAR(40), total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=period = 'Early' AND total = 19) */
/* @assert row_count(work.sl_result, equals=1, where=period = 'Late' AND total = 12) */
/* @assert row_count(work.sl_result, equals=1, where=period = 'All' AND total = 22) */
