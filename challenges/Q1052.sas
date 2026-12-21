/* Q1052   6 kyu   The two margins
   Separate one-way summaries with WAYS

   The theatre needs one seat count for the ushers on each floor and another for the producer of
   each show. Both are waiting for the same report.

   Use PROC SUMMARY to summarize seats in work.sl_seats once by floor and separately by show.
   Include no grand total or individual floor and show combinations.
   Return floor, show and booked. Leave the unused key blank on each row.

   Output work.sl_result   floor (text), show (text), booked (number) */

/* Read first   Christianna S. Williams (2008)
   Any WAY you Want it: Getting the Right TYPEs of Observations Out of PROC SUMMARY or MEANS
   PDF page 4   https://support.sas.com/resources/papers/proceedings/pdfs/sgf2008/087-2008.pdf#page=4
   Trace WAYS 1 through the output. Check how many CLASS variables are active on any single row.
   How many keys should be populated on a single row of this report? */

/* Prepared inputs */
DATA work.sl_seats;
  INPUT floor :$1. show :$1. seats;
  DATALINES;
G M 5
G E 1
U E 3
U M 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   floor | show | booked
   G | (blank) | 6
   U | (blank) | 7
   (blank) | M | 9
   (blank) | E | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is booked on the row for show M?
   Run the program and open WORK.SL_RESULT in Libraries. Add rows for floors only, then
   rows for shows only. The sums should agree.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (floor CHAR(1), show CHAR(1), booked num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=floor = 'G' AND show = '' AND booked = 6) */
/* @assert row_count(work.sl_result, equals=1, where=floor = 'U' AND show = '' AND booked = 7) */
/* @assert row_count(work.sl_result, equals=1, where=floor = '' AND show = 'M' AND booked = 9) */
/* @assert row_count(work.sl_result, equals=1, where=floor = '' AND show = 'E' AND booked = 4) */
