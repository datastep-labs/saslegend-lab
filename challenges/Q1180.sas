/* Q1180   4 kyu   Read back the tariff
   Round trip through CNTLIN and CNTLOUT

   The tariff book has been loaded into the billing system. An auditor wants to read back the ranges
   the system actually stored and count the units they cover.

   Use the closed integer ranges in work.sl_rates to build a numeric PROC FORMAT lookup named
   sltariff with CNTLIN=. Each label names a tariff and every endpoint is included.
   Read that format back into a table with CNTLOUT=. Select only sltariff, since other formats may
   exist in WORK. From its stored definitions return tariff, first_unit, last_unit and covered (the
   count of whole units in that range).
   Return all three measures as numbers. The endpoints in the input are nonnegative and the
   intervals do not overlap.

   Output work.sl_result   tariff (text), first_unit (number), last_unit (number), covered (number) */

/* Read first   Jonas V. Bilenas (2008)
   I Can Do That with PROC FORMAT
   PDF page 11   https://support.sas.com/resources/papers/proceedings/pdfs/sgf2008/174-2008.pdf#page=11
   Follow the conversion of a stored format into a data set that can be inspected or edited.
   Why does a range containing a single integer still cover one unit? */

/* Prepared inputs */
DATA work.sl_rates;
  INPUT lo hi name :$5.;
  DATALINES;
0 2 Mini
3 8 Basic
9 9 Max
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   tariff | first_unit | last_unit | covered
   Mini | 0 | 2 | 3
   Basic | 3 | 8 | 6
   Max | 9 | 9 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many distinct integers belong to the Basic tariff?
   Run the program and open WORK.SL_RESULT in Libraries. Check the one-unit tariff and
   verify that the result contains no other formats from this session.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (tariff CHAR(5), first_unit num, last_unit num, covered num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=tariff = 'Mini' AND first_unit = 0 AND last_unit = 2 AND covered = 3) */
/* @assert row_count(work.sl_result, equals=1, where=tariff = 'Basic' AND first_unit = 3 AND last_unit = 8 AND covered = 6) */
/* @assert row_count(work.sl_result, equals=1, where=tariff = 'Max' AND first_unit = 9 AND last_unit = 9 AND covered = 1) */
