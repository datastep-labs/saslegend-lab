/* Q1078   7 kyu   The visiting cards
   COUNT(DISTINCT) within groups

   A door keeps opening after hours. The caretaker wonders whether many people came back or the same
   card was used over and over.

   Use PROC SQL to analyze the visits in work.sl_roomlog. Count all visits and the different known
   card numbers used at each door.
   Return door, visits and cards. Ignore a missing card only when counting distinct cards. A card
   used at two doors counts at both.

   Output work.sl_result   door (text), visits (number), cards (number) */

/* Read first   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 18   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=18
   Look for the count of unique values. Mark which repetitions should count only once inside each
   group.
   Does uniqueness apply to the whole table or inside a door? */

/* Prepared inputs */
DATA work.sl_roomlog;
  INPUT door :$1. card;
  DATALINES;
A 9
A 9
B 9
B 3
A .
B 3
C .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   door | visits | cards
   A | 3 | 1
   B | 3 | 2
   C | 1 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many different known cards passed door B?
   Run the program and open WORK.SL_RESULT in Libraries. Compare a door with an unknown
   card against one with repeated known cards.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (door CHAR(1), visits num, cards num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=door = 'A' AND visits = 3 AND cards = 1) */
/* @assert row_count(work.sl_result, equals=1, where=door = 'B' AND visits = 3 AND cards = 2) */
/* @assert row_count(work.sl_result, equals=1, where=door = 'C' AND visits = 1 AND cards = 0) */
