/* Q1160   3 kyu   The shelf partner
   Two SET statements and a group-relative pointer

   A collector has labeled each item with the slot of its companion on the same shelf. A bad label
   must never send a volunteer into the next display.

   Work.sl_pairs contains one block per shelf. Every row gives the physical position where its block
   starts (base), the number of items on that shelf (span), and a requested partner slot counted
   from 1 within the block.
   Read each row sequentially. Convert its slot into a physical position for a second SET with
   POINT=. Follow only valid integer slots from 1 through span and never read beyond NOBS. A row may
   select itself.
   Return item and partner, leaving partner blank for an invalid or missing slot. Never cross into
   another shelf.

   Output work.sl_result   item (text), partner (text) */

/* Read first   Dalia C. Kahane (1990)
   Solving Grouping Problems: Using the POINT= Option
   PDF page 4   https://support.sas.com/resources/papers/proceedings-archive/SUGI90/Sugi-90-151%20Kahane.pdf#page=4
   Follow the record pointers used to form groups. Separate the position being read from the
   identifier on that record.
   What is the physical position of slot 1 when the block begins at observation 4? */

/* Prepared inputs */
DATA work.sl_pairs;
  INPUT shelf :$1. item :$2. base span slot;
  DATALINES;
A A8 1 3 3
A A1 1 3 4
A A5 1 3 1
B B4 4 2 2
B B7 4 2 1
C C3 6 1 .
D D2 7 1 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   item | partner
   A8 | A5
   A1 | (blank)
   A5 | A8
   B4 | B7
   B7 | B4
   C3 | (blank)
   D2 | D2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Why must A1 have a blank partner even though observation 4 exists?
   Trace the requested observation number before each direct read. Check both the table
   boundary and the narrower boundary for shelf A before issuing a read.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (item CHAR(2), partner CHAR(2));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=item = 'A8' AND partner = 'A5') */
/* @assert row_count(work.sl_result, equals=1, where=item = 'A1' AND partner = '') */
/* @assert row_count(work.sl_result, equals=1, where=item = 'A5' AND partner = 'A8') */
/* @assert row_count(work.sl_result, equals=1, where=item = 'B4' AND partner = 'B7') */
/* @assert row_count(work.sl_result, equals=1, where=item = 'B7' AND partner = 'B4') */
/* @assert row_count(work.sl_result, equals=1, where=item = 'C3' AND partner = '') */
/* @assert row_count(work.sl_result, equals=1, where=item = 'D2' AND partner = 'D2') */
