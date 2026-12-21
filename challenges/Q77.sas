/* Q77   4 kyu   Rules on demand
   Data-driven execution

   A loading dock changes its alert thresholds every week. The inspector wants to add a rule at the
   bottom of a table without rewriting the report.

   For each rule, count measured loads at or above its cutoff as hits. Ignore missing loads.
   Keep every rule code, even when two rules share a cutoff or no load qualifies.

   Output work.sl_result   rule (text), hits (number) */

/* Read first   Arthur Li (2018)
   Simplifying Your %DO Loop with CALL EXECUTE
   PDF page 2   https://saslexicon.org/PharmaSUG_CN/2018/Pharmasug-China-2018-AD40.pdf#page=2
   A control table can specify the work that follows a DATA step. Generated statements execute after
   the step finishes.
   What happens to a rule for which no observations qualify? */

/* Prepared inputs */
DATA work.sl_rules;
  INPUT rule :$4. cutoff;
  DATALINES;
A 5
B 9
C 20
D 5
;
RUN;

DATA work.sl_loads;
  INPUT id load;
  DATALINES;
1 5
2 .
3 8
4 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   rule | hits
   A | 3
   B | 1
   C | 0
   D | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_rules?
   If you use a DATA step, stop just after reading the first observation. Watch rule,
   cutoff as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (rule CHAR(40), hits num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=rule = 'A' AND hits = 3) */
/* @assert row_count(work.sl_result, equals=1, where=rule = 'B' AND hits = 1) */
/* @assert row_count(work.sl_result, equals=1, where=rule = 'C' AND hits = 0) */
/* @assert row_count(work.sl_result, equals=1, where=rule = 'D' AND hits = 3) */
