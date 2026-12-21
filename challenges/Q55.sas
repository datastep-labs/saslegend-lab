/* Q55   3 kyu   One second to midnight
   Final tournament

   The midnight tournament is down to its last rounds. Some brilliant scores took too long, and a
   single lucky run cannot win the cup.

   Keep rounds completed in 60 seconds or less. A player needs at least two qualifying rounds.
   Add each player’s two highest qualifying scores. Equal scores from separate rounds both count.
   Return every player tied for the largest total.

   Output work.sl_result   player (text), total (number) */

/* Related reading   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 7   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=7
   Read what the sort does with repeated keys. Decide whether an equal value means a duplicate
   submission or another valid observation.
   How does ranking change when identical scores represent separate rounds? */

/* Prepared inputs */
DATA work.sl_finals;
  INPUT player :$5. seconds score;
  DATALINES;
Luna 58 45
Luna 60 55
Luna 61 90
Kai 40 50
Kai 50 50
Kai 59 20
Zed 45 99
Bea 12 70
Bea 59 29
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   player | total
   Kai | 100
   Luna | 100
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_finals?
   If you use a DATA step, stop just after reading the first observation. Watch player,
   seconds, score as you step to the next row. If you use a procedure, inspect its
   output in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (player CHAR(64), total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Luna' AND total = 100) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Kai' AND total = 100) */
