/* Q373   4 kyu   The lucky spin
   Retained maxima · clockwise dial

   The crowd cheers the first score of the day and every new high. Landing on the same number twice
   is good for just one record.

   Starting at origin, move by the signed steps around a ring numbered 0 through 11. Record the
   final slot as value.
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
  INPUT id crew :$2. origin steps;
  DATALINES;
1 A 4 14
2 A 2 -8
3 A 1 -13
4 A 6 -17
5 B 0 -20
6 B 8 -4
7 B 8 12
8 B 9 23
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   5 | 4
   7 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch origin=0,
   steps=-20. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
