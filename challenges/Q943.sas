/* Q943   4 kyu   A pair of reservation books
   Pairing by position · calendar nights

   A chain compares its branches by booking number within each register. Who booked more nights on
   the first enquiry, the second and so on?

   Set value to the nights between the ISO dates arrive and leave. A same-day stay has zero nights.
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
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-01-31 2024-02-01
2 A 2024-01-30 2024-02-07
3 A 2024-02-26 2024-03-03
4 A 2024-06-11 2024-06-15
5 B 2024-12-29 2025-01-02
6 B 2025-02-21 2025-03-01
7 B 2024-04-04 2024-04-10
8 B 2024-02-29 2024-02-29
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   round_no | gap | leader
   1 | 3 | B
   2 | 0 | TIE
   3 | 0 | TIE
   4 | 4 | A
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   arrive=2024-12-29, leave=2025-01-02. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=round_no = 1 AND gap = 3 AND leader = 'B') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 2 AND gap = 0 AND leader = 'TIE') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 3 AND gap = 0 AND leader = 'TIE') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 4 AND gap = 4 AND leader = 'A') */
