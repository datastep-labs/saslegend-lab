/* Q1207   7 kyu   A cart between two stalls
   Rebalancing stock without losing sales

   The flower sellers share a handcart. The pier stall has extra stems of some varieties while
   customers at the gate are walking away empty-handed.

   For each flower in work.sl_stems, the pier has stock and expects need sales. The gate has ready
   stems and expects orders sales. The cart holds up to space stems of this variety on its own trip.
   Send surplus from the pier to the gate only. Keep enough for pier sales, avoid sending more than
   the gate lacks and fill as many gate orders as possible. Return flower, send and lost, the unmet
   gate orders after the trip.

   Output work.sl_result   flower (text), send (number), lost (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.3. The case and data are original to SASLegend. */

/* Read first   D. Thomas Taylor (1997)
   Inventory Optimization and SAS
   PDF page 5   https://saslexicon.org/SCSUG/1997/SCSUG97031.pdf#page=5
   A retail example shows how stores can have inventory in the wrong places.
   How much of a stock problem can a transfer solve without buying anything? */

/* Prepared inputs */
DATA work.sl_stems;
  INPUT flower :$6. stock need ready orders space;
  DATALINES;
Rose 40 22 5 17 10
Iris 17 20 9 12 8
Lily 28 20 9 12 6
Tulip 19 13 14 12 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   flower | send | lost
   Rose | 10 | 2
   Iris | 0 | 3
   Lily | 3 | 0
   Tulip | 0 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the gate’s shortage of roses before the cart leaves?
   Run the program and open WORK.SL_RESULT in Libraries. For a variety already
   oversupplied at the gate, both reported values must be zero.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (flower CHAR(6), send num, lost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=flower = 'Rose' AND send = 10 AND lost = 2) */
/* @assert row_count(work.sl_result, equals=1, where=flower = 'Iris' AND send = 0 AND lost = 3) */
/* @assert row_count(work.sl_result, equals=1, where=flower = 'Lily' AND send = 3 AND lost = 0) */
/* @assert row_count(work.sl_result, equals=1, where=flower = 'Tulip' AND send = 0 AND lost = 0) */
