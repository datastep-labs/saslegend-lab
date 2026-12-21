/* Q747   5 kyu   A crate label for every season
   Distinct values and duplicates · harvest seasons

   A depot buys one label design per harvest quarter it sees. How many designs have to be printed
   and how many batches use one again?

   For each ISO harvest date, set value to its calendar quarter. January through March is quarter 1
   and October through December is quarter 4.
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
  INPUT id crew :$2. harvest :$32.;
  DATALINES;
1 A 2025-10-01
2 A 2024-06-30
3 A 2024-03-31
4 A 2023-12-31
5 B 2024-04-01
6 B 2024-09-30
7 B 2024-07-01
8 B 2024-01-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | kinds | extras
   A | 3 | 1
   B | 3 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   harvest=2024-04-01. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND kinds = 3 AND extras = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND kinds = 3 AND extras = 1) */
