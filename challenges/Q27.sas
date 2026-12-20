/* Q27   6 kyu   Schema audit
   DICTIONARY.COLUMNS

   Use metadata to list the numeric fields in SL_ROUTES as lowercase field and their original column positions as slot.

   Use work.sl_routes. Create the following output.
   work.sl_result   field, slot
   Choose Test or Attempt in SASLegend. */

/* Prepared inputs */
DATA work.sl_routes;
  INPUT city :$8. miles route :$3. cost;
  DATALINES;
York 52 R1 8
Leeds 31 R2 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   field | slot
   miles | 2
   cost | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_routes in Libraries and compare the rows with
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
    CREATE TABLE work.sl_result (field CHAR(64), slot num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'miles' AND slot = 2) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'cost' AND slot = 4) */
