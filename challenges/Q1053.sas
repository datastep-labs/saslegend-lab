/* Q1053   5 kyu   The meaning of a blank
   Reading _TYPE_ with CHARTYPE

   Rain washed the plot numbers off several crates. A farmer needs to tell the harvest from those
   crates apart from totals covering the whole farm.

   Use PROC SUMMARY on work.sl_crop to total kg overall, by plot alone and by plot with crop. A
   missing plot is a real level.
   Return plot, crop, mask and kg_total. Make mask a two-character string. Its first digit is 1 when
   plot is active, its second is 1 when crop is active. Otherwise use 0.

   Output work.sl_result   plot (text), crop (text), mask (text), kg_total (number) */

/* Read first   Susmita Pattnaik (2012)
   Proc Summary Options Beyond The Basics
   PDF page 4   https://saslexicon.org/SESUG/2012/BB-12.pdf#page=4
   Read the character version of _TYPE_ from left to right. Match each position to the order of the
   CLASS variables.
   How can the same visible blanks mean two different things? */

/* Prepared inputs */
DATA work.sl_crop;
  INPUT plot :$1. crop :$1. kg;
  DATALINES;
A P 4
A R 3
. R 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   plot | crop | mask | kg_total
   (blank) | (blank) | 00 | 9
   A | (blank) | 10 | 7
   (blank) | (blank) | 10 | 2
   A | P | 11 | 4
   A | R | 11 | 3
   (blank) | R | 11 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which mask identifies the subtotal for the unknown plot?
   Run the program and open WORK.SL_RESULT in Libraries. Locate the two rows with both
   label cells blank. Their masks must differ.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (plot CHAR(1), crop CHAR(1), mask CHAR(2), kg_total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=plot = '' AND crop = '' AND mask = '00' AND kg_total = 9) */
/* @assert row_count(work.sl_result, equals=1, where=plot = 'A' AND crop = '' AND mask = '10' AND kg_total = 7) */
/* @assert row_count(work.sl_result, equals=1, where=plot = '' AND crop = '' AND mask = '10' AND kg_total = 2) */
/* @assert row_count(work.sl_result, equals=1, where=plot = 'A' AND crop = 'P' AND mask = '11' AND kg_total = 4) */
/* @assert row_count(work.sl_result, equals=1, where=plot = 'A' AND crop = 'R' AND mask = '11' AND kg_total = 3) */
/* @assert row_count(work.sl_result, equals=1, where=plot = '' AND crop = 'R' AND mask = '11' AND kg_total = 2) */
