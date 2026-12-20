/* Q1005   5 kyu   Two stops one ticket
   Macro quoting and comma-delimited parameters

   The route argument contains two comma-separated stop codes. Select the requested stop by its one-based slot and append a hyphen and the ticket number. Write the macro body only. Each call must generate a DATA step statement that assigns answer for the indicated row.
   Row 1 uses %stop_tag(route=%STR(BOS,SEA), slot=2). Row 2 uses %stop_tag(route=%STR(LAX,DEN), slot=1). Row 3 uses %stop_tag(route=%STR(ORD,MIA), slot=2).
   work.sl_result   id, answer
   Choose Test or Attempt in SASLegend. */

/* Read first   Mary F. O. Rosenbloom and Arthur L. Carpenter (2011)
   Macro Quoting to the Rescue: Passing Special Characters
   PDF page 4   https://saslexicon.org/WUSS/2011/2011-00173-coders-Papers_Rosenbloom_M_74973.pdf#page=4
   Why does each route need to reach the macro as one argument? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id ticket;
  DATALINES;
1 8
2 7
3 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | SEA-8
   2 | LAX-7
   3 | MIA-9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Inspect ROUTE before splitting it. Are both stops still in one parameter?
   This macro writes part of a DATA step. Keep the supplied calls in place and use F4 to
   run the full file.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO stop_tag(route=, slot=);
  /* Your code here */
%MEND stop_tag;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer $48;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %stop_tag(route=%STR(BOS,SEA), slot=2)
  END;
  IF id = 2 THEN DO;
    %stop_tag(route=%STR(LAX,DEN), slot=1)
  END;
  IF id = 3 THEN DO;
    %stop_tag(route=%STR(ORD,MIA), slot=2)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = 'SEA-8') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = 'LAX-7') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = 'MIA-9') */
