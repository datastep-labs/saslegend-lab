/* Q1029   6 kyu   The map drawer
   Numeric collation inside text

   A surveyor needs the next map along the ridge. The new filing system has put sheet 10 between
   sheets 1 and 2.

   Use PROC SORT to put the labels in work.sl_maps into natural order. Compare the letter first,
   then the whole number following it.
   Labels are one uppercase letter followed by digits. Return label and slot, numbered from 1.

   Output work.sl_result   label (text), slot (number) */

/* Read first   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 5   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=5
   Compare the positions of text labels containing one and two digits. Follow how numeric collation
   treats a run of digits.
   How would a character comparison place A12 relative to A3? */

/* Prepared inputs */
DATA work.sl_maps;
  INPUT label :$8.;
  DATALINES;
A12
B2
A3
B11
A1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   label | slot
   A1 | 1
   A3 | 2
   A12 | 3
   B2 | 4
   B11 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which label follows A1 in the drawer?
   Run the program and open WORK.SL_RESULT in Libraries. Check both B labels as well. A
   one-digit number can precede a two-digit number.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (label CHAR(8), slot num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=label = 'A1' AND slot = 1) */
/* @assert row_count(work.sl_result, equals=1, where=label = 'A3' AND slot = 2) */
/* @assert row_count(work.sl_result, equals=1, where=label = 'A12' AND slot = 3) */
/* @assert row_count(work.sl_result, equals=1, where=label = 'B2' AND slot = 4) */
/* @assert row_count(work.sl_result, equals=1, where=label = 'B11' AND slot = 5) */
