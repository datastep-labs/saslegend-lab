/* Q80   2 kyu   One seat per night
   Stateful allocation across competing groups

   Festival organizers share a list of volunteers across competing events. Once someone takes a
   seat, another organizer may have to go down the list.

   Process nights in ascending order, then events in ascending order within each night. Each event
   has at least one candidate.
   Try the lowest preference number first, breaking ties alphabetically. Choose the first person who
   has not served that night. Use NONE if everyone is taken.
   Return one row per night and event. Everyone becomes eligible again on a new night.

   Output work.sl_result   night (number), event (number), chosen (text) */

/* Read first   Richard D. Langston (2019)
   Comparing Methods for Dynamically Updating Data: The MODIFY Statement, Temporary Arrays, and Hash
   Objects
   PDF page 5   https://support.sas.com/resources/papers/proceedings19/2975-2019.pdf#page=5
   When groups share candidates, the decision in one group changes eligibility in the next. The
   order of processing becomes a business rule.
   If a first choice is taken, which of the remaining candidates is still free tonight? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT night event pref person :$8.;
  DATALINES;
1 3 1 Ada
1 1 1 Ben
1 2 2 Cy
2 2 1 Ada
1 1 1 Ada
1 2 1 Ada
1 2 2 Ben
1 3 2 Ben
2 1 1 Ben
1 4 1 Cy
2 2 2 Ben
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   night | event | chosen
   1 | 1 | Ada
   1 | 2 | Ben
   1 | 3 | NONE
   1 | 4 | Cy
   2 | 1 | Ben
   2 | 2 | Ada
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch night,
   event, pref as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (night num, event num, chosen CHAR(40));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=night = 1 AND event = 1 AND chosen = 'Ada') */
/* @assert row_count(work.sl_result, equals=1, where=night = 1 AND event = 2 AND chosen = 'Ben') */
/* @assert row_count(work.sl_result, equals=1, where=night = 1 AND event = 3 AND chosen = 'NONE') */
/* @assert row_count(work.sl_result, equals=1, where=night = 1 AND event = 4 AND chosen = 'Cy') */
/* @assert row_count(work.sl_result, equals=1, where=night = 2 AND event = 1 AND chosen = 'Ben') */
/* @assert row_count(work.sl_result, equals=1, where=night = 2 AND event = 2 AND chosen = 'Ada') */
