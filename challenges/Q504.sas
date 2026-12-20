/* Q504   3 kyu   Watch changes · Sliding totals
   Sliding totals in watch changes

   Return hour of day on a 24-hour clock from the SAS datetime string stamp. Call this result value. Return
   id and rolling, the sum of this value and at most two immediately preceding values in the crew. Use the
   rows available at the start. Use increasing id order within each crew.

   Write work.sl_result with id, rolling.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Mark Keintz (2013)
   Arrays Plus Data Step Plus Cramer's Rule = Fast Rolling Regressions
   PDF page 6   https://saslexicon.org/NESUG/2013/117_Final_Paper.pdf#page=6
   Three retained slots are sufficient. Overwrite the oldest slot and clear the whole buffer at each new
   group.
   Which value leaves the window when the fourth row arrives? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 02JAN2024:00:20:00
2 A 04JAN2024:04:59:59
3 A 03JAN2024:08:00:00
4 A 07JAN2024:01:00:00
5 B 01JAN2024:06:30:00
6 B 08JAN2024:08:50:00
7 B 06JAN2024:04:00:00
8 B 05JAN2024:06:30:00
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 0
   2 | 4
   3 | 12
   4 | 13
   5 | 6
   6 | 14
   7 | 18
   8 | 18
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=01JAN2024:06:30:00. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, rolling num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 18) */
