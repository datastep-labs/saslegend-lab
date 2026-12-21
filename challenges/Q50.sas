/* Q50   2 kyu   Last train home
   Multidata hash capstone

   The concert ends late and the last trains are leaving. Every rider has a different station and a
   different time they can stay out until.

   For every rider, choose the latest departure at their own station at or before cutoff. Times are
   minutes after midnight and departures are unsorted.
   Keep all riders. Leave chosen missing if no departure qualifies.

   Output work.sl_result   id (number), chosen (number) */

/* Read first   Paul M. Dorfman (2016)
   Using the SAS Hash Object with Duplicate Key Entries
   PDF page 5   https://support.sas.com/resources/papers/proceedings16/10200-2016.pdf#page=5
   Look at how the search continues after the first matching key. In this challenge, a match is only
   a candidate until it meets the time rule.
   How can you tell when you have exhausted all candidates for one key? */

/* Prepared inputs */
DATA work.sl_departures;
  INPUT station :$5. depart;
  DATALINES;
A 480
B 500
A 630
A 540
B 590
A 510
;
RUN;

DATA work.sl_riders;
  INPUT id station :$5. cutoff;
  DATALINES;
1 A 540
2 A 479
3 B 600
4 C 900
5 A 525
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | chosen
   1 | 540
   2 | .
   3 | 590
   4 | .
   5 | 510
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_departures?
   If you use a DATA step, stop just after reading the first observation. Watch station,
   depart as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, chosen num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND chosen = 540) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND MISSING(chosen)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND chosen = 590) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND MISSING(chosen)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND chosen = 510) */
