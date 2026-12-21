/* Q1155   4 kyu   A strip of three frames
   Bounded overlapping windows with POINT=

   A film restorer is looking for a brief flash between scenes. The flash could straddle any cut in
   a reel, so every three-frame view matters.

   Read work.sl_frames by position with POINT=. For every complete block of three consecutive rows,
   compute the total known light and the number of known readings. Include overlapping blocks and
   treat zero as known.
   Return start_row (the first physical row of the block), known and total. Use zero for an entirely
   missing block. Skip incomplete blocks.
   Bound every read using NOBS=. OUTPUT once per complete block and end the step with STOP.

   Output work.sl_result   start_row (number), known (number), total (number) */

/* Read first   Jingren Shi and Shiling Zhang (1999)
   Tips about Using Data Step Option Point access
   PDF page 3   https://saslexicon.org/MWSUG/1999/paper08.pdf#page=3
   Find the example that accesses a block by starting at a selected position. Work out its last
   permissible observation number.
   How far from the final observation can a complete window begin? */

/* Prepared inputs */
DATA work.sl_frames;
  INPUT light;
  DATALINES;
4
.
.
.
0
9
3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   start_row | known | total
   1 | 1 | 4
   2 | 0 | 0
   3 | 1 | 0
   4 | 2 | 9
   5 | 3 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How many complete windows can start in a seven-row strip?
   Trace the requested observation number before each direct read. Check that the all-
   missing window and the window containing only a real zero have different counts.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (start_row num, known num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=start_row = 1 AND known = 1 AND total = 4) */
/* @assert row_count(work.sl_result, equals=1, where=start_row = 2 AND known = 0 AND total = 0) */
/* @assert row_count(work.sl_result, equals=1, where=start_row = 3 AND known = 1 AND total = 0) */
/* @assert row_count(work.sl_result, equals=1, where=start_row = 4 AND known = 2 AND total = 9) */
/* @assert row_count(work.sl_result, equals=1, where=start_row = 5 AND known = 3 AND total = 12) */
