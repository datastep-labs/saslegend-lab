/* Q62   7 kyu   The last echo
   Directional character searches

   A rescue game hides a repeated call sign in a wall of letters. The final echo can start before
   the previous one finishes.

   Find the last occurrence of ANA in each signal, ignoring case. Matches may overlap.
   Return its one-based starting position from the left as pos. Use 0 when there is no match.

   Output work.sl_result   id (number), pos (number) */

/* Read first   Peter Eberhardt and Lucheng Shao (2014)
   Functioning at a Higher Level: Using SAS Functions to Improve Your Code
   PDF page 11   https://pharmasug.org/proceedings/2014/TT/PharmaSUG-2014-TT06.pdf#page=11
   Search direction and case sensitivity are independent choices. The position still counts from the
   left.
   If two occurrences overlap, where does the last one start? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id signal :$20.;
  DATALINES;
1 banana
2 ANAna
3 analog
4 relay
5 baNAnA7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | pos
   1 | 4
   2 | 3
   3 | 1
   4 | 0
   5 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   signal as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, pos num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND pos = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND pos = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND pos = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND pos = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND pos = 4) */
