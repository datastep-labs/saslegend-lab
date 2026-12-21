/* Q1147   7 kyu   One calibration for every lane
   Conditional SET and retained input values

   After the meet, the timekeeper discovered that one clock setting affected every lane. The
   committee wants the same correction applied across the board.

   The single row of work.sl_offset contains the same correction for every lane. Read it once with a
   conditional SET and use a second SET to process all rows of work.sl_lanes.
   Return lane and adjusted, the reading plus correction. A missing reading gives a missing result.

   Output work.sl_result   lane (number), adjusted (number) */

/* Read first   Jack E. Fuller (1999)
   Programming Idioms Using the SET Statement
   PDF page 2   https://support.sas.com/resources/papers/proceedings/proceedings/sugi24/Posters/p235-24.pdf#page=2
   Follow the variables brought in by SET and see how their values persist when the statement does
   not run again.
   Why can the correction remain available on a later iteration without another read? */

/* Prepared inputs */
DATA work.sl_offset;
  INPUT correction;
  DATALINES;
-2
;
RUN;

DATA work.sl_lanes;
  INPUT lane reading;
  DATALINES;
1 12
2 2
3 .
4 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   lane | adjusted
   1 | 10
   2 | 0
   3 | .
   4 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How many times should the calibration input be read successfully?
   Pause after a read. Check that lane 4 still uses the original correction after a
   missing reading.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (lane num, adjusted num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=lane = 1 AND adjusted = 10) */
/* @assert row_count(work.sl_result, equals=1, where=lane = 2 AND adjusted = 0) */
/* @assert row_count(work.sl_result, equals=1, where=lane = 3 AND adjusted = .) */
/* @assert row_count(work.sl_result, equals=1, where=lane = 4 AND adjusted = 6) */
