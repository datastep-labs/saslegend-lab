/* Q241   7 kyu   A bag of red letters
   Row calculation · hidden vowels

   A classroom game gives one red tile for every vowel in a word. Someone has put Y in the red bag
   and the scorekeeper wants a recount.

   Set value to the number of occurrences of A, E, I, O and U in word, ignoring case. Do not count
   Y.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 11   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=11
   Notice how separators, blanks and repeated characters affect the result. Draw the exact string
   you expect before choosing a function.
   Which kind of count would give two hits for the same vowel appearing twice? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. word :$32.;
  DATALINES;
1 A teal
2 A audio
3 A area
4 A moon
5 B AeI
6 B sky
7 B aeio
8 B mythic
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 2
   2 | 4
   3 | 3
   4 | 2
   5 | 3
   6 | 0
   7 | 4
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch word=teal.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 1) */
