/* Q330   3 kyu   Stay on the air
   Consecutive qualifying rows · radio towers

   A mast earns a longer broadcast slot after sustained coverage. A single weak test can break an
   otherwise promising run.

   Set value to the number of receivers reporting a measurement. A numeric zero counts as a report
   and a dot means no report.
   In increasing id order, find each crew’s longest uninterrupted run of rows with value at least 3.
   Keep the earliest run in a tie.
   Return crew, the first qualifying id of the winning run as first_id, and its length as span. With
   no run, use missing first_id and span 0.

   Output work.sl_result   crew (text), first_id (number), span (number) */

/* Related reading   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 4   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=4
   Mark the first observation of each group. Then mark the gaps inside a group and decide how much
   history to keep after each gap.
   How does a group counter change when an observation inside the group breaks a run? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. north east south west;
  DATALINES;
1 A . 1 0 1
2 A 1 . 2 3
3 A . . . .
4 A 1 3 . .
5 B 2 3 4 5
6 B 0 . 2 .
7 B 1 . . .
8 B 1 1 1 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | span
   A | 1 | 2
   B | 5 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch north=2,
   east=3, south=4. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), first_id num, span num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 1 AND span = 2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 5 AND span = 1) */
