/* Q1021   6 kyu   The formatted ceiling
   %SYSFUNC and INPUTN

   Two suppliers express the same kind of limit in different numeric conventions. The receiving desk
   wants a single rule for how much it can accept.

   Complete ceiling by reading the limit argument with its supplied numeric informat. The first call
   uses the default informat.
   For each id, cap known units at the converted limit and use zero for an unknown shipment. Write
   the result as answer to each call’s out table.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Chris Yindra (1998)
   %SYSFUNC - The Brave New Macro World
   PDF page 2   https://support.sas.com/resources/papers/proceedings/proceedings/sugi23/Advtutor/p44.pdf#page=2
   Identify where text crosses between the macro language and a SAS function. A comma in a formatted
   number must survive that crossing.
   What does the macro processor see before the formatted limit becomes a number? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id units;
  DATALINES;
1 1250
2 850
3 .
4 2310
;
RUN;

DATA work.sl_first work.sl_second;
  LENGTH id answer 8;
  CALL MISSING(id, answer);
  STOP;
RUN;

/* Expected output
   work.sl_first
   id | answer
   1 | 1200
   2 | 850
   3 | 0
   4 | 1200
   work.sl_second
   id | answer
   1 | 900
   2 | 850
   3 | 0
   4 | 900
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Inspect LIMIT and INFORMAT at entry. Does the comma belong to the value or to the
   call?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO ceiling(limit=, informat=COMMA12., out=);
  /* Your code here */
%MEND ceiling;

/* Test runner */
%ceiling(limit=%STR(1,200), out=work.sl_first)
%ceiling(limit=00900, informat=5., out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=4) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 1200) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 850) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 4 AND answer = 1200) */
/* @assert row_count(work.sl_second, equals=4) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 900) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 850) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=1, where=id = 4 AND answer = 900) */
