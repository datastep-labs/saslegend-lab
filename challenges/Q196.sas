/* Q196   7 kyu   Fresh paint on Union Street
   Row calculation · street signs

   The council pays a sign painter per letter. Numbers and punctuation come from a different kit and
   should stay off her invoice.

   Set value to the number of English letters in sign, in either case. All signs use ASCII. Ignore
   punctuation and digits.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 5   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=5
   Look for the modifiers that select an entire class of characters. They save you from enumerating
   every unwanted symbol.
   What character class would let you keep letters instead of deleting punctuation one mark at a
   time? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. sign :$32.;
  DATALINES;
1 A abcd-EFGH
2 A ZZ-ABCD
3 A STOP!
4 A AB12cd
5 B ABcdEFgh
6 B abcDEF
7 B X-7
8 B 123
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 8
   2 | 6
   3 | 4
   4 | 4
   5 | 8
   6 | 6
   7 | 1
   8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch sign=abcd-
   EFGH. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 0) */
