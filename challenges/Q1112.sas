/* Q1112   7 kyu   The label budget
   Declared lengths and metadata filters

   The badges looked fine during rehearsal because the test names were short. A designer wants to
   see which fields might need extra space on opening night.

   Use PROC SQL to inspect the text fields in work.sl_badge. List only those whose declared storage
   length is at least 8 bytes.
   Return field in lowercase and bytes. Use declared capacity even when all observed strings are
   short.

   Output work.sl_result   field (text), bytes (number) */

/* Read first   Kirk Paul Lafler (2018)
   A Hands-on Introduction to SAS Metadata DICTIONARY Tables and SASHELP Views
   PDF page 11   https://saslexicon.org/MWSUG/2018/MWSUG-2018-HW-9.pdf#page=11
   Trace one variable through the library, table, column, type and length fields of
   DICTIONARY.COLUMNS.
   Which stored attribute could reveal a future space problem even if today’s values all fit? */

/* Prepared inputs */
DATA work.sl_badge;
  INPUT id key :$5. alias :$12. city :$8.;
  DATALINES;
1 Q2 Mo Bern
2 V8 Lee Riga
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   field | bytes
   alias | 12
   city | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Should city be in the report?
   Run the program and open WORK.SL_RESULT in Libraries. Ignore the size of numeric
   fields even if a number is stored in eight bytes.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (field CHAR(16), bytes num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'alias' AND bytes = 12) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'city' AND bytes = 8) */
