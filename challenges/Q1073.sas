/* Q1073   7 kyu   Exactly two characters
   LIKE patterns and case folding

   A supplier has recalled a batch of four-character tags. The stamp sometimes prints in lowercase,
   and several longer codes share the same prefix.

   Use PROC SQL on work.sl_tags to find codes starting with AB in any letter case, followed by
   exactly two more characters.
   Return id and the original code. A suffix may contain letters or digits.

   Output work.sl_result   id (number), code (text) */

/* Read first   Christianna S. Williams (2011)
   PROC SQL for DATA Step Die-Hards
   PDF page 5   https://saslexicon.org/NESUG/2011/ps05.pdf#page=5
   Find the calculated column and its alias. Check which keyword is used when the alias is
   referenced by the same query.
   How can you search a standardized spelling without changing what the reader sees? */

/* Prepared inputs */
DATA work.sl_tags;
  INPUT id code :$7.;
  DATALINES;
1 AB7
2 ab91
3 AC22
4 Ab2Z
5 AB123
6 XAB1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | code
   2 | ab91
   4 | Ab2Z
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which code has the correct length and prefix?
   Run the program and open WORK.SL_RESULT in Libraries. Check both a short code and a
   long code that otherwise start correctly.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, code CHAR(7));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND code = 'ab91') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND code = 'Ab2Z') */
