/* Q1011   5 kyu   Partial pallets
   Decimal arithmetic with SYSEVALF

   The truck is packed except for a handful of cartons. The dispatcher has to decide whether that
   last fraction needs a whole pallet position.

   Write one pallets macro for both calls. Divide volume by capacity and round up to a whole pallet
   count. Partial pallets cost as much as full ones.
   For each depot, multiply its fee by that count. Save id and numeric answer in the table named by
   out.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Arthur Li (2019)
   Creating In-line Style Macro Functions
   PDF page 2   https://pharmasug.org/proceedings/2019/AP/PharmaSUG-2019-AP-191.pdf#page=2
   Compare a macro that saves a result with one that supplies a value inside an expression. Identify
   the smallest piece of code the caller needs.
   When should the rounding happen if every pallet has a fixed handling fee? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id fee;
  DATALINES;
1 5
2 0
3 12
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
   1 | 15
   2 | 0
   3 | 36
   work.sl_second
   id | answer
   1 | 20
   2 | 0
   3 | 48
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare the two volumes before rounding. Which decision changes with one extra tenth?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO pallets(volume=, capacity=, out=);
  /* Your code here */
%MEND pallets;

/* Test runner */
%pallets(volume=7.5, capacity=2.5, out=work.sl_first)
%pallets(volume=7.6, capacity=2.5, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 15) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 36) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 20) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 48) */
