/* Q25   7 kyu   Vanished subscribers
   SQL set operators

   The magazine has one envelope per departing subscriber. Its April mailing list contains repeats,
   and several readers have since renewed.

   Find subscribers listed in April who are absent in May. Return each qualifying id once, even if
   it appeared several times in April.

   Output work.sl_result   id (number) */

/* Related reading   Arthur L. Carpenter (2015)
   DATA Step Merging Techniques: From Basic to Innovative
   PDF page 2   https://www.wuss.org/proceedings/2015/wuss2015.087.at.pdf#page=2
   Draw the two input columns side by side for a single key. Decide what to keep when only one table
   contributes a row.
   Think of two membership lists. Which combination of source flags represents a lost subscriber? */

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
