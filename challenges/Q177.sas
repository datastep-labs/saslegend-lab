/* Q177   6 kyu   A supervisor’s signature
   Filtering a calculated value · crate tariffs

   The shipping office needs approval for every charge that reaches the signing limit. Check the
   bill after both tariff bands have been applied.

   Set value to the total shipping charge. Each of the first five kilograms costs one credit. Each
   kilogram above five costs three credits.
   Keep each id and value at or above 5. Include the exact cutoff.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 11   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=11
   Follow the expression that evaluates a condition. The result can be stored, counted or used to
   decide whether to write the row.
   When does a subsetting condition evaluate a value calculated on the current row? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. kg;
  DATALINES;
1 A 8
2 A 4
3 A 5
4 A 1
5 B 9
6 B 7
7 B 0
8 B 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 14
   3 | 5
   5 | 17
   6 | 11
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch kg=8. Step
   through the calculation and compare with the expected output. For a procedure,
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
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 17) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 11) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
