/* Q905   3 kyu   The last minutes of airtime
   Greedy allocation within groups · radio bursts

   A station pays to replay each complete call in a tape. Favour the fullest tapes and spend the
   remaining credits on any smaller ones that fit.

   Set value to the number of nonoverlapping AB pairs in pulse, ignoring case. Count only adjacent A
   and B characters in that order.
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
  INPUT id crew :$2. pulse :$32.;
  DATALINES;
1 A AA
2 A ABab
3 A abXXab
4 A aBABab
5 B ABABABAB
6 B abAbABAb
7 B AbB
8 B zABaBab
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 2
B 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | accepted | balance
   A | 4 | 2 | 1
   B | 5 | 2 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   pulse=ABABABAB. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 4 AND accepted = 2 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 5 AND accepted = 2 AND balance = 1) */
