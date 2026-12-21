/* Q1083   6 kyu   Unknown is not an ID
   Preventing missing keys from matching

   An unmarked collection slip turned up beside an unnumbered locker. The attendant wants evidence
   of a match before handing over a key.

   Use PROC SQL to attach a locker to each pickup in work.sl_pickup using work.sl_lockers. Match
   only on known matching numeric keys.
   Return pickup and locker. Key 0 is valid. Two missing keys do not establish identity.

   Output work.sl_result   pickup (number), locker (text) */

/* Read first   Danbo Yi and Lei Zhang (1998)
   Handling Missing Values in the SQL Procedure
   PDF page 5   https://saslexicon.org/NESUG/1998/p004.pdf#page=5
   Examine how SAS treats two missing values in join conditions. Decide whether an absent identifier
   is good evidence of a match.
   Could equality alone pair two unassigned records in SAS? */

/* Prepared inputs */
DATA work.sl_pickup;
  INPUT pickup code;
  DATALINES;
1 .
2 0
3 5
4 .
5 9
;
RUN;

DATA work.sl_lockers;
  INPUT code locker :$2.;
  DATALINES;
. U1
0 Z2
5 H7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   pickup | locker
   2 | Z2
   3 | H7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which pickup uses locker Z2?
   Run the program and open WORK.SL_RESULT in Libraries. Check both rows with a dot.
   Neither may inherit the unassigned locker.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (pickup num, locker CHAR(2));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=pickup = 2 AND locker = 'Z2') */
/* @assert row_count(work.sl_result, equals=1, where=pickup = 3 AND locker = 'H7') */
