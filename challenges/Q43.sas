/* Q43   6 kyu   The strict gate
   PRXMATCH

   Keep codes made of exactly two uppercase letters, a hyphen and four digits. Ignore storage padding.

   Use work.sl_codes. Create the following output.
   work.sl_result   id, token
   Choose Test or Attempt in SASLegend. */

/* Read first   Ron Cody (2006)
   An Introduction to Perl Regular Expressions in SAS 9
   PDF page 8   https://support.sas.com/resources/papers/proceedings/proceedings/sugi31/110-31.pdf#page=8
   When is a match inside a longer token insufficient? */

/* Prepared inputs */
DATA work.sl_codes;
  INPUT id token :$16.;
  DATALINES;
1 AB-1200
2 AB-1200X
3 XAB-1200
4 ab-1200
5 ZZ-0000
6 AA-890
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | token
   1 | AB-1200
   5 | ZZ-0000
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_codes?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   token as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result;
  SET work.sl_codes;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND token = 'AB-1200') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND token = 'ZZ-0000') */
