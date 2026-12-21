/* Q1233   4 kyu   Who takes the island run?
   A one-to-one assignment with opportunity cost

   Three drivers have quoted different times for the gate, hall and island. Each can take one job.
   Promising the island to the first driver who asks might slow the whole operation.

   Each row of work.sl_drivers gives one driver’s minutes for the three jobs. Assign exactly one
   driver to each job and use every driver once. Minimize the sum of their driving times.
   Break ties alphabetically by gate driver, then hall driver, then island driver. Return gate, hall
   and island as driver names and minutes as total driving time.

   Output work.sl_result   gate (text), hall (text), island (text), minutes (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.4. The case and data are original to SASLegend. */

/* Read first   Kevin K. Gillette and Stephen B. Sloan (2013)
   Using the CLP Procedure to Solve the Agent-District Assignment Problem
   PDF page 1   https://saslexicon.org/NESUG/2013/83_Final_Paper.pdf#page=1
   The authors assign complete districts to individual agents under workload restrictions.
   Why might assigning one job change the cost of the other two? */

/* Prepared inputs */
DATA work.sl_drivers;
  INPUT driver :$5. gate hall island;
  DATALINES;
Ari 4 5 8
Jo 6 9 3
Mae 5 4 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   gate | hall | island | minutes
   Ari | Mae | Jo | 11
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   After assigning Ari to the gate and Jo to the island, who remains for the hall?
   Run the program and open WORK.SL_RESULT in Libraries. Verify each selected time
   against the assigned driver’s column for that specific job.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (gate CHAR(5), hall CHAR(5), island CHAR(5), minutes num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=gate = 'Ari' AND hall = 'Mae' AND island = 'Jo' AND minutes = 11) */
