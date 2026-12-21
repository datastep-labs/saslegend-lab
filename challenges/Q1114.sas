/* Q1114   5 kyu   The table footprint
   DICTIONARY.TABLES and descriptor lengths

   A field worker has room for only a small download. The technician needs a quick size estimate
   before choosing which table to send first.

   Use PROC SQL metadata for work.sl_cards and work.sl_tags. Estimate uncompressed payload as
   observation count times the sum of all declared field lengths. Count both numeric and text bytes.
   Return member in lowercase, records and payload. Ignore file headers and row padding. Use the
   actual numeric storage lengths.

   Output work.sl_result   member (text), records (number), payload (number) */

/* Read first   Kirk Paul Lafler (2018)
   A Hands-on Introduction to SAS Metadata DICTIONARY Tables and SASHELP Views
   PDF page 10   https://saslexicon.org/MWSUG/2018/MWSUG-2018-HW-9.pdf#page=10
   Look at NOBS for each member in the selected library. Distinguish a count stored in the table
   descriptor from a count of nonmissing values.
   Which dictionary provides one row per table and which provides one per column? */

/* Prepared inputs */
DATA work.sl_cards;
  INPUT code :$4. amount;
  DATALINES;
A1 8
B9 2
K2 9
;
RUN;

DATA work.sl_tags;
  INPUT kind :$3. mark :$7.;
  DATALINES;
Jet F
Sky G
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   member | records | payload
   sl_cards | 3 | 36
   sl_tags | 2 | 20
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If a numeric field takes eight bytes, what is the estimated size of a single cards
   row?
   Run the program and open WORK.SL_RESULT in Libraries. A table with two fields should
   supply a single observation count, without doubling it in the join.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (member CHAR(12), records num, payload num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=member = 'sl_cards' AND records = 3 AND payload = 36) */
/* @assert row_count(work.sl_result, equals=1, where=member = 'sl_tags' AND records = 2 AND payload = 20) */
