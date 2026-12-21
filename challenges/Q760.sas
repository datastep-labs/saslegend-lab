/* Q760   3 kyu   Two chances to bring her in
   Stable tie-breaking and selection · port windows

   The captain will apply for the longest operating window at each port. Pick a backup slot as well
   in case another vessel gets there first.

   Set value to the number of operating days from lo through hi, including both endpoints. A
   reversed interval covers zero days.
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
  INPUT id crew :$2. lo hi;
  DATALINES;
1 A 7 10
2 A 8 2
3 A 1 8
4 A 2 9
5 B 3 8
6 B 1 6
7 B 6 9
8 B 6 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 3 | 4
   B | 5 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch lo=3, hi=8.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND winner = 3 AND reserve = 4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 5 AND reserve = 6) */
