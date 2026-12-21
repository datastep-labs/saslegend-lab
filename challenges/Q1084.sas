/* Q1084   5 kyu   The weight bracket
   Range joins with inclusive endpoints

   Two postage bands meet at the edge of a scale reading. A clerk needs a reliable answer for
   parcels that land exactly on a limit.

   Use PROC SQL to match each parcel in work.sl_weight to a band in work.sl_bands. The weight must
   lie between lo and hi, including both endpoints.
   Return parcel and fee for matched weights only. The bands do not overlap. Exclude unknown
   weights.

   Output work.sl_result   parcel (number), fee (number) */

/* Read first   Jack Shoemaker (1994)
   Fuzzy Joins Using SQL
   PDF page 7   https://saslexicon.org/NESUG/1994/NESUG94014.pdf#page=7
   Look for a value tested against the two endpoints of a range. Consider what happens on the exact
   boundary.
   Which key comparison can admit a value that does not equal either endpoint? */

/* Prepared inputs */
DATA work.sl_weight;
  INPUT parcel kg;
  DATALINES;
1 0
2 5
3 6
4 14
5 21
6 .
;
RUN;

DATA work.sl_bands;
  INPUT lo hi fee;
  DATALINES;
0 5 2
6 10 4
11 20 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   parcel | fee
   1 | 2
   2 | 2
   3 | 4
   4 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which fee applies to 5 kg?
   Run the program and open WORK.SL_RESULT in Libraries. Inspect the pair on either side
   of the first boundary, then the weight above all bands.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (parcel num, fee num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 1 AND fee = 2) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 2 AND fee = 2) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 3 AND fee = 4) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 4 AND fee = 7) */
