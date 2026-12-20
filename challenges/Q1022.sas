/* Q1022   5 kyu   Choose the ledger rule
   Generating statements with %SYSFUNC and IFC

   Use the positive parameter to generate one conditional SAS statement with IFC. Start with the signed balance. When positive is 1, set negative balances to zero. Otherwise set positive balances to zero. Keep every id. Write one reusable macro. Each call reads work.sl_input and creates its own output with numeric id and answer.
   Choose Test or Attempt in SASLegend. */

/* Read first   Ronald J. Fehd (2009)
   Using Functions SYSFUNC and IFC to Conditionally Execute Statements in Open Code
   PDF page 4   https://saslexicon.org/SUGI_SGF/2009/054-2009.pdf#page=4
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
