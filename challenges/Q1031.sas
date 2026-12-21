/* Q1031   8 kyu   One badge per guest
   Unique keys with NODUPKEY

   The festival has three entrances and a very small box of badges. A guest who comes back through
   another gate should still get just one.

   Use PROC SORT on work.sl_checkin. Issue one badge for each distinct guest code, even when a guest
   visits different doors.
   Return just guest. Include people who appeared once.

   Output work.sl_result   guest (text) */

/* Read first   Britta Kelsey (2005)
   The Mystery of the PROC SORT Options NODUPRECS and NODUPKEY Revealed
   PDF page 4   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/037-30.pdf#page=4
   Compare which observations survive when the key is only part of the row and when every field
   belongs to the key.
   How many fields identify a person here? */

/* Prepared inputs */
DATA work.sl_checkin;
  INPUT guest :$5. door :$4.;
  DATALINES;
Ivo East
Mina West
Ivo West
Luz East
Mina West
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   guest
   Ivo
   Luz
   Mina
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many badges are needed?
   Run the program and open WORK.SL_RESULT in Libraries. Cross out the door column
   before counting the distinct people left.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (guest CHAR(5));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=guest = 'Ivo') */
/* @assert row_count(work.sl_result, equals=1, where=guest = 'Luz') */
/* @assert row_count(work.sl_result, equals=1, where=guest = 'Mina') */
