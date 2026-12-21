/* Q415   3 kyu   Holding a long approach
   Consecutive qualifying rows · laser gates

   A qualifying start needs the first break far enough along the strip. How many times in a row
   could each group achieve it?

   Find the first X in signal, ignoring case. Store its one-based position as value, or zero when
   absent.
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
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A abc
2 A 123Xx
3 A ABCDEXX
4 A Xxy
5 B abcdeX
6 B 1234567x
7 B abcdeFGX
8 B abCx
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | span
   A | 3 | 1
   B | 5 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   signal=abcdeX. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 3 AND span = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 5 AND span = 3) */
