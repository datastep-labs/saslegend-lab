/* Q24   6 kyu   The returning crowd
   HAVING and DISTINCT

   Keep events with at least two different visitors. Show the distinct visitor count as people.

   Use work.sl_entries. Create the following output.
   work.sl_result   event, people
   Choose Test or Attempt in SASLegend. */

/* Read first   Kirk Paul Lafler, Richann Jean Watson and Joshua M. Horstman (2023)
   The Battle of the Titans: DATA Step versus PROC SQL
   PDF page 12   https://www.wuss.org/proceedings/2023/WUSS-2023-Paper-155.pdf#page=12
   What is the difference between filtering scans and filtering events? */

/* Prepared inputs */
DATA work.sl_entries;
  INPUT event :$3. visitor;
  DATALINES;
A 1
A 2
A 1
B 4
B 4
C 7
C 9
C 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   event | people
   A | 2
   C | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_entries in Libraries and compare the rows with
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
    CREATE TABLE work.sl_result (event CHAR(64), people num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=event = 'A' AND people = 2) */
/* @assert row_count(work.sl_result, equals=1, where=event = 'C' AND people = 3) */
