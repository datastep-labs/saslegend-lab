/* Q765   3 kyu   Two pairs to train the recruits
   Stable tie-breaking and selection · courier overlap

   The school needs one demonstration team and a reserve at each depot. Choose the pairs with the
   longest stretches of shared work.

   Set value to the number of whole days shared by intervals a1 through a2 and b1 through b2. Both
   endpoints count. Disjoint intervals share zero days.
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
  INPUT id crew :$2. a1 a2 b1 b2;
  DATALINES;
1 A 4 11 2 9
2 A 2 4 4 6
3 A 1 3 4 8
4 A 1 9 2 9
5 B 3 6 1 7
6 B 1 6 1 8
7 B 1 8 3 9
8 B 2 10 5 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 4 | 1
   B | 6 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch a1=3, a2=6,
   b1=1. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 6 AND reserve = 7) */
