/* Q1079   6 kyu   The high-volume days
   Multiple grouping keys and HAVING

   The supplier offers a pickup on days with enough boxes. A warehouse can qualify through several
   small packing runs on the same day.

   Use PROC SQL to total boxes separately for each warehouse and day in work.sl_pick. Keep warehouse
   days with at least ten boxes.
   Return wh, day and packed. A single warehouse may qualify on more than one day.

   Output work.sl_result   wh (text), day (number), packed (number) */

/* Read first   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 7   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=7
   See how each combination of grouping variables defines a new summary. Try removing one key and
   predicting which rows merge.
   At what level should the threshold be tested? */

/* Prepared inputs */
DATA work.sl_pick;
  INPUT wh :$1. day boxes;
  DATALINES;
A 1 4
B 1 8
A 1 6
A 2 11
B 2 7
B 2 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   wh | day | packed
   A | 1 | 10
   A | 2 | 11
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Does warehouse A qualify on day 1?
   Run the program and open WORK.SL_RESULT in Libraries. Check a group built from two
   small rows and a group containing one large row.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (wh CHAR(1), day num, packed num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=wh = 'A' AND day = 1 AND packed = 10) */
/* @assert row_count(work.sl_result, equals=1, where=wh = 'A' AND day = 2 AND packed = 11) */
