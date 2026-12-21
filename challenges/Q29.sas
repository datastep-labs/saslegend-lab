/* Q29   6 kyu   Dispatch by region
   Macro parameters and filtering

   The dispatch office is splitting orders between regional desks. The coordinator wants one
   reusable instruction that can send each desk its own list.

   Complete dispatch once for both calls. Copy each matching order’s id and region to the table
   named by out.
   Use North and the default destination when no arguments are supplied. The second call requests
   South.

   Output work.sl_north   id (number), region (text)
   Output work.sl_south   id (number), region (text) */

/* Read first   Kirk Paul Lafler (2024)
   SAS Macro Programming Tips and Techniques
   PDF page 6   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-104.pdf#page=6
   Look at the discussion of macro parameters. Decide which inputs must vary on each call and which
   defaults make a common call short.
   What information belongs in the interface of a reusable macro? */

/* Prepared inputs */
DATA work.sl_orders;
  INPUT id region :$6.;
  DATALINES;
1 North
2 South
3 North
4 West
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_north sl_south;
QUIT;

/* Expected output
   work.sl_north
   id | region
   1 | North
   3 | North
   work.sl_south
   id | region
   2 | South
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare REGION and OUT at entry to each call. Did the second call inherit a value?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO dispatch(region=North,out=work.sl_north);
  /* Your code here */
%MEND dispatch;

/* Test runner */
%dispatch()
%dispatch(region=South,out=work.sl_south)

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_north)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_north (id num, region CHAR(64));
  QUIT;
%END;
%IF NOT %SYSFUNC(EXIST(work.sl_south)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_south (id num, region CHAR(64));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_north, equals=2) */
/* @assert row_count(work.sl_north, equals=1, where=id = 1 AND region = 'North') */
/* @assert row_count(work.sl_north, equals=1, where=id = 3 AND region = 'North') */
/* @assert row_count(work.sl_south, equals=1) */
/* @assert row_count(work.sl_south, equals=1, where=id = 2 AND region = 'South') */
