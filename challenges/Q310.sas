/* Q310   4 kyu   A demonstration for the school
   Group minimum and ties · signal quorum

   A teacher wants a real burst heard by about the right number of receivers. Give her all the
   equally close examples from each team.

   Set value to the number of readings among r1, r2 and r3 that meet or exceed the row’s positive
   limit. Ignore missing readings.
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
  INPUT id crew :$2. r1 r2 r3 limit;
  DATALINES;
1 A 9 8 7 7
2 A 9 9 9 7
3 A 1 1 1 3
4 A 5 6 7 6
5 B 4 . 9 4
6 B 4 . 6 5
7 B . 1 5 5
8 B 3 3 3 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | id | gap
   A | 3 | 1
   A | 4 | 1
   B | 6 | 0
   B | 7 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch r1=4, r2=.,
   r3=9. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 3 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 4 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 6 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 7 AND gap = 0) */
