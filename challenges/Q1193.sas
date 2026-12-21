/* Q1193   5 kyu   Two columns, one table
   Within-table comparison using VAR and WITH

   A production planner just received actual figures beside the plan. She wants to take only the
   disputed lines into the morning meeting.

   Use PROC COMPARE on work.sl_check to compare planned with actual in the same row. The line
   identifiers are unique and sorted. Use VAR and WITH to align the two columns.
   Return line and change as actual minus planned for unequal rows only. Both columns are numeric.

   Output work.sl_result   line (number), change (number) */

/* Read first   Christianna S. Williams (2010)
   PROC COMPARE - Worth Another Look!
   PDF page 20   https://saslexicon.org/NESUG/2010/ff12.pdf#page=20
   Look at how the VAR and WITH lists line up when two columns in the same data set are compared.
   How can you choose two measurements from one data set without making separate tables? */

/* Prepared inputs */
DATA work.sl_check;
  INPUT line planned actual;
  DATALINES;
1 7 9
2 5 5
3 8 3
4 0 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   line | change
   1 | 2
   3 | -5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which line shows a drop of five?
   Run the program and open WORK.SL_RESULT in Libraries. Verify the sign of both
   differences and confirm that the matching zeros are omitted.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (line num, change num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=line = 1 AND change = 2) */
/* @assert row_count(work.sl_result, equals=1, where=line = 3 AND change = -5) */
