/* Q955   2 kyu   Member milestones · Limited capacity
   Limited capacity in member milestones

   Count completed full years as of today_iso. Both dates are ISO strings. Call this result value. Each crew
   has a budget of twice its target from work.sl_rules. Try records by decreasing value, lower id first on
   ties. Accept a record if its value fits, subtract its value and continue even after a rejection. Zero
   fits. Report crew, first_id accepted (missing if none), accepted count and remaining budget as balance.
   A target is supplied for every crew.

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
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2020-03-01 2024-03-15
2 A 2015-03-10 2024-03-09
3 A 2023-12-31 2024-01-01
4 A 2017-05-04 2023-05-04
5 B 2018-06-04 2024-06-04
6 B 2016-12-12 2024-12-12
7 B 2024-01-01 2025-01-01
8 B 2019-08-01 2023-08-01
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 4
B 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | accepted | balance
   A | 2 | 2 | 0
   B | 6 | 2 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2018-06-04, today_iso=2024-06-04. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 2 AND accepted = 2 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 6 AND accepted = 2 AND balance = 1) */
