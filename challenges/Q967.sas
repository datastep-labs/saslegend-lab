/* Q967   3 kyu   The jetty awaiting repairs
   Outer joins with zero counts · night ferry

   A shipping report counts long crossings by route. The route whose jetty was closed for repairs
   should still appear alongside its neighbours.

   Set value to the number of whole hours from depart to dock. A smaller arrival time means the next
   day. Identical times mean zero elapsed hours.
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
  INPUT id crew :$2. depart :$32. dock :$32.;
  DATALINES;
1 A 23:45 07:45
2 A 00:10 04:10
3 A 17:00 23:00
4 A 09:30 14:15
5 B 23:00 00:00
6 B 01:30 01:30
7 B 05:15 13:15
8 B 22:00 04:00
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 4
B 5
C 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | hits
   A | 4
   B | 2
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   depart=23:00, dock=00:00. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND hits = 4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND hits = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND hits = 0) */
