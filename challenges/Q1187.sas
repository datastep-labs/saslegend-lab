/* Q1187   7 kyu   Looks like a number
   Character metadata and declared lengths

   A route number with a leading zero has lost its identity on a ticket. The export team wants to
   find every field stored as text before trying again.

   Use PROC CONTENTS on work.sl_routes to list only character fields. Some contain only digits.
   Choose by SAS type and ignore the appearance of the values.
   Return field in lowercase and bytes as the declared length of that text column.

   Output work.sl_result   field (text), bytes (number) */

/* Read first   Louise S. Hadden (2014)
   Build your Metadata with PROC CONTENTS and ODS OUTPUT
   PDF page 3   https://saslexicon.org/SESUG/2014/29_file_final.pdf#page=3
   Hadden inspects a metadata table in variable order and points out why checking the type matters
   even when the displayed values look numeric.
   Why can a column of digits require a character definition? */

/* Prepared inputs */
DATA work.sl_routes;
  INPUT code :$5. bus stop :$4. city :$9.;
  DATALINES;
00123 8 0071 Rome
00240 15 0100 Lima
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   field | bytes
   code | 5
   stop | 4
   city | 9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which field should be excluded from this character inventory?
   Run the program and open WORK.SL_RESULT in Libraries. Check city’s declared width
   against the visible length of its longest example.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (field CHAR(32), bytes num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'code' AND bytes = 5) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'stop' AND bytes = 4) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'city' AND bytes = 9) */
