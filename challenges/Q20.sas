/* Q20   5 kyu   Weekend box office
   Base capstone

   Stack the two files, remove cancelled sales, then report one row per venue. Show ticket count as sold and net revenue as net.
   Each row covers qty tickets at the listed unit price. Subtract the fee once per order.

   Use work.sl_friday and work.sl_saturday. Create the following output.
   work.sl_result   venue, sold, net
   Choose Test or Attempt in SASLegend. */

/* Prepared inputs */
DATA work.sl_friday;
  INPUT venue :$5. qty price fee voided;
  DATALINES;
Hall 2 12 1 0
Park 1 8 2 0
Hall 1 12 0 1
;
RUN;

DATA work.sl_saturday;
  INPUT venue :$5. qty price fee voided;
  DATALINES;
Park 3 8 2 0
Hall 1 10 0 0
Pier 2 5 0 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   venue | sold | net
   Hall | 3 | 33
   Park | 4 | 28
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_friday?
   If you use a DATA step, stop just after reading the first observation. Watch venue,
   qty, price as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (venue CHAR(64), sold num, net num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=venue = 'Hall' AND sold = 3 AND net = 33) */
/* @assert row_count(work.sl_result, equals=1, where=venue = 'Park' AND sold = 4 AND net = 28) */
