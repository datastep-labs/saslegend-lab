/* Q1085   4 kyu   A seat at every workshop
   Three tables and many-to-many matches

   The craft school moved one class into several sessions. Every enrolled member needs a place on
   each applicable attendance sheet.

   Use PROC SQL to combine work.sl_members, work.sl_enroll and work.sl_times. Each enrollment
   connects a member to a class. A class can have several sessions.
   Return name and slot for every matching member and session. Ignore unknown members and classes
   without sessions.

   Output work.sl_result   name (text), slot (number) */

/* Read first   Kirk Paul Lafler and Charu Shankar (2017)
   One-to-One, One-to-Many, and Many-to-Many Joins Using PROC SQL
   PDF page 7   https://saslexicon.org/WUSS/2017/2017-124_Final_Paper_PDF.pdf#page=7
   Trace the join path across three tables. Check what each additional condition contributes to a
   complete match.
   Which input connects the names to the class sessions? */

/* Prepared inputs */
DATA work.sl_members;
  INPUT member name :$5.;
  DATALINES;
1 Eli
2 Zen
3 Cam
;
RUN;

DATA work.sl_enroll;
  INPUT member class :$1.;
  DATALINES;
1 A
1 B
2 A
3 C
8 B
;
RUN;

DATA work.sl_times;
  INPUT class :$1. slot;
  DATALINES;
A 9
A 15
B 12
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   name | slot
   Eli | 9
   Eli | 15
   Eli | 12
   Zen | 9
   Zen | 15
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many rows come from class A alone?
   Run the program and open WORK.SL_RESULT in Libraries. Check the member who enrolled
   in two classes and the class with no meeting time.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (name CHAR(5), slot num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=name = 'Eli' AND slot = 9) */
/* @assert row_count(work.sl_result, equals=1, where=name = 'Eli' AND slot = 15) */
/* @assert row_count(work.sl_result, equals=1, where=name = 'Eli' AND slot = 12) */
/* @assert row_count(work.sl_result, equals=1, where=name = 'Zen' AND slot = 9) */
/* @assert row_count(work.sl_result, equals=1, where=name = 'Zen' AND slot = 15) */
