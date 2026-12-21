/* Q1042   7 kyu   Spare contact channels
   Dropping empty character cells after a pivot

   A bridge closure has cut off the field crews. The dispatcher needs a list of working contact
   channels before sending the detour notice.

   Use PROC TRANSPOSE to stack the email, chat and sms columns in work.sl_contact for each team. A
   blank token means the channel is unavailable.
   Keep one row per available channel with team, lowercase channel name and token. Preserve repeated
   tokens used by different channels.

   Output work.sl_result   team (text), channel (text), token (text) */

/* Read first   Michael S. Zdeb (2006)
   An Introduction to Reshaping (TRANSPOSE) and Combining (MATCH-MERGE) SAS Data Sets
   PDF page 3   https://saslexicon.org/NESUG/2006/hw09.pdf#page=3
   Read the output from one BY group. Identify which column holds the value, how it is renamed and
   when a blank row can be dropped.
   When should you check for a blank if only one of three channels is absent? */

/* Prepared inputs */
DATA work.sl_contact;
  INPUT team :$1. email :$5. chat :$5. sms :$5.;
  DATALINES;
A Jet . Sky
B . Elm Elm
C . . Bee
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   team | channel | token
   A | email | Jet
   A | sms | Sky
   B | chat | Elm
   B | sms | Elm
   C | sms | Bee
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many contact rows does B produce?
   Run the program and open WORK.SL_RESULT in Libraries. Filter empty cells individually
   so other channels on that same input row survive.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (team CHAR(1), channel CHAR(8), token CHAR(5));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'A' AND channel = 'email' AND token = 'Jet') */
/* @assert row_count(work.sl_result, equals=1, where=team = 'A' AND channel = 'sms' AND token = 'Sky') */
/* @assert row_count(work.sl_result, equals=1, where=team = 'B' AND channel = 'chat' AND token = 'Elm') */
/* @assert row_count(work.sl_result, equals=1, where=team = 'B' AND channel = 'sms' AND token = 'Elm') */
/* @assert row_count(work.sl_result, equals=1, where=team = 'C' AND channel = 'sms' AND token = 'Bee') */
