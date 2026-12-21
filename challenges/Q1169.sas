/* Q1169   4 kyu   All quotes for a key
   MULTIDATA and FIND_NEXT

   The purchasing desk has several quotes for the same part. Before inviting suppliers to bid again,
   the buyer wants to know how many already fit the budget.

   Load work.sl_quotes into a MULTIDATA hash keyed by item. For every row of work.sl_budget count
   the quotes for that item that are at or below its budget.
   Return request, offers and cheapest, the lowest affordable price. Duplicate quotes count
   separately. Keep requests with no affordable quotes and report zero offers and a missing cheapest
   value.

   Output work.sl_result   request (number), offers (number), cheapest (number) */

/* Read first   Paul M. Dorfman (2015)
   Using the SAS Hash Object with Duplicate Key Entries
   PDF page 5   https://saslexicon.org/SESUG/2015/BB-94.pdf#page=5
   Dorfman walks a list of values for one key. Compare the first match with each subsequent
   successful call.
   When the first matching quote exceeds the budget, which other records still need checking? */

/* Prepared inputs */
DATA work.sl_quotes;
  INPUT item :$1. price;
  DATALINES;
A 9
B 12
A 5
A 5
B 8
A 7
;
RUN;

DATA work.sl_budget;
  INPUT request item :$1. budget;
  DATALINES;
1 A 7
2 B 6
3 C 10
4 B 12
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   request | offers | cheapest
   1 | 3 | 5
   2 | 0 | .
   3 | 0 | .
   4 | 2 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How many quotes meet request 1’s limit of 7?
   Pause after a read. Check that request 2 clears both fields even though request 1
   found several good quotes.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (request num, offers num, cheapest num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=request = 1 AND offers = 3 AND cheapest = 5) */
/* @assert row_count(work.sl_result, equals=1, where=request = 2 AND offers = 0 AND cheapest = .) */
/* @assert row_count(work.sl_result, equals=1, where=request = 3 AND offers = 0 AND cheapest = .) */
/* @assert row_count(work.sl_result, equals=1, where=request = 4 AND offers = 2 AND cheapest = 8) */
