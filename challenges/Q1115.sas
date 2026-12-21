/* Q1115   4 kyu   A view of schema drift
   SQL views and comparing metadata

   After an update a customer code came back shorter than it went in. The release manager needs to
   find which existing fields changed shape.

   Use a PROC SQL view of the column definitions for work.sl_before and work.sl_after. Compare
   fields common to both tables by name, ignoring column order and fields found on only one side.
   Return changed fields in lowercase as field and their reason as Type or Width. Give Type priority
   over a length difference. Remove the temporary view when finished.

   Output work.sl_result   field (text), reason (text) */

/* Read first   Kirk Paul Lafler (2016)
   Advanced Programming Techniques with PROC SQL
   PDF page 5   https://saslexicon.org/WUSS/2016/2016-40_Final_Paper_PDF.pdf#page=5
   Compare a stored query definition with its result rows. Look at which clauses are valid inside a
   view.
   What part of a view is saved when you define it and when does the query read its source? */

/* Prepared inputs */
DATA work.sl_before;
  INPUT id code :$4. qty flag :$2. old :$4.;
  DATALINES;
1 A 2 Y abc
;
RUN;

DATA work.sl_after;
  INPUT flag :$2. qty :$4. id code :$9. extra;
  DATALINES;
N 2 1 A 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   field | reason
   qty | Type
   code | Width
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which reason applies to qty?
   Run the program and open WORK.SL_RESULT in Libraries. Ignore the extra fields and the
   movement of flag. Compare both type and width for qty.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (field CHAR(12), reason CHAR(6));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'qty' AND reason = 'Type') */
/* @assert row_count(work.sl_result, equals=1, where=field = 'code' AND reason = 'Width') */
