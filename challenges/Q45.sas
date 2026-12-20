/* Q45   4 kyu   The invitation list
   Numbered macro variables

   Generate a numbered invitation per distinct eligible person. Ignore duplicates, exclude disabled entries and order by name.

   Fill in the macro body. The calls are supplied below.
   work.sl_result   ticket, person
   Choose Test or Attempt in SASLegend. */

/* Read first   Arthur L. Carpenter (2017)
   Five Ways to Create Macro Variables: A Short Introduction to the Macro Language
   PDF page 7   https://support.sas.com/resources/papers/proceedings17/1516-2017.pdf#page=7
   When could a list of names and its item count disagree? */

/* Prepared inputs */
DATA work.sl_guests;
  INPUT person :$12. enabled;
  DATALINES;
Mia 1
Jo 1
Lev 0
Jo 1
Kai 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   ticket | person
   1 | Jo
   2 | Kai
   3 | Mia
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare the list length with your loop bound just before iteration starts.
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO invitations();
  /* Your code here */
%MEND invitations;

/* Test runner */
%invitations()

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (ticket num, person CHAR(64));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=ticket = 1 AND person = 'Jo') */
/* @assert row_count(work.sl_result, equals=1, where=ticket = 2 AND person = 'Kai') */
/* @assert row_count(work.sl_result, equals=1, where=ticket = 3 AND person = 'Mia') */
