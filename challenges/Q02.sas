/* Q02   8 kyu   Postcodes in transit
   Character length and conversion

   Write a five-character postcode named zip_text for each numeric code. Keep id and preserve leading zeros.

   Use work.sl_places. Create the following output.
   work.sl_result   id, zip_text
   Choose Test or Attempt in SASLegend. */

/* Read first   Ron Cody (2007)
   An Introduction to SAS Character Functions
   PDF page 1   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/217-2007.pdf#page=1
   When is the length of a new character variable determined? */

/* Prepared inputs */
DATA work.sl_places;
  INPUT id code;
  DATALINES;
1 42
2 10002
3 801
4 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | zip_text
   1 | 00042
   2 | 10002
   3 | 00801
   4 | 00000
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_places?
   If you use a DATA step, stop just after reading the first observation. Watch id, code
   as you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
DATA work.sl_result;
  SET work.sl_places;
  LENGTH zip_text $5;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND zip_text = '00042') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND zip_text = '10002') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND zip_text = '00801') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND zip_text = '00000') */
