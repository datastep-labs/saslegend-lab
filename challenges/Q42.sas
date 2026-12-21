/* Q42   8 kyu   Last stop
   Reverse SCAN

   The sound engineer has a folder full of recordings and a cue sheet that shows only file names.
   Some paths came from a machine that doubled the separators.

   Extract the final nonempty component of each slash-separated path into leaf. Treat repeated
   slashes as one separator. A filename by itself is already a leaf.

   Output work.sl_result   id (number), leaf (text) */

/* Read first   Ron Cody (2007)
   An Introduction to SAS Character Functions
   PDF page 8   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/217-2007.pdf#page=8
   Read the word numbers from both ends of a string. Decide exactly which characters can separate
   two parts.
   How does the direction of a scan change which delimiter matters? */

/* Prepared inputs */
DATA work.sl_paths;
  INPUT id path :$42.;
  DATALINES;
1 root/deck/report.csv
2 note.txt
3 a//b/c/run.sas
4 raw/q
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | leaf
   1 | report.csv
   2 | note.txt
   3 | run.sas
   4 | q
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_paths?
   If you use a DATA step, stop just after reading the first observation. Watch id, path
   as you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=id leaf);
  SET work.sl_paths;
  LENGTH leaf $42;
  CALL MISSING(leaf);
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND leaf = 'report.csv') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND leaf = 'note.txt') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND leaf = 'run.sas') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND leaf = 'q') */
