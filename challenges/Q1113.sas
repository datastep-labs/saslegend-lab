/* Q1113   6 kyu   The schema inventory
   Counting field types across members

   Two regions have sent their first exports. Before loading a single row, the migration team wants
   to compare how much of each file is text or numbers.

   Use PROC SQL to inventory work.sl_north and work.sl_south by their table definitions. Count
   numeric and text fields separately, including columns containing only missing values.
   Return member in lowercase without the library, nums and chars. Include exactly these two data
   sets.

   Output work.sl_result   member (text), nums (number), chars (number) */

/* Read first   Kirk Paul Lafler (2018)
   A Hands-on Introduction to SAS Metadata DICTIONARY Tables and SASHELP Views
   PDF page 9   https://saslexicon.org/MWSUG/2018/MWSUG-2018-HW-9.pdf#page=9
   Find the library condition in the metadata query. Decide why the same field name may be found in
   more than one table.
   How can you restrict a dictionary query when several other WORK tables also exist? */

/* Prepared inputs */
DATA work.sl_north;
  INPUT acct :$4. sales fee;
  DATALINES;
N1 8 .
N2 2 .
;
RUN;

DATA work.sl_south;
  INPUT acct :$4. label :$8. sales fee tax;
  DATALINES;
S1 Bay 5 1 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   member | nums | chars
   sl_north | 2 | 1
   sl_south | 3 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many numeric fields does the north table define?
   Run the program and open WORK.SL_RESULT in Libraries. Each table’s numeric count plus
   its text count must equal its own width in columns.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (member CHAR(16), nums num, chars num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=member = 'sl_north' AND nums = 2 AND chars = 1) */
/* @assert row_count(work.sl_result, equals=1, where=member = 'sl_south' AND nums = 3 AND chars = 2) */
