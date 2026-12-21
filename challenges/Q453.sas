/* Q453   4 kyu   The furthest stop yet
   Retained maxima · first anomaly

   A technician chalks the first stop reading on each feeder, then changes it only when a later
   reading is greater.

   Set value to the one-based position of the first character in tag that is neither an uppercase
   English letter nor a digit. Use zero for a valid tag.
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
  INPUT id crew :$2. tag :$32.;
  DATALINES;
1 A ABCd
2 A ZZZ22_
3 A 123.
4 A A12
5 B aZ
6 B AAAAAAA-
7 B ABC12-
8 B 1234567!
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
   5 | 1
   6 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch tag=aZ. Step
   through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 8) */
