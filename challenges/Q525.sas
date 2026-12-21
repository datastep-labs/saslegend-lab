/* Q525   2 kyu   Spring came late again
   Consecutive qualifying rows · year tracker

   A gardener longs for an early blossom after several seasons of waiting. Find the longest sequence
   of late first blooms in each register.

   Set value to the one-based day number of the year for the ISO date stamp. January 1 is day 1.
   Include leap days.
   In increasing id order, find each crew’s longest uninterrupted run of rows with value at least
   59. Keep the earliest run in a tie.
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
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2023-01-04
2 A 2024-02-29
3 A 2024-01-02
4 A 2023-02-28
5 B 2023-03-01
6 B 2024-03-01
7 B 2023-01-01
8 B 2024-01-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | first_id | span
   A | 2 | 1
   B | 5 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2023-03-01. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND first_id = 2 AND span = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND first_id = 5 AND span = 2) */
