/* Q472   6 kyu   A chalkboard of vowels
   Running totals by group · hidden vowels

   A bell rings every time a vowel scores. Rebuild the score on each team’s chalkboard as the words
   come out of the hat.

   Set value to the number of occurrences of A, E, I, O and U in word, ignoring case. Do not count
   Y.
   In increasing id order within each crew, add each value to a running balance. Start at zero for
   each new crew. Return id and balance after every addition.

   Output work.sl_result   id (number), balance (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 7   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=7
   Watch the same variable at the top and bottom of successive DATA step iterations. Which
   statements make its previous value survive?
   When does a sum statement retain its previous value, and when should you reset it? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. word :$32.;
  DATALINES;
1 A mythic
2 A AeI
3 A teal
4 A moon
5 B aeio
6 B sky
7 B area
8 B audio
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 1
   2 | 4
   3 | 6
   4 | 8
   5 | 4
   6 | 4
   7 | 7
   8 | 11
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch word=aeio.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, balance num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 11) */
