/* Q1111   7 kyu   The column manifest
   DICTIONARY.COLUMNS and VARNUM

   A postcard printer has lost the import template. The operator needs to reconstruct the order of
   the fields from the file already on hand.

   Use PROC SQL metadata to list the columns of work.sl_postcard. Do not list the columns of any
   other table.
   Return field in lowercase and pos, the stored column position starting at 1. Include only text
   fields.

   Output work.sl_result   field (text), pos (number) */

/* Read first   Kirk Paul Lafler (2018)
   A Hands-on Introduction to SAS Metadata DICTIONARY Tables and SASHELP Views
   PDF page 12   https://saslexicon.org/MWSUG/2018/MWSUG-2018-HW-9.pdf#page=12
   Study the filter that restricts the result to one member. Identify which column attributes you
   can inspect without reading any observations.
   Which tells you more about column position, the spelling of a name or the table descriptor? */

/* Prepared inputs */
DATA work.sl_postcard;
  INPUT batch zip :$5. city :$10. pieces;
  DATALINES;
8 00124 Rome 4
9 30010 Como 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   field | pos
   zip | 2
   city | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which position does zip occupy in the table?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the column called
   zip keeps its position even though its values look numeric.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (field CHAR(16), pos num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'zip' AND pos = 2) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'city' AND pos = 3) */
