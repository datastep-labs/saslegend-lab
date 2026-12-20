/* Q1025   3 kyu   Read the tariff book
   %SYSFUNC cursor loop with FETCH and GETVAR

   Scan work.sl_input in its original order with a macro loop. Find the last known tariff for the requested zone, ignoring later missing tariffs. Apply that one rate to every row regardless of zone. Return units times the rate. Read the zone and tariff through the open dataset handle and close it before the output step. Write one reusable macro. Each call reads work.sl_input and creates its own output with numeric id and answer.
   Choose Test or Attempt in SASLegend. */

/* Read first   Amarnath Vijayarangan (2016)
   Virtual Accessing of a SAS Data Set Using OPEN, FETCH, and CLOSE Functions with %SYSFUNC and %DO Loops
   PDF page 2   https://support.sas.com/resources/papers/proceedings16/8140-2016.pdf#page=2
   What tells the macro that the cursor has reached the end of the dataset? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id zone :$8. rate units;
  DATALINES;
1 East 2 4
2 West 7 0
3 East 5 3
4 West . 2
5 East . 1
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
   1 | 20
   2 | 0
   3 | 15
   4 | 10
   5 | 5
   work.sl_second
   id | answer
   1 | 28
   2 | 0
   3 | 21
   4 | 14
   5 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Can an empty tariff erase a previous match?
   Watch the requested zone, the current row and your saved rate. When East has a
   missing tariff, step through your decision and see whether the saved rate changes.
   Optional pause: add this on its own line after reading the row. Use your own variable
   names for region and amount.
   %pry(when=&region. = East AND &amount. = . AND &zone. = East)
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO tariff(zone=, out=);
  /* Your code here */
%MEND tariff;

/* Test runner */
%tariff(zone=East, out=work.sl_first)
%tariff(zone=West, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=5) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 20) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 15) */
/* @assert row_count(work.sl_first, equals=1, where=id = 4 AND answer = 10) */
/* @assert row_count(work.sl_first, equals=1, where=id = 5 AND answer = 5) */
/* @assert row_count(work.sl_second, equals=5) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 28) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 21) */
/* @assert row_count(work.sl_second, equals=1, where=id = 4 AND answer = 14) */
/* @assert row_count(work.sl_second, equals=1, where=id = 5 AND answer = 7) */
