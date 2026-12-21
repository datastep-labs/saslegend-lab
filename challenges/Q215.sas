/* Q215   5 kyu   Find the reference signal
   Group minimum and ties · radio bursts

   A technician needs one or more samples close to the calibration count at each post. Static can
   push a recording to either side.

   Set value to the number of nonoverlapping AB pairs in pulse, ignoring case. Count only adjacent A
   and B characters in that order.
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
  INPUT id crew :$2. pulse :$32.;
  DATALINES;
1 A ABABABAB
2 A ABab
3 A abXXab
4 A aBABab
5 B zABaBab
6 B abAbABAb
7 B AA
8 B AbB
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
   B | 8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   pulse=ABABABAB. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 2 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 3 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 8 AND gap = 0) */
