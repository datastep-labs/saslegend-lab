/* Q1039   6 kyu   The unlabeled spare
   Character values and gaps

   The repair crew opens every kit before a trip. A missing spare needs an empty space on the
   checklist so someone remembers to pack it.

   Use PROC TRANSPOSE to reshape work.sl_kit to one row per kit. Each role names a column and part
   supplies its text.
   Return kit, main and spare. Leave unreported roles blank. A part code can start with zero.

   Output work.sl_result   kit (text), main (text), spare (text) */

/* Read first   Russell M. Lavery (2007)
   An Animated Guide: PROC TRANSPOSE
   PDF page 9   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/234-2007.pdf#page=9
   Study the missing week in the example. Consider what happens if a period is present in some
   groups but absent from others.
   Which blank tells you the part was never reported? */

/* Prepared inputs */
DATA work.sl_kit;
  INPUT kit :$2. role :$5. part :$6.;
  DATALINES;
K1 main 0042
K1 spare A7
K2 main 0002
K3 spare XL
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   kit | main | spare
   K1 | 0042 | A7
   K2 | 0002 | (blank)
   K3 | (blank) | XL
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What should main contain for K2?
   Run the program and open WORK.SL_RESULT in Libraries. Compare the two incomplete
   kits. Each one is missing a different role.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (kit CHAR(2), main CHAR(6), spare CHAR(6));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=kit = 'K1' AND main = '0042' AND spare = 'A7') */
/* @assert row_count(work.sl_result, equals=1, where=kit = 'K2' AND main = '0002' AND spare = '') */
/* @assert row_count(work.sl_result, equals=1, where=kit = 'K3' AND main = '' AND spare = 'XL') */
