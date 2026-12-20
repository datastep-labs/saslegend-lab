/* Q1000   1 kyu   Signal quorum · Limited capacity
   Limited capacity in signal quorum

   Count receivers whose reading meets or exceeds the positive limit. Ignore missing readings. Call this
   result value. Allocate the shared relay to two crews. Each row has a device in work.sl_rules matched by
   id. Process all rows together by decreasing value, then lower id. Crew A has four credits and B has
   six. A row costs its value and can take an unused device if the crew can afford it. A rejected row
   never claims a device. Zero costs are allowed. Return one row per crew with first_id accepted, accepted
   count and remaining balance. Report missing first_id for a crew with no win.

   Write work.sl_result with crew, first_id, accepted, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Richard D. Langston (2019)
   Comparing Methods for Dynamically Updating Data: The MODIFY Statement, Temporary Arrays, and Hash Objects
   PDF page 5   https://support.sas.com/resources/papers/proceedings19/2975-2019.pdf#page=5
   Two decisions share state. Each crew has its own budget but every device can be allocated only once across
   both crews.
   If a crew cannot afford a device, may the next crew claim it? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. r1 r2 r3 limit;
  DATALINES;
1 A . 1 5 5
2 A 9 9 9 7
3 A 9 8 7 7
4 A 1 1 1 3
5 B 3 3 3 3
6 B 5 6 7 6
7 B 4 . 9 4
8 B 4 . 6 5
;
RUN;

DATA work.sl_rules;
  INPUT id device :$4.;
  DATALINES;
1 M
2 X
3 Y
4 P
5 Y
6 X
7 Z
8 M
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | accepted | balance
   A | 2 | 3 | 0
   B | 5 | 2 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch r1=3, r2=3,
   r3=3. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 5 AND accepted = 2 AND balance = 1) */
