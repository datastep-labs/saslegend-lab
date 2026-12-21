/* Q226   7 kyu   The number on the lanyard
   Row calculation · badge suffixes

   Exhibitors print badges in several styles. The fair counts meal vouchers from the final number on
   each badge, however many codes come first.

   Set value to the integer represented by the last hyphen-separated part of badge. Ignore leading
   zeros in that part.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2007)
   An Introduction to SAS Character Functions
   PDF page 8   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/217-2007.pdf#page=8
   Read the word numbers from both ends of a string. Decide exactly which characters can separate
   two parts.
   How could you select the same relative piece of a badge at several different depths? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. badge :$32.;
  DATALINES;
1 A W-01
2 A R-A-4
3 A E-006
4 A Q-6
5 B S-004
6 B NE-X-08
7 B N-0
8 B Z-008
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 1
   2 | 4
   3 | 6
   4 | 6
   5 | 4
   6 | 8
   7 | 0
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch badge=W-01.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
