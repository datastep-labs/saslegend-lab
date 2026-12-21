/* Q1166   6 kyu   The guest list
   Hash membership with CHECK

   An invitation code gets you into the gallery after hours. The doorkeeper only needs to know if a
   code is on the list.

   Load the invited codes from work.sl_invited into a hash object. Use CHECK to test every entry in
   work.sl_arrivals without fetching any additional data.
   Return arrival and invited, with 1 for an exact match and 0 otherwise. Match case exactly. A
   missing code is never invited.

   Output work.sl_result   arrival (number), invited (number) */

/* Read first   Paul M. Dorfman (2016)
   Fundamentals of the The SAS Hash Object
   PDF page 6   https://saslexicon.org/SESUG/2016/HOW-195_Final_PDF.pdf#page=6
   Compare the return codes and values after CHECK and FIND. Separate a membership question from a
   request for the associated data.
   Does a membership test need to retrieve a value associated with the key? */

/* Prepared inputs */
DATA work.sl_invited;
  INPUT code :$3.;
  DATALINES;
A3
B2
X9
;
RUN;

DATA work.sl_arrivals;
  INPUT arrival code :$3.;
  DATALINES;
1 B2
2 b2
3 X9
4 .
5 Z1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   arrival | invited
   1 | 1
   2 | 0
   3 | 1
   4 | 0
   5 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Why is arrival 2 outside the list?
   Pause after a read. Check that one valid guest never causes the following
   unrecognized code to pass.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (arrival num, invited num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=arrival = 1 AND invited = 1) */
/* @assert row_count(work.sl_result, equals=1, where=arrival = 2 AND invited = 0) */
/* @assert row_count(work.sl_result, equals=1, where=arrival = 3 AND invited = 1) */
/* @assert row_count(work.sl_result, equals=1, where=arrival = 4 AND invited = 0) */
/* @assert row_count(work.sl_result, equals=1, where=arrival = 5 AND invited = 0) */
