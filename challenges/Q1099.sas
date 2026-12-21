/* Q1099   4 kyu   The second distinct bid
   Correlated counting and tied positions

   The highest bidders have withdrawn from an auction. The clerk needs to invite everyone at the
   next price, including people who made identical offers.

   Use a correlated PROC SQL subquery to return every offer with the second highest distinct amount
   at its auction in work.sl_offer. Amounts are known.
   Return offer, auction and amount. Keep ties for second. Exclude auctions with only one distinct
   amount.

   Output work.sl_result   offer (number), auction (text), amount (number) */

/* Read first   Christianna S. Williams (2011)
   PROC SQL for DATA Step Die-Hards
   PDF page 20   https://saslexicon.org/NESUG/2011/ps05.pdf#page=20
   Find the reference to the outer table inside the nested selection. Ask which part of the result
   must be recomputed for the next row.
   For a second-place amount, how many different amounts in the same auction should be higher? */

/* Prepared inputs */
DATA work.sl_offer;
  INPUT offer auction :$1. amount;
  DATALINES;
1 A 9
2 A 9
3 A 6
4 A 6
5 A 2
6 B 8
7 C 3
8 C 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   offer | auction | amount
   3 | A | 6
   4 | A | 6
   7 | C | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many distinct higher amounts does offer 3 face in A?
   Run the program and open WORK.SL_RESULT in Libraries. A tie for first leaves the next
   smaller amount in second place. Both second-place offers survive.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (offer num, auction CHAR(1), amount num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=offer = 3 AND auction = 'A' AND amount = 6) */
/* @assert row_count(work.sl_result, equals=1, where=offer = 4 AND auction = 'A' AND amount = 6) */
/* @assert row_count(work.sl_result, equals=1, where=offer = 7 AND auction = 'C' AND amount = 3) */
