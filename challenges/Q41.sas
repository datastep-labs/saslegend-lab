/* Q41   8 kyu   Badges from a noisy scanner
   COMPRESS modifiers

   Extract all digits from each badge into a character variable token. Keep leading zeros. Return a blank for no digits.

   Use work.sl_badges. Create the following output.
   work.sl_result   id, token
   Choose Test or Attempt in SASLegend. */

/* Read first   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 6   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=6
   What information can disappear when a string of digits becomes a number? */

/* Prepared inputs */
DATA work.sl_badges;
  INPUT id raw :$16.;
  DATALINES;
1 AB-004-7
2 5/X8
3 VOID
4 X0Z
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | token
   1 | 0047
   2 | 58
   3 | (blank)
   4 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_badges?
   If you use a DATA step, stop just after reading the first observation. Watch id, raw
   as you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
DATA work.sl_result;
  SET work.sl_badges;
  LENGTH token $16;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND token = '0047') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND token = '58') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND MISSING(token)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND token = '0') */
