/* Q701   6 kyu   Hidden vowels · Spread report
   Spread report in hidden vowels

   Count occurrences of A, E, I, O and U ignoring case. Y is excluded. Call this result value. For each crew
   report crew, smallest, largest and spread. Spread is the difference between that crew’s largest and
   smallest value.

   Write work.sl_result with crew, smallest, largest, spread.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   When every selected column is grouped or summarized, the output has one row per group.
   How does the number of input rows relate to the number of output groups? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. word :$32.;
  DATALINES;
1 A AeI
2 A aeio
3 A area
4 A audio
5 B sky
6 B mythic
7 B teal
8 B moon
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | smallest | largest | spread
   A | 3 | 4 | 1
   B | 0 | 2 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch word=sky.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND smallest = 3 AND largest = 4 AND spread = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND smallest = 0 AND largest = 2 AND spread = 2) */
