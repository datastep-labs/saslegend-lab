/* Q1100   3 kyu   The complete skill passport
   Relational division with nested NOT EXISTS

   A climbing club is printing passes for the advanced wall. A dozen repeats of one drill cannot
   replace a missing skill on the checklist.

   Use nested PROC SQL subqueries to find learners in work.sl_people who completed every skill
   listed in work.sl_required. Each row of work.sl_pass is a successful completion.
   Return name once per qualifying learner. Extra skills and repeated completions are allowed. A
   repeated skill cannot stand in for a missing requirement.

   Output work.sl_result   name (text) */

/* Read first   Lei Zhang and Danbo Yi (1998)
   Working with Subquery in the SQL procedure
   PDF page 2   https://saslexicon.org/NESUG/1998/p005.pdf#page=2
   Track the outer key into the inner query. For each candidate, ask whether a row exists that
   contradicts the condition.
   Which single missing pair would disqualify a candidate from an all-skills rule? */

/* Prepared inputs */
DATA work.sl_people;
  INPUT name :$3.;
  DATALINES;
Ari
Bea
Cy
Dee
;
RUN;

DATA work.sl_required;
  INPUT skill :$4.;
  DATALINES;
Sort
SQL
Freq
;
RUN;

DATA work.sl_pass;
  INPUT name :$3. skill :$4.;
  DATALINES;
Ari Sort
Ari SQL
Ari Freq
Ari Rank
Bea Sort
Bea SQL
Bea SQL
Cy Freq
Cy Sort
Cy SQL
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   name
   Ari
   Cy
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Why does Bea miss the passport?
   Run the program and open WORK.SL_RESULT in Libraries. Test a learner with three
   passes but only two distinct skills, and one with an extra skill.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (name CHAR(3));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=name = 'Ari') */
/* @assert row_count(work.sl_result, equals=1, where=name = 'Cy') */
