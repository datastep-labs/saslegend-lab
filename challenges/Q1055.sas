/* Q1055   4 kyu   A reserve for every hall
   Multiple extremes with IDGROUP

   Yesterday a winning bidder walked away before paying. Each auctioneer now wants the next person
   to call on the same slip as the winning bid.

   Use PROC SUMMARY to select the two highest bids at each hall in work.sl_bid. All bids within a
   hall are distinct.
   Return hall, winner, reserve, best and second. The first two names identify the bidders. The last
   two values hold the amounts in the same order.

   Output work.sl_result   hall (text), winner (text), reserve (text), best (number), second
   (number) */

/* Read first   Andrew H. Karp (2007)
   Getting the Most from PROC MEANS
   PDF page 8   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/236-2007.pdf#page=8
   Study the role of OUT[2] in IDGROUP. Find which observations contribute the extreme values and
   how many results fit on one row.
   How many values must follow each of the two winning observations? */

/* Prepared inputs */
DATA work.sl_bid;
  INPUT hall :$1. bidder :$5. bid;
  DATALINES;
A Ada 12
A Lin 18
B Jo 20
A Eli 15
B Rao 11
B Bea 16
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   hall | winner | reserve | best | second
   A | Lin | Eli | 18 | 15
   B | Jo | Bea | 20 | 16
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Who is the reserve at hall B?
   Run the program and open WORK.SL_RESULT in Libraries. Verify both pairs of fields. A
   winning name with the reserve amount should fail.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (hall CHAR(1), winner CHAR(5), reserve CHAR(5), best num, second num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=hall = 'A' AND winner = 'Lin' AND reserve = 'Eli' AND best = 18 AND second = 15) */
/* @assert row_count(work.sl_result, equals=1, where=hall = 'B' AND winner = 'Jo' AND reserve = 'Bea' AND best = 20 AND second = 16) */
