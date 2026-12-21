/* Q1094   5 kyu   Beat every benchmark
   ALL and ANY with a list subquery

   A racing team will sponsor a new prototype only if it beats every current benchmark. Matching the
   top speed earns a handshake and nothing more.

   Use PROC SQL to compare each candidate speed in work.sl_try with every speed in work.sl_target.
   The benchmark list is nonempty and all speeds are known.
   Return id and tier. Use All for beating every benchmark, Some for beating at least one but not
   all, and None otherwise. Equal speeds do not count as wins.

   Output work.sl_result   id (number), tier (text) */

/* Read first   Lei Zhang and Danbo Yi (1998)
   Working with Subquery in the SQL procedure
   PDF page 5   https://saslexicon.org/NESUG/1998/p005.pdf#page=5
   Find the list comparison operators. Think through when one match suffices and when every value
   must satisfy the comparison.
   If a candidate ties the highest benchmark, which comparison can still be true? */

/* Prepared inputs */
DATA work.sl_try;
  INPUT id speed;
  DATALINES;
1 3
2 4
3 7
4 9
5 10
;
RUN;

DATA work.sl_target;
  INPUT speed;
  DATALINES;
4
7
9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | tier
   1 | None
   2 | None
   3 | Some
   4 | Some
   5 | All
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What tier belongs to a speed of 9?
   Run the program and open WORK.SL_RESULT in Libraries. Check the two candidates equal
   to the smallest and largest targets separately.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, tier CHAR(4));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND tier = 'None') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND tier = 'None') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND tier = 'Some') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND tier = 'Some') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND tier = 'All') */
