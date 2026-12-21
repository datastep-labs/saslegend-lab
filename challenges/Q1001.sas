/* Q1001   8 kyu   Label the loading bays
   Macro keyword parameters and defaults

   A new driver has parked at the wrong bay again. The sign printer needs a zone on every label,
   even when the dispatcher leaves it out.

   Complete the bay_sign macro body. Generate a statement that assigns answer inside the supplied
   DATA step.
   Join the zone, a hyphen and the row’s bay number. If the call omits zone, use the default in the
   macro header.

   Id 1 uses %bay_sign(zone=EAST)
   Id 2 uses %bay_sign()
   Id 3 uses %bay_sign(zone=NORTH)

   Output work.sl_result   id (number), answer (text) */

/* Read first   John Myers (2011)
   Introduction to SAS Macro Language
   PDF page 5   https://saslexicon.org/SESUG/2011/SS09.Myers.pdf#page=5
   Compare the macro definition with two different calls. Mark which part of the generated text
   comes from the caller.
   Which argument does the second call leave out? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id bay;
  DATALINES;
1 7
2 3
3 12
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | EAST-7
   2 | WEST-3
   3 | NORTH-12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   When does the default zone take effect?
   Compare the first two calls. Check ZONE before the macro writes each statement. Which
   call supplied its own value?
   Optional pause: add this on its own line inside bay_sign before it generates a
   statement.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO bay_sign(zone=WEST);
  /* Your code here */
%MEND bay_sign;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer $48;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %bay_sign(zone=EAST)
  END;
  IF id = 2 THEN DO;
    %bay_sign()
  END;
  IF id = 3 THEN DO;
    %bay_sign(zone=NORTH)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = 'EAST-7') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = 'WEST-3') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = 'NORTH-12') */
