/* Q46   3 kyu   Read the schema first
   Descriptor functions

   Two branches sent payroll files built in different years. The newer file includes bonuses, and
   the old one has no column for them at all.

   Write one pay macro for both input tables. Where the bonus column exists, add it to base_pay.
   Otherwise use base_pay alone.
   Create the requested output for each call with id and total. Avoid referring to a column the
   input lacks.

   Output work.sl_result   id (number), total (number)
   Output work.sl_fixedpay   id (number), total (number) */

/* Read first   Arthur L. Carpenter (2017)
   Building Intelligent Macros: Using Metadata Functions with the SAS Macro Language
   PDF page 5   https://support.sas.com/resources/papers/proceedings17/0835-2017.pdf#page=5
   Look at what the table descriptor reveals before the first observation is read. An absent field
   and a field containing a missing value require different decisions.
   What can a descriptor tell you without reading any observations? */

/* Prepared inputs */
DATA work.sl_fixed;
  INPUT id base_pay;
  DATALINES;
1 50
2 80
;
RUN;

DATA work.sl_variable;
  INPUT id base_pay bonus;
  DATALINES;
3 50 7
4 30 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result sl_fixedpay;
QUIT;

/* Expected output
   work.sl_result
   id | total
   3 | 57
   4 | 31
   work.sl_fixedpay
   id | total
   1 | 50
   2 | 80
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Step through the column lookup with both DATA arguments. Which branch gets generated?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO pay(data=work.sl_variable,out=work.sl_result);
  /* Your code here */
%MEND pay;

/* Test runner */
%pay()
%pay(data=work.sl_fixed,out=work.sl_fixedpay)

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, total num);
  QUIT;
%END;
%IF NOT %SYSFUNC(EXIST(work.sl_fixedpay)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_fixedpay (id num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND total = 57) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND total = 31) */
/* @assert row_count(work.sl_fixedpay, equals=2) */
/* @assert row_count(work.sl_fixedpay, equals=1, where=id = 1 AND total = 50) */
/* @assert row_count(work.sl_fixedpay, equals=1, where=id = 2 AND total = 80) */
