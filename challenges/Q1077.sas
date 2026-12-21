/* Q1077   7 kyu   A complete receipt count
   COUNT(*) versus COUNT(column)

   The café is investigating a problem with its payment terminals. Some customers left no tip, while
   other receipts have lost the tip field altogether.

   Use PROC SQL on work.sl_receipt to count receipts, recorded tips and unrecorded tips for each
   store. A zero is a recorded tip.
   Return store, receipts, known and unknown. Each row represents one receipt.

   Output work.sl_result   store (text), receipts (number), known (number), unknown (number) */

/* Read first   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 5   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=5
   Compare the denominator obtained by counting rows with the number of missing measurements. Work
   out which fields can be missing independently.
   When do a row count and a field count disagree? */

/* Prepared inputs */
DATA work.sl_receipt;
  INPUT store :$1. tip;
  DATALINES;
N 0
S .
N .
S .
N 3
E 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   store | receipts | known | unknown
   N | 3 | 2 | 1
   S | 2 | 0 | 2
   E | 1 | 1 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many tips are recorded for N?
   Run the program and open WORK.SL_RESULT in Libraries. The two measurement counts
   should always add back to the receipt count.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (store CHAR(1), receipts num, known num, unknown num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=store = 'N' AND receipts = 3 AND known = 2 AND unknown = 1) */
/* @assert row_count(work.sl_result, equals=1, where=store = 'S' AND receipts = 2 AND known = 0 AND unknown = 2) */
/* @assert row_count(work.sl_result, equals=1, where=store = 'E' AND receipts = 1 AND known = 1 AND unknown = 0) */
