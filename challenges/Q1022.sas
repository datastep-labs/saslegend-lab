/* Q1022   5 kyu   Choose the ledger rule
   Generating statements with %SYSFUNC and IFC

   The cash desk prints one list for payments and another for credits. The clerk wants a switch that
   keeps the right side of the ledger on each run.

   Complete ledger by using %SYSFUNC with IFC to generate one conditional SAS statement per call.
   Start answer at the signed balance.
   With positive equal to 1, replace negative balances with zero. Otherwise replace positive
   balances with zero. Keep every id in the named output.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Ronald J. Fehd (2009)
   Using Functions SYSFUNC and IFC to Conditionally Execute Statements in Open Code
   PDF page 4   https://saslexicon.org/SUGI_SGF/2009/054-2009.pdf#page=4
   Read the example as a code generator. Separate the expression that chooses a statement from the
   statement that will run for each observation.
   Which decision is known before any observations are read? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id balance;
  DATALINES;
1 -9
2 0
3 12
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
   1 | 0
   2 | 0
   3 | 12
   work.sl_second
   id | answer
   1 | -9
   2 | 0
   3 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Which call changes the rule?
   Debug the second ledger call. Break on the DATA statement inside the macro. Inspect
   POSITIVE and OUT before any rows are read. Compare the generated statement with the
   first call.
   Optional pause: add this on its own line inside ledger immediately before its DATA
   statement.
   %pry(when=&positive. = 0)
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO ledger(positive=, out=);
  /* Your code here */
%MEND ledger;

/* Test runner */
%ledger(positive=1, out=work.sl_first)
%ledger(positive=0, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 12) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = -9) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 0) */
