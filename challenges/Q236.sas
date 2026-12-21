/* Q236   7 kyu   The old ticket wheel
   Row calculation · padded codes

   A tram museum is restoring ticket rolls. The faded printer filled every unused position with a
   zero, even on a blank roll.

   Set value to the number of digits remaining after removing only the leading zeros from code. An
   all-zero code has length zero.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2006)
   An Introduction to Perl Regular Expressions in SAS 9
   PDF page 18   https://support.sas.com/resources/papers/proceedings/proceedings/sugi31/110-31.pdf#page=18
   Look at the difference between finding a pattern and changing the matched text. Decide where a
   valid substitution is allowed to begin.
   How could an anchored substitution remove a prefix without changing the rest of the text? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. code :$32.;
  DATALINES;
1 A 8000
2 A 00123456
3 A 05
4 A 12345678
5 B 0123456
6 B 01234
7 B 00087654321
8 B 000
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
   3 | 1
   4 | 8
   5 | 6
   6 | 4
   7 | 8
   8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch code=8000.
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
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 0) */
