/* Q743   4 kyu   Market weeks · Dense ladder
   Dense ladder in market weeks

   Return the weekday number of an ISO date with Sunday numbered 1 and Saturday numbered 7. Call this result
   value. Within each crew assign descending dense ranks. The highest value takes place 1 and ties share a
   place without leaving gaps. Return id and place.

   Write work.sl_result with id, place.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Jonas V. Bilenas (2010)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 3   https://saslexicon.org/NESUG/2010/sa12.pdf#page=3
   A dense rank is one plus the number of distinct larger values within the group.
   What happens to the next rank after two identical values? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2024-01-13
2 A 2024-01-06
3 A 2024-01-07
4 A 2024-01-02
5 B 2024-01-05
6 B 2024-01-04
7 B 2024-01-03
8 B 2024-01-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | place
   1 | 1
   2 | 1
   3 | 3
   4 | 2
   5 | 1
   6 | 2
   7 | 3
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2024-01-05. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, place num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND place = 4) */
