/* Q1033   6 kyu   Return the discarded scans
   Recover rejected rows with DUPOUT=

   A driver swears the scanner beeps twice for the same parcel. The repair shop wants the extra
   scans, while the first scan stays on the delivery record.

   The earliest input record for each parcel in work.sl_scan is accepted. Use PROC SORT to collect
   all later scans for that parcel.
   Return parcel and scan for rejected records only. Scan numbers are identifiers and do not give
   arrival order.

   Output work.sl_result   parcel (text), scan (number) */

/* Read first   Heidi Markovitz (2006)
   Dup, Dedup, DUPOUT - New in PROC SORT
   PDF page 3   https://saslexicon.org/SESUG/2006/CC14_06.PDF#page=3
   Follow a duplicate through the sort. Identify the separate table that receives the removed rows.
   Where does the first scan go for a parcel seen three times? */

/* Prepared inputs */
DATA work.sl_scan;
  INPUT parcel :$2. scan;
  DATALINES;
S1 43
H2 18
S1 12
P3 52
S1 19
H2 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   parcel | scan
   S1 | 12
   S1 | 19
   H2 | 9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which S1 scan was accepted?
   Run the program and open WORK.SL_RESULT in Libraries. Verify that P3 never reaches
   the rejects table and both later S1 scans do.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (parcel CHAR(2), scan num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 'S1' AND scan = 12) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 'S1' AND scan = 19) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 'H2' AND scan = 9) */
