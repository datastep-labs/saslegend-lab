/* Q940   3 kyu   Token stacks · Limited capacity
   Limited capacity in token stacks

   Repeat the token the indicated number of times with no separators, then measure its length. Zero copies
   produce zero. Call this result value. Each crew has a budget of twice its target from work.sl_rules.
   Try records by decreasing value, lower id first on ties. Accept a record if its value fits, subtract
   its value and continue even after a rejection. Zero fits. Report crew, first_id accepted (missing if
   none), accepted count and remaining budget as balance. A target is supplied for every crew.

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
  INPUT id crew :$2. token :$32. copies;
  DATALINES;
1 A OK 2
2 A xy 3
3 A abc 2
4 A AB 4
5 B z 0
6 B flux 1
7 B ABCD 2
8 B w 1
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
   A | 4 | 2 | 0
   B | 7 | 4 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch token=z,
   copies=0. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 4 AND accepted = 2 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 7 AND accepted = 4 AND balance = 1) */
