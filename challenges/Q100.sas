/* Q100   5 kyu   Radio towers · Nearest mark
   Nearest mark in radio towers

   Count how many of the four receivers reported a numeric signal, including zero. Call this result value.
   Within each crew keep all records nearest to 1. Return crew, id and gap as the absolute distance.
   Retain every tie.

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
