/* Q27   6 kyu   Schema audit
   DICTIONARY.COLUMNS

   A route planner mistakes a bus code for a measurement. Before it recalculates the entire
   timetable, the engineer wants a list of the fields it can treat as numbers.

   Inspect the metadata of work.sl_routes. List only numeric columns, with each lowercase name in
   field and its original one-based position in slot.

   Output work.sl_result   field (text), slot (number) */

/* Related reading   Arthur L. Carpenter (2017)
   Building Intelligent Macros: Using Metadata Functions with the SAS Macro Language
   PDF page 5   https://support.sas.com/resources/papers/proceedings17/0835-2017.pdf#page=5
   Look at what the table descriptor reveals before the first observation is read. An absent field
   and a field containing a missing value require different decisions.
   If two fields are excluded from a descriptor, do later fields change position in the original
   table? */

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
