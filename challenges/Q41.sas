/* Q41   8 kyu   Badges from a noisy scanner
   COMPRESS modifiers

   A scratched badge scanner mixes letters and punctuation into the numbers. The gatekeeper
   remembers that some genuine passes start with two zeros.

   Extract every digit from raw in its original order. Store the result as character text in token,
   keeping leading zeros. Use a blank when no digit is present.

   Output work.sl_result   id (number), token (text) */

/* Read first   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 6   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=6
   Follow the two stages in the weight example. First extract the digits, then decide whether the
   result should become a number.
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
DATA work.sl_result(KEEP=id token);
  SET work.sl_badges;
  LENGTH token $16;
  CALL MISSING(token);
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
