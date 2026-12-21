/* Q130   5 kyu   A fleet that almost fits
   Group minimum and ties · parcel batches

   The depot wants a shipment close to its normal fleet size for a loading exercise. Include equally
   close batches on both sides.

   Set value to the fewest trucks needed to carry boxes, given each truck’s capacity. A partial load
   needs a truck. An empty shipment needs none.
   Within each crew, keep every id closest to 6. Return crew, id and the absolute distance as gap.
   Keep all ties.

   Output work.sl_result   crew (text), id (number), gap (number) */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 12   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=12
   Compare a detail value with a statistic calculated over its group. More than one detail record
   can satisfy the same condition.
   Which comparison requires both an individual observation and a summary of its group? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. boxes capacity;
  DATALINES;
1 A 0 4
2 A 12 2
3 A 1 6
4 A 16 3
5 B 31 4
6 B 20 5
7 B 7 2
8 B 24 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | id | gap
   A | 2 | 0
   A | 4 | 0
   B | 5 | 2
   B | 6 | 2
   B | 7 | 2
   B | 8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch boxes=0,
   capacity=4. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), id num, gap num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 2 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 4 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 5 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 6 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 7 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 8 AND gap = 2) */
