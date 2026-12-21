/* Q1132   6 kyu   The previous delivery
   Retained temporary elements for interleaved keys

   Three vans return to the same scale in no particular order. A driver wants to compare today’s
   load with the last real measurement for that van.

   Read work.sl_vans in the given order. Use a temporary array to remember the most recent known
   weight for each van numbered 1 to 3, even when their deliveries alternate.
   Return trip and prior, the previous known weight for that van before this trip. Leave prior
   missing when the van has no history. A missing weight never replaces a known one.

   Output work.sl_result   trip (number), prior (number) */

/* Read first   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 7   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=7
   Watch when the temporary elements are cleared and when they are read back to produce group
   statistics.
   How long must an element remember its value if another van appears next? */

/* Prepared inputs */
DATA work.sl_vans;
  INPUT trip van weight;
  DATALINES;
1 2 40
2 1 32
3 2 .
4 3 0
5 1 30
6 2 48
7 3 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   trip | prior
   1 | .
   2 | .
   3 | 40
   4 | .
   5 | 32
   6 | 40
   7 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What prior weight should trip 6 use?
   Pause after a read. Check the moment just before trip 7 updates a real zero in
   memory.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (trip num, prior num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 1 AND prior = .) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 2 AND prior = .) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 3 AND prior = 40) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 4 AND prior = .) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 5 AND prior = 32) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 6 AND prior = 40) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 7 AND prior = 0) */
