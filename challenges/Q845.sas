/* Q845   3 kyu   A limited supply of prize chips
   Greedy allocation within groups · score recovery

   Each player claims chips equal to the latest score. The desk honors the largest complete claims
   first and checks smaller ones with the remaining supply.

   Set value to the first known score in this order, final, retry, original. A zero is known. Use
   zero only as the last fallback.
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
  INPUT id crew :$2. final retry original;
  DATALINES;
1 A . . 8
2 A . 4 8
3 A 6 1 .
4 A . . .
5 B 8 . .
6 B . 6 9
7 B 0 4 5
8 B 4 . 7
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
   A | 1 | 2 | 0
   B | 5 | 2 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch final=8,
   retry=., original=.. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 5 AND accepted = 2 AND balance = 2) */
