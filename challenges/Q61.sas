/* Q61   7 kyu   The split signal
   Searching across fields

   An alarm fires if any of three case-sensitive labels contains the consecutive characters AB. Return only
   matching IDs. A match cannot cross labels. A dot means a blank label.

   Write work.sl_result with id.
   Choose Test or Attempt in SASLegend. */

/* Read first   Mike Zdeb (2009)
   Searching for Variable Values with CAT Functions: An Alternative to Arrays and Loops
   PDF page 5   https://saslexicon.org/NESUG/2009/FF04.pdf#page=5
   Searching a combined string can invent a match at the boundary between two fields.
   Can the end of one label and the start of the next form a false alarm? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id a :$8. b :$8. c :$8.;
  DATALINES;
1 XA B ZZ
2 XAB . F
3 . ab .
4 A . B
5 . . AB7
6 AB AB AB
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id
   2
   5
   6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch id, a, b
   as you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6) */
