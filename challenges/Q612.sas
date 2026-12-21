/* Q612   5 kyu   Ties in the revised results
   Distinct values and duplicates · score recovery

   The awards clerk needs one ribbon color per distinct official score. Several corrected cards may
   now share a color.

   Set value to the first known score in this order, final, retry, original. A zero is known. Use
   zero only as the last fallback.
   For each crew, count distinct values as kinds. Set extras to the number of observations left
   after keeping one of each value. Include zero as a value.

   Output work.sl_result   crew (text), kinds (number), extras (number) */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 18   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=18
   Compare the number of selected records with the number of different identifiers. Repeated
   identifiers tell you why the two counts diverge.
   How can a count of rows and a count of distinct values disagree? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. final retry original;
  DATALINES;
1 A 4 . 7
2 A 0 4 5
3 A . . .
4 A . 4 8
5 B . . 8
6 B . 6 9
7 B 6 1 .
8 B 8 . .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | kinds | extras
   A | 2 | 2
   B | 2 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch final=.,
   retry=., original=8. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), kinds num, extras num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND kinds = 2 AND extras = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND kinds = 2 AND extras = 2) */
