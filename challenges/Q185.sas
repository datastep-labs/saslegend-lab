/* Q185   5 kyu   The closest practice start
   Group minimum and ties · laser gates

   A coach wants a video of the athlete whose first break came closest to the target marker. Save
   every equally close run.

   Find the first X in signal, ignoring case. Store its one-based position as value, or zero when
   absent.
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
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A abCx
2 A Xxy
3 A 1234567x
4 A ABCDEXX
5 B abcdeFGX
6 B abcdeX
7 B 123Xx
8 B abc
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | id | gap
   A | 4 | 0
   B | 6 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch signal=abCx.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 4 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 6 AND gap = 0) */
