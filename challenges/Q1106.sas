/* Q1106   7 kyu   A flag for every shift
   Summing Boolean expressions

   A shift supervisor suspects the clock is slow. She needs a count of late starts for every team
   before she calls the repair shop.

   Use PROC SQL to count shifts and late arrivals per team in work.sl_shift. A delay above 0 means
   late. An early or on-time arrival is not late. An unknown delay counts as a shift only.
   Return team, shifts and late.

   Output work.sl_result   team (text), shifts (number), late (number) */

/* Read first   Christianna S. Williams (2012)
   Queries, Joins, and WHERE Clauses, Oh My!! Demystifying PROC SQL
   PDF page 13   https://saslexicon.org/SESUG/2012/HW-06.pdf#page=13
   Follow a Boolean expression that produces an indicator. Think about what summing those indicators
   would count.
   What value should one late record contribute to the late count? */

/* Prepared inputs */
DATA work.sl_shift;
  INPUT team :$1. delay;
  DATALINES;
A 4
B 0
A -2
A 7
B .
B -1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   team | shifts | late
   A | 3 | 2
   B | 3 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the late count at A?
   Run the program and open WORK.SL_RESULT in Libraries. A team with no late arrivals
   must remain in the output.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (team CHAR(1), shifts num, late num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'A' AND shifts = 3 AND late = 2) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'B' AND shifts = 3 AND late = 0) */
