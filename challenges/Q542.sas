/* Q542   5 kyu   Reusable packing plans
   Distinct values and duplicates · freight desk

   A packaging clerk keeps a diagram for each shipment size. How many diagrams are needed, and how
   often can one be reused?

   For each shipment, calculate value as the number of intact parcels. Subtract damaged parcels from
   the total parcels.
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
  INPUT id crew :$2. parcels damaged;
  DATALINES;
1 A 8 0
2 A 8 4
3 A 8 2
4 A 7 1
5 B 10 2
6 B 5 1
7 B 3 2
8 B 3 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | kinds | extras
   A | 3 | 1
   B | 4 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch parcels=10,
   damaged=2. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND kinds = 4 AND extras = 0) */
