/* Q1195   4 kyu   A quietly missing record
   Detecting additions, removals and changed IDs

   The new directory contains about as many entries as the old one. A reader still swears a familiar
   entry has disappeared.

   The old release work.sl_prior and new release work.sl_current each contain unique IDs sorted in
   ascending order. Compare them by ID with PROC COMPARE. The two tables can have the same number of
   rows while containing different IDs.
   Return id and status for every discrepancy. Use Removed if only the old row exists, Added if only
   the new row exists and Changed if the same id has a different units value. Exclude unchanged
   matches.
   Detect membership separately from the value itself. Zero and missing are both legitimate stored
   values.

   Output work.sl_result   id (number), status (text) */

/* Read first   Joshua M. Horstman and Roger D. Muller (2013)
   Don't Get Blindsided by PROC COMPARE
   PDF page 6   https://saslexicon.org/MWSUG/2013/MWSUG-2013-RF11.pdf#page=6
   Horstman and Muller show that matching rows can agree even when the sets of IDs differ. Count the
   observations unique to each input.
   What can an equal row count hide when each release has one unmatched key? */

/* Prepared inputs */
DATA work.sl_prior;
  INPUT id units;
  DATALINES;
1 7
2 .
3 4
5 0
6 1
;
RUN;

DATA work.sl_current;
  INPUT id units;
  DATALINES;
1 7
3 6
4 .
5 0
6 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | status
   2 | Removed
   3 | Changed
   4 | Added
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How should the missing units on id 4 be classified?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the two missing
   measurements on different IDs become two separate discrepancies.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, status CHAR(7));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND status = 'Removed') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND status = 'Changed') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND status = 'Added') */
