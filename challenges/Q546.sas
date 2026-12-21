/* Q546   6 kyu   A box of smaller notes
   Group extremes · ticket booth

   One ticket booth needs a wider variety of notes for change. Compare the smallest and largest
   payments each counter has handled.

   Calculate value as the charge for all seats in a purchase. Apply one voucher to the whole
   purchase and never charge less than zero.
   Produce one row per crew with its smallest and largest values. Set spread to the largest minus
   the smallest.

   Output work.sl_result   crew (text), smallest (number), largest (number), spread (number) */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 2   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=2
   Match each requested statistic to the set of numbers it summarizes. Here the summary might
   concern a row of scores or a whole crew.
   Which summaries identify the endpoints of a group’s range? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. seats price voucher;
  DATALINES;
1 A 2 3 2
2 A 2 4 2
3 A 1 9 3
4 A 1 5 7
5 B 2 5 1
6 B 2 4 0
7 B 4 2 4
8 B 3 3 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | smallest | largest | spread
   A | 0 | 6 | 6
   B | 4 | 9 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch seats=2,
   price=5, voucher=1. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND smallest = 4 AND largest = 9 AND spread = 5) */
