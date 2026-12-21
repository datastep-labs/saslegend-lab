/* Q523   4 kyu   The latest thaw in the notebook
   Retained maxima · year tracker

   A recorder marks the first spring thaw entry and every later entry that falls further into its
   year than all those before it.

   Set value to the one-based day number of the year for the ISO date stamp. January 1 is day 1.
   Include leap days.
   In increasing id order within each crew, keep its first record and any later record strictly
   above every earlier value in that crew.
   Return id and value for those records. A tie sets no new record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 2   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=2
   Trace one subject in time order. Identify the value carried forward and decide when a new group
   must forget the old history.
   Which value should you remember during a group if you need to recognize a new record? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2023-01-04
2 A 2024-02-29
3 A 2023-01-01
4 A 2024-01-01
5 B 2023-03-01
6 B 2024-03-01
7 B 2023-02-28
8 B 2024-01-02
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 60
   5 | 60
   6 | 61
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
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 61) */
