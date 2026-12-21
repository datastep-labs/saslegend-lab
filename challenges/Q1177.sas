/* Q1177   7 kyu   A code we have never seen
   Character formats and OTHER

   A supplier has started sending an unfamiliar job status. The supervisor needs to distinguish an
   unexpected code from a field nobody filled in.

   Use a character format for the status codes in work.sl_jobs. Map R and S to Open and D to Done. A
   blank status means Unset. Every other code, including lowercase letters, means Check.
   Return job and state as text. Match case exactly.

   Output work.sl_result   job (number), state (text) */

/* Read first   Jonas V. Bilenas (2008)
   I Can Do That with PROC FORMAT
   PDF page 8   https://support.sas.com/resources/papers/proceedings/pdfs/sgf2008/174-2008.pdf#page=8
   Check how a missing input and a catch-all label interact. Look at the control field used for
   values outside a mapping.
   When does a blank value enter the catch-all rule? */

/* Prepared inputs */
DATA work.sl_jobs;
  INPUT job status :$1.;
  DATALINES;
1 R
2 S
3 D
4 .
5 X
6 r
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   job | state
   1 | Open
   2 | Open
   3 | Done
   4 | Unset
   5 | Check
   6 | Check
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which state belongs beside a lowercase r?
   Run the program and open WORK.SL_RESULT in Libraries. Check that an unknown code and
   a blank produce different output strings.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (job num, state CHAR(5));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=job = 1 AND state = 'Open') */
/* @assert row_count(work.sl_result, equals=1, where=job = 2 AND state = 'Open') */
/* @assert row_count(work.sl_result, equals=1, where=job = 3 AND state = 'Done') */
/* @assert row_count(work.sl_result, equals=1, where=job = 4 AND state = 'Unset') */
/* @assert row_count(work.sl_result, equals=1, where=job = 5 AND state = 'Check') */
/* @assert row_count(work.sl_result, equals=1, where=job = 6 AND state = 'Check') */
