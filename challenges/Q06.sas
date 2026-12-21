/* Q06   7 kyu   Parcel bands
   IF and ELSE boundaries

   A parcel is sitting exactly on a price boundary. Two clerks have quoted different rates, and the
   customer is still at the counter.

   Assign a band to each parcel. Use Unknown for missing kg and Small below 2 kg.
   Use Medium from 2 through 5 kg, including both endpoints. Use Large above 5 kg.

   Output work.sl_result   id (number), band (text) */

/* Read first   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 2   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=2
   Compare missing numeric and character values. Think about what a recorded zero tells you that an
   empty cell cannot.
   Can an unknown weight be placed in a numeric band? */

/* Prepared inputs */
DATA work.sl_parcels;
  INPUT id kg;
  DATALINES;
1 .
2 1.5
3 2
4 5
5 5.1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | band
   1 | Unknown
   2 | Small
   3 | Medium
   4 | Medium
   5 | Large
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_parcels?
   If you use a DATA step, stop just after reading the first observation. Watch id, kg
   as you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=id band);
  SET work.sl_parcels;
  LENGTH band $8;
  CALL MISSING(band);
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND band = 'Unknown') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'Small') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'Medium') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'Medium') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'Large') */
