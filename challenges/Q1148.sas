/* Q1148   6 kyu   Total first, detail second
   One-time scan before reading detail

   The pledge drive has ended. Donors want to see their gifts in the context of the whole campaign,
   even if they called during the opening minute.

   For work.sl_pledges use two SET statements in one DATA step. Read the entire table once to
   compute a grand total, then read the same table as detail.
   Return pledge, grand and other, where other is the amount pledged by all other rows combined. All
   amounts are known and may repeat.

   Output work.sl_result   pledge (number), grand (number), other (number) */

/* Read first   Ben Cochran (2017)
   Tackling Unique Problems by Using TWO SET Statements in ONE DATA Step
   PDF page 2   https://saslexicon.org/MWSUG/2017/MWSUG-2017-BB114.pdf#page=2
   Track the point at which the yearly total is complete and the moment when monthly detail can use
   it.
   Which quantity has to survive after the first full scan? */

/* Prepared inputs */
DATA work.sl_pledges;
  INPUT pledge amount;
  DATALINES;
1 6
2 9
3 6
4 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   pledge | grand | other
   1 | 21 | 15
   2 | 21 | 12
   3 | 21 | 15
   4 | 21 | 21
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How much did the other rows pledge beside pledge 1?
   Pause after a read. Check that all detail rows see a single fixed grand total,
   including the first one.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (pledge num, grand num, other num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=pledge = 1 AND grand = 21 AND other = 15) */
/* @assert row_count(work.sl_result, equals=1, where=pledge = 2 AND grand = 21 AND other = 12) */
/* @assert row_count(work.sl_result, equals=1, where=pledge = 3 AND grand = 21 AND other = 15) */
/* @assert row_count(work.sl_result, equals=1, where=pledge = 4 AND grand = 21 AND other = 21) */
