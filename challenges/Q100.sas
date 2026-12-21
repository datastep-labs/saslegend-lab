/* Q100   5 kyu   A tower for the rehearsal
   Group minimum and ties · radio towers

   The emergency broadcast rehearsal needs a site close to normal coverage. Each district should
   nominate every equally suitable tower.

   Set value to the number of receivers reporting a measurement. A numeric zero counts as a report
   and a dot means no report.
   Within each crew, keep every id closest to 1. Return crew, id and the absolute distance as gap.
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
  INPUT id crew :$2. north east south west;
  DATALINES;
1 A . 1 0 1
2 A 0 . 2 .
3 A . . . .
4 A 1 3 . .
5 B 1 . 2 3
6 B 1 . . .
7 B 2 3 4 5
8 B 1 1 1 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | id | gap
   A | 2 | 1
   A | 3 | 1
   A | 4 | 1
   B | 6 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch north=.,
   east=1, south=0. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 2 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 3 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 4 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 6 AND gap = 0) */
