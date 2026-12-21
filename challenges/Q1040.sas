/* Q1040   5 kyu   The weather grid
   Composite column names with DELIMITER=

   A balloon pilot compares several launch sites at breakfast. The weather service sends one
   observation per message, and the launch window is closing.

   Sort work.sl_sky by site, then use PROC TRANSPOSE to create one row per site. Form each column
   name from period and metric separated by an underscore.
   Return site, am_low, am_high, pm_low and pm_high. An absent combination stays missing.

   Output work.sl_result   site (text), am_low (number), am_high (number), pm_low (number), pm_high
   (number) */

/* Read first   Douglas Zirbel (2017)
   The PROC TRANSPOSE Cookbook
   PDF page 6   https://saslexicon.org/MWSUG/2017/MWSUG-2017-TT07.pdf#page=6
   Follow the two ID fields into a composite column name. Look for the character that separates
   them.
   Why would either ID field on its own create collisions? */

/* Prepared inputs */
DATA work.sl_sky;
  INPUT site :$1. period :$2. metric :$4. value;
  DATALINES;
B am high 9
A pm low 4
A am high 8
B pm low 5
A am low 2
B pm high 12
A pm high 10
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   site | am_low | am_high | pm_low | pm_high
   A | 2 | 8 | 4 | 10
   B | . | 9 | 5 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which heading has no value for site B?
   Run the program and open WORK.SL_RESULT in Libraries. Check that am and pm come
   before the metric in every output name.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (site CHAR(1), am_low num, am_high num, pm_low num, pm_high num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=site = 'A' AND am_low = 2 AND am_high = 8 AND pm_low = 4 AND pm_high = 10) */
/* @assert row_count(work.sl_result, equals=1, where=site = 'B' AND am_low = . AND am_high = 9 AND pm_low = 5 AND pm_high = 12) */
