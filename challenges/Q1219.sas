/* Q1219   5 kyu   Where to put the depot
   Facility location with a service radius

   Rosa can rent one storeroom for the day. Stallholders will accept a walk of up to five blocks,
   and some come back for supplies more often than others.

   Work.sl_sites lists the daily rent and the distance in blocks from each site to the gate, hall
   and pier. Every stall must be within five blocks. Work.sl_runs gives the number of collections at
   each stall.
   Each collection costs one euro per block of the listed distance. Choose the feasible site with
   the smallest rent plus collection cost, breaking ties alphabetically. Return site, travel
   (collection cost) and total.

   Output work.sl_result   site (text), travel (number), total (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.1. The case and data are original to SASLegend. */

/* Read first   Douglas L. McAllaster (2001)
   Optimal Solution of Discrete Resource Allocation Problems with SAS/OR Software
   PDF page 2   https://saslexicon.org/SESUG/2001/P-705.pdf#page=2
   The location models introduce an on or off choice for opening each site.
   Should a short walk used once have the same weight as a short walk used five times? */

/* Prepared inputs */
DATA work.sl_sites;
  INPUT site :$6. rent gate hall pier;
  DATALINES;
Wharf 16 1 6 5
Canal 25 2 1 3
Hill 8 5 4 2
;
RUN;

DATA work.sl_runs;
  INPUT at_gate at_hall at_pier;
  DATALINES;
5 3 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   site | travel | total
   Canal | 19 | 44
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which site fails the walking promise even though it is close to the gate?
   Run the program and open WORK.SL_RESULT in Libraries. Verify that the site rent
   appears only once even when many collections are needed.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (site CHAR(6), travel num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=site = 'Canal' AND travel = 19 AND total = 44) */
