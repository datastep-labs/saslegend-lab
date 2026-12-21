/* Q898   4 kyu   The duel of the slides
   Pairing by position · filename tails

   Two slide shows advance on the same bell. Compare the lengths of the names now on screen, one
   matched slide at a time.

   Set value to the length of the last nonempty slash-separated part of path. If there are no parts,
   use zero.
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
  INPUT id crew :$2. path :$32.;
  DATALINES;
1 A a/sunset
2 A /z/
3 A abc/planet
4 A /abcdefgh
5 B moon
6 B q//wind/
7 B aa/bb/12345678
8 B ///
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   round_no | gap | leader
   1 | 2 | A
   2 | 3 | B
   3 | 2 | B
   4 | 8 | A
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch path=moon.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=round_no = 2 AND gap = 3 AND leader = 'B') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 3 AND gap = 2 AND leader = 'B') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 4 AND gap = 8 AND leader = 'A') */
