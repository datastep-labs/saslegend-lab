/* Q23   4 kyu   The multiplying receipt
   Inline views

   Find the total charge and total refund per receipt. Lines and refunds can each repeat. A missing refund counts as zero.

   Use work.sl_lines and work.sl_refunds. Create the following output.
   work.sl_result   receipt, billed, returned
   Choose Test or Attempt in SASLegend. */

/* Read first   Kirk Paul Lafler, Richann Jean Watson and Joshua M. Horstman (2023)
   The Battle of the Titans: DATA Step versus PROC SQL
   PDF page 16   https://www.wuss.org/proceedings/2023/WUSS-2023-Paper-155.pdf#page=16
   How many row combinations can share one receipt number? */

/* Prepared inputs */
DATA work.sl_lines;
  INPUT receipt charge;
  DATALINES;
1 8
1 4
2 9
3 2
;
RUN;

DATA work.sl_refunds;
  INPUT receipt refund;
  DATALINES;
1 2
1 1
2 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   receipt | billed | returned
   1 | 12 | 3
   2 | 9 | 5
   3 | 2 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_lines in Libraries and compare the rows with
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
    CREATE TABLE work.sl_result (receipt num, billed num, returned num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=receipt = 1 AND billed = 12 AND returned = 3) */
/* @assert row_count(work.sl_result, equals=1, where=receipt = 2 AND billed = 9 AND returned = 5) */
/* @assert row_count(work.sl_result, equals=1, where=receipt = 3 AND billed = 2 AND returned = 0) */
