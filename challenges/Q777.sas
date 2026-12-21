/* Q777   4 kyu   Which booth met its goal?
   Outer joins with zero counts · ticket booth

   An outdoor booth closed when the rain started. The treasurer needs results for every scheduled
   booth, even those with no customers.

   Calculate value as the charge for all seats in a purchase. Apply one voucher to the whole
   purchase and never charge less than zero.
   Start with all crews in work.sl_rules. For each crew, count the records meeting or exceeding its
   target as hits.
   Return crew and hits even for a crew without any records. Use numeric zero when nothing
   qualifies.

   Output work.sl_result   crew (text), hits (number) */

/* Related reading   Kirk Paul Lafler, Richann Jean Watson and Joshua M. Horstman (2023)
   The Battle of the Titans: DATA Step versus PROC SQL
   PDF page 18   https://www.wuss.org/proceedings/2023/WUSS-2023-Paper-155.pdf#page=18
   Follow the left join through a key that has no match. Decide which detail restrictions preserve
   that key in the result.
   On which side of a join should the complete roster appear? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. seats price voucher;
  DATALINES;
1 A 3 3 1
2 A 1 9 3
3 A 4 2 4
4 A 2 3 2
5 B 2 4 2
6 B 2 5 1
7 B 1 5 7
8 B 2 4 0
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 8
B 9
C 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | hits
   A | 1
   B | 1
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch seats=2,
   price=4, voucher=2. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), hits num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND hits = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND hits = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND hits = 0) */
