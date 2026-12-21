/* Q793   4 kyu   A race for parking
   Pairing by position · empty berths

   Two entrances report at the same stages of an evening rush. Compare the room left on each side
   after every round.

   Set value to the number of empty bays. A dot means vacant. Every recorded number, including zero,
   means occupied.
   Number records within each crew by increasing id, starting at 1. Pair the two first records, the
   two second records and so on.
   Return round_no, the absolute difference as gap and the crew with the larger value as leader. Use
   TIE for equal values.

   Output work.sl_result   round_no (number), gap (number), leader (text) */

/* Related reading   Kirk Paul Lafler (2017)
   Advanced Programming Techniques with PROC SQL
   PDF page 15   https://saslexicon.org/SUGI_SGF/2017/0930-2017.pdf#page=15
   Draw the candidate matches before applying the join condition. Decide whether two rows should
   meet by position, by key or by a comparison.
   Which key gives every observation exactly one partner in the other crew? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. bay1 bay2 bay3 bay4;
  DATALINES;
1 A . 0 . .
2 A 0 . 2 .
3 A 1 2 0 3
4 A 2 3 . .
5 B 1 2 0 .
6 B . . . .
7 B . . . .
8 B . . . 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   round_no | gap | leader
   1 | 2 | A
   2 | 2 | B
   3 | 4 | B
   4 | 1 | B
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bay1=1,
   bay2=2, bay3=0. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (round_no num, gap num, leader CHAR(16));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 1 AND gap = 2 AND leader = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 2 AND gap = 2 AND leader = 'B') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 3 AND gap = 4 AND leader = 'B') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 4 AND gap = 1 AND leader = 'B') */
