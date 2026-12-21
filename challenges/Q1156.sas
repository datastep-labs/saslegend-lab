/* Q1156   6 kyu   The requested swatches
   Sequential requests and a direct lookup

   An interior designer wants fabric samples in the order a client requested them. One shade may
   need to appear twice, beside two different neighbors.

   Read work.sl_requests in sequence. For each request, use a second SET with POINT= to fetch the
   numbered observation from work.sl_colors. All requested positions are valid positive integers.
   Return request and color. The same color may be requested more than once. Let the sequential
   request table control when the step ends.

   Output work.sl_result   request (number), color (text) */

/* Read first   Renu Gehring (2009)
   Multiple Set Statements in a Data Step: A Powerful Technique for Combining and Aggregating
   Complex Data
   PDF page 6   https://saslexicon.org/PNWSUG/2009/Gehring__Renu_-_Multiple_Set_Statements_in_a_Data_Step.pdf#page=6
   Trace the record number that links separate inputs. Watch which operation controls the number of
   rows written.
   If two requests give the same physical position, how many rows are needed? */

/* Prepared inputs */
DATA work.sl_requests;
  INPUT request pick;
  DATALINES;
1 3
2 1
3 3
4 2
;
RUN;

DATA work.sl_colors;
  INPUT color :$6.;
  DATALINES;
Amber
Teal
Indigo
Pearl
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   request | color
   1 | Indigo
   2 | Amber
   3 | Indigo
   4 | Teal
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What color does the third request receive?
   Trace the requested observation number before each direct read. Check that four
   request rows survive even though only three distinct colors are used.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (request num, color CHAR(6));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=request = 1 AND color = 'Indigo') */
/* @assert row_count(work.sl_result, equals=1, where=request = 2 AND color = 'Amber') */
/* @assert row_count(work.sl_result, equals=1, where=request = 3 AND color = 'Indigo') */
/* @assert row_count(work.sl_result, equals=1, where=request = 4 AND color = 'Teal') */
