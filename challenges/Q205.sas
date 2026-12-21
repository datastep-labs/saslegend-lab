/* Q205   5 kyu   The ideal tour length
   Group minimum and ties · route depth

   The guidebook needs example routes close to the ideal number of stops. Include both routes when
   one runs short and another runs long.

   Set value to the number of nonempty components of route. Slashes separate components. Ignore
   leading, trailing and repeated slashes.
   Within each crew, keep every id closest to 3. Return crew, id and the absolute distance as gap.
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
  INPUT id crew :$2. route :$32.;
  DATALINES;
1 A /x/y
2 A a/b/c
3 A /a/
4 A x/y//z
5 B d//q/
6 B ///
7 B m/n/o/p
8 B /a/b/c/d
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
   B | 5 | 1
   B | 7 | 1
   B | 8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch route=/x/y.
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
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 2 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND id = 4 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 5 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 7 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND id = 8 AND gap = 1) */
