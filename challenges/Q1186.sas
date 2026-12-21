/* Q1186   8 kyu   The original column order
   VARNUM in a PROC CONTENTS output table

   A volunteer has alphabetized the headings in the roster instructions. The printer needs the text
   fields in the order they were originally supplied.

   Use PROC CONTENTS with OUT= on work.sl_roster to recover how the columns are stored. For each
   text field only, return its lowercase name in field and its original position in slot.
   Positions start at 1. Use the descriptor’s column position even if the rows in the procedure
   output appear alphabetically.

   Output work.sl_result   field (text), slot (number) */

/* Read first   Louise S. Hadden (2014)
   Build your Metadata with PROC CONTENTS and ODS OUTPUT
   PDF page 4   https://saslexicon.org/SESUG/2014/29_file_final.pdf#page=4
   Look at how the variable name and its position are collected for later use. Separate a field’s
   storage order from alphabetical display order.
   What distinguishes a field’s position in the table from its position in a printed list? */

/* Prepared inputs */
DATA work.sl_roster;
  INPUT zone :$2. account active badge :$4.;
  DATALINES;
NE 7 1 G11
SE 9 0 K28
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   field | slot
   zone | 1
   badge | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which field has storage position 1?
   Run the program and open WORK.SL_RESULT in Libraries. Check that badge keeps its
   original position even when numeric fields are removed.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (field CHAR(32), slot num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'zone' AND slot = 1) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'badge' AND slot = 4) */
