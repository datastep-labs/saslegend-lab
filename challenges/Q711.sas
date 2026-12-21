/* Q711   6 kyu   The shortest and longest guests
   Group extremes · calendar nights

   Two guesthouses are considering a single room package. How far apart are the shortest and longest
   stays each would need to accommodate?

   Set value to the nights between the ISO dates arrive and leave. A same-day stay has zero nights.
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
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-04-04 2024-04-10
2 A 2024-02-26 2024-03-03
3 A 2025-02-21 2025-03-01
4 A 2024-01-30 2024-02-07
5 B 2024-12-29 2025-01-02
6 B 2024-02-29 2024-02-29
7 B 2024-01-31 2024-02-01
8 B 2024-06-11 2024-06-15
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | smallest | largest | spread
   A | 6 | 8 | 2
   B | 0 | 4 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   arrive=2024-12-29, leave=2025-01-02. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND smallest = 6 AND largest = 8 AND spread = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND smallest = 0 AND largest = 4 AND spread = 4) */
