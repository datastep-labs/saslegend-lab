/* Q1071   8 kyu   The night bus
   Column aliases and a WHERE filter

   The last rehearsal ends at eight in the evening. A stagehand has to find a bus home and cannot
   gamble on a blank timetable entry.

   Use PROC SQL to find departures at or after 20 in work.sl_bus. The hour is on a 24-hour clock.
   Omit unknown departure hours.
   Create work.sl_result with line and leaves. Use the original hour as leaves and leave bay out.

   Output work.sl_result   line (text), leaves (number) */

/* Read first   Christianna S. Williams (2012)
   Queries, Joins, and WHERE Clauses, Oh My!! Demystifying PROC SQL
   PDF page 4   https://saslexicon.org/SESUG/2012/HW-06.pdf#page=4
   Read the clause order from SELECT through WHERE. Identify the part that chooses columns and the
   part that chooses records.
   Which field will still exist under a new name after selection? */

/* Prepared inputs */
DATA work.sl_bus;
  INPUT line :$2. hour bay;
  DATALINES;
B1 19 3
B2 20 1
B3 23 4
B4 . 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   line | leaves
   B2 | 20
   B3 | 23
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which bus departs exactly on the cutoff?
   Run the program and open WORK.SL_RESULT in Libraries. Read the result heading. The
   original hour must appear under the name leaves.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (line CHAR(2), leaves num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=line = 'B2' AND leaves = 20) */
/* @assert row_count(work.sl_result, equals=1, where=line = 'B3' AND leaves = 23) */
