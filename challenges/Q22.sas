/* Q22   5 kyu   Quiet branches
   Left joins

   The service desk is choosing where to send its relief operator. A branch with nothing waiting
   should still have a line on the morning report.

   Report one row for every listed branch. Count only tickets in the Open state as pending.
   Show zero for a branch with only closed tickets or no tickets at all.

   Output work.sl_result   branch (text), pending (number) */

/* Read first   Kirk Paul Lafler, Richann Jean Watson and Joshua M. Horstman (2023)
   The Battle of the Titans: DATA Step versus PROC SQL
   PDF page 17   https://www.wuss.org/proceedings/2023/WUSS-2023-Paper-155.pdf#page=17
   Look at the records that remain when the right side has no match. The choice of left table
   defines the population you report.
   Which side of the join must survive a missing match? */

/* Prepared inputs */
DATA work.sl_branches;
  INPUT branch :$4.;
  DATALINES;
A
B
C
;
RUN;

DATA work.sl_tickets;
  INPUT ticket branch :$4. state :$8.;
  DATALINES;
1 A Open
2 A Closed
3 B Closed
4 A Open
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   branch | pending
   A | 2
   B | 0
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_branches in Libraries and compare the rows with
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
    CREATE TABLE work.sl_result (branch CHAR(64), pending num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=branch = 'A' AND pending = 2) */
/* @assert row_count(work.sl_result, equals=1, where=branch = 'B' AND pending = 0) */
/* @assert row_count(work.sl_result, equals=1, where=branch = 'C' AND pending = 0) */
