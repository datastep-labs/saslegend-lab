/* Q1167   5 kyu   A badge at each door
   Recording unique composite keys in a hash

   Festival guests can try each activity once for free. A wristband used at the pottery tent should
   still work at the climbing wall.

   Read work.sl_swipes in arrival order without sorting it. Use a hash to mark the first occurrence
   of each distinct pair of door and badge.
   Return swipe and fresh. Use 1 for the first time this badge appears at this door and 0 on
   repeats. Visits to a different door do not reset anything.

   Output work.sl_result   swipe (number), fresh (number) */

/* Read first   Paul M. Dorfman and Donald J. Henderson (2019)
   The SAS Hash Object: Well Beyond Table Lookup
   PDF page 13   https://saslexicon.org/SUGI_SGF/2019/3110-2019.pdf#page=13
   Notice the extra hash table for unique pairs. Think about why a single component cannot identify
   one of those occurrences.
   Which two fields together identify the event you have already seen? */

/* Prepared inputs */
DATA work.sl_swipes;
  INPUT swipe door :$1. badge;
  DATALINES;
1 A 4
2 B 4
3 A 4
4 A 7
5 B 4
6 A 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   swipe | fresh
   1 | 1
   2 | 1
   3 | 0
   4 | 1
   5 | 0
   6 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Why is the second swipe by badge 4 still fresh?
   Pause after a read. Check that the A and B records for badge 4 have independent
   histories.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (swipe num, fresh num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=swipe = 1 AND fresh = 1) */
/* @assert row_count(work.sl_result, equals=1, where=swipe = 2 AND fresh = 1) */
/* @assert row_count(work.sl_result, equals=1, where=swipe = 3 AND fresh = 0) */
/* @assert row_count(work.sl_result, equals=1, where=swipe = 4 AND fresh = 1) */
/* @assert row_count(work.sl_result, equals=1, where=swipe = 5 AND fresh = 0) */
/* @assert row_count(work.sl_result, equals=1, where=swipe = 6 AND fresh = 0) */
