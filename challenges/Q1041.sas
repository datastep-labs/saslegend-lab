/* Q1041   7 kyu   A longer forecast
   Wide to long with NAME=

   The wind forecast still arrives on a two-column form. A new radio service can broadcast only one
   station and time period per bulletin.

   Use PROC TRANSPOSE to convert the two forecast columns in work.sl_wind to separate rows for each
   station.
   Return station, period and speed. Use the lowercase source names dawn and dusk for period. Keep
   missing speeds.

   Output work.sl_result   station (text), period (text), speed (number) */

/* Read first   Russell M. Lavery (2007)
   An Animated Guide: PROC TRANSPOSE
   PDF page 12   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/234-2007.pdf#page=12
   Follow a source variable name as it becomes a value. Look at the role of NAME= when several
   variables are stacked.
   What should become the value of period? */

/* Prepared inputs */
DATA work.sl_wind;
  INPUT station :$1. dawn dusk;
  DATALINES;
A 4 9
B . 3
C 0 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   station | period | speed
   A | dawn | 4
   A | dusk | 9
   B | dawn | .
   B | dusk | 3
   C | dawn | 0
   C | dusk | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many rows should the forecast contain?
   Run the program and open WORK.SL_RESULT in Libraries. Count two rows per station,
   including B where one reading is absent.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (station CHAR(1), period CHAR(8), speed num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND period = 'dawn' AND speed = 4) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND period = 'dusk' AND speed = 9) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND period = 'dawn' AND speed = .) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND period = 'dusk' AND speed = 3) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND period = 'dawn' AND speed = 0) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND period = 'dusk' AND speed = 6) */
