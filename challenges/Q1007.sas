/* Q1007   4 kyu   A code called OR
   Macro lists and quoted tokens

   Select the requested token in a comma-separated list. OR is a literal station code. For OR return the negative of the load. For all other codes keep the load unchanged. Write the macro body only. Each call must generate a DATA step statement that assigns answer for the indicated row.
   Row 1 uses %station(codes=%STR(AZ,OR,NY), slot=2). Row 2 uses %station(codes=%STR(OR,TX), slot=2). Row 3 uses %station(codes=%STR(OR,NY), slot=1).
   work.sl_result   id, answer
   Choose Test or Attempt in SASLegend. */

/* Read first   Arthur Li (2018)
   How Best to Use Macro Quoting Functions?
   PDF page 9   https://www.wuss.org/proceedings/2018/wuss2018.048.bb.pdf#page=9
   When might a two-letter code be interpreted as a logical operator? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id load;
  DATALINES;
1 6
2 4
3 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | -6
   2 | 4
   3 | -8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Inspect CODES and SLOT together. Is OR still part of the list?
   This macro writes part of a DATA step. Keep the supplied calls in place and use F4 to
   run the full file.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO station(codes=, slot=);
  /* Your code here */
%MEND station;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer 8;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %station(codes=%STR(AZ,OR,NY), slot=2)
  END;
  IF id = 2 THEN DO;
    %station(codes=%STR(OR,TX), slot=2)
  END;
  IF id = 3 THEN DO;
    %station(codes=%STR(OR,NY), slot=1)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = -6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = -8) */
