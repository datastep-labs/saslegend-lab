/* Q1062   7 kyu   The unanswered poll
   Missing values in the denominator

   The neighborhood voted on a new playground. Residents who handed back an empty ballot want to
   know whether their ballots were counted.

   Use PROC FREQ on work.sl_polling. Every ballot belongs in the percentage base. Treat a blank
   choice as its own category.
   Return choice, count and percent for each category, including blanks. Use the 0 to 100 scale.

   Output work.sl_result   choice (text), count (number), percent (number) */

/* Read first   Marge Scerbo and Michael S. Lajiness (2005)
   PROC FREQ and PROC MEANS: To Stat or Not to Stat
   PDF page 6   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/263-30.pdf#page=6
   Locate the example with MISSING and the discussion of saving a frequency table. Consider which
   records enter the denominator.
   Does an unanswered ballot still belong to the population? */

/* Prepared inputs */
DATA work.sl_polling;
  INPUT choice :$4.;
  DATALINES;
Yes
.
No
Yes
.
Yes
No
Yes
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   choice | count | percent
   Yes | 4 | 50
   No | 2 | 25
   (blank) | 2 | 25
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the denominator of the Yes percentage?
   Run the program and open WORK.SL_RESULT in Libraries. The blank category needs a
   percentage of its own, based on every ballot.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (choice CHAR(4), count num, percent num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=choice = 'Yes' AND count = 4 AND percent = 50) */
/* @assert row_count(work.sl_result, equals=1, where=choice = 'No' AND count = 2 AND percent = 25) */
/* @assert row_count(work.sl_result, equals=1, where=choice = '' AND count = 2 AND percent = 25) */
