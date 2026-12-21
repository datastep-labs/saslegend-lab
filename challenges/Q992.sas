/* Q992   3 kyu   A depot without a new hire
   Outer joins with zero counts · courier overlap

   Management counts driver pairs that met the local handover requirement. The depot with no new
   hires is still part of the survey.

   Set value to the number of whole days shared by intervals a1 through a2 and b1 through b2. Both
   endpoints count. Disjoint intervals share zero days.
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
  INPUT id crew :$2. a1 a2 b1 b2;
  DATALINES;
1 A 1 9 2 9
2 A 1 6 1 8
3 A 4 11 2 9
4 A 2 10 5 8
5 B 2 4 4 6
6 B 1 3 4 8
7 B 1 8 3 9
8 B 3 6 1 7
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
   If you use a DATA step, pause after SET with the condition id = 5. Watch a1=2, a2=4,
   b1=4. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND hits = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND hits = 0) */
