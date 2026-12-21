/* Q1008   4 kyu   Month end on demand
   Macro dates with SYSFUNC and INTNX

   The billing clerk schedules closing notices months in advance. Copying the day number from one
   month to the next has already produced a date that doesn’t exist.

   Complete the close_label macro body. Move the supplied DATE9 anchor by shift calendar months,
   then find the last day of the destination month.
   Generate an assignment to answer containing uppercase DATE9 text, a slash and the row’s batch
   number.

   Id 1 uses %close_label(anchor=15JAN2024, shift=1)
   Id 2 uses %close_label(anchor=01MAR2023, shift=-1)
   Id 3 uses %close_label(anchor=21DEC2024, shift=1)

   Output work.sl_result   id (number), answer (text) */

/* Read first   Bill Parman (2013)
   Report Dates: %Sysfunc vs. Data _Null_
   PDF page 3   https://saslexicon.org/SESUG/2013/CC-05.pdf#page=3
   Compare a formatted calendar label with the numeric date used for arithmetic. Decide in which
   order to convert, shift and format.
   What happens when the same month offset crosses a leap day? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id batch;
  DATALINES;
1 1
2 2
3 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | 29FEB2024/1
   2 | 28FEB2023/2
   3 | 31JAN2025/3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Watch ANCHOR and SHIFT while you cross February. When does the month length change?
   This macro writes part of a DATA step. Keep the supplied calls in place and use F4 to
   run the full file.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO close_label(anchor=, shift=);
  /* Your code here */
%MEND close_label;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer $48;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %close_label(anchor=15JAN2024, shift=1)
  END;
  IF id = 2 THEN DO;
    %close_label(anchor=01MAR2023, shift=-1)
  END;
  IF id = 3 THEN DO;
    %close_label(anchor=21DEC2024, shift=1)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = '29FEB2024/1') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = '28FEB2023/2') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = '31JAN2025/3') */
