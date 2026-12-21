/* Q1208   6 kyu   A second delivery of ice
   Lost sales and a running stock balance

   A fisherman sells bags of ice on the quay. A disappointed boat leaves immediately for another
   harbor. Tomorrow’s delivery cannot bring that customer back.

   The stand in work.sl_ice opens empty. Read days in order. Deliveries arrive before sales and
   unsold bags carry forward. Buyers whose demand exceeds stock leave for good.
   Return day, sold, closing and lost for each day. Closing is stock left that evening. Lost is the
   number of unfilled requests on that day only.

   Output work.sl_result   day (number), sold (number), closing (number), lost (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 8.3. The case and data are original to SASLegend. */

/* Read first   D. Thomas Taylor (1997)
   Inventory Optimization and SAS
   PDF page 1   https://saslexicon.org/SCSUG/1997/SCSUG97031.pdf#page=1
   Taylor opens with the difficulty of keeping stock on hand when demand is intermittent.
   What will the next delivery have to cover if a disappointed customer never returns? */

/* Prepared inputs */
DATA work.sl_ice;
  INPUT day arrival demand;
  DATALINES;
1 13 8
2 2 9
3 11 7
4 0 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   day | sold | closing | lost
   1 | 8 | 5 | 0
   2 | 7 | 0 | 2
   3 | 7 | 4 | 0
   4 | 4 | 0 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many bags are available just before sales on day 2?
   Run the program and open WORK.SL_RESULT in Libraries. On each day, sales plus closing
   stock must equal opening stock plus arrivals.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (day num, sold num, closing num, lost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=day = 1 AND sold = 8 AND closing = 5 AND lost = 0) */
/* @assert row_count(work.sl_result, equals=1, where=day = 2 AND sold = 7 AND closing = 0 AND lost = 2) */
/* @assert row_count(work.sl_result, equals=1, where=day = 3 AND sold = 7 AND closing = 4 AND lost = 0) */
/* @assert row_count(work.sl_result, equals=1, where=day = 4 AND sold = 4 AND closing = 0 AND lost = 2) */
