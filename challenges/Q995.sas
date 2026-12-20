/* Q995   2 kyu   Courier overlap · Limited capacity
   Limited capacity in courier overlap

   Find the number of whole days shared by closed intervals a1 through a2 and b1 through b2. Endpoints count.
   Call this result value. Each crew has a budget of twice its target from work.sl_rules. Try records by
   decreasing value, lower id first on ties. Accept a record if its value fits, subtract its value and
   continue even after a rejection. Zero fits. Report crew, first_id accepted (missing if none), accepted
   count and remaining budget as balance. A target is supplied for every crew.

   Write work.sl_result with crew, first_id, accepted, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Richard D. Langston (2019)
   Comparing Methods for Dynamically Updating Data: The MODIFY Statement, Temporary Arrays, and Hash Objects
   PDF page 5   https://support.sas.com/resources/papers/proceedings19/2975-2019.pdf#page=5
   A rejection consumes no budget. Perform decisions in priority order, change the remaining balance only on
   acceptance and continue examining smaller candidates.
   Can a record still qualify after a more expensive one was rejected? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. a1 a2 b1 b2;
  DATALINES;
1 A 1 3 4 8
2 A 1 6 1 8
3 A 2 4 4 6
4 A 1 8 3 9
5 B 3 6 1 7
6 B 2 10 5 8
7 B 1 9 2 9
8 B 4 11 2 9
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 6
B 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | accepted | balance
   A | 2 | 3 | 0
   B | 7 | 2 | 0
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
    CREATE TABLE work.sl_result (crew CHAR(16), first_id num, accepted num, balance num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 2 AND accepted = 3 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 7 AND accepted = 2 AND balance = 0) */
