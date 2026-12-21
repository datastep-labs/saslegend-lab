/* Q1234   3 kyu   Return the delivery bike
   A shortest round trip with one-way travel times

   A borrowed cargo bike must be back at the dock before its owner leaves. A steep hill and several
   one-way streets make the ride home different from the ride out.

   Start at dock 0, visit stops 1, 2 and 3 exactly once each, then return to 0. Work.sl_map gives
   directed minutes from each origin to the four possible destinations in columns to0 through to3.
   Minimize all four legs together. Break ties with the smaller first stop, then smaller second
   stop. Return stop1, stop2, stop3 and minutes.

   Output work.sl_result   stop1 (number), stop2 (number), stop3 (number), minutes (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 13.6. The case and data are original to SASLegend. */

/* Read first   Robert C. Pratt (2015)
   Using the OPTMODEL Procedure in SAS/OR to Solve Complex Problems
   PDF page 3   https://support.sas.com/resources/papers/proceedings15/SAS1502-2015.pdf#page=3
   Pratt converts a map into a graph. Identify what the nodes and links represent.
   Why can reversing the same tour change the time on the clock? */

/* Prepared inputs */
DATA work.sl_map;
  INPUT origin to0 to1 to2 to3;
  DATALINES;
0 0 4 9 6
1 3 0 2 7
2 6 4 0 3
3 2 5 4 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   stop1 | stop2 | stop3 | minutes
   1 | 2 | 3 | 11
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many minutes does the final leg from stop 3 back to the dock take?
   Run the program and open WORK.SL_RESULT in Libraries. There are only six possible
   orders. Add a return leg to each before choosing a winner.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (stop1 num, stop2 num, stop3 num, minutes num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=stop1 = 1 AND stop2 = 2 AND stop3 = 3 AND minutes = 11) */
