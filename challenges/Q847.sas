/* Q847   4 kyu   The missing watch report
   Outer joins with zero counts · tide changes

   A storm kept one boat in port. Count warning-level movements from every watch team, including one
   that filed no readings.

   Measure the size of the change from before to after. Store its absolute magnitude as value,
   regardless of direction.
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
  INPUT id crew :$2. before after;
  DATALINES;
1 A 3 -1
2 A 1 7
3 A 0 -1
4 A 4 4
5 B -3 3
6 B -4 4
7 B 6 2
8 B 9 1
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
   A | 2
   B | 3
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch before=-3,
   after=3. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND hits = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND hits = 3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND hits = 0) */
