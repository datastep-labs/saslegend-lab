/* Q182   7 kyu   A clear approach
   Filtering a calculated value · laser gates

   A runner qualifies for a longer approach when the first beam break comes late enough in the
   sequence. A missing break earns no distance.

   Find the first X in signal, ignoring case. Store its one-based position as value, or zero when
   absent.
   Keep each id and value at or above 4. Include the exact cutoff.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 11   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=11
   Follow the expression that evaluates a condition. The result can be stored, counted or used to
   decide whether to write the row.
   When does a subsetting condition evaluate a value calculated on the current row? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A Xxy
2 A 1234567x
3 A ABCDEXX
4 A abCx
5 B abc
6 B abcdeX
7 B 123Xx
8 B abcdeFGX
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   2 | 8
   3 | 6
   4 | 4
   6 | 6
   7 | 4
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch signal=Xxy.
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
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
