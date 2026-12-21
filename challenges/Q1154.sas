/* Q1154   5 kyu   Two ends of the shelf
   Alternating the low and high pointers

   Two volunteers are emptying a shelf from opposite ends. They take turns calling out titles and
   must agree who gets the final book in the middle.

   Use direct access on work.sl_shelf. Pick the first remaining item, then the last remaining item,
   and continue inward. When the two positions meet, pick the center once.
   Return turn starting at 1 and item. Use NOBS= to bound the number of picks. Each POINT= read
   needs a valid position. OUTPUT each pick and STOP after all turns.

   Output work.sl_result   turn (number), item (text) */

/* Read first   Jingren Shi and Shiling Zhang (1999)
   Tips about Using Data Step Option Point access
   PDF page 5   https://saslexicon.org/MWSUG/1999/paper08.pdf#page=5
   Check the list of restrictions on direct reads and the example that selects records at the two
   ends of the table.
   When does the first position of the remaining range also become its last? */

/* Prepared inputs */
DATA work.sl_shelf;
  INPUT item :$4.;
  DATALINES;
Iris
Moss
Rose
Mint
Pine
Pear
Fern
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   turn | item
   1 | Iris
   2 | Fern
   3 | Moss
   4 | Pear
   5 | Rose
   6 | Pine
   7 | Mint
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which item is picked on turn 4?
   Trace the requested observation number before each direct read. Confirm that the
   middle item appears once and exactly seven turns are written.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (turn num, item CHAR(4));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=turn = 1 AND item = 'Iris') */
/* @assert row_count(work.sl_result, equals=1, where=turn = 2 AND item = 'Fern') */
/* @assert row_count(work.sl_result, equals=1, where=turn = 3 AND item = 'Moss') */
/* @assert row_count(work.sl_result, equals=1, where=turn = 4 AND item = 'Pear') */
/* @assert row_count(work.sl_result, equals=1, where=turn = 5 AND item = 'Rose') */
/* @assert row_count(work.sl_result, equals=1, where=turn = 6 AND item = 'Pine') */
/* @assert row_count(work.sl_result, equals=1, where=turn = 7 AND item = 'Mint') */
