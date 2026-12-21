/* Q1061   8 kyu   The bike rack census
   One-way counts and percentages

   A bicycle hire shop orders touch-up paint once a year. The owner has sent an apprentice to count
   the colors out on the racks.

   Use PROC FREQ to summarize bike color in work.sl_bikes. Each row represents one bicycle.
   Return color, count and percent. Express percent on a 0 to 100 scale.

   Output work.sl_result   color (text), count (number), percent (number) */

/* Read first   AnnMaria De Mars (2015)
   Yes, PROC FREQ does that!
   PDF page 2   https://www.wuss.org/proceedings/2015/wuss2015.058.st.pdf#page=2
   Find COUNT and PERCENT in the saved frequency table. Check whether each percentage describes the
   whole sample or just the retained rows.
   How many bikes are represented by a frequency of two? */

/* Prepared inputs */
DATA work.sl_bikes;
  INPUT color :$6.;
  DATALINES;
Blue
Rust
Blue
Grey
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   color | count | percent
   Blue | 2 | 50
   Grey | 1 | 25
   Rust | 1 | 25
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What percent of the bikes are Blue?
   Run the program and open WORK.SL_RESULT in Libraries. Counts should add up to four
   and percentages should add up to 100.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (color CHAR(6), count num, percent num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=color = 'Blue' AND count = 2 AND percent = 50) */
/* @assert row_count(work.sl_result, equals=1, where=color = 'Grey' AND count = 1 AND percent = 25) */
/* @assert row_count(work.sl_result, equals=1, where=color = 'Rust' AND count = 1 AND percent = 25) */
