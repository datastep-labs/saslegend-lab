/* Q1197   6 kyu   Three uses for one column
   Repeated analysis items and aliases in PROC REPORT

   The support center is negotiating a phone contract. The provider bills by the minute, but the
   manager also wants to know how many calls were timed.

   Use PROC REPORT to summarize work.sl_calls by team. Analyze minutes twice, once for its sum and
   once for the count of known durations. Give the two statistics separate report column names.
   Return team, total and known. Include zero minutes in the count and ignore missing durations.
   Each team has a known duration.

   Output work.sl_result   team (text), total (number), known (number) */

/* Read first   Kirk Paul Lafler, Ben Cochran, Joshua M. Horstman and Ray Pass (2019)
   The Battle of the Titans (Part II): PROC TABULATE versus PROC REPORT
   PDF page 6   https://saslexicon.org/SESUG/2019/SESUG2019_Paper-143_Final_PDF.pdf#page=6
   Look at how repeated analysis variables receive different names for different statistics.
   Identify which columns define a report group.
   Why do two statistics of the same analysis variable need different names in the saved report? */

/* Prepared inputs */
DATA work.sl_calls;
  INPUT team :$1. minutes;
  DATALINES;
N 8
S 3
N .
S 0
S .
N 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   team | total | known
   N | 12 | 2
   S | 3 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many known durations does team S have?
   Run the program and open WORK.SL_RESULT in Libraries. Check that team S keeps its
   zero-minute call without counting the missing one.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (team CHAR(1), total num, known num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'N' AND total = 12 AND known = 2) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'S' AND total = 3 AND known = 2) */
