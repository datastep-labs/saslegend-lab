/* Q1070   4 kyu   A share within a share
   Weighted three-way tables and column percentages

   A retailer is deciding which order channels to keep open. The proportion of phone orders may look
   very different from one city or product to the next.

   The entries in work.sl_orders are already aggregated. Use PROC FREQ to calculate each channel’s
   share of orders within each city and product. The units column gives the number of orders.
   Return city, channel, product, count and col_pct for each observed combination. Use the 0 to 100
   scale with city as the layer, channel as the row and product as the column.

   Output work.sl_result   city (text), channel (text), product (text), count (number), col_pct
   (number) */

/* Read first   Adeline Wilcox (1993)
   Three-Way Crosstabulation with PROC FREQ and the OUTPCT Option
   PDF page 2   https://saslexicon.org/NESUG/1993/NESUG93036a.pdf#page=2
   Identify the first variable in the three-way request. Check which percentages restart inside that
   layer and how empty cells are handled.
   Which two keys identify the denominator of a single channel share? */

/* Prepared inputs */
DATA work.sl_orders;
  INPUT city :$1. channel :$1. product :$1. units;
  DATALINES;
A X P 3
A Y P 1
A X Q 2
A Y Q 2
B X P 1
B Y P 3
B X Q 1
B Y Q 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   city | channel | product | count | col_pct
   A | X | P | 3 | 75
   A | Y | P | 1 | 25
   A | X | Q | 2 | 50
   A | Y | Q | 2 | 50
   B | X | P | 1 | 25
   B | Y | P | 3 | 75
   B | X | Q | 1 | 50
   B | Y | Q | 1 | 50
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many orders divide channel X’s count at city B for product P?
   Run the program and open WORK.SL_RESULT in Libraries. Check each city and product
   separately. Its two channel percentages should add to 100.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (city CHAR(1), channel CHAR(1), product CHAR(1), count num, col_pct num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=city = 'A' AND channel = 'X' AND product = 'P' AND count = 3 AND col_pct = 75) */
/* @assert row_count(work.sl_result, equals=1, where=city = 'A' AND channel = 'Y' AND product = 'P' AND count = 1 AND col_pct = 25) */
/* @assert row_count(work.sl_result, equals=1, where=city = 'A' AND channel = 'X' AND product = 'Q' AND count = 2 AND col_pct = 50) */
/* @assert row_count(work.sl_result, equals=1, where=city = 'A' AND channel = 'Y' AND product = 'Q' AND count = 2 AND col_pct = 50) */
/* @assert row_count(work.sl_result, equals=1, where=city = 'B' AND channel = 'X' AND product = 'P' AND count = 1 AND col_pct = 25) */
/* @assert row_count(work.sl_result, equals=1, where=city = 'B' AND channel = 'Y' AND product = 'P' AND count = 3 AND col_pct = 75) */
/* @assert row_count(work.sl_result, equals=1, where=city = 'B' AND channel = 'X' AND product = 'Q' AND count = 1 AND col_pct = 50) */
/* @assert row_count(work.sl_result, equals=1, where=city = 'B' AND channel = 'Y' AND product = 'Q' AND count = 1 AND col_pct = 50) */
