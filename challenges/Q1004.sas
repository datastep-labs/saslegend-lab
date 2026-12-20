/* Q1004   6 kyu   Last van out
   Macro branching and integer arithmetic

   Add days to the dispatch day. For rush=1 subtract one from the supplied number of days before adding. A rush delivery may leave the same day. Write the macro body only. Each call must generate a DATA step statement that assigns answer for the indicated row.
   Row 1 uses %arrival(days=3). Row 2 uses %arrival(days=3, rush=1). Row 3 uses %arrival(days=1, rush=1).
   work.sl_result   id, answer
   Choose Test or Attempt in SASLegend. */

/* Read first   H. Ian Whitlock (2010)
   A Serious Look at Macro Quoting
   PDF page 6   https://support.sas.com/resources/papers/proceedings10/029-2010.pdf#page=6
   Which of the two decisions can be made before the data is read? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id dispatch;
  DATALINES;
1 12
2 8
3 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | 15
   2 | 10
   3 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Look at RUSH when the argument is omitted. Now inspect it in the second call.
   This macro writes part of a DATA step. Keep the supplied calls in place and use F4 to
   run the full file.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO arrival(days=, rush=0);
  /* Your code here */
%MEND arrival;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer 8;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %arrival(days=3)
  END;
  IF id = 2 THEN DO;
    %arrival(days=3, rush=1)
  END;
  IF id = 3 THEN DO;
    %arrival(days=1, rush=1)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = 15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = 4) */
