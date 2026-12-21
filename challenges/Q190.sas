/* Q190   4 kyu   Make it sound like the chapel
   Group minimum and ties · echo chamber

   A director wants a final echo close to a remembered point in a rehearsal track. Which recordings
   are the nearest match?

   Find the last R in signal, ignoring case. Store its position counted from the left as value. Use
   zero when absent.
   Within each crew, keep every id closest to 4. Return crew, id and the absolute distance as gap.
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
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A 1234567R
2 A rabcdr
3 A Rxy
4 A ABCDErr
5 B abcdeFGR
6 B 123Rz
7 B abc
8 B abcR
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | id | gap
   A | 2 | 2
   B | 6 | 0
   B | 8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   signal=1234567R. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 2 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 6 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 8 AND gap = 0) */
