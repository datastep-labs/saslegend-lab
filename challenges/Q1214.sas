/* Q1214   4 kyu   An extra ten minutes
   Reoptimizing after a capacity change

   The flour seller can bring another sack, and the next baker will sell a few minutes of oven time.
   Ada can accept one offer or keep her booking.

   Work.sl_offers lists mutually exclusive plans with total available flour in kg, oven minutes and
   fee in euros. For each plan, choose whole trays of bread (3 kg, 10 minutes, 12 euros earned) and
   buns (2 kg, 15 minutes, 14 euros earned). Zero trays of either is allowed.
   Maximize earnings less fee across all plans, respecting both limits. Break ties with lower fee,
   then lower id, then fewer bread trays. Return id, bread, buns and net.

   Output work.sl_result   id (number), bread (number), buns (number), net (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 5.3. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1983)
   Introduction to Linear Programming with SAS
   PDF page 7   https://support.sas.com/resources/papers/proceedings-archive/SUGI83/Sugi-83-10%20Cohen.pdf#page=7
   The sensitivity discussion asks how a price can move before the best combination changes.
   How should Ada price an extra minute if she can change what she bakes? */

/* Prepared inputs */
DATA work.sl_offers;
  INPUT id flour minutes fee;
  DATALINES;
1 24 120 0
2 26 120 6
3 24 130 7
4 28 150 26
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | bread | buns | net
   3 | 4 | 6 | 125
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What must a paid offer improve before it can beat the current booking?
   Run the program and open WORK.SL_RESULT in Libraries. Compare the combined offer with
   the individual upgrades after deducting each quoted fee just once.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, bread num, buns num, net num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND bread = 4 AND buns = 6 AND net = 125) */
