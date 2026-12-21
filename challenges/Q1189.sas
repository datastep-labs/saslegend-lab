/* Q1189   6 kyu   New headings on a copy
   PROC DATASETS MODIFY and RENAME

   A partner has changed the headings it accepts. The shipper must supply the new layout and keep
   the original manifest intact for customs.

   Create work.sl_result as a copy of work.sl_manifest. Use PROC DATASETS to rename the variables in
   that copy without rewriting the rows again. Replace old_id with shipment and old_fee with fee.
   Keep port unchanged. Return shipment, fee and port for every row. The original table must retain
   its old column names.

   Output work.sl_result   shipment (number), fee (number), port (text) */

/* Read first   Lisa M. Davis (2000)
   The Power of PROC DATASETS
   PDF page 3   https://saslexicon.org/SESUG/2000/p-303.pdf#page=3
   Davis distinguishes the name of the data set from the names of variables inside it. Look for
   RENAME under MODIFY.
   Which object should MODIFY name when the original data must remain available? */

/* Prepared inputs */
DATA work.sl_manifest;
  INPUT old_id old_fee port :$3.;
  DATALINES;
51 8 AMS
52 0 BER
53 . MAD
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   shipment | fee | port
   51 | 8 | AMS
   52 | 0 | BER
   53 | . | MAD
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What happens to the zero on shipment 52 when its field is renamed?
   Run the program and open WORK.SL_RESULT in Libraries. Verify that the old names
   disappear only from the copy and the blank fee remains missing.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (shipment num, fee num, port CHAR(3));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=shipment = 51 AND fee = 8 AND port = 'AMS') */
/* @assert row_count(work.sl_result, equals=1, where=shipment = 52 AND fee = 0 AND port = 'BER') */
/* @assert row_count(work.sl_result, equals=1, where=shipment = 53 AND fee = . AND port = 'MAD') */
