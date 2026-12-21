/* Q1235   2 kyu   A van with ten toll credits
   A shortest path with a second resource constraint

   The island ferry is about to leave. A driver has ten toll credits and needs the fastest legal
   route to the ramp. The quickest way to an intermediate stop can use up money needed later.

   Travel from 1 to 6 using directed rows of work.sl_edges. Every journey has three legs. Roads
   point to larger node numbers and are sorted by origin. Minutes and toll are nonnegative integers.
   Spend at most ten credits in total.
   Minimize minutes, then credits spent, then the numerical route code. Form route as a four-digit
   number listing the start, both intermediate stops and the destination. Return route, minutes and
   spent.

   Output work.sl_result   route (number), minutes (number), spent (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 7.7. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1986)
   SAS/OR Software - A Decision Support System Prototype for Network Problems
   PDF page 3   https://support.sas.com/resources/papers/proceedings-archive/SUGI86/Sugi-11-19%20Cohen.pdf#page=3
   The network example places costs on the links along which the product travels.
   What else must you know about an arrival at node 4 besides how fast the van got there? */

/* Prepared inputs */
DATA work.sl_edges;
  INPUT origin dest time toll;
  DATALINES;
1 2 3 6
1 3 5 1
2 4 2 4
2 5 6 1
3 4 3 3
3 5 3 5
4 6 3 4
5 6 4 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   route | minutes | spent
   1346 | 11 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   After going from 1 to 2 to 4, how many toll credits are left?
   Run the program and open WORK.SL_RESULT in Libraries. Check the fastest route without
   a toll limit. If it is too expensive, there must still be a way to consider a cheaper
   arrival at the same stop.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (route num, minutes num, spent num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=route = 1346 AND minutes = 11 AND spent = 8) */
