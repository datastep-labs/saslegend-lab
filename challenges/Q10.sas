/* Q10   6 kyu   Unmatched tickets
   Match merging

   The curtain goes up in five minutes. Before the ushers offer empty seats to the waiting line,
   they need to know which ticket holders haven’t checked in.

   Return ticket holders whose id never appears in the scan table. Keep their id and seat. Both
   inputs are sorted by id with one row per id.

   Output work.sl_result   id (number), seat (text) */

/* Read first   Arthur L. Carpenter (2015)
   DATA Step Merging Techniques: From Basic to Innovative
   PDF page 2   https://www.wuss.org/proceedings/2015/wuss2015.087.at.pdf#page=2
   Draw the two input columns side by side for a single key. Decide what to keep when only one table
   contributes a row.
   Which input defines the ticket population? */

/* Prepared inputs */
DATA work.sl_tickets;
  INPUT id seat :$4.;
  DATALINES;
1 A1
2 B1
3 C1
5 A2
;
RUN;

DATA work.sl_scans;
  INPUT id gate :$4.;
  DATALINES;
2 East
4 West
5 East
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | seat
   1 | A1
   3 | C1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_tickets?
   If you use a DATA step, stop just after reading the first observation. Watch id, seat
   as you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, seat CHAR(64));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND seat = 'A1') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND seat = 'C1') */
