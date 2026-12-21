/* Q1178   6 kyu   The changing fare book
   CNTLIN from a character lookup table

   The ticket desk changes fares every season. The manager wants to update a small table and see the
   new labels on every ticket.

   Use work.sl_fares as a control table for PROC FORMAT with CNTLIN=. Each zone maps to its current
   fare label. Build the format from those rows so it also works when a label changes.
   Apply the format to work.sl_rides and return ride and fare. All ride zones exist in the fare
   book. Keep repeated rides.

   Output work.sl_result   ride (number), fare (text) */

/* Read first   Christianna S. Williams (2007)
   Using PROC FORMAT for Data Validation and Clean-Up
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/240-2007.pdf#page=5
   Look for the control table fields that describe each mapping. Compare an exact code with the
   value saved in its label.
   Which field of a control table contains the replacement text for the incoming code? */

/* Prepared inputs */
DATA work.sl_fares;
  INPUT zone :$1. name :$6.;
  DATALINES;
N Local
S Coast
E Hills
;
RUN;

DATA work.sl_rides;
  INPUT ride zone :$1.;
  DATALINES;
1 E
2 N
3 E
4 S
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   ride | fare
   1 | Hills
   2 | Local
   3 | Hills
   4 | Coast
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many ride rows use the Hills label?
   Run the program and open WORK.SL_RESULT in Libraries. Confirm that changing a single
   lookup row updates both of its matching rides.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (ride num, fare CHAR(6));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=ride = 1 AND fare = 'Hills') */
/* @assert row_count(work.sl_result, equals=1, where=ride = 2 AND fare = 'Local') */
/* @assert row_count(work.sl_result, equals=1, where=ride = 3 AND fare = 'Hills') */
/* @assert row_count(work.sl_result, equals=1, where=ride = 4 AND fare = 'Coast') */
