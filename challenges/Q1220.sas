/* Q1220   3 kyu   The island launch
   A shipping plan with a fixed route charge

   The island stall needs a morning shipment. The dock has a cheap boat, but its skipper charges to
   launch even for one crate. The warehouse already has a ferry ticket.

   Supply gate, hall and island from the dock and warehouse. Work.sl_cargo gives the three demands,
   total dock and warehouse capacities and a launch fee. Per-crate costs to gate, hall and island
   are 2, 4 and 3 euros from the dock or 6, 5 and 9 from the warehouse.
   Deliver each demand exactly in whole crates. Pay launch once if the dock serves the island.
   Minimize cost, then dock crates to the island, gate and hall in that order. Return the dock loads
   as to_gate, to_hall, to_island, plus warehouse (all remaining crates) and cost.

   Output work.sl_result   to_gate (number), to_hall (number), to_island (number), warehouse
   (number), cost (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.2. The case and data are original to SASLegend. */

/* Read first   Douglas L. McAllaster (2001)
   Optimal Solution of Discrete Resource Allocation Problems with SAS/OR Software
   PDF page 4   https://saslexicon.org/SESUG/2001/P-705.pdf#page=4
   Compare the unit costs on shipping arcs with the separate yes or no choices for locating
   facilities.
   How much does avoiding one fixed charge change the best use of dock capacity? */

/* Prepared inputs */
DATA work.sl_cargo;
  INPUT gate hall island dock_cap wh_cap launch;
  DATALINES;
6 7 5 11 12 15
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   to_gate | to_hall | to_island | warehouse | cost
   6 | 0 | 5 | 7 | 77
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If all five island crates sail from the dock, how much is their freight including the
   launch?
   Run the program and open WORK.SL_RESULT in Libraries. Check the cost of the best plan
   with zero dock crates for the island. Compare it with the best plan that launches.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (to_gate num, to_hall num, to_island num, warehouse num, cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=to_gate = 6 AND to_hall = 0 AND to_island = 5 AND warehouse = 7 AND cost = 77) */
