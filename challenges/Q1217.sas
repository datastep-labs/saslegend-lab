/* Q1217   5 kyu   A costly shortcut to the gate
   A balanced transportation problem

   The dock offers the cheapest ride to the gate. If Rosa sends all those crates there, the shed
   will have to serve the hall over an expensive bridge.

   The two rows of work.sl_origins give supply and the euro cost per crate to the gate and hall. The
   gate needs 18 crates and the hall needs 32. Ship every crate. The stock at both origins totals
   50.
   Find the lowest-cost whole-crate assignment. On a tie send fewer dock crates to the gate. Return
   dock_gate, dock_hall, shed_gate, shed_hall and cost.

   Output work.sl_result   dock_gate (number), dock_hall (number), shed_gate (number), shed_hall
   (number), cost (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.2. The case and data are original to SASLegend. */

/* Read first   Jack Hudson, Jr. and Ginner Weatherby (1987)
   Utilization of SAS Software to Solve Transportation Problems
   PDF page 1   https://support.sas.com/resources/papers/proceedings-archive/SUGI87/Sugi-12-52%20Hudson%20Weatherby.pdf#page=1
   Hudson and Weatherby start with supply points, demand points and the limits on a feasible
   delivery plan.
   What delivery is forced on the shed when the dock takes another gate order? */

/* Prepared inputs */
DATA work.sl_origins;
  INPUT origin :$5. supply gate hall;
  DATALINES;
Dock 30 2 3
Shed 20 4 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   dock_gate | dock_hall | shed_gate | shed_hall | cost
   0 | 30 | 18 | 2 | 180
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If the dock sends 18 crates to the gate, how many must the shed send to the hall?
   Run the program and open WORK.SL_RESULT in Libraries. Check both destination totals
   and both origin totals before comparing the four freight charges.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (dock_gate num, dock_hall num, shed_gate num, shed_hall num, cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=dock_gate = 0 AND dock_hall = 30 AND shed_gate = 18 AND shed_hall = 2 AND cost = 180) */
