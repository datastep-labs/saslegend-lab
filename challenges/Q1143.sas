/* Q1143   5 kyu   Tied at closing time
   Conditional output with synchronized readers

   Two paddles went up together at closing time. The auctioneer wants every bidder still in
   contention brought to the front of the room.

   Use a double DOW loop to find the highest known bid for each lot in work.sl_bids, sorted by lot.
   Return every bidder tied at that highest value. A lot with no known bids contributes no rows.
   Keep lot, bidder and bid. Read the full lot on both passes even when the winning bid appears
   first.

   Output work.sl_result   lot (text), bidder (text), bid (number) */

/* Read first   Paul M. Dorfman and Lessia S. Shajenko (2011)
   In Lockstep with the DoW-Loop
   PDF page 12   https://saslexicon.org/SESUG/2011/SS01.Dorfman.pdf#page=12
   Read the discussion of a second pass that consumes too few rows. Check which group each reader
   will encounter next.
   What could happen to the next lot if the second reader stops at the first winner? */

/* Prepared inputs */
DATA work.sl_bids;
  INPUT lot :$1. bidder :$3. bid;
  DATALINES;
A Ada 12
A Bo 9
A Cy 12
B Di .
B Ed .
C Flo 7
C Gil 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   lot | bidder | bid
   A | Ada | 12
   A | Cy | 12
   C | Flo | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How many times must the second reader advance within lot A?
   Pause after a read. Check that the empty lot B neither produces a winner nor disturbs
   lot C.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (lot CHAR(1), bidder CHAR(3), bid num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=lot = 'A' AND bidder = 'Ada' AND bid = 12) */
/* @assert row_count(work.sl_result, equals=1, where=lot = 'A' AND bidder = 'Cy' AND bid = 12) */
/* @assert row_count(work.sl_result, equals=1, where=lot = 'C' AND bidder = 'Flo' AND bid = 7) */
