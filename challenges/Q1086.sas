/* Q1086   7 kyu   Visitors without a ticket
   LEFT JOIN and unmatched rows

   The usher wants to welcome every guest by name. Anyone still missing a ticket needs help at the
   door before the lights go down.

   Use PROC SQL to show every visitor in work.sl_guest with a seat from work.sl_ticket if available.
   Each guest has at most one ticket.
   Return guest and seat. Leave seat blank for an unmatched guest. Ignore tickets with no
   corresponding guest.

   Output work.sl_result   guest (text), seat (text) */

/* Read first   Kirk Paul Lafler and Charu Shankar (2017)
   One-to-One, One-to-Many, and Many-to-Many Joins Using PROC SQL
   PDF page 9   https://saslexicon.org/WUSS/2017/2017-124_Final_Paper_PDF.pdf#page=9
   Find the left join and identify the table whose rows must remain present when nothing matches.
   Which input must determine the size of the result? */

/* Prepared inputs */
DATA work.sl_guest;
  INPUT guest :$3.;
  DATALINES;
Ada
Lee
Kai
;
RUN;

DATA work.sl_ticket;
  INPUT guest :$3. seat :$2.;
  DATALINES;
Kai B1
Ada A7
Tia H3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   guest | seat
   Ada | A7
   Lee | (blank)
   Kai | B1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which guest needs a blank seat?
   Run the program and open WORK.SL_RESULT in Libraries. The result should contain
   exactly the names on the guest list.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (guest CHAR(3), seat CHAR(2));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=guest = 'Ada' AND seat = 'A7') */
/* @assert row_count(work.sl_result, equals=1, where=guest = 'Lee' AND seat = '') */
/* @assert row_count(work.sl_result, equals=1, where=guest = 'Kai' AND seat = 'B1') */
