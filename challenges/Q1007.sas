/* Q1007   4 kyu   A code called OR
   Macro lists and quoted tokens

   The railway gave a station the perfectly ordinary code OR. A new routing program keeps trying to
   read the name as a logical choice.

   Complete the station macro body. Select the one-based slot from the supplied comma-separated
   codes. Treat OR as a literal station code.
   Generate an assignment to answer that negates load only for OR. For every other station leave
   load unchanged.

   Id 1 uses %station(codes=%STR(AZ,OR,NY), slot=2)
   Id 2 uses %station(codes=%STR(OR,TX), slot=2)
   Id 3 uses %station(codes=%STR(OR,NY), slot=1)

   Output work.sl_result   id (number), answer (number) */

/* Read first   Arthur Li (2018)
   How Best to Use Macro Quoting Functions?
   PDF page 9   https://www.wuss.org/proceedings/2018/wuss2018.048.bb.pdf#page=9
   Follow the protected text until the point where it is interpreted again. A station name can have
   the same spelling as an operator.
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
