/* Q483   5 kyu   A new record at the guesthouse
   Retained maxima · calendar nights

   The front desk keeps a guestbook for the longest stay so far. A guest who checks out after the
   same number of nights cannot replace the entry.

   Set value to the nights between the ISO dates arrive and leave. A same-day stay has zero nights.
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
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-12-29 2025-01-02
2 A 2024-02-26 2024-03-03
3 A 2024-06-11 2024-06-15
4 A 2024-01-31 2024-02-01
5 B 2025-02-21 2025-03-01
6 B 2024-01-30 2024-02-07
7 B 2024-02-29 2024-02-29
8 B 2024-04-04 2024-04-10
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 6
   5 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   arrive=2025-02-21, leave=2025-03-01. Step through the calculation and compare with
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
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 8) */
