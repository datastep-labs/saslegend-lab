/* Q1174   5 kyu   Four baskets of scores
   Zero-based groups and ties at a boundary

   A teacher wants four practice groups based on scores. Several learners tied, and she promised
   never to split a tie just to fill a group.

   Use PROC RANK with GROUPS=4 on work.sl_ratings. Rank from low to high and assign tied
   observations their average rank. Return id and bucket numbered from 0 to 3.
   For a check by hand, multiply the rank by 4, divide by the number of known ratings plus 1, then
   round down. Never split equal ratings just to fill a bucket.

   Output work.sl_result   id (number), bucket (number) */

/* Read first   Jonas V. Bilenas (2009)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 4   https://saslexicon.org/NESUG/2009/AP01.pdf#page=4
   Read how GROUPS= numbers its buckets. Consider how keeping tied scores together changes the
   number of records in each group.
   Why might a bucket contain more rows than the one before it? */

/* Prepared inputs */
DATA work.sl_ratings;
  INPUT id rating;
  DATALINES;
1 10
2 20
3 20
4 40
5 50
6 60
7 70
8 80
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | bucket
   1 | 0
   2 | 1
   3 | 1
   4 | 1
   5 | 2
   6 | 2
   7 | 3
   8 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which bucket holds both ratings of 20?
   Run the program and open WORK.SL_RESULT in Libraries. Check the first and last bucket
   names. Four groups use labels starting at zero.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, bucket num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND bucket = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND bucket = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND bucket = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND bucket = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND bucket = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND bucket = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND bucket = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND bucket = 3) */
