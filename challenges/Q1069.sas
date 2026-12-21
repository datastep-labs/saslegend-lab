/* Q1069   6 kyu   The weekend edition
   Separate distributions with BY

   The newsstand sells more newspapers on Saturday. Its owner wants to know whether readers also
   choose a different mix of editions over the weekend.

   Use PROC FREQ to find the mix of editions sold on each day in work.sl_sale. The rows are in day
   order.
   Return day, edition, count and percent for observed pairs. Base each percent on all sales on that
   day alone.

   Output work.sl_result   day (number), edition (text), count (number), percent (number) */

/* Read first   Joseph J. Guido (2007)
   Guido's Guide to PROC FREQ - A Tutorial for Beginners Using the SAS System
   PDF page 4   https://saslexicon.org/NESUG/2007/ff07.pdf#page=4
   Compare the BY statement and a multiway table. Consider where the frequency calculation starts
   again for each group.
   Where does each daily frequency table begin and end? */

/* Prepared inputs */
DATA work.sl_sale;
  INPUT day edition :$4.;
  DATALINES;
1 Web
1 Book
2 Book
2 Web
2 Book
2 Book
3 Web
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   day | edition | count | percent
   1 | Book | 1 | 50
   1 | Web | 1 | 50
   2 | Book | 3 | 75
   2 | Web | 1 | 25
   3 | Web | 1 | 100
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What percentage belongs to Web on day 3?
   Run the program and open WORK.SL_RESULT in Libraries. A day with just one observed
   edition needs one row worth 100 percent.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (day num, edition CHAR(4), count num, percent num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=day = 1 AND edition = 'Book' AND count = 1 AND percent = 50) */
/* @assert row_count(work.sl_result, equals=1, where=day = 1 AND edition = 'Web' AND count = 1 AND percent = 50) */
/* @assert row_count(work.sl_result, equals=1, where=day = 2 AND edition = 'Book' AND count = 3 AND percent = 75) */
/* @assert row_count(work.sl_result, equals=1, where=day = 2 AND edition = 'Web' AND count = 1 AND percent = 25) */
/* @assert row_count(work.sl_result, equals=1, where=day = 3 AND edition = 'Web' AND count = 1 AND percent = 100) */
