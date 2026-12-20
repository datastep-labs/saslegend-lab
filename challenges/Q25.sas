/* Q25   7 kyu   Vanished subscribers
   SQL set operators

   Return each id present in April and absent in May exactly once.

   Use work.sl_april and work.sl_may. Create the following output.
   work.sl_result   id
   Choose Test or Attempt in SASLegend. */

/* Prepared inputs */
DATA work.sl_april;
  INPUT id;
  DATALINES;
1
2
3
3
5
;
RUN;

DATA work.sl_may;
  INPUT id;
  DATALINES;
1
4
5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id
   2
   3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_april in Libraries and compare the rows with
   the expected table. Inspect the SAS log for warnings. A PROC statement cannot be
   stepped through with the DATA step debugger.
*/
/* Your program */
PROC SQL;
  /* Your code here. Create work.sl_result. */
QUIT;

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3) */
