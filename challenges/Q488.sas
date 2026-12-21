/* Q488   4 kyu   A record number of renewals
   Retained maxima · billing boundaries

   The manager keeps the first contract as a benchmark. Which later files set a new high for monthly
   charges at the same branch?

   Set value to the number of first-of-month boundaries crossed between the ISO dates opened and
   closed. A full month need not have elapsed.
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
  INPUT id crew :$2. opened :$32. closed :$32.;
  DATALINES;
1 A 2024-01-11 2024-09-30
2 A 2023-10-25 2024-04-01
3 A 2024-01-07 2024-01-31
4 A 2024-12-31 2025-04-01
5 B 2024-03-02 2024-07-14
6 B 2024-02-29 2024-08-01
7 B 2024-01-31 2024-09-01
8 B 2024-02-28 2024-03-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 8
   5 | 4
   6 | 6
   7 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   opened=2024-03-02, closed=2024-07-14. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
