/* Q1014   3 kyu   Weighted repeats
   Parallel parameter lists and local loops

   Pair each space-separated field with the weight at the same position. Add the products for each row, treating a missing reading as zero. Repeated fields count again. Both lists have the same length. Write one reusable macro. Each call reads work.sl_input and creates its own output with numeric id and answer.
   Choose Test or Attempt in SASLegend. */

/* Read first   Joe Matise (2019)
   Writing Code With Your Data: Basics of Data-Driven Programming Techniques
   PDF page 5   https://www.wuss.org/proceedings/2019/wuss2019.113.bt.pdf#page=5
   Why would removing duplicate column names change a weighted score? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id a b c;
  DATALINES;
1 2 4 1
2 0 . 5
3 3 2 4
;
RUN;

DATA work.sl_first work.sl_second;
  LENGTH id answer 8;
  CALL MISSING(id, answer);
  STOP;
RUN;

/* Expected output
   work.sl_first
   id | answer
   1 | 4
   2 | 0
   3 | 6
   work.sl_second
   id | answer
   1 | 11
   2 | 15
   3 | 16
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Does the third weight still have its sign?
   Pause after extracting the field and weight. Compare the third pair with the first.
   They share a field, but do they make the same contribution?
   Optional pause: add this on its own line inside the loop after reading both tokens.
   Replace i with your loop variable.
   %pry(when=&i. = 3)
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO mix(fields=, weights=, out=);
  /* Your code here */
%MEND mix;

/* Test runner */
%mix(fields=b a b, weights=1 2 -1, out=work.sl_first)
%mix(fields=c b, weights=3 2, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 4) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 6) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 11) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 15) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 16) */
