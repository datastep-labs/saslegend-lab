/* Q1002   7 kyu   Initials on the crate
   Macro text functions and token boundaries

   The dock’s stamp has space for two port letters and a crate number. A clerk keeps inventing new
   abbreviations when the manifest arrives in lowercase.

   Complete the crate_code macro body. Generate an assignment to answer for the current row.
   Take the first two letters of the supplied port, uppercase them and append the crate number with
   no spaces.

   Id 1 uses %crate_code(port=Oslo)
   Id 2 uses %crate_code(port=lima)
   Id 3 uses %crate_code(port=Kyoto)

   Output work.sl_result   id (number), answer (text) */

/* Read first   Ben Cochran (2013)
   Using SAS Macro Functions to Manipulate Data
   PDF page 3   https://www.wuss.org/proceedings/2013/wuss2013.101.tt.pdf#page=3
   Follow a string as its case and length change. Determine which operations act on the macro
   argument before the DATA step begins.
   Which characters come from the macro argument and which come from the row? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id crate;
  DATALINES;
1 9
2 17
3 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | OS9
   2 | LI17
   3 | KY8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Pause before emitting the statement. What does PORT contain before you transform it?
   This macro writes part of a DATA step. Keep the supplied calls in place and use F4 to
   run the full file.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO crate_code(port=);
  /* Your code here */
%MEND crate_code;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer $48;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %crate_code(port=Oslo)
  END;
  IF id = 2 THEN DO;
    %crate_code(port=lima)
  END;
  IF id = 3 THEN DO;
    %crate_code(port=Kyoto)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = 'OS9') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = 'LI17') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = 'KY8') */
