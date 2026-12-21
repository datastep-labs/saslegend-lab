/* Q1074   7 kyu   The small parcel bands
   Ordered conditions in a searched CASE

   A weighing scale has gone offline at the post office. The clerk wants parcels with no reading
   held for another weighing before anyone sticks on postage.

   Use PROC SQL to classify grams in work.sl_pack. Assign Unknown for a missing weight, Letter for a
   known weight at most 50, Packet for 51 through 500 and Box above 500.
   Return id and band. All supplied weights are whole grams.

   Output work.sl_result   id (number), band (text) */

/* Read first   Kirk Paul Lafler (2011)
   Conditional Processing Using the Case Expression in PROC SQL
   PDF page 5   https://saslexicon.org/WUSS/2011/2011-00167-coders-Papers_Lafler_K_72492.pdf#page=5
   Compare the searched CASE example with a simple value lookup. Consider which conditions overlap
   and which one should take priority.
   Why does the position of the Unknown rule matter in SAS? */

/* Prepared inputs */
DATA work.sl_pack;
  INPUT id grams;
  DATALINES;
1 .
2 50
3 51
4 500
5 501
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | band
   1 | Unknown
   2 | Letter
   3 | Packet
   4 | Packet
   5 | Box
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which band includes exactly 500 grams?
   Run the program and open WORK.SL_RESULT in Libraries. Check both sides of each cutoff
   and make sure a dot never gets a delivery band.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, band CHAR(8));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND band = 'Unknown') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'Letter') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'Packet') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'Packet') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'Box') */
