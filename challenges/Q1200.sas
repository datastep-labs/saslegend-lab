/* Q1200   4 kyu   Totals without counting twice
   PROC TABULATE with ALL and summary rows

   A director wants revenue by region, by channel and for the entire business on one page. Last
   month someone added the totals back into the figures.

   Use PROC TABULATE with work.sl_revenue. Show each region and an overall row on the row dimension,
   then each channel and an overall column on the column dimension. Sum amount.
   Use the saved result to keep only the total for each region across all channels and the grand
   total. Exclude individual cells and channel-only totals. Region and channel codes are always
   present in the input.
   Return region and total. Label the grand total All. Each original amount must contribute once to
   that grand total.

   Output work.sl_result   region (text), total (number) */

/* Read first   Arthur L. Carpenter (2011)
   PROC TABULATE: A Getting Started Tutorial
   PDF page 5   https://saslexicon.org/SUGI_SGF/2011/260-2011.pdf#page=5
   Find how ALL creates overall statistics across a classification. Compare the total cells with the
   original detail cells.
   Which dimension must be collapsed on every row you want to keep? */

/* Prepared inputs */
DATA work.sl_revenue;
  INPUT region :$5. channel :$3. amount;
  DATALINES;
North Web 7
South Web 2
North App 5
South App 8
North Web -1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   region | total
   North | 11
   South | 10
   All | 21
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the grand total before any subtotals are displayed?
   Run the program and open WORK.SL_RESULT in Libraries. Verify that the two regional
   totals add to the All row and that no separate channel total survives.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (region CHAR(5), total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=region = 'North' AND total = 11) */
/* @assert row_count(work.sl_result, equals=1, where=region = 'South' AND total = 10) */
/* @assert row_count(work.sl_result, equals=1, where=region = 'All' AND total = 21) */
