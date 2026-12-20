/* Q661   6 kyu   Route depth · Spread report
   Spread report in route depth

   Count nonempty path components separated by slashes. Ignore leading, trailing and repeated slashes. Call
   this result value. For each crew report crew, smallest, largest and spread. Spread is the difference
   between that crew’s largest and smallest value.

   Write work.sl_result with crew, smallest, largest, spread.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   When every selected column is grouped or summarized, the output has one row per group.
   How does the number of input rows relate to the number of output groups? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. route :$32.;
  DATALINES;
1 A m/n/o/p
2 A /a/
3 A /a/b/c/d
4 A /x/y
5 B d//q/
6 B ///
7 B a/b/c
8 B x/y//z
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | smallest | largest | spread
   A | 1 | 4 | 3
   B | 0 | 3 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch route=d//q/.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), smallest num, largest num, spread num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND smallest = 1 AND largest = 4 AND spread = 3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND smallest = 0 AND largest = 3 AND spread = 3) */
