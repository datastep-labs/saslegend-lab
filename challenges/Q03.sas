/* Q03   7 kyu   One order per line
   Character functions

   The warehouse scanner reads one line per order. An assistant has been copying two fields by hand,
   and yesterday the missing zeros sent an art kit to the wrong aisle.

   Build one tag per id. Use the department in uppercase, a hyphen and the part of item after the
   slash. Preserve any leading zeros.

   Output work.sl_result   id (number), tag (text) */

/* Read first   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 11   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=11
   Notice how separators, blanks and repeated characters affect the result. Draw the exact string
   you expect before choosing a function.
   What happens to trailing blanks at a separator? */

/* Prepared inputs */
DATA work.sl_labels;
  INPUT id dept :$10. item :$15.;
  DATALINES;
1 art sku/101
2 Food old/002
3 toys new/123
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | tag
   1 | ART-101
   2 | FOOD-002
   3 | TOYS-123
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_labels?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   dept, item as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=id tag);
  SET work.sl_labels;
  LENGTH tag $24;
  CALL MISSING(tag);
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND tag = 'ART-101') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND tag = 'FOOD-002') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND tag = 'TOYS-123') */
