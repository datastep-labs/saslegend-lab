/* Q878   3 kyu   Echo chamber · Paired rounds
   Paired rounds in echo chamber

   Find the last occurrence of R ignoring case, counting positions from the left. Return zero if absent. Call
   this result value. Pair the first record of A with the first of B, then the second with the second, and
   so on. Return round_no from 1, the absolute gap and leader as A, B or TIE. Use increasing id order
   within each crew. IDs 1 to 4 belong to A and 5 to 8 to B.

   Write work.sl_result with round_no, gap, leader.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Kirk Paul Lafler (2017)
   Advanced Programming Techniques with PROC SQL
   PDF page 15   https://saslexicon.org/SUGI_SGF/2017/0930-2017.pdf#page=15
   Record positions are the link. Comparing every A with every B creates extra pairs. Here consecutive IDs
   give a fixed offset.
   What is the partner of the second A record? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A rabcdr
2 A 123Rz
3 A abcR
4 A 1234567R
5 B ABCDErr
6 B abc
7 B Rxy
8 B abcdeFGR
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   round_no | gap | leader
   1 | 1 | B
   2 | 4 | A
   3 | 3 | A
   4 | 0 | TIE
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   signal=ABCDErr. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=round_no = 1 AND gap = 1 AND leader = 'B') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 2 AND gap = 4 AND leader = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 3 AND gap = 3 AND leader = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 4 AND gap = 0 AND leader = 'TIE') */
