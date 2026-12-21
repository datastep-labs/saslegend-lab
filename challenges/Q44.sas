/* Q44   4 kyu   A dictionary that grows
   CNTLIN formats

   A new booking channel opened overnight. The visits arrived before anyone updated the dictionary,
   and the report still has to go out this morning.

   Build a character format from the dictionary table. Use it to turn each visit code into a channel
   name.
   If a code has no dictionary entry, keep the original code as channel.

   Output work.sl_result   id (number), channel (text) */

/* Read first   Ron Cody (2010)
   Using Advanced Features of User-Defined Formats and Informats
   PDF page 8   https://support.sas.com/resources/papers/proceedings10/022-2010.pdf#page=8
   Notice how a table can describe a format. Separate the lookup key from the label it supplies and
   decide what to do with an unfamiliar key.
   Which parts of a mapping belong in data rather than source code? */

/* Prepared inputs */
DATA work.sl_dictionary;
  INPUT code :$3. meaning :$12.;
  DATALINES;
K Kiosk
M Mobile
W Web
;
RUN;

DATA work.sl_visits;
  INPUT id code :$3.;
  DATALINES;
1 K
2 M
3 X
4 W
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | channel
   1 | Kiosk
   2 | Mobile
   3 | X
   4 | Web
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_dictionary?
   If you use a DATA step, stop just after reading the first observation. Watch code,
   meaning as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, channel CHAR(64));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND channel = 'Kiosk') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND channel = 'Mobile') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND channel = 'X') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND channel = 'Web') */
