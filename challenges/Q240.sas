/* Q240   5 kyu   Padded codes · Nearest mark
   Nearest mark in padded codes

   Count significant digits after removing leading zeroes. An all-zero code has no significant digits. Call
   this result value. Within each crew keep all records nearest to 6. Return crew, id and gap as the
   absolute distance. Retain every tie.

   Write work.sl_result with crew, id, gap.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   Distance is defined per row, but the winning distance belongs to the group. Compare with the minimum
   rather than taking an arbitrary first match.
   Can two different values be equally close? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. code :$32.;
  DATALINES;
1 A 00087654321
2 A 01234
3 A 05
4 A 12345678
5 B 8000
6 B 000
7 B 0123456
8 B 00123456
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | id | gap
   A | 1 | 2
   A | 2 | 2
   A | 4 | 2
   B | 7 | 0
   B | 8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   code=00087654321. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 1 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 2 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 4 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 7 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 8 AND gap = 0) */
