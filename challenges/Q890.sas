/* Q890   3 kyu   Street signs · Limited capacity
   Limited capacity in street signs

   Count English letters, ignoring digits and punctuation. All signs use ASCII. Call this result value. Each
   crew has a budget of twice its target from work.sl_rules. Try records by decreasing value, lower id
   first on ties. Accept a record if its value fits, subtract its value and continue even after a
   rejection. Zero fits. Report crew, first_id accepted (missing if none), accepted count and remaining
   budget as balance. A target is supplied for every crew.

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
  INPUT id crew :$2. sign :$32.;
  DATALINES;
1 A 123
2 A ZZ-ABCD
3 A STOP!
4 A ABcdEFgh
5 B abcDEF
6 B X-7
7 B AB12cd
8 B abcd-EFGH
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
   A | 4 | 3 | 0
   B | 8 | 2 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch sign=abcDEF.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 4 AND accepted = 3 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 8 AND accepted = 2 AND balance = 0) */
