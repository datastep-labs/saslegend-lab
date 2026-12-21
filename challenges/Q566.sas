/* Q566   6 kyu   Steady or temperamental?
   Group extremes · wind tunnel

   Two tunnels can reach the same maximum speed yet differ in repeatability. Compare each team’s
   widest and narrowest swings.

   Calculate value as the difference between the highest and lowest known speeds in the row. A lone
   speed has a range of zero.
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
  INPUT id crew :$2. low mid high;
  DATALINES;
1 A . 9 3
2 A 2 3 2
3 A 11 3 9
4 A 3 7 6
5 B 1 9 .
6 B 2 4 8
7 B . 4 .
8 B 6 . 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | smallest | largest | spread
   A | 1 | 8 | 7
   B | 0 | 8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch low=1,
   mid=9, high=.. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND smallest = 1 AND largest = 8 AND spread = 7) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND smallest = 0 AND largest = 8 AND spread = 8) */
