/* Q463   5 kyu   The loudest round of applause
   Retained maxima · mixed counters

   A doorman recorded the first group through his door, then each new record crowd. Can the old
   counter slips recreate his notebook?

   Extract every digit from label in its original order, then read the result as one integer named
   value. Every label contains a digit.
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
  INPUT id crew :$2. label :$32.;
  DATALINES;
1 A 1A
2 A G4J
3 A 04-K
4 A A0-6
5 B ZZ0
6 B Z-08
7 B 0b08
8 B R06
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 1
   2 | 4
   4 | 6
   5 | 0
   6 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch label=ZZ0.
   Step through the calculation and compare with the expected output. For a procedure,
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
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 8) */
