/* Q02   8 kyu   Postcodes in transit
   Character length and conversion

   A parcel for the old lighthouse has come back twice. Each time the label printer quietly drops
   the zeros at the front of the postcode.

   Turn each numeric code into a five-character postcode named zip_text. Pad on the left with zeros
   and keep the original id.

   Output work.sl_result   id (number), zip_text (text) */

/* Related reading   Ron Cody (2007)
   An Introduction to SAS Character Functions
   PDF page 6   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/217-2007.pdf#page=6
   Watch the conversion from a numeric value into a fixed-width string. This challenge needs the
   padding to become part of the saved text.
   Which part of a number’s appearance will survive once you store it as text? */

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
DATA work.sl_result(KEEP=id zip_text);
  SET work.sl_places;
  LENGTH zip_text $5;
  CALL MISSING(zip_text);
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
