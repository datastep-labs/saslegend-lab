/* Q1004   6 kyu   Last van out
   Macro branching and integer arithmetic

   The afternoon van is about to leave. A last-minute rush booking has the dispatcher wondering if
   the parcel can arrive today.

   Complete the arrival macro body. Generate an assignment to answer by adding days to the row’s
   dispatch day.
   When rush is 1, reduce the added days by one. Use the default when rush is omitted. Same-day
   arrival is allowed.

   Id 1 uses %arrival(days=3)
   Id 2 uses %arrival(days=3, rush=1)
   Id 3 uses %arrival(days=1, rush=1)

   Output work.sl_result   id (number), answer (number) */

/* Read first   H. Ian Whitlock (2010)
   A Serious Look at Macro Quoting
   PDF page 6   https://support.sas.com/resources/papers/proceedings10/029-2010.pdf#page=6
   Decide which expressions the macro processor can evaluate immediately. Leave observation-specific
   calculations for the generated DATA step.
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
