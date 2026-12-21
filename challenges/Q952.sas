/* Q952   3 kyu   The new chapter’s first meeting
   Outer joins with zero counts · member milestones

   Head office counts the members who have served long enough to vote. The new chapter has a charter
   but no members to submit yet.

   Set value to the number of whole membership years completed between the ISO dates joined and
   today_iso. Count an anniversary on the day it occurs.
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
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2017-05-04 2023-05-04
2 A 2016-12-12 2024-12-12
3 A 2015-03-10 2024-03-09
4 A 2023-12-31 2024-01-01
5 B 2024-01-01 2025-01-01
6 B 2018-06-04 2024-06-04
7 B 2020-03-01 2024-03-15
8 B 2019-08-01 2023-08-01
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 6
B 7
C 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | hits
   A | 3
   B | 0
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2024-01-01, today_iso=2025-01-01. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND hits = 3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND hits = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND hits = 0) */
