/* Q72   5 kyu   A slice of the bill
   Group summaries on detail rows

   Four friends are checking a shared bill. They want to see the share of each line, including the
   awkward case of a bill that adds to zero.

   For each invoice line, return its bill’s total and that line’s share as pct. Round the percentage
   to the nearest whole number.
   If the entire bill is zero, leave pct missing. A zero line on a positive bill gets 0 percent.

   Output work.sl_result   id (number), total (number), pct (number) */

/* Read first   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   An aggregate can describe a whole group while each output row still represents an individual
   item.
   Which subtotal should be attached to a zero-value item? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id bill :$4. amount;
  DATALINES;
1 A 1
2 B 0
3 A 2
4 C 6
5 C 0
6 B 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | total | pct
   1 | 3 | 33
   3 | 3 | 67
   6 | 0 | .
   2 | 0 | .
   5 | 6 | 0
   4 | 6 | 100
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
    CREATE TABLE work.sl_result (id num, total num, pct num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND total = 3 AND pct = 33) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND total = 0 AND MISSING(pct)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND total = 3 AND pct = 67) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND total = 6 AND pct = 100) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND total = 6 AND pct = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND total = 0 AND MISSING(pct)) */
