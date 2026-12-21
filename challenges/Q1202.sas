/* Q1202   8 kyu   Coffee before dawn
   Break-even volume and sales limits

   Eli can wheel his coffee cart to any of three pitches. He needs to know where he can cover the
   day’s rent before the morning crowd disappears.

   For every pitch in work.sl_pitches, calculate the fewest whole cups that cover rent. Each cup
   sells for price euros and costs spend euros to make. Price always exceeds spend.
   Keep the pitches where this many cups could sell within the forecast. Breaking even counts.
   Return pitch and cups.

   Output work.sl_result   pitch (text), cups (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 1.5. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1983)
   Introduction to Linear Programming with SAS
   PDF page 1   https://support.sas.com/resources/papers/proceedings-archive/SUGI83/Sugi-83-10%20Cohen.pdf#page=1
   Cohen introduces profit per unit alongside limits on what the operation can sell.
   Why does a limit on sales matter even if a single cup earns a positive margin? */

/* Prepared inputs */
DATA work.sl_pitches;
  INPUT pitch :$6. rent price spend forecast;
  DATALINES;
Gate 95 5 2 32
Jetty 60 4 2 29
Park 90 6 2 27
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   pitch | cups
   Gate | 32
   Park | 23
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many euros from each Gate sale are available to pay the rent?
   Run the program and open WORK.SL_RESULT in Libraries. At each pitch, verify that
   selling one fewer cup would leave rent unpaid.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (pitch CHAR(6), cups num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=pitch = 'Gate' AND cups = 32) */
/* @assert row_count(work.sl_result, equals=1, where=pitch = 'Park' AND cups = 23) */
