/* Q601   6 kyu   Clockwise dial · Spread report
   Spread report in clockwise dial

   Move a pointer by signed steps on a ring numbered 0 to 11. Report the landing position. Call this result
   value. For each crew report crew, smallest, largest and spread. Spread is the difference between that
   crew’s largest and smallest value.

   Write work.sl_result with crew, smallest, largest, spread.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   When every selected column is grouped or summarized, the output has one row per group.
   How does the number of input rows relate to the number of output groups? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. origin steps;
  DATALINES;
1 A 2 -8
2 A 1 -13
3 A 0 -20
4 A 8 -4
5 B 8 12
6 B 4 14
7 B 6 -17
8 B 9 23
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | smallest | largest | spread
   A | 0 | 6 | 6
   B | 1 | 8 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch origin=8,
   steps=12. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND smallest = 0 AND largest = 6 AND spread = 6) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND smallest = 1 AND largest = 8 AND spread = 7) */
