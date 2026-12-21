/* Q1097   6 kyu   The overdue kits
   Correlated NOT EXISTS and a deadline

   The makerspace is reviewing equipment loans. A kit returned after the next class started caused
   just as much trouble as one that never came back.

   Use PROC SQL to find loans in work.sl_loan with no return on or before their due day in
   work.sl_return. A late return still counts as overdue.
   Return loan only. Include loans without any return and treat a return exactly on time as timely.
   All day numbers are known.

   Output work.sl_result   loan (number) */

/* Read first   Lei Zhang and Danbo Yi (1998)
   Working with Subquery in the SQL procedure
   PDF page 2   https://saslexicon.org/NESUG/1998/p005.pdf#page=2
   Track the outer key into the inner query. For each candidate, ask whether a row exists that
   contradicts the condition.
   What single piece of evidence is enough to rule a loan out? */

/* Prepared inputs */
DATA work.sl_loan;
  INPUT loan due;
  DATALINES;
1 4
2 6
3 2
4 8
5 5
;
RUN;

DATA work.sl_return;
  INPUT loan day;
  DATALINES;
1 4
2 7
4 7
4 10
5 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   loan
   2
   3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Why is loan 4 excluded?
   Run the program and open WORK.SL_RESULT in Libraries. Apply the same test to a loan
   with no return and one with both early and late records.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (loan num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=loan = 2) */
/* @assert row_count(work.sl_result, equals=1, where=loan = 3) */
