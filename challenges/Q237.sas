/* Q237   7 kyu   When the ticket will not fit
   Filtering a calculated value · padded codes

   A station needs to flag large ticket numbers for a second printer. Padding alone should never
   send a passenger to the longer line.

   Set value to the number of digits remaining after removing only the leading zeros from code. An
   all-zero code has length zero.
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
  INPUT id crew :$2. code :$32.;
  DATALINES;
1 A 000
2 A 00087654321
3 A 01234
4 A 0123456
5 B 12345678
6 B 8000
7 B 05
8 B 00123456
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   2 | 8
   4 | 6
   5 | 8
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch code=000.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
