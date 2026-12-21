/* Q1015   3 kyu   Select the instrument bank
   Generating column lists from DICTIONARY.COLUMNS

   A new bank of instruments came with extra text labels that start like sensor names. The collector
   needs the measurements without the labels.

   Use the input metadata to find numeric columns whose names begin with prefix, ignoring case. Skip
   text fields with similar names.
   In one reusable bank macro, sum the selected readings per id as answer. Return zero when none are
   known or no numeric columns match. Use each call’s output name.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Kirk Paul Lafler (2018)
   Introduction to Data-driven Programming Using SAS
   PDF page 11   https://saslexicon.org/WUSS/2018/6_Final_Paper_PDF.pdf#page=11
   Look at how a metadata query drives the next piece of code. Compare the names of candidate
   columns with their actual data types.
   How can the descriptor distinguish a sensor from a character note with the same prefix? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id air1 air2 airnote :$8. sea1 sea2;
  DATALINES;
1 4 3 high 0 6
2 . . low 8 2
3 . 5 mid 9 .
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
   1 | 7
   2 | 0
   3 | 5
   work.sl_second
   id | answer
   1 | 6
   2 | 10
   3 | 9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Inspect the field list for each PREFIX. Is a column from the previous call still
   there?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO bank(prefix=, out=);
  /* Your code here */
%MEND bank;

/* Test runner */
%bank(prefix=AIR, out=work.sl_first)
%bank(prefix=sea, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 7) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 5) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 6) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 10) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 9) */
