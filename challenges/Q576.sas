/* Q576   6 kyu   One dependable auction room
   Group extremes · backup bids

   A seller values consistency in the backup bids. Show the difference between the strongest and
   weakest fallback in each room.

   Set value to the second largest known bid. Ignore missing bids. Two equal bids still take two
   positions.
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
  INPUT id crew :$2. bid1 bid2 bid3 bid4;
  DATALINES;
1 A 4 5 3 2
2 A 8 9 7 5
3 A 4 1 5 2
4 A 9 . . 6
5 B 0 1 9 0
6 B 9 6 4 .
7 B 8 8 3 2
8 B 1 . 0 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | smallest | largest | spread
   A | 4 | 8 | 4
   B | 0 | 8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bid1=0,
   bid2=1, bid3=9. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND smallest = 4 AND largest = 8 AND spread = 4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND smallest = 0 AND largest = 8 AND spread = 8) */
