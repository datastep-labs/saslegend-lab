/* Q1185   4 kyu   Outside the fences
   Turning quartiles into a rule for detail rows

   A ferry captain suspects a few turnarounds are exceptional. The operations team wants the unusual
   trips flagged for a look at the logbook.

   Use PROC UNIVARIATE with PCTLDEF=5 on work.sl_turns to find Q1 and Q3 of the known durations.
   Define the interquartile range as Q3 minus Q1. Set the lower fence to Q1 minus 1.5 times that
   range and the upper fence to Q3 plus 1.5 times that range.
   Return only known durations strictly outside the fences. Keep turn, duration and side, with Low
   or High. Values exactly on a fence stay inside.
   There are eight known durations. For definition 5, average the second and third sorted values for
   Q1 and the sixth and seventh for Q3.

   Output work.sl_result   turn (number), duration (number), side (text) */

/* Read first   Joseph J. Guido (2009)
   Guido's Guide to PROC UNIVARIATE - A Tutorial for SAS Users
   PDF page 3   https://saslexicon.org/NESUG/2009/SA07.pdf#page=3
   Read the median and quartiles in the example output. Compare the distance between quartiles with
   the range of the whole sample.
   Why does a missing measurement need its own check before the lower comparison? */

/* Prepared inputs */
DATA work.sl_turns;
  INPUT turn duration;
  DATALINES;
1 0
2 12
3 .
4 14
5 11
6 18
7 50
8 16
9 15
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   turn | duration | side
   1 | 0 | Low
   7 | 50 | High
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What should happen to the missing duration on turn 3?
   Run the program and open WORK.SL_RESULT in Libraries. Check both ends of the
   distribution and confirm the missing duration is absent.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (turn num, duration num, side CHAR(4));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=turn = 1 AND duration = 0 AND side = 'Low') */
/* @assert row_count(work.sl_result, equals=1, where=turn = 7 AND duration = 50 AND side = 'High') */
