/* Q1076   8 kyu   The depot ledger
   SUM and GROUP BY

   A depot sent crates out in the morning and took returns in the afternoon. The night supervisor
   wants to know which way the balance moved.

   Use PROC SQL to add the signed changes in work.sl_moves for each depot. A negative change removes
   inventory.
   Return depot and net once per depot. Include a depot whose total is zero.

   Output work.sl_result   depot (text), net (number) */

/* Read first   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 6   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=6
   Trace the group key from SELECT to GROUP BY. Check which input order is required for the
   resulting statistics.
   How many output rows should one key produce regardless of how its records are interleaved? */

/* Prepared inputs */
DATA work.sl_moves;
  INPUT depot :$1. change;
  DATALINES;
A 5
B 7
A -2
C 2
B -7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   depot | net
   A | 3
   B | 0
   C | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What balance belongs to B?
   Run the program and open WORK.SL_RESULT in Libraries. The sum of all reported
   balances must equal the sum of all input changes.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (depot CHAR(1), net num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=depot = 'A' AND net = 3) */
/* @assert row_count(work.sl_result, equals=1, where=depot = 'B' AND net = 0) */
/* @assert row_count(work.sl_result, equals=1, where=depot = 'C' AND net = 2) */
