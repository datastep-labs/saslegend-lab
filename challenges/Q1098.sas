/* Q1098   5 kyu   A count beside every author
   Correlated scalar subquery in SELECT

   A book fair wants a publication count beside every author’s name. First-time guests should appear
   on the board even if their books are still in press.

   Use a scalar subquery in PROC SQL to attach a count of distinct published titles to every author
   in work.sl_author. The title records are in work.sl_title and live equal to 1 means published.
   Return author and books. An author without a live title receives zero.

   Output work.sl_result   author (text), books (number) */

/* Read first   Lei Zhang and Danbo Yi (1998)
   Working with Subquery in the SQL procedure
   PDF page 4   https://saslexicon.org/NESUG/1998/p005.pdf#page=4
   Locate a nested calculation that returns a single value to the SELECT list. Check which outer key
   it depends on.
   What does the inner aggregate return for an author with no matching records? */

/* Prepared inputs */
DATA work.sl_author;
  INPUT author :$3.;
  DATALINES;
Ada
Lou
Kit
Sam
;
RUN;

DATA work.sl_title;
  INPUT author :$3. title :$4. live;
  DATALINES;
Ada Fog 1
Lou Ice 0
Ada Fog 1
Ada Wind 1
Kit Ash 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   author | books
   Ada | 2
   Lou | 0
   Kit | 1
   Sam | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many authors receive a zero?
   Run the program and open WORK.SL_RESULT in Libraries. Repeated copies of Fog must
   count once and a draft must count zero times.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (author CHAR(3), books num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=author = 'Ada' AND books = 2) */
/* @assert row_count(work.sl_result, equals=1, where=author = 'Lou' AND books = 0) */
/* @assert row_count(work.sl_result, equals=1, where=author = 'Kit' AND books = 1) */
/* @assert row_count(work.sl_result, equals=1, where=author = 'Sam' AND books = 0) */
