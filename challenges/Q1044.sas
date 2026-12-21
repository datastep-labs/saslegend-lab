/* Q1044   5 kyu   Two instruments per flight
   Stacking measures inside grouped pivots

   Passengers in the rear cabin keep asking for blankets. The crew wants to compare conditions at
   both ends of each flight before moving the vents.

   Use PROC TRANSPOSE on work.sl_cabin. Within each flight, turn front and rear into columns and
   temp and noise into named rows.
   Return flight, metric, front and rear. Use lowercase measurement names and leave a missing
   reading in its own cell.

   Output work.sl_result   flight (text), metric (text), front (number), rear (number) */

/* Read first   Douglas Zirbel (2017)
   The PROC TRANSPOSE Cookbook
   PDF page 5   https://saslexicon.org/MWSUG/2017/MWSUG-2017-TT07.pdf#page=5
   Find the distinct jobs of BY, ID and VAR. One groups observations, one names columns and one
   supplies the values inside them.
   Which dimension needs to stay fixed while two measurements trade places with two locations? */

/* Prepared inputs */
DATA work.sl_cabin;
  INPUT flight :$2. seat :$5. temp noise;
  DATALINES;
F1 rear 21 5
F1 front 20 2
F2 front 18 4
F2 rear 19 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   flight | metric | front | rear
   F1 | temp | 20 | 21
   F1 | noise | 2 | 5
   F2 | temp | 18 | 19
   F2 | noise | 4 | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Where should the missing cell be?
   Run the program and open WORK.SL_RESULT in Libraries. An empty rear noise reading
   must leave the rear temperature available.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (flight CHAR(2), metric CHAR(8), front num, rear num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=flight = 'F1' AND metric = 'temp' AND front = 20 AND rear = 21) */
/* @assert row_count(work.sl_result, equals=1, where=flight = 'F1' AND metric = 'noise' AND front = 2 AND rear = 5) */
/* @assert row_count(work.sl_result, equals=1, where=flight = 'F2' AND metric = 'temp' AND front = 18 AND rear = 19) */
/* @assert row_count(work.sl_result, equals=1, where=flight = 'F2' AND metric = 'noise' AND front = 4 AND rear = .) */
