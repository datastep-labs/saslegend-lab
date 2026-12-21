/* Q231   7 kyu   The meter under the stairs
   Row calculation · mixed counters

   The theatre has bought secondhand turnstiles. The digits on their paper slips give the crowd
   count, but stray letters from the old venue are still printing.

   Extract every digit from label in its original order, then read the result as one integer named
   value. Every label contains a digit.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 6   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=6
   Follow the two stages in the weight example. First extract the digits, then decide whether the
   result should become a number.
   What information do you retain if you extract the digits before numeric conversion? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. label :$32.;
  DATALINES;
1 A G4J
2 A A0-6
3 A Z-08
4 A R06
5 B 0b08
6 B 04-K
7 B ZZ0
8 B 1A
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 6
   3 | 8
   4 | 6
   5 | 8
   6 | 4
   7 | 0
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch label=G4J.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 1) */
