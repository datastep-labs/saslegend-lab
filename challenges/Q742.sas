/* Q742   4 kyu   The days customers came back
   Distinct values and duplicates · market weeks

   A seller prints a separate flyer for every weekday she trades. Which markets require the most
   designs, and how many dates reuse one?

   Read the ISO date stamp. Set value to the weekday number, with Sunday equal to 1 and Saturday
   equal to 7.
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
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2024-01-02
2 A 2024-01-03
3 A 2024-01-05
4 A 2024-01-01
5 B 2024-01-04
6 B 2024-01-06
7 B 2024-01-07
8 B 2024-01-13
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
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2024-01-04. Step through the calculation and compare with the expected output.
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
