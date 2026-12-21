/* Q658   5 kyu   Priority on the scaffold
   Dense ranking within groups · street signs

   The most lettering earns first use of the scaffold. Signs needing equal numbers of letters should
   have the same standing.

   Set value to the number of English letters in sign, in either case. All signs use ASCII. Ignore
   punctuation and digits.
   Rank the values separately within each crew. Highest gets place 1. Equal values share a place,
   and the next distinct value takes the next integer.
   Return id and place for every record.

   Output work.sl_result   id (number), place (number) */

/* Related reading   Jonas V. Bilenas (2010)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 3   https://saslexicon.org/NESUG/2010/sa12.pdf#page=3
   Write out the positions immediately after a tie. The choice of tie policy determines whether the
   following position skips a number.
   What happens to the next rank after two equal results? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. sign :$32.;
  DATALINES;
1 A abcd-EFGH
2 A STOP!
3 A ABcdEFgh
4 A X-7
5 B AB12cd
6 B ZZ-ABCD
7 B abcDEF
8 B 123
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | place
   1 | 1
   2 | 2
   3 | 1
   4 | 3
   5 | 2
   6 | 1
   7 | 1
   8 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch sign=AB12cd.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, place num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND place = 3) */
