/* Q1101   7 kyu   One list of readers
   UNION and duplicate removal

   Two neighborhood libraries are sharing a newsletter. Anyone who borrows books on both sides of
   town should get one invitation to the opening.

   Use a PROC SQL set operator to combine work.sl_north and work.sl_south into a single list of
   member codes.
   Return member once for every code in either list. Repetitions within a list and overlaps across
   lists count once.

   Output work.sl_result   member (text) */

/* Read first   Howard Schreier (2006)
   SQL Set Operators: So Handy Venn You Need Them
   PDF page 6   https://support.sas.com/resources/papers/proceedings/proceedings/sugi31/242-31.pdf#page=6
   Read the comparison of UNION, INTERSECT and EXCEPT. Decide which source rows should qualify and
   when copies should be removed.
   Does a repeated code have to appear in both sources to lose an extra copy? */

/* Prepared inputs */
DATA work.sl_north;
  INPUT member :$1.;
  DATALINES;
A
A
B
C
;
RUN;

DATA work.sl_south;
  INPUT member :$1.;
  DATALINES;
C
D
D
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   member
   A
   B
   C
   D
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many members should be listed?
   Run the program and open WORK.SL_RESULT in Libraries. Check a code repeated only on
   one side and another appearing on both.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (member CHAR(1));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=member = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=member = 'B') */
/* @assert row_count(work.sl_result, equals=1, where=member = 'C') */
/* @assert row_count(work.sl_result, equals=1, where=member = 'D') */
