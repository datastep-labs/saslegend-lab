/* Q1170   3 kyu   The compact archive index
   Hash pointers and on-demand row retrieval

   The archive contains years of revisions to long documents. The clerk has space for a pocket index
   and wants to go straight to the current copy.

   Work.sl_archive contains successive revisions of a document. The last physical occurrence of a
   key is the current record. Build a hash that maps each key to that observation number. Store only
   the position as hash data.
   Read work.sl_fetch in sequence. For each match, use a separate SET with POINT= to retrieve the
   current archive row. Follow only valid positions and let the request stream terminate the step.
   Return request, label and pages. If the key is absent return a blank label and missing pages. The
   same key may be requested again.

   Output work.sl_result   request (number), label (text), pages (number) */

/* Read first   Paul M. Dorfman and Lessia S. Shajenko (2011)
   Hash + Point = Key
   PDF page 4   https://saslexicon.org/NESUG/2011/ld01.pdf#page=4
   Trace the step from a saved record identifier to a direct read. Notice what the lookup needs to
   keep in memory.
   What is the smallest value a hash needs to remember if the detailed record stays in the archive? */

/* Prepared inputs */
DATA work.sl_archive;
  INPUT doc :$1. label :$5. pages;
  DATALINES;
A Clay 8
B Salt 2
A Dune 6
C Stone 4
B Sky 0
;
RUN;

DATA work.sl_fetch;
  INPUT request doc :$1.;
  DATALINES;
1 A
2 D
3 B
4 C
5 A
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   request | label | pages
   1 | Dune | 6
   2 | (blank) | .
   3 | Sky | 0
   4 | Stone | 4
   5 | Dune | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which archive position should the index store for document B?
   Pause after a read. Check that the missing key after request 1 inherits nothing and
   the current B record keeps zero pages.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (request num, label CHAR(5), pages num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=request = 1 AND label = 'Dune' AND pages = 6) */
/* @assert row_count(work.sl_result, equals=1, where=request = 2 AND label = '' AND pages = .) */
/* @assert row_count(work.sl_result, equals=1, where=request = 3 AND label = 'Sky' AND pages = 0) */
/* @assert row_count(work.sl_result, equals=1, where=request = 4 AND label = 'Stone' AND pages = 4) */
/* @assert row_count(work.sl_result, equals=1, where=request = 5 AND label = 'Dune' AND pages = 6) */
