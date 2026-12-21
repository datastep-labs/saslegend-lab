/* Q1065   5 kyu   The repeat requests
   Filtering a saved frequency table

   The help desk can record only a few tutorials. Its editor wants to cover recurring questions and
   say how much of the inbox they account for.

   Use PROC FREQ to find topics in work.sl_help with at least two requests. Show each retained
   topic’s share of all requests, including the ones for single-use topics.
   Return topic, count and percent on a 0 to 100 scale. Do not recalculate shares after dropping
   topics.

   Output work.sl_result   topic (text), count (number), percent (number) */

/* Read first   AnnMaria De Mars (2015)
   Yes, PROC FREQ does that!
   PDF page 1   https://www.wuss.org/proceedings/2015/wuss2015.058.st.pdf#page=1
   Look at where the output filter is placed. Decide when a count becomes available for filtering.
   At which point is the frequency count available for deciding which rows to keep? */

/* Prepared inputs */
DATA work.sl_help;
  INPUT topic :$6.;
  DATALINES;
Zip
Map
Pay
Map
Ink
Zip
Map
Map
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   topic | count | percent
   Zip | 2 | 25
   Map | 4 | 50
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What should the two displayed percentages sum to?
   Run the program and open WORK.SL_RESULT in Libraries. A topic exactly at two requests
   qualifies and retains its share of the whole queue.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (topic CHAR(6), count num, percent num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=topic = 'Zip' AND count = 2 AND percent = 25) */
/* @assert row_count(work.sl_result, equals=1, where=topic = 'Map' AND count = 4 AND percent = 50) */
