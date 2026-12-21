/* Q1128   6 kyu   A seat on the ferry
   Two-dimensional array coordinates

   A family is trying to sit together on the crossing. Both decks use the same seat numbers, so the
   booking agent needs to check coordinates carefully.

   In work.sl_seats, a1 through a3 are the three seats on deck 1. The next three fields b1 through
   b3 are on deck 2. A value of 1 means occupied and 0 means vacant.
   Use a two-dimensional array to look up deck and seat. Return request and occupied. All
   coordinates are valid.

   Output work.sl_result   request (number), occupied (number) */

/* Read first   Ronald Cody (1990)
   Working with Arrays
   PDF page 5   https://saslexicon.org/NESUG/1990/NESUG90018.pdf#page=5
   Consider how Cody declares character arrays and how the variables in a list acquire their type.
   Which subscript should change first when the fields run across a deck? */

/* Prepared inputs */
DATA work.sl_seats;
  INPUT request deck seat a1 a2 a3 b1 b2 b3;
  DATALINES;
1 2 1 0 1 0 1 0 0
2 1 3 1 1 0 1 1 1
3 2 3 0 0 1 1 0 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   request | occupied
   1 | 1
   2 | 0
   3 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which input field answers request 1?
   Pause after a read. Verify the corner at deck 1, seat 3 before checking a second row.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (request num, occupied num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=request = 1 AND occupied = 1) */
/* @assert row_count(work.sl_result, equals=1, where=request = 2 AND occupied = 0) */
/* @assert row_count(work.sl_result, equals=1, where=request = 3 AND occupied = 1) */
