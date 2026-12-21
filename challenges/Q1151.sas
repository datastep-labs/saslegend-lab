/* Q1151   7 kyu   Last page first
   POINT= and NOBS= on a physical SAS table

   The printer ran out of paper on the final page. The operator wants to reprint just that page
   without sending the entire job again.

   Read only the final observation of work.sl_pages with POINT=. Use NOBS= to find the number of
   observations. The prepared table is nonempty and has no deleted rows.
   Return page_id and words. The final row means physical position, regardless of page_id. Use
   explicit OUTPUT followed by STOP because a direct read alone does not end this DATA step.

   Output work.sl_result   page_id (number), words (number) */

/* Read first   Jingren Shi and Shiling Zhang (1999)
   Tips about Using Data Step Option Point access
   PDF page 2   https://saslexicon.org/MWSUG/1999/paper08.pdf#page=2
   Compare reading the last observation with taking a systematic sample. Trace how the starting
   position and interval select records.
   Why can the last page in storage have a smaller identifier than an earlier page? */

/* Prepared inputs */
DATA work.sl_pages;
  INPUT page_id words;
  DATALINES;
41 380
12 240
63 771
20 256
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   page_id | words
   20 | 256
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What observation number locates the last stored page?
   Trace the requested observation number before each direct read. Check that one row is
   written before the step stops. A direct read has no sequential end signal.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (page_id num, words num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=page_id = 20 AND words = 256) */
