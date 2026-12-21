/* Q1179   5 kyu   The list of exceptions
   A default rule in a CNTLIN table

   A shop has changed its list of approved stock categories. The buyer wants a short list of records
   to fix before the next order goes out.

   Work.sl_valid contains the only approved category codes and their labels. Use PROC FORMAT with
   CNTLIN= to build a character lookup with a fallback label of Review for every unrecognized code,
   including blanks.
   Apply it to work.sl_batch. Return row_id and category only for records assigned to Review. None
   of the approved labels is Review.

   Output work.sl_result   row_id (number), category (text) */

/* Read first   Christianna S. Williams (2007)
   Using PROC FORMAT for Data Validation and Clean-Up
   PDF page 7   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/240-2007.pdf#page=7
   Williams adds a fallback for codes that have no explicit match. Consider how a missing code will
   be handled.
   What special control record can describe every value outside the explicit mappings? */

/* Prepared inputs */
DATA work.sl_valid;
  INPUT code :$2. title :$6.;
  DATALINES;
BK Books
PT Paint
CD Music
;
RUN;

DATA work.sl_batch;
  INPUT row_id code :$2.;
  DATALINES;
1 BK
2 Z9
3 .
4 CD
5 ZZ
6 PT
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   row_id | category
   2 | Review
   3 | Review
   5 | Review
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which row still needs review even though it has no code?
   Run the program and open WORK.SL_RESULT in Libraries. Confirm that all valid codes
   disappear and a blank remains in the exceptions.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (row_id num, category CHAR(6));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=row_id = 2 AND category = 'Review') */
/* @assert row_count(work.sl_result, equals=1, where=row_id = 3 AND category = 'Review') */
/* @assert row_count(work.sl_result, equals=1, where=row_id = 5 AND category = 'Review') */
