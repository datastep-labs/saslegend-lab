/* Q997   3 kyu   Silence on the third ridge
   Outer joins with zero counts · signal quorum

   One station never sent a test file. Leave it on the report that counts how often each ridge
   reached its own receiver requirement.

   Set value to the number of readings among r1, r2 and r3 that meet or exceed the row’s positive
   limit. Ignore missing readings.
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
  INPUT id crew :$2. r1 r2 r3 limit;
  DATALINES;
1 A 9 9 9 7
2 A 4 . 6 5
3 A . 1 5 5
4 A 1 1 1 3
5 B 5 6 7 6
6 B 3 3 3 3
7 B 9 8 7 7
8 B 4 . 9 4
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 1
B 2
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
   B | 4
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch r1=5, r2=6,
   r3=7. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND hits = 4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND hits = 0) */
