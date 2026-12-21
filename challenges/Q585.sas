/* Q585   3 kyu   Which customers get a call?
   Stable tie-breaking and selection · dispatch delays

   The dispatch lead has time to call back two customers per area. Start with the longest waits and
   keep the booking order for ties.

   Set value to the second smallest recorded delay. Skip missing delays and count repeated delays
   separately.
   Select two different records per crew. Order by decreasing value, then smaller id first on ties.
   Return crew, the first id as winner and the second id as reserve. Tied values can take both
   places.

   Output work.sl_result   crew (text), winner (number), reserve (number) */

/* Related reading   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 8   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=8
   Follow one group through the sort. Try reversing the order of the final key and see which
   observation would come first.
   Which sort key decides the order of tied observations? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. a b c d;
  DATALINES;
1 A 4 5 3 6
2 A 4 1 5 6
3 A 0 1 9 8
4 A 9 . 4 6
5 B 9 6 4 .
6 B 0 . 0 7
7 B 8 8 9 .
8 B 8 9 7 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 4 | 1
   B | 7 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch a=9, b=6,
   c=4. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), winner num, reserve num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND winner = 4 AND reserve = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 7 AND reserve = 8) */
