/* Q1135   3 kyu   The six boundaries
   Binary search for the first qualifying limit

   A courier wants to reserve the tightest locker that fits a parcel. Two identical lockers sit next
   to each other, and the customer needs a single door number.

   A locker fits a parcel when its capacity is at least the parcel’s size. In a temporary array,
   store the six capacities 4, 8, 8, 15, 23 and 42 in order. The locker number is the array
   position, starting at 1.
   Use binary search on work.sl_parcels to find the first fitting locker, including the first of
   equal capacities. Return parcel and locker. Return zero when no locker fits or size is unknown.

   Output work.sl_result   parcel (number), locker (number) */

/* Read first   Paul M. Dorfman (2022)
   Array Searching Algorithms and Techniques
   PDF page 6   https://saslexicon.org/SESUG/2022/SESUG2022_Paper_191_Final_PDF.pdf#page=6
   Follow how a comparison splits an ordered search range and which half still contains a possible
   match.
   When a midpoint fits, which part of the array could still hold an earlier fitting locker? */

/* Prepared inputs */
DATA work.sl_parcels;
  INPUT parcel size;
  DATALINES;
1 8
2 9
3 43
4 3
5 .
6 42
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   parcel | locker
   1 | 2
   2 | 4
   3 | 0
   4 | 1
   5 | 0
   6 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which locker is the first fit for size 8?
   Pause after a read. Test both repeated limits and the largest capacity. Make sure
   each loop can terminate.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (parcel num, locker num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 1 AND locker = 2) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 2 AND locker = 4) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 3 AND locker = 0) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 4 AND locker = 1) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 5 AND locker = 0) */
/* @assert row_count(work.sl_result, equals=1, where=parcel = 6 AND locker = 6) */
