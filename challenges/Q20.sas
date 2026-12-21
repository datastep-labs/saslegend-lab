/* Q20   5 kyu   Weekend box office
   Base capstone

   Both theaters in town have closed for the weekend. Their owners want to settle accounts tonight,
   but the ticket machines counted canceled orders too.

   Combine both days of sales. Exclude every order with voided equal to 1.
   For each venue, sum ticket quantities as sold. Compute net by charging the unit price for each
   ticket and subtracting the fee once per order. Omit venues with no valid sales.

   Output work.sl_result   venue (text), sold (number), net (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 13   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=13
   Sketch the program data vector as the next observation arrives. Track which fields come from each
   input table.
   As the input source changes, what does one pass through the DATA step represent? */

/* Prepared inputs */
DATA work.sl_friday;
  INPUT venue :$5. qty price fee voided;
  DATALINES;
Hall 2 12 1 0
Park 1 8 2 0
Hall 1 12 0 1
;
RUN;

DATA work.sl_saturday;
  INPUT venue :$5. qty price fee voided;
  DATALINES;
Park 3 8 2 0
Hall 1 10 0 0
Pier 2 5 0 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   venue | sold | net
   Hall | 3 | 33
   Park | 4 | 28
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_friday?
   If you use a DATA step, stop just after reading the first observation. Watch venue,
   qty, price as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (venue CHAR(64), sold num, net num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=venue = 'Hall' AND sold = 3 AND net = 33) */
/* @assert row_count(work.sl_result, equals=1, where=venue = 'Park' AND sold = 4 AND net = 28) */
