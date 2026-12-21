/* Q895   3 kyu   The last hour of indexing
   Greedy allocation within groups · route depth

   Every folder visit costs the crawler a credit. Try the deepest routes first and use what is left
   on shorter routes in the same archive.

   Set value to the number of nonempty components of route. Slashes separate components. Ignore
   leading, trailing and repeated slashes.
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
  INPUT id crew :$2. route :$32.;
  DATALINES;
1 A /x/y
2 A a/b/c
3 A ///
4 A d//q/
5 B x/y//z
6 B m/n/o/p
7 B /a/b/c/d
8 B /a/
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
   A | 2 | 2 | 1
   B | 6 | 2 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   route=x/y//z. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 2 AND accepted = 2 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 6 AND accepted = 2 AND balance = 1) */
