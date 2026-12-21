/* Q1036   8 kyu   Two readings per buoy
   BY groups and PREFIX=

   A harbor pilot has room for one line per buoy on her pocket chart. She wants to see how the water
   changed between the two passes.

   Use PROC TRANSPOSE to give each buoy in work.sl_tide one row. Each buoy has two readings in
   collection order.
   Return buoy, tide1 and tide2. The first reading belongs in tide1, even if it is higher.

   Output work.sl_result   buoy (text), tide1 (number), tide2 (number) */

/* Read first   Douglas Zirbel (2017)
   The PROC TRANSPOSE Cookbook
   PDF page 3   https://saslexicon.org/MWSUG/2017/MWSUG-2017-TT07.pdf#page=3
   Follow a single BY group across the page. Observe how the input order determines which value
   occupies the first output column.
   What determines the first value when no column ID is supplied? */

/* Prepared inputs */
DATA work.sl_tide;
  INPUT buoy :$1. cm;
  DATALINES;
A 8
A 3
B 1
B 6
C 5
C 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   buoy | tide1 | tide2
   A | 8 | 3
   B | 1 | 6
   C | 5 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which value belongs in tide1 for A?
   Run the program and open WORK.SL_RESULT in Libraries. The two identical readings at C
   still occupy two separate positions.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (buoy CHAR(1), tide1 num, tide2 num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=buoy = 'A' AND tide1 = 8 AND tide2 = 3) */
/* @assert row_count(work.sl_result, equals=1, where=buoy = 'B' AND tide1 = 1 AND tide2 = 6) */
/* @assert row_count(work.sl_result, equals=1, where=buoy = 'C' AND tide1 = 5 AND tide2 = 5) */
