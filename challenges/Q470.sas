/* Q470   3 kyu   When the old punch fell behind
   Consecutive qualifying rows · padded codes

   A long number slows down an antique punch. Find the longest run of tickets that made the queue
   grow at each booth.

   Set value to the number of digits remaining after removing only the leading zeros from code. An
   all-zero code has length zero.
   In increasing id order, find each crew’s longest uninterrupted run of rows with value at least 6.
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
  INPUT id crew :$2. code :$32.;
  DATALINES;
1 A 05
2 A 8000
3 A 01234
4 A 000
5 B 00087654321
6 B 0123456
7 B 12345678
8 B 00123456
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | span
   A | . | 0
   B | 5 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   code=00087654321. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND MISSING(first_id) AND span = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 5 AND span = 4) */
