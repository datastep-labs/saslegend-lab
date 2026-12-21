/* Q1188   5 kyu   A catalog of two tables
   Combining metadata from separate PROC CONTENTS calls

   Two regional offices are moving to one database. The administrator wants an inventory of both
   submissions before setting up the import.

   Inspect work.sl_east and work.sl_west using PROC CONTENTS. Produce one inventory row per table
   with member (lowercase table name without work.), fields, text_fields and records (number of
   observations).
   Count columns from the metadata rows. Use the stored observation count for records. A member can
   have more fields than observations.

   Output work.sl_result   member (text), fields (number), text_fields (number), records (number) */

/* Read first   Louise Hadden (2015)
   Better Metadata Through SAS II: %SYSFUNC, PROC DATASETS, and Dictionary Tables
   PDF page 2   https://saslexicon.org/SUGI_SGF/2015/3458-2015.pdf#page=2
   Check which attributes Hadden keeps in a saved metadata table. Identify the fields that describe
   each variable and the observation count for its table.
   Which descriptors repeat the same table-level fact for every field? */

/* Prepared inputs */
DATA work.sl_east;
  INPUT city :$8. district :$2. route;
  DATALINES;
Dover A 7
Bath B 9
;
RUN;

DATA work.sl_west;
  INPUT town :$7. stops trips cost;
  DATALINES;
Wells 8 3 19
York 7 2 15
Leeds 9 4 25
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   member | fields | text_fields | records
   sl_east | 3 | 2 | 2
   sl_west | 4 | 1 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many records are stored in the west table?
   Run the program and open WORK.SL_RESULT in Libraries. Check that each input table
   appears once and numeric fields contribute to only one field count.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (member CHAR(32), fields num, text_fields num, records num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=member = 'sl_east' AND fields = 3 AND text_fields = 2 AND records = 2) */
/* @assert row_count(work.sl_result, equals=1, where=member = 'sl_west' AND fields = 4 AND text_fields = 1 AND records = 3) */
