/* Q1009   4 kyu   The spare sensor
   Macro metadata and VARNUM

   A newer instrument rack has an extra sensor. The engineer needs the spare only on racks that lack
   the primary column, even if a particular reading is blank.

   Complete the read_sensor macro body. Inspect the input table named by data. Use the requested
   field if the column exists, otherwise use backup.
   Generate an assignment to answer for the current row. Keep zero or missing when that is the value
   of an existing field.

   Id 1 uses %read_sensor(field=primary)
   Id 2 uses %read_sensor(field=reserve)
   Id 3 uses %read_sensor(field=primary)

   Output work.sl_result   id (number), answer (number) */

/* Read first   Kaushal Raj Chaudhary and Deanna Naomi Schreiber-Gregory (2015)
   %SYSFUNC Is Your Friend
   PDF page 3   https://saslexicon.org/MWSUG/2015/MWSUG-2015-RF-09.pdf#page=3
   Study the information available from a table descriptor. A column can exist even if no value is
   recorded on the current row.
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
