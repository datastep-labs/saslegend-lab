/* Q980   3 kyu   Spend the crate allowance
   Greedy allocation within groups · harvest seasons

   A packing shed charges one credit per quarter number on a crate. Each farm wants to send its
   later crops first, while its allowance lasts.

   For each ISO harvest date, set value to its calendar quarter. January through March is quarter 1
   and October through December is quarter 4.
   Give each crew a budget of twice its target from work.sl_rules. Try records by decreasing value,
   lower id first on ties.
   Accept each record that fits and subtract its value. A zero always fits. After a rejection, keep
   testing the remaining records.
   Report crew, the first accepted id as first_id, the number accepted as accepted and the unspent
   amount as balance. Leave first_id missing if none fit.

   Output work.sl_result   crew (text), first_id (number), accepted (number), balance (number) */

/* Related reading   Richard D. Langston (2019)
   Comparing Methods for Dynamically Updating Data: The MODIFY Statement, Temporary Arrays, and Hash
   Objects
   PDF page 5   https://support.sas.com/resources/papers/proceedings19/2975-2019.pdf#page=5
   Trace what changes after each selection. A lookup can depend on decisions already made, so
   processing order can change the winner.
   What information must survive one decision so it can affect the next candidate? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. harvest :$32.;
  DATALINES;
1 A 2023-12-31
2 A 2024-04-01
3 A 2024-09-30
4 A 2024-01-01
5 B 2025-10-01
6 B 2024-07-01
7 B 2024-03-31
8 B 2024-06-30
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 3
B 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | accepted | balance
   A | 1 | 2 | 0
   B | 5 | 3 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   harvest=2025-10-01. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 1 AND accepted = 2 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 5 AND accepted = 3 AND balance = 0) */
