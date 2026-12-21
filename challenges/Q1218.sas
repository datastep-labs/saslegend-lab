/* Q1218   4 kyu   The cold room shortcut
   Routing through a shared transfer station

   A driver can leave seafood at a refrigerated transfer room instead of driving it all the way to
   each stall. The room has just sixteen spaces and charges an opening fee.

   Fill both orders in work.sl_sea. Gate and pier are crate counts. Direct delivery costs 6 euros
   per gate crate and 8 per pier crate. A crate sent via the room costs 2 to reach it, plus
   gate_rate or pier_rate to finish the journey.
   Route at most 16 whole crates through the room and pay 22 once if you use it. Minimize the full
   delivery bill. On a tie use fewer room spaces, then fewer gate spaces. Return via_gate, via_pier
   and cost.

   Output work.sl_result   via_gate (number), via_pier (number), cost (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.3. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1986)
   SAS/OR Software - A Decision Support System Prototype for Network Problems
   PDF page 3   https://support.sas.com/resources/papers/proceedings-archive/SUGI86/Sugi-11-19%20Cohen.pdf#page=3
   The network example places costs on the links along which the product travels.
   Which leg of the journey is easy to leave out when a crate changes vehicles? */

/* Prepared inputs */
DATA work.sl_sea;
  INPUT gate pier gate_rate pier_rate;
  DATALINES;
10 12 2 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   via_gate | via_pier | cost
   4 | 12 | 110
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many euros does sending one pier crate through an already open room save?
   Run the program and open WORK.SL_RESULT in Libraries. Reconcile all crates against
   the orders. A transferred crate pays for both legs but no direct journey.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (via_gate num, via_pier num, cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=via_gate = 4 AND via_pier = 12 AND cost = 110) */
