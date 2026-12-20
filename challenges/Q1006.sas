/* Q1006   5 kyu   Keep the ampersand
   Macro quoting with SUPERQ

   Keep the brand exactly as passed, including periods and ampersands. Add a slash and the edition number. Do not define extra macro variables for pieces of the brand. Write the macro body only. Each call must generate a DATA step statement that assigns answer for the indicated row.
   Row 1 uses %brand_tag(brand=%NRSTR(R&D.Co)). Row 2 uses %brand_tag(brand=%NRSTR(A&B.Lab)). Row 3 uses %brand_tag(brand=Studio).
   work.sl_result   id, answer
   Choose Test or Attempt in SASLegend. */

/* Read first   Michelle Buchecker (2017)
   Protecting Your Programs from Unwanted Text Using Macro Quoting Functions
   PDF page 3   https://support.sas.com/resources/papers/proceedings17/1130-2017.pdf#page=3
   When can a symbol inside a label trigger a second lookup? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id edition;
  DATALINES;
1 1
2 2
3 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | R&D.Co/1
   2 | A&B.Lab/2
   3 | Studio/5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Read BRAND in the paused macro. Did the ampersand survive argument resolution?
   This macro writes part of a DATA step. Keep the supplied calls in place and use F4 to
   run the full file.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO brand_tag(brand=);
  /* Your code here */
%MEND brand_tag;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer $48;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %brand_tag(brand=%NRSTR(R&D.Co))
  END;
  IF id = 2 THEN DO;
    %brand_tag(brand=%NRSTR(A&B.Lab))
  END;
  IF id = 3 THEN DO;
    %brand_tag(brand=Studio)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = 'R&D.Co/1') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = 'A&B.Lab/2') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = 'Studio/5') */
