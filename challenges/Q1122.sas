/* Q1122   8 kyu   Three return labels
   Character arrays and in-place edits

   Returns arrive with as many as three labels. One depot prints NA on an unused label, which keeps
   sending parcels to an imaginary destination.

   Use a character array to clean label1 through label3 in work.sl_returns. Uppercase each label and
   replace the code NA in any letter case with a blank.
   Return parcel and all three label columns. Keep any labels that were already blank.

   Output work.sl_result   parcel (number), label1 (text), label2 (text), label3 (text) */

/* Read first   Ronald Cody (1990)
   Working with Arrays
   PDF page 5   https://saslexicon.org/NESUG/1990/NESUG90018.pdf#page=5
   Consider how Cody declares character arrays and how the variables in a list acquire their type.
   How can you apply the same change to three named text fields? */

/* Prepared inputs */
DATA work.sl_returns;
  INPUT parcel label1 :$5. label2 :$5. label3 :$5.;
  DATALINES;
1 ok nA amber
2 . tea no
3 NA na .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   parcel | label1 | label2 | label3
   1 | OK | (blank) | AMBER
   2 | (blank) | TEA | NO
   3 | (blank) | (blank) | (blank)
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which label does parcel 1 keep in its last position?
   Pause after a read. Check that parcel 3 keeps its row even with three blank labels.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (parcel num, label1 CHAR(5), label2 CHAR(5), label3 CHAR(5));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 1 AND label1 = 'OK' AND label2 = '' AND label3 = 'AMBER') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 2 AND label1 = '' AND label2 = 'TEA' AND label3 = 'NO') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 3 AND label1 = '' AND label2 = '' AND label3 = '') */
