/* Q1009   4 kyu   The spare sensor
   Macro metadata and VARNUM

   Read the requested field when it exists in the source dataset. Use backup only when the field is absent. An existing field with a missing value must stay missing. Write the macro body only. Each call must generate a DATA step statement that assigns answer for the indicated row.
   Row 1 uses %read_sensor(field=primary). Row 2 uses %read_sensor(field=reserve). Row 3 uses %read_sensor(field=primary).
   work.sl_result   id, answer
   Choose Test or Attempt in SASLegend. */

/* Read first   Kaushal Raj Chaudhary and Deanna Naomi Schreiber-Gregory (2015)
   %SYSFUNC Is Your Friend
   PDF page 3   https://saslexicon.org/MWSUG/2015/MWSUG-2015-RF-09.pdf#page=3
   How can the macro inspect a column without generating a reference to an absent variable? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id primary backup;
  DATALINES;
1 0 9
2 8 3
3 . 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | 0
   2 | 3
   3 | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   What happens when the sensor is absent?
   Inspect FIELD and the lookup result before deciding what code to emit. Should a
   missing column ever appear in the generated statement?
   Optional pause: add this on its own line after looking up the field, before choosing
   a branch.
   %pry(when=&field. = reserve)
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO read_sensor(data=work.sl_input, field=);
  /* Your code here */
%MEND read_sensor;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer 8;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %read_sensor(field=primary)
  END;
  IF id = 2 THEN DO;
    %read_sensor(field=reserve)
  END;
  IF id = 3 THEN DO;
    %read_sensor(field=primary)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = .) */
