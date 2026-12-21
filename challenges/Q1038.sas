/* Q1038   7 kyu   The missing shift
   Numeric ID values with a prefix

   A depot missed its second roll call. When the third count arrives, the night manager needs to see
   exactly which shift went unrecorded.

   Use PROC TRANSPOSE to turn the numbered shifts in work.sl_crew into columns s1, s2 and s3 for
   each depot.
   Return depot and those three counts. Leave an unreported shift missing. Keep a reported zero.

   Output work.sl_result   depot (text), s1 (number), s2 (number), s3 (number) */

/* Read first   Michael S. Zdeb (2006)
   An Introduction to Reshaping (TRANSPOSE) and Combining (MATCH-MERGE) SAS Data Sets
   PDF page 6   https://saslexicon.org/NESUG/2006/hw09.pdf#page=6
   Compare a sequential suffix with a suffix taken from an actual time value. The two can differ
   when a period is absent.
   Which shift would appear under the wrong heading if you numbered only the observations present? */

/* Prepared inputs */
DATA work.sl_crew;
  INPUT depot :$1. shift boxes;
  DATALINES;
A 1 7
A 3 2
B 1 0
B 2 8
B 3 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   depot | s1 | s2 | s3
   A | 7 | . | 2
   B | 0 | 8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What goes in s2 for depot A?
   Run the program and open WORK.SL_RESULT in Libraries. Check that depot A has a gap
   and that B still has its zero.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (depot CHAR(1), s1 num, s2 num, s3 num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=depot = 'A' AND s1 = 7 AND s2 = . AND s3 = 2) */
/* @assert row_count(work.sl_result, equals=1, where=depot = 'B' AND s1 = 0 AND s2 = 8 AND s3 = 1) */
