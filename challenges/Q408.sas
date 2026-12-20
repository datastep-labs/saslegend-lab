/* Q408   4 kyu   Crate tariffs · New records
   New records in crate tariffs

   The first five kilos cost one credit each. Each additional kilo costs three credits. Compute the total.
   Call this result value. Return only the first value of each crew and subsequent values strictly greater
   than every earlier value in that crew. Keep id and value. Use increasing id order within each crew.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 2   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=2
   An all-time peak differs from the preceding observation. Replace the retained peak only on strict
   improvement.
   Should a tie with an existing record create a new record? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. kg;
  DATALINES;
1 A 7
2 A 4
3 A 9
4 A 8
5 B 6
6 B 5
7 B 0
8 B 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 11
   3 | 17
   5 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch kg=6. Step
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
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 11) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 17) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 8) */
