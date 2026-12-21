/* Q33   6 kyu   Half a point
   Conditional macro logic

   Two contests share a scoring service. One welcomes a contestant exactly on the mark, while the
   other requires a score above it.

   Complete rate for the two supplied calls. Keep the id when rating exceeds mark. Include equality
   only when inclusive is Y.
   Write each set of ids to its requested output. The pass mark can be fractional.

   Output work.sl_result   id (number)
   Output work.sl_strict   id (number) */

/* Read first   Kirk Paul Lafler (2024)
   SAS Macro Programming Tips and Techniques
   PDF page 3   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-104.pdf#page=3
   Inspect the text resolved inside a macro. Distinguish a choice made while generating code from a
   comparison made for each SAS observation.
   Which parts of the program can be decided before the DATA step runs? */

/* Prepared inputs */
DATA work.sl_ratings;
  INPUT id rating;
  DATALINES;
1 7
2 7.5
3 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result sl_strict;
QUIT;

/* Expected output
   work.sl_result
   id
   2
   3
   work.sl_strict
   id
   3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare MARK and INCLUSIVE in both calls. What changes at the exact cutoff?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO rate(mark=7.5,inclusive=Y,out=work.sl_result);
  /* Your code here */
%MEND rate;

/* Test runner */
%rate()
%rate(inclusive=n,out=work.sl_strict)

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num);
  QUIT;
%END;
%IF NOT %SYSFUNC(EXIST(work.sl_strict)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_strict (id num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3) */
/* @assert row_count(work.sl_strict, equals=1) */
/* @assert row_count(work.sl_strict, equals=1, where=id = 3) */
