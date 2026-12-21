/* Q1019   2 kyu   Reserve the remaining seats
   Generated allocation order and row state

   Two venues book from the same waiting lists in different priority orders. A large group could use
   the seats that would otherwise go to several smaller groups.

   Complete seats for each priority list. Start each venue with its own capacity. Serve each named
   group in order, giving at most its demand and the seats left. Missing demand is zero.
   Return id and only the number of seats given to the final named group as answer. The calls use
   different lists and output tables.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Joe Matise (2019)
   Writing Code With Your Data: Basics of Data-Driven Programming Techniques
   PDF page 5   https://www.wuss.org/proceedings/2019/wuss2019.113.bt.pdf#page=5
   Follow the order of text generated from a list. Decide how the position of an item controls the
   expression built for it.
   What must reset for each row, and what should stay fixed for a whole call? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id capacity walkup member guest;
  DATALINES;
1 10 7 4 2
2 6 1 . 8
3 12 3 4 2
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
   1 | 0
   2 | 5
   3 | 2
   work.sl_second
   id | answer
   1 | 4
   2 | 0
   3 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare PRIORITY at entry and inspect the first token. Which group gets the first
   chance?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO seats(priority=, out=);
  /* Your code here */
%MEND seats;

/* Test runner */
%seats(priority=member walkup guest, out=work.sl_first)
%seats(priority=guest member, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 5) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 2) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 4) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 4) */
