/* Q1064   6 kyu   The request charts
   ORDER=FREQ and an explicit position

   The radio host is due on air in a minute. She has a pile of listener requests and needs the chart
   with the most popular song first.

   Use PROC FREQ to put the songs in work.sl_radio in order of decreasing request count. No two
   songs have equal counts.
   Return song, requests and place, starting at 1 for the most requested song.

   Output work.sl_result   song (text), requests (number), place (number) */

/* Read first   Jonathan Kerman (2010)
   Ordering PROC FREQ around
   PDF page 3   https://saslexicon.org/NESUG/2010/cc16.pdf#page=3
   Watch which category moves to the top when frequency determines the order. Compare it with the
   first category in the raw input.
   Which order should a frequency table use for a popularity chart? */

/* Prepared inputs */
DATA work.sl_radio;
  INPUT song :$5.;
  DATALINES;
Dusk
Echo
Rise
Rise
Echo
Rise
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   song | requests | place
   Rise | 3 | 1
   Echo | 2 | 2
   Dusk | 1 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which song has place 1?
   Run the program and open WORK.SL_RESULT in Libraries. Compare the first input song
   with the song at the top of the chart.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (song CHAR(5), requests num, place num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=song = 'Rise' AND requests = 3 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=song = 'Echo' AND requests = 2 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=song = 'Dusk' AND requests = 1 AND place = 3) */
