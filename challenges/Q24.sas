/* Q24   6 kyu   The returning crowd
   HAVING and DISTINCT

   The festival is choosing which events to bring back. A visitor kept stepping outside for phone
   calls, triggering the turnstile on every return.

   For each event, count different visitors as people. Keep only events with at least two people,
   even when a visitor scans in repeatedly.

   Output work.sl_result   event (text), people (number) */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 18   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=18
   Compare the number of selected records with the number of different identifiers. Repeated
   identifiers tell you why the two counts diverge.
   When a visitor comes back, which count should stay the same? */

/* Prepared inputs */
DATA work.sl_entries;
  INPUT event :$3. visitor;
  DATALINES;
A 1
A 2
A 1
B 4
B 4
C 7
C 9
C 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   event | people
   A | 2
   C | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_entries in Libraries and compare the rows with
   the expected table. Inspect the SAS log for warnings. A PROC statement cannot be
   stepped through with the DATA step debugger.
*/
/* Your program */
PROC SQL;
  /* Your code here. Create work.sl_result. */
QUIT;

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (event CHAR(64), people num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=event = 'A' AND people = 2) */
/* @assert row_count(work.sl_result, equals=1, where=event = 'C' AND people = 3) */
