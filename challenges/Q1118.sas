/* Q1118   5 kyu   Unordered practice pairs
   Self joins without mirrored pairs

   A music school is assigning duets within each class. If Bea has already played with Lin,
   reversing their names should never book them a second rehearsal.

   Use a PROC SQL self join on work.sl_class to pair classmates. Every pair must come from the same
   class and have two different students.
   Return class, first_id and second_id. Put the smaller id first and include each pair once,
   regardless of input order.

   Output work.sl_result   class (text), first_id (number), second_id (number) */

/* Read first   Christianna S. Williams (2012)
   Queries, Joins, and WHERE Clauses, Oh My!! Demystifying PROC SQL
   PDF page 27   https://saslexicon.org/SESUG/2012/HW-06.pdf#page=27
   Trace the possible combinations in a many-to-many match. Identify the condition that limits those
   combinations to useful pairs.
   Which condition removes both self matches and the reversed copy of a pair? */

/* Prepared inputs */
DATA work.sl_class;
  INPUT id class :$1.;
  DATALINES;
5 A
3 B
2 A
8 A
1 B
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   class | first_id | second_id
   A | 2 | 5
   A | 2 | 8
   A | 5 | 8
   B | 1 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many different pairs can class A make?
   Run the program and open WORK.SL_RESULT in Libraries. Every output record must have a
   smaller first ID and two members of the same class.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (class CHAR(1), first_id num, second_id num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=class = 'A' AND first_id = 2 AND second_id = 5) */
/* @assert row_count(work.sl_result, equals=1, where=class = 'A' AND first_id = 2 AND second_id = 8) */
/* @assert row_count(work.sl_result, equals=1, where=class = 'A' AND first_id = 5 AND second_id = 8) */
/* @assert row_count(work.sl_result, equals=1, where=class = 'B' AND first_id = 1 AND second_id = 3) */
