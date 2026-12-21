/* Q552   5 kyu   A few familiar rainfall totals
   Distinct values and duplicates · rain gauges

   The data logger may be rounding readings. A technician wants a count of the different daily
   totals and how often the same numbers recur.

   Set value to the day’s total rainfall across dawn, noon and dusk. Treat each missing reading as
   zero, even when all three are absent.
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
  INPUT id crew :$2. dawn noon dusk;
  DATALINES;
1 A 3 1 4
2 A 0 . 4
3 A 1 . .
4 A . . .
5 B 1 5 .
6 B 2 2 0
7 B 2 . 4
8 B . 8 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | kinds | extras
   A | 4 | 0
   B | 3 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch dawn=1,
   noon=5, dusk=.. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND kinds = 4 AND extras = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND kinds = 3 AND extras = 1) */
