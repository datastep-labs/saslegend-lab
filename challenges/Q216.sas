/* Q216   6 kyu   Empty slots at the depot
   Row calculation · abandoned bins

   A night crew emptied half the bins on a rack. Its comma-separated inventory still has to tell the
   contractor how many spaces to repaint.

   Set value to the number of comma-separated positions in bins. Empty positions count, including
   those at the edges. No field is quoted.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Andrew T. Kuligowski (2015)
   Using INFILE and INPUT Statements to Introduce External Data into SAS
   PDF page 11   https://saslexicon.org/PharmaSUG/2015/PharmaSUG-2015-HT07.pdf#page=11
   Count the fields before reading their values. Commas inside quoted text and adjacent delimiters
   have different jobs.
   Compare an empty field with a missing delimiter. Which one still occupies a position? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. bins :$32.;
  DATALINES;
1 A ,,Z
2 A A,,B
3 A Q
4 A ,,,
5 B ,P
6 B D,
7 B X
8 B ,B,C,
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 3
   2 | 3
   3 | 1
   4 | 4
   5 | 2
   6 | 2
   7 | 1
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch bins=,,Z.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 4) */
