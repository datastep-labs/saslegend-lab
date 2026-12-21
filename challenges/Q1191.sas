/* Q1191   7 kyu   Which counts changed?
   PROC COMPARE with OUTNOEQUAL and OUTCOMP

   Warehouse staff counted the shelves twice. A supervisor can afford a third visit only to the
   items whose counts changed.

   The tables work.sl_before and work.sl_after have the same IDs in sorted order. Use PROC COMPARE
   to compare qty for each id and save the changed observations.
   Return only id and the new qty for unequal rows. Include changes to zero. Do not return old or
   difference rows.

   Output work.sl_result   id (number), qty (number) */

/* Read first   Christianna S. Williams (2010)
   PROC COMPARE - Worth Another Look!
   PDF page 22   https://saslexicon.org/NESUG/2010/ff12.pdf#page=22
   Find the options that save differences as rows. Observe which records are suppressed when the
   compared values agree.
   Which saved record describes the revised quantity itself? */

/* Prepared inputs */
DATA work.sl_before;
  INPUT id qty;
  DATALINES;
1 4
2 8
3 2
4 5
;
RUN;

DATA work.sl_after;
  INPUT id qty;
  DATALINES;
1 4
2 9
3 0
4 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | qty
   2 | 9
   3 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What value belongs in the output for id 2?
   Run the program and open WORK.SL_RESULT in Libraries. Check that id 3 is included
   with its new zero and id 1 is absent.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, qty num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND qty = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND qty = 0) */
