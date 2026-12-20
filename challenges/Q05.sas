/* Q05   6 kyu   The last day
   SAS dates and INTNX

   Convert the ISO string booked to a SAS date. Set closes to the last day of the same month. Display it with DATE9.

   Use work.sl_bookings. Create the following output.
   work.sl_result   id, closes
   Choose Test or Attempt in SASLegend. */

/* Read first   Joshua M. Horstman (2018)
   Dating for SAS Programmers
   PDF page 11   https://www.wuss.org/proceedings/2018/wuss2018.080.bt.pdf#page=11
   Which interval contains the booking date? */

/* Prepared inputs */
DATA work.sl_bookings;
  INPUT id booked :$10.;
  DATALINES;
1 2024-02-01
2 2023-02-14
3 2024-12-31
4 2024-04-04
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | closes
   1 | 29FEB2024
   2 | 28FEB2023
   3 | 31DEC2024
   4 | 30APR2024
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_bookings?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   booked as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result;
  SET work.sl_bookings;
  LENGTH closes 8;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND closes = '29FEB2024'D) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND closes = '28FEB2023'D) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND closes = '31DEC2024'D) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND closes = '30APR2024'D) */
