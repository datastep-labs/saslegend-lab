/* Q1023   4 kyu   Count from the right
   %SYSFUNC with ATTRN and VARNAME

   The supplier keeps adding columns on the left of the export. The analyst can still find the
   requested number by counting back from the right.

   Complete from_right by inspecting the table descriptor. Count physical columns from the right,
   with back equal to 1 selecting the last column.
   For every id, copy the selected numeric column into answer. Resolve the name at run time for each
   call and write to its requested output.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Derek Morgan (2003)
   %Fun &With %SYSFUNC
   PDF page 2   https://support.sas.com/resources/papers/proceedings/proceedings/sugi28/107-28.pdf#page=2
   Treat the fields as an ordered list. Relate a position counted from the right to its position in
   the physical table.
   If another reading is added at the end, which position should the macro look up? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id ridge coast valley peak;
  DATALINES;
1 1 4 8 3
2 5 0 7 9
3 2 6 1 0
;
RUN;

DATA work.sl_first work.sl_second;
  LENGTH id answer 8;
  CALL MISSING(id, answer);
  STOP;
RUN;

/* Expected output
   work.sl_first
   id | answer
   1 | 3
   2 | 9
   3 | 0
   work.sl_second
   id | answer
   1 | 4
   2 | 0
   3 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Are you counting from the right column?
   Debug the call with back=3. Pause after resolving the column name and before using
   it. Compare the width, position and chosen name with the input header. Count from the
   right by hand.
*/
/* Your program */
%MACRO from_right(back=, out=);
  /* Your code here */
%MEND from_right;

/* Test runner */
%from_right(back=1, out=work.sl_first)
%from_right(back=3, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 9) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 4) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 6) */
