/* Q670   4 kyu   Two cards to test the projector
   Stable tie-breaking and selection · filename tails

   The crew wants the two longest captions in each reel for a dry run. Fix the projection order even
   if both have the same width.

   Set value to the length of the last nonempty slash-separated part of path. If there are no parts,
   use zero.
   Select two different records per crew. Order by decreasing value, then smaller id first on ties.
   Return crew, the first id as winner and the second id as reserve. Tied values can take both
   places.

   Output work.sl_result   crew (text), winner (number), reserve (number) */

/* Related reading   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 8   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=8
   Follow one group through the sort. Try reversing the order of the final key and see which
   observation would come first.
   Which sort key decides the order of tied observations? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. path :$32.;
  DATALINES;
1 A abc/planet
2 A aa/bb/12345678
3 A /abcdefgh
4 A /z/
5 B a/sunset
6 B moon
7 B q//wind/
8 B ///
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | winner | reserve
   A | 2 | 3
   B | 5 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   path=a/sunset. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), winner num, reserve num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND winner = 2 AND reserve = 3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND winner = 5 AND reserve = 6) */
