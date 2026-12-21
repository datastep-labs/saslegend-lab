/* Q14   7 kyu   The queue report
   PROC FREQ

   The switchboard shows more incoming calls than the team reports explain. Where did the calls go
   before anyone assigned them a queue?

   Count the calls in each queue. Treat an unassigned queue as a separate category. Return queue and
   count.

   Output work.sl_result   queue (text), count (number) */

/* Read first   Ian Whitlock (2008)
   The Art of Debugging
   PDF page 2   https://support.sas.com/resources/papers/proceedings/pdfs/sgf2008/165-2008.pdf#page=2
   Use the paper’s isolation method. Make a tiny table containing a blank and reconcile the counts
   by hand before trying the full input.
   What can you check independently before trusting the frequency table? */

/* Prepared inputs */
DATA work.sl_calls;
  INPUT id queue :$6.;
  DATALINES;
1 East
2 East
3 .
4 West
5 East
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   queue | count
   (blank) | 1
   East | 3
   West | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_calls?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   queue as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (queue CHAR(64), count num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=queue = 'East' AND count = 3) */
/* @assert row_count(work.sl_result, equals=1, where=queue = 'West' AND count = 1) */
/* @assert row_count(work.sl_result, equals=1, where=MISSING(queue) AND count = 1) */
