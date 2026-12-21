/* Q1176   8 kyu   The parcel counter signs
   Numeric VALUE ranges and excluded endpoints

   The dispatch office is replacing a hand-painted sign above the scales. Staff need consistent
   labels for parcels that land exactly on a boundary.

   Use PROC FORMAT to label weights in work.sl_weights. A known weight under 2 is Light. A weight
   from 2 up to but excluding 5 is Medium. A weight of 5 or more is Heavy.
   Return parcel and band as text. Use Unknown for a missing weight. Keep the original table
   unchanged.

   Output work.sl_result   parcel (number), band (text) */

/* Read first   Jonas V. Bilenas (2008)
   I Can Do That with PROC FORMAT
   PDF page 3   https://support.sas.com/resources/papers/proceedings/pdfs/sgf2008/174-2008.pdf#page=3
   Follow the endpoints in the score ranges and see which label an exact boundary receives.
   Which label owns a measurement exactly on each boundary? */

/* Prepared inputs */
DATA work.sl_weights;
  INPUT parcel weight;
  DATALINES;
1 0
2 2
3 4.5
4 5
5 .
6 1.9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   parcel | band
   1 | Light
   2 | Medium
   3 | Medium
   4 | Heavy
   5 | Unknown
   6 | Light
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which label belongs to parcel 4?
   Run the program and open WORK.SL_RESULT in Libraries. Check weights just below a
   cutoff and exactly on it. Return a text field.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (parcel num, band CHAR(7));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 1 AND band = 'Light') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 2 AND band = 'Medium') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 3 AND band = 'Medium') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 4 AND band = 'Heavy') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 5 AND band = 'Unknown') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 6 AND band = 'Light') */
