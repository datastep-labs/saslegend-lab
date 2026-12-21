/* Q66   6 kyu   The returning color
   Consecutive groups with NOTSORTED

   The paint line must be washed every time the color changes. Red appears again after blue, and the
   supervisor needs to count both red runs separately.

   Read paint cans in arrival order. Return each uninterrupted run with its starting seq as
   start_seq, its color and the number of cans.
   When a color returns after a different color, start a new run.

   Output work.sl_result   start_seq (number), color (text), cans (number) */

/* Read first   Karuna Samudral and Gregory M. Giddings (2006)
   By's Notsorted Option
   PDF page 2   https://saslexicon.org/NESUG/2006/po14.pdf#page=2
   A group can mean one uninterrupted run. Sorting by the label changes that definition.
   How many separate red runs occur on the belt? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT seq color :$8.;
  DATALINES;
1 red
2 red
3 blue
4 red
5 gold
6 gold
7 red
8 red
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   start_seq | color | cans
   1 | red | 2
   3 | blue | 1
   4 | red | 1
   5 | gold | 2
   7 | red | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch seq,
   color as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (start_seq num, color CHAR(40), cans num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=start_seq = 1 AND color = 'red' AND cans = 2) */
/* @assert row_count(work.sl_result, equals=1, where=start_seq = 3 AND color = 'blue' AND cans = 1) */
/* @assert row_count(work.sl_result, equals=1, where=start_seq = 4 AND color = 'red' AND cans = 1) */
/* @assert row_count(work.sl_result, equals=1, where=start_seq = 5 AND color = 'gold' AND cans = 2) */
/* @assert row_count(work.sl_result, equals=1, where=start_seq = 7 AND color = 'red' AND cans = 2) */
