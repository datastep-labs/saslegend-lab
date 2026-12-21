/* Q1104   6 kyu   Two kinds of label
   OUTER UNION CORR and unmatched fields

   A shop has started offering collection alongside postage. Support staff want a single dispatch
   log that still shows the details unique to each service.

   Use PROC SQL to stack work.sl_post and work.sl_pick into one shipment log. Keep each event
   separately and align the shared field parcel by name.
   Return parcel, zip and desk. Leave fields absent from a source blank. A matching parcel does not
   merge the events.

   Output work.sl_result   parcel (text), zip (text), desk (text) */

/* Read first   Howard Schreier (2006)
   SQL Set Operators: So Handy Venn You Need Them
   PDF page 9   https://support.sas.com/resources/papers/proceedings/proceedings/sugi31/242-31.pdf#page=9
   Trace an unpaired variable through an OUTER UNION. Identify which columns stay in the output and
   how unmatched fields are filled.
   How many rows should a parcel with both a postal and a pickup event produce? */

/* Prepared inputs */
DATA work.sl_post;
  INPUT parcel :$1. zip :$5.;
  DATALINES;
A 00310
B 44110
;
RUN;

DATA work.sl_pick;
  INPUT desk :$3. parcel :$1.;
  DATALINES;
Jet B
Oak C
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   parcel | zip | desk
   A | 00310 | (blank)
   B | 44110 | (blank)
   B | (blank) | Jet
   C | (blank) | Oak
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many result rows describe parcel B?
   Run the program and open WORK.SL_RESULT in Libraries. Keep the leading zeros in the
   zip and leave the inapplicable field blank on every event.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (parcel CHAR(1), zip CHAR(5), desk CHAR(3));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 'A' AND zip = '00310' AND desk = '') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 'B' AND zip = '44110' AND desk = '') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 'B' AND zip = '' AND desk = 'Jet') */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 'C' AND zip = '' AND desk = 'Oak') */
