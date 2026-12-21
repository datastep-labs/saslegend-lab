/* Q1236   4 kyu   The last truck, reconsidered
   An indivisible cargo selection problem

   The dispatcher used to put the largest load on the last truck first. Now the drivers are paid by
   shipment, and one of them thinks two smaller loads would earn more.

   Work.sl_loads gives five indivisible shipments, each with a size and fee in euros. Choose any
   subset that fits the single truck in work.sl_truck. Take each shipment at most once.
   Maximize total fees. Break ties with fewer shipments and then the smaller numeric code formed
   from their ids in ascending order. Return code, used (total space) and earned. For example, ids 2
   and 5 give code 25.

   Output work.sl_result   code (number), used (number), earned (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 10.2. The case and data are original to SASLegend. */

/* Read first   Robert C. Pratt (2015)
   Using the OPTMODEL Procedure in SAS/OR to Solve Complex Problems
   PDF page 5   https://support.sas.com/resources/papers/proceedings15/SAS1502-2015.pdf#page=5
   Look for the binary choices used to build a subset that respects a pair of bounds.
   When can the largest individual fee lead to a smaller total at closing time? */

/* Prepared inputs */
DATA work.sl_loads;
  INPUT id size fee;
  DATALINES;
1 8 25
2 6 18
3 4 15
4 2 6
5 3 8
;
RUN;

DATA work.sl_truck;
  INPUT capacity;
  DATALINES;
10
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   code | used | earned
   23 | 10 | 33
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If the dispatcher puts load 1 on the truck first, which other load still fits?
   Run the program and open WORK.SL_RESULT in Libraries. Compare the strongest load that
   includes shipment 1 with the strongest load that leaves it behind.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (code num, used num, earned num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=code = 23 AND used = 10 AND earned = 33) */
