/* Q167   7 kyu   Ready for a rental
   Filtering a calculated value · battery limits

   The rental desk releases a battery only when its display reaches the departure mark. Apply the
   display limits before handing over a key.

   Set value to the charge constrained to the inclusive range 0 through 8. Replace a missing or
   negative charge with 0 and cap larger readings at 8.
   Keep each id and value at or above 6. Include the exact cutoff.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 11   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=11
   Follow the expression that evaluates a condition. The result can be stored, counted or used to
   decide whether to write the row.
   When does a subsetting condition evaluate a value calculated on the current row? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. charge;
  DATALINES;
1 A 6
2 A 8
3 A -3
4 A 1
5 B 14
6 B .
7 B 4
8 B 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 8
   5 | 8
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 6 in your program?
   If you use a DATA step, pause after SET with the condition id = 6. Watch charge=..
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
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
